
'use strict';
// ============================================================================
// BANEOS DE LA PAGINA (aditivo). Funciona sin tocar ningun loader:
//  - A todo script que sirve la pagina se le antepone una verificacion corta (Lua).
//  - Esa verificacion manda UserId, usuario y el identificador del dispositivo (RbxAnalyticsService:GetClientId y gethwid si existe).
//  - Se banea por UserId Y por dispositivo: otra cuenta en el mismo dispositivo tambien queda baneada.
//  - El motivo que escribes sale en el cartel de kick (el mismo diseno del hub).
//  - Si la pagina no responde, el jugador pasa (nunca se bloquea a nadie por un error de red).
// ============================================================================
const crypto = require('crypto');

const KICK_LUA = "local function uzKick(caido, extra)\n    -- Kick de Roblox, pero con el cartel de kick redisenado (estilo del selector: papel claro, borde plateado que gira)\n    local titulo = caido and \"UZIVERT HUB  |  NO FUNCIONA POR AHORA\" or \"UZIVERT HUB  |  EN MANTENIMIENTO\"\n    local msg = caido and \"El script dejo de funcionar por ahora. Vuelve luego.\" or \"El script se puso en mantenimiento. Vuelve luego.\"\n    if extra then titulo = extra.titulo or titulo msg = extra.msg or msg end\n    pcall(function() game:GetService(\"Players\").LocalPlayer:Kick(msg) end)\n    task.spawn(function()\n        pcall(function()\n            local CG = game:GetService(\"CoreGui\")\n            local ov\n            for _ = 1, 80 do   -- espera (hasta 8 s) a que Roblox dibuje su cartel de kick\n                local rg = CG:FindFirstChild(\"RobloxPromptGui\")\n                ov = rg and rg:FindFirstChild(\"promptOverlay\")\n                if ov and ov:FindFirstChild(\"ErrorPrompt\") then break end\n                ov = nil\n                task.wait(0.1)\n            end\n            if not ov then return end\n            local PAPER, INK, GRAPH, SILVER = Color3.fromRGB(244, 245, 250), Color3.fromRGB(18, 20, 30), Color3.fromRGB(40, 44, 62), Color3.fromRGB(176, 186, 214)\n            local ep = ov.ErrorPrompt\n            local sg\n            local function pintar()\n                pcall(function() ov.BackgroundColor3 = Color3.fromRGB(8, 9, 14); ov.BackgroundTransparency = 0.35 end)\n                pcall(function()\n                    if ep:IsA(\"ImageLabel\") or ep:IsA(\"ImageButton\") then ep.Image = \"\" end\n                    ep.BackgroundColor3 = PAPER; ep.BackgroundTransparency = 0\n                    if not ep:FindFirstChild(\"UzCorner\") then\n                        local c = Instance.new(\"UICorner\"); c.Name = \"UzCorner\"; c.CornerRadius = UDim.new(0, 12); c.Parent = ep\n                        local st = Instance.new(\"UIStroke\"); st.Name = \"UzStroke\"; st.Thickness = 2; st.Color = Color3.new(1, 1, 1); st.Parent = ep\n                        sg = Instance.new(\"UIGradient\")\n                        sg.Color = ColorSequence.new({ ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.5, SILVER), ColorSequenceKeypoint.new(1, Color3.new(1, 1, 1)) })\n                        sg.Parent = st\n                    end\n                end)\n                for _, o in ipairs(ep:GetDescendants()) do\n                    pcall(function()\n                        local n = string.lower(o.Name)\n                        if o:IsA(\"TextLabel\") or o:IsA(\"TextButton\") then\n                            local boton = o:IsA(\"TextButton\") or (o.Parent and string.find(string.lower(o.Parent.Name), \"button\"))\n                            o.Font = Enum.Font.GothamBold\n                            o.TextColor3 = boton and Color3.new(1, 1, 1) or ((string.find(n, \"title\") and INK) or GRAPH)\n                            if string.find(n, \"title\") then o.Text = titulo; o.TextSize = 20 end\n                        elseif o:IsA(\"ImageButton\") or o:IsA(\"ImageLabel\") or (o:IsA(\"Frame\") and string.find(n, \"button\")) then\n                            if string.find(n, \"button\") then\n                                if not o:IsA(\"Frame\") then o.Image = \"\" end\n                                o.BackgroundColor3 = GRAPH; o.BackgroundTransparency = 0\n                                if not o:FindFirstChildOfClass(\"UICorner\") then Instance.new(\"UICorner\", o).CornerRadius = UDim.new(0, 8) end\n                            end\n                        end\n                    end)\n                end\n            end\n            local t0 = os.clock()\n            while ov.Parent and os.clock() - t0 < 600 do   -- Roblox suele repintar: se reaplica un rato\n                pintar()\n                if sg then sg.Rotation = (os.clock() * 90) % 360 end\n                task.wait(0.1)\n            end\n        end)\n    end)\nend\n";

const { kv, bg } = require('./redis');

// Version con Redis (Vercel): los baneos viven en Redis y todas las instancias ven lo mismo.
//   bn:bans   -> JSON { uid: ban }       (cache en memoria 45 s)
//   bn:v:<uid>-> hash de dispositivos vistos (c:<hash> / h:<hash>)
//   bn:u      -> hash uid -> nombre (cuentas vistas)
module.exports = function instalarBaneos(app, ctx) {
  const { adminOnly, audit, store, limited, ip, clean, baseUrl, apiAdmin } = ctx;
  const viejo = async (name, accion, motivo) => { if (!apiAdmin || !name) return; try { await apiAdmin('/admin/ban', { user: name, accion, motivo: motivo || '' }); } catch (e) { console.error('[baneos] API vieja:', e.message); } };
  const ROBLOX_USERS = (ctx.ROBLOX_USERS || 'https://users.roblox.com').replace(/\/$/, '');
  // ---- firma de pings: la pagina entrega un token que la API de pingeo exige (misma PING_SECRET en las dos)
  const PING_SECRET = process.env.PING_SECRET || '';
  const nombres = new Map();   // uid -> { n, ts } nombre real de Roblox (cache 24 h)
  async function nombreReal(uid, respaldo) {
    const c = nombres.get(uid);
    if (c && Date.now() - c.ts < 86400e3) return c.n;
    try {
      const r = await fetch(`${ROBLOX_USERS}/v1/users/${uid}`, { signal: AbortSignal.timeout(5000) });
      if (r.ok) { const j = await r.json(); if (j && j.name) { nombres.set(uid, { n: j.name, ts: Date.now() }); if (nombres.size > 5000) nombres.delete(nombres.keys().next().value); return j.name; } }
    } catch {}
    return respaldo || '';
  }
  async function tokenPing(uid, respaldo) {
    if (!PING_SECRET) return '';
    const n = await nombreReal(uid, respaldo);
    if (!/^[A-Za-z0-9_]{3,20}$/.test(n)) return '';
    const w = Math.floor(Date.now() / (6 * 3600e3));
    return crypto.createHmac('sha256', PING_SECRET).update(n.toLowerCase() + ':' + w).digest('hex').slice(0, 32);
  }
  const hash = (x) => crypto.createHash('sha256').update('uzb:' + String(x)).digest('hex').slice(0, 24);

  // ---- bans compartidos
  let C = { t: 0, bans: {}, idx: new Map() };
  const mkIdx = (bans) => { const m = new Map(); for (const b of Object.values(bans)) for (const h of [].concat(b.cids || [], b.hws || [])) m.set(h, b.uid); return m; };
  async function leerBans(fresco) {
    if (!fresco && C.t && Date.now() - C.t < 45e3) return C;
    let bans = null;
    try { bans = await kv.getJSON('bn:bans'); } catch (e) { console.error('[baneos] redis:', e.message); if (C.t) return C; }
    if (!bans) {   // primera vez: se copian los baneos que ya tenias en baneos.json (GitHub)
      bans = {};
      try { const j = JSON.parse((await store.read('baneos.json')) || '{}'); bans = j.bans || {}; } catch (e) { console.error('[baneos] semilla:', e.message); }
      try { await kv.setJSON('bn:bans', bans); } catch (e) { console.error('[baneos] redis:', e.message); }
    }
    C = { t: Date.now(), bans, idx: mkIdx(bans) };
    return C;
  }
  async function cambiarBans(fn) {   // lee lo ultimo, aplica el cambio y guarda
    const c = await leerBans(true); const bans = JSON.parse(JSON.stringify(c.bans)); fn(bans);
    await kv.setJSON('bn:bans', bans); C = { t: Date.now(), bans, idx: mkIdx(bans) };
  }
  const vistos = new Set();   // combinaciones (cuenta, dispositivo) ya registradas por esta instancia
  function anotar(u, name, hc, hh) {
    const k = u + '|' + hc + '|' + hh; if (vistos.has(k)) return; vistos.add(k); if (vistos.size > 20000) vistos.clear();
    bg((async () => { await kv.cmd(['HSET', 'bn:u', u, name || '']); if (hc) await kv.cmd(['HSET', 'bn:v:' + u, 'c:' + hc, '1']); if (hh) await kv.cmd(['HSET', 'bn:v:' + u, 'h:' + hh, '1']); })());
  }
  async function dispositivos(u) {
    const h = await kv.hgetall('bn:v:' + u); const cids = [], hws = [];
    for (const k of Object.keys(h)) { if (k.startsWith('c:')) cids.push(k.slice(2)); else if (k.startsWith('h:')) hws.push(k.slice(2)); }
    return { cids, hws };
  }

  // ---- Lua que se antepone a los scripts
  app.__baneoPre = (req) => {
    const base = JSON.stringify(baseUrl(req));
    const pbase = JSON.stringify(String(process.env.POLL_BASE || '').replace(/\/$/, '') || baseUrl(req));   // la revision continua puede ir a otro servidor (Worker de Cloudflare)
    return `do local P = game:GetService("Players").LocalPlayer
local HS = game:GetService("HttpService")
local cid, hw, ex = "", "", ""
pcall(function() cid = tostring(game:GetService("RbxAnalyticsService"):GetClientId()) end)
pcall(function() if gethwid then hw = tostring(gethwid()) end end)
pcall(function() ex = tostring(identifyexecutor and identifyexecutor() or "") end)
local ok, r = pcall(function() return game:HttpGet(${base} .. "/b/c?u=" .. P.UserId .. "&n=" .. HS:UrlEncode(P.Name) .. "&c=" .. HS:UrlEncode(cid) .. "&h=" .. HS:UrlEncode(hw) .. "&e=" .. HS:UrlEncode((ex:gsub("[^%w ]", "")))) end)
local motivo = ok and type(r) == "string" and r:match("^BAN|(.*)$")
local tk0 = ok and type(r) == "string" and r:match("^OK|(%w+)$")
if tk0 then pcall(function() getgenv().UZ_PING_TK = tk0 end) end
local function uzBan(motivo)
${KICK_LUA}
uzKick(false, { titulo = "UZIVERT HUB  |  BANEADO", msg = "Fuiste baneado de Uzivert Hub.\\nMotivo: " .. motivo })
end
if motivo then uzBan(motivo) return end
-- revision continua: si te banean mientras usas el hub, te saca en unos segundos con el cartel y el motivo
task.spawn(function()
    local t0 = os.clock()
    while os.clock() - t0 < 21600 do
        task.wait(300)
        local ok2, r2 = pcall(function() return game:HttpGet(${pbase} .. "/b/c?r=1&u=" .. P.UserId .. "&n=" .. HS:UrlEncode(P.Name) .. "&c=" .. HS:UrlEncode(cid) .. "&h=" .. HS:UrlEncode(hw)) end)
        local m2 = ok2 and type(r2) == "string" and r2:match("^BAN|(.*)$")
        local tk2 = ok2 and type(r2) == "string" and r2:match("^OK|(%w+)$")
        if tk2 then pcall(function() getgenv().UZ_PING_TK = tk2 end) end
        if m2 then
            pcall(function() getgenv().UZIVERT_APAGADO = true end)
            uzBan(m2)
            break
        end
    end
end)
end
`;
  };

  // ---- verificacion (la llama el Lua de arriba)
  app.get('/b/c', async (req, res) => {
    res.type('text/plain; charset=utf-8').setHeader('Cache-Control', 'no-store');
    try {
      if (limited('bc:' + ip(req), 600, 60e3)) return res.send('OK');
      const q = req.query, u = clean(q.u, 16);
      if (!/^\d{1,12}$/.test(u) || u === '0') return res.send('OK');
      const cid = clean(q.c, 80), hw = clean(q.h, 120);
      const hc = cid && cid.length >= 8 ? hash('c' + cid) : '', hh = hw && hw.length >= 8 ? hash('h' + hw) : '', hs = [hc, hh].filter(Boolean);
      const rev = q.r === '1';   // revision periodica: solo consulta, no escribe nada
      const nombre = clean(q.n, 24);
      const { bans, idx } = await leerBans();
      if (!rev) anotar(u, nombre, hc, hh);
      let b = bans[u];
      if (!b) {   // otra cuenta desde un dispositivo baneado
        const origen = hs.map((h) => idx.get(h)).find(Boolean);
        if (origen && bans[origen]) {
          const o = bans[origen];
          b = { uid: u, name: nombre, motivo: o.motivo, ts: Date.now(), por: 'automatico', via: origen, cids: hc ? [hc] : [], hws: hh ? [hh] : [] };
          await cambiarBans((x) => { x[u] = x[u] || b; b = x[u]; });
          console.log('[baneos] cuenta alterna detectada:', u, 'via', origen);
        }
      }
      if (!b) { const tk = await tokenPing(u, nombre); return res.send(tk ? 'OK|' + tk : 'OK'); }
      if ((hc && !(b.cids || []).includes(hc)) || (hh && !(b.hws || []).includes(hh))) {   // el baneado entro desde un dispositivo nuevo
        await cambiarBans((x) => { const y = x[u]; if (!y) return; y.cids = y.cids || []; y.hws = y.hws || []; if (hc && !y.cids.includes(hc)) y.cids.push(hc); if (hh && !y.hws.includes(hh)) y.hws.push(hh); });
      }
      res.send('BAN|' + String(b.motivo || 'Sin motivo').replace(/[\r\n|]/g, ' ').slice(0, 200));
    } catch (e) { res.send('OK'); }
  });

  // ---- admin
  const lista = (bans) => Object.values(bans).sort((a, b) => b.ts - a.ts).map((b) => ({ id: b.uid, name: b.name, motivo: b.motivo, ts: b.ts, por: b.por, via: b.via || null, dispositivos: (b.cids || []).length + (b.hws || []).length }));
  async function resolver(texto) {
    const t = String(texto || '').trim();
    if (/^\d{1,12}$/.test(t)) {
      try { const r = await fetch(`${ROBLOX_USERS}/v1/users/${t}`, { signal: AbortSignal.timeout(8000) }); if (r.ok) { const j = await r.json(); return { id: String(j.id), name: j.name }; } } catch {}
      return { id: t, name: '' };
    }
    if (!/^[A-Za-z0-9_]{3,20}$/.test(t)) return null;
    try {
      const r = await fetch(`${ROBLOX_USERS}/v1/usernames/users`, { method: 'POST', headers: { 'Content-Type': 'application/json' }, body: JSON.stringify({ usernames: [t], excludeBannedUsers: false }), signal: AbortSignal.timeout(8000) });
      const j = await r.json(); const x = j && j.data && j.data[0]; return x ? { id: String(x.id), name: x.name } : null;
    } catch { return null; }
  }
  app.get('/api/admin/baneos', adminOnly, async (req, res) => {
    const c = await leerBans(true); let n = 0; try { n = Number(await kv.cmd(['HLEN', 'bn:u'])) || 0; } catch {}
    res.json({ baneos: lista(c.bans), vistos: n });
  });
  app.post('/api/admin/baneos', adminOnly, async (req, res) => {
    try {
      const b = req.body || {}; const motivo = String(b.motivo || '').replace(/[\u0000-\u001f|]/g, ' ').trim().slice(0, 200) || 'Incumplir las reglas';
      const u = await resolver(b.usuario);
      if (!u) return res.status(400).json({ error: 'No encontré ese usuario de Roblox.' });
      const dv = await dispositivos(u.id);
      let nombre = u.name || ''; if (!nombre) { try { nombre = (await kv.cmd(['HGET', 'bn:u', u.id])) || ''; } catch {} }
      let n = 0;
      await cambiarBans((x) => { x[u.id] = { uid: u.id, name: nombre, motivo, ts: Date.now(), por: 'admin', cids: dv.cids.slice(0, 12), hws: dv.hws.slice(0, 12) }; for (const o of Object.values(x)) if (o.via === u.id) o.motivo = motivo; n = dv.cids.length + dv.hws.length; });
      audit(req, 'baneo (pagina)', `${nombre || u.id} | ${motivo}`);
      await viejo(nombre, 'ban', motivo);
      res.json({ ok: true, usuario: nombre || u.id, dispositivos: n });
    } catch (e) { res.status(500).json({ error: e.message }); }
  });
  app.delete('/api/admin/baneos/:id', adminOnly, async (req, res) => {
    const id = String(req.params.id);
    const c = await leerBans(true);
    if (!c.bans[id]) return res.status(404).json({ error: 'No está baneado.' });
    const nombres = [];
    await cambiarBans((x) => { for (const k of Object.keys(x)) if (k === id || x[k].via === id) { nombres.push(x[k].name); delete x[k]; } });
    for (const n of nombres) await viejo(n, 'unban');
    audit(req, 'desbaneo (pagina)', id);
    res.json({ ok: true });
  });
};
