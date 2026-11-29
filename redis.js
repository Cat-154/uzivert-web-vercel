'use strict';
// Cliente minimo de Upstash Redis por REST (sin dependencias). Si no hay variables, usa memoria (Render / pruebas).
//   UPSTASH_REDIS_REST_URL + UPSTASH_REDIS_REST_TOKEN   (o KV_REST_API_URL + KV_REST_API_TOKEN)
const env = process.env;
const URL_ = String(env.UPSTASH_REDIS_REST_URL || env.KV_REST_API_URL || '').replace(/\/$/, '');
const TOKEN = env.UPSTASH_REDIS_REST_TOKEN || env.KV_REST_API_TOKEN || '';
const enabled = !!(URL_ && TOKEN);

// ---- memoria (misma interfaz de comandos)
function memoria() {
  const d = new Map(), exp = new Map();
  const vivo = (k) => { const e = exp.get(k); if (e && e <= Date.now()) { d.delete(k); exp.delete(k); } return d.has(k); };
  return async function cmd(a) {
    const [c0, k, ...r] = a; const c = String(c0).toUpperCase();
    if (c === 'GET') return vivo(k) ? d.get(k) : null;
    if (c === 'SET') { if (r.some((x) => String(x).toUpperCase() === 'NX') && vivo(k)) return null; d.set(k, String(r[0])); exp.delete(k); const i = r.findIndex((x) => String(x).toUpperCase() === 'EX'); if (i > 0) exp.set(k, Date.now() + Number(r[i + 1]) * 1000); return 'OK'; }
    if (c === 'DEL') { const h = vivo(k); d.delete(k); exp.delete(k); return h ? 1 : 0; }
    if (c === 'GETDEL') { const v = vivo(k) ? d.get(k) : null; d.delete(k); exp.delete(k); return v; }
    if (c === 'INCR') { const v = (vivo(k) ? Number(d.get(k)) : 0) + 1; d.set(k, String(v)); return v; }
    if (c === 'HINCRBY') { const h = vivo(k) ? d.get(k) : {}; h[r[0]] = (Number(h[r[0]]) || 0) + Number(r[1]); d.set(k, h); return h[r[0]]; }
    if (c === 'HSET') { const h = vivo(k) ? d.get(k) : {}; const nuevo = !(r[0] in h); h[r[0]] = String(r[1]); d.set(k, h); return nuevo ? 1 : 0; }
    if (c === 'HGET') { const h = vivo(k) ? d.get(k) : {}; return r[0] in h ? String(h[r[0]]) : null; }
    if (c === 'HLEN') { const h = vivo(k) ? d.get(k) : {}; return Object.keys(h).length; }
    if (c === 'HGETALL') { const h = vivo(k) ? d.get(k) : {}; const o = []; for (const f of Object.keys(h)) o.push(f, String(h[f])); return o; }
    if (c === 'LPUSH') { const l = vivo(k) ? d.get(k) : []; l.unshift(String(r[0])); d.set(k, l); return l.length; }
    if (c === 'LTRIM') { const l = vivo(k) ? d.get(k) : []; d.set(k, l.slice(Number(r[0]), Number(r[1]) + 1)); return 'OK'; }
    if (c === 'LRANGE') { const l = vivo(k) ? d.get(k) : []; { let a = Number(r[0]), z = Number(r[1]); if (a < 0) a = Math.max(0, l.length + a); if (z < 0) z = l.length + z; return l.slice(a, z + 1); } }
    if (c === 'RPUSH') { const l = vivo(k) ? d.get(k) : []; l.push(String(r[0])); d.set(k, l); return l.length; }
    if (c === 'HDEL') { const h = vivo(k) ? d.get(k) : {}; const t = r[0] in h; delete h[r[0]]; return t ? 1 : 0; }
    if (c === 'EXPIRE') { if (!vivo(k)) return 0; exp.set(k, Date.now() + Number(r[0]) * 1000); return 1; }
    if (c === 'MGET') { return [k, ...r].map((x) => (vivo(x) && typeof d.get(x) === 'string' ? d.get(x) : null)); }
    throw new Error('comando no soportado: ' + c);
  };
}
const mem = memoria();

async function cmd(args) {
  if (!enabled) return mem(args);
  const r = await fetch(URL_, { method: 'POST', headers: { Authorization: 'Bearer ' + TOKEN, 'Content-Type': 'application/json' }, body: JSON.stringify(args), signal: AbortSignal.timeout(6000) });
  const j = await r.json().catch(() => ({}));
  if (!r.ok || j.error) throw new Error('redis: ' + (j.error || r.status));
  return j.result;
}
const kv = {
  enabled,
  cmd,
  get: (k) => cmd(['GET', k]),
  set: (k, v, ex) => cmd(ex ? ['SET', k, String(v), 'EX', String(Math.ceil(ex))] : ['SET', k, String(v)]),
  del: (k) => cmd(['DEL', k]),
  getdel: (k) => cmd(['GETDEL', k]),
  async getJSON(k) { const v = await cmd(['GET', k]); if (v == null) return null; try { return JSON.parse(v); } catch { return null; } },
  setJSON: (k, o, ex) => kv.set(k, JSON.stringify(o), ex),
  hincrby: (k, f, n) => cmd(['HINCRBY', k, f, String(n)]),
  hset: (k, f, v) => cmd(['HSET', k, f, String(v)]),
  async hgetall(k) { const a = await cmd(['HGETALL', k]); const o = {}; if (Array.isArray(a)) for (let i = 0; i < a.length; i += 2) o[a[i]] = a[i + 1]; return o; },
  async lpush(k, v, max) { await cmd(['LPUSH', k, v]); if (max) await cmd(['LTRIM', k, '0', String(max - 1)]); },
  lrange: (k, a, b) => cmd(['LRANGE', k, String(a), String(b)]),
};
// Ejecuta en segundo plano sin perder la tarea cuando la funcion termina (Vercel waitUntil).
function bg(p) {
  const pr = Promise.resolve(p).catch((e) => console.error('[bg]', e && e.message));
  try { const w = require('@vercel/functions').waitUntil; if (typeof w === 'function') w(pr); } catch {}
  return pr;
}
module.exports = { kv, bg, memoria };
