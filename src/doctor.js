require('dotenv').config();

const TOKEN = process.env.DISCORD_TOKEN;
const CLIENT_ID = process.env.CLIENT_ID;
const GUILD_ID = process.env.GUILD_ID;
const API = 'https://discord.com/api/v10';
const H = { Authorization: 'Bot ' + TOKEN };

const ok = m => console.log('[PASS] ' + m);
const mal = m => console.log('[FAIL] ' + m);

(async () => {
  if (!TOKEN) return mal('DISCORD_TOKEN ausente');
  const partes = TOKEN.split('.');
  if (partes.length !== 3) mal('DISCORD_TOKEN no tiene 3 segmentos (copiado incompleto)');
  else ok('formato del token correcto');

  const me = await fetch(API + '/users/@me', { headers: H });
  if (me.status === 401) return mal('token rechazado por Discord (401)');
  const bot = await me.json();
  ok('token valido, bot: ' + bot.username + ' (' + bot.id + ')');

  if (!CLIENT_ID) mal('CLIENT_ID ausente');
  else if (CLIENT_ID !== bot.id) mal('CLIENT_ID (' + CLIENT_ID + ') NO coincide con el bot (' + bot.id + ')');
  else ok('CLIENT_ID coincide');

  if (!GUILD_ID) mal('GUILD_ID ausente, el deploy caera a global');
  else {
    const gs = await (await fetch(API + '/users/@me/guilds', { headers: H })).json();
    const dentro = Array.isArray(gs) && gs.some(g => g.id === GUILD_ID);
    dentro ? ok('el bot esta en el servidor ' + GUILD_ID) : mal('el bot NO esta en ' + GUILD_ID);
  }

  const globales = await (await fetch(API + '/applications/' + bot.id + '/commands', { headers: H })).json();
  console.log('[INFO] globales: ' + (globales.length ? globales.map(c => '/' + c.name).join(', ') : 'ninguno'));

  if (GUILD_ID) {
    const g = await (await fetch(API + '/applications/' + bot.id + '/guilds/' + GUILD_ID + '/commands', { headers: H })).json();
    console.log('[INFO] del servidor: ' + (g.length ? g.map(c => '/' + c.name).join(', ') : 'ninguno'));
  }

  const fs = require('fs');
  for (const f of ['src/index.js', 'src/loaders.js', 'src/commands/key.js', 'src/lib/panel.js']) {
    fs.existsSync(f) ? ok('existe ' + f) : mal('falta ' + f);
  }
})().catch(e => console.error('[DOCTOR] excepcion: ' + (e?.message || e)));