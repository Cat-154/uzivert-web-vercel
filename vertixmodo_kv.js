'use strict';
// MODO DE VERTIX con Redis (Vercel): normal / mantenimiento / apagado. Todas las instancias ven el mismo modo (se refresca cada 20 s).
const { kv, bg } = require('./redis');
module.exports = function instalarVertixModo(app, ctx) {
  const { adminOnly, audit, store } = ctx;
  const MODOS = { normal: 'Normal', mant: 'Mantenimiento', off: 'Apagado' };
  const DEFECTO = { mant: 'Vertix está en mantenimiento. Vuelve en un rato.', off: 'Vertix está apagado por ahora.' };
  let estado = null;   // null = todavia no se pudo leer (no se inventa 'normal')
  let t = 0, cargando = null;
  const valido = (j) => (j && MODOS[j.modo] ? { modo: j.modo, mensaje: String(j.mensaje || '').slice(0, 200), cambio: Number(j.cambio) || 0 } : null);
  async function leer() {
    try {
      let j = valido(await kv.getJSON('vx:modo'));
      if (!j) { j = valido(JSON.parse((await store.read('vertix-modo.json')) || '{}')); if (j) await kv.setJSON('vx:modo', j); }   // primera vez: copia el que ya tenias
      estado = j || { modo: 'normal', mensaje: '', cambio: 0 };   // leido bien pero sin nada guardado = normal
      t = Date.now();
    } catch (e) { console.error('[vertix-modo] no pude leer:', e.message); }
  }
  const cargada = (cargando = leer().finally(() => { cargando = null; }));
  const refrescar = () => { if (!cargando) cargando = leer().finally(() => { cargando = null; }); return cargando; };
  const publico = () => {
    if (Date.now() - t > 20e3) bg(refrescar());
    if (!estado) return { modo: 'normal', mensaje: '', cambio: 0 };
    return { modo: estado.modo, mensaje: estado.modo === 'normal' ? '' : (estado.mensaje || DEFECTO[estado.modo]), cambio: estado.cambio };
  };
  app.__vxModo = publico;
  // el bot lee este modo: siempre dato fresco (maximo 5 s), y si no se puede leer responde 503 para que el bot conserve el ultimo modo
  app.get('/api/vertix/modo', async (req, res) => {
    res.setHeader('Cache-Control', 'no-store');
    await cargada;
    if (Date.now() - t > 5e3) await refrescar();
    if (!estado) return res.status(503).json({ error: 'sin datos' });
    res.json(publico());
  });
  app.get('/api/admin/vertix-modo', adminOnly, async (req, res) => { await leer(); res.json(Object.assign(publico(), { mensajeGuardado: estado.mensaje })); });
  app.put('/api/admin/vertix-modo', adminOnly, async (req, res) => {
    try {
      const b = req.body || {};
      const modo = String(b.modo || '');
      if (!MODOS[modo]) return res.status(400).json({ error: 'Modo inválido.' });
      estado = { modo, mensaje: String(b.mensaje || '').replace(/[\u0000-\u001f]/g, ' ').trim().slice(0, 200), cambio: Date.now() };
      await kv.setJSON('vx:modo', estado); t = Date.now();
      audit(req, 'vertix: modo', MODOS[modo] + (estado.mensaje ? ' | ' + estado.mensaje : ''));
      res.json(Object.assign(publico(), { mensajeGuardado: estado.mensaje }));
    } catch (e) { res.status(500).json({ error: e.message }); }
  });
};
