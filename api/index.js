'use strict';
// Punto de entrada de Vercel: todas las rutas pasan por aqui (ver vercel.json).
// vercel.json manda la ruta original en ?__p= y aqui se restaura, para que el servidor vea la misma ruta que vio el navegador.
const app = require('../uzivert.js');
module.exports = (req, res) => {
  try {
    const u = new URL(req.url, 'http://x');
    if (u.searchParams.has('__p')) {
      const p = u.searchParams.get('__p');
      u.searchParams.delete('__p');
      req.url = '/' + String(p).replace(/^\/+/, '') + (u.searchParams.toString() ? '?' + u.searchParams.toString() : '');
    }
  } catch {}
  return app(req, res);
};
