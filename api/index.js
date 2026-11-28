'use strict';
// Punto de entrada de Vercel: todas las rutas pasan por aqui (ver vercel.json).
const app = require('../server.js');
module.exports = (req, res) => app(req, res);
