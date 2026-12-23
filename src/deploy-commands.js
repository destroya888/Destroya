require('dotenv').config();
const { REST, Routes } = require('discord.js');
const { loadCommands } = require('./loaders');

const TOKEN = process.env.DISCORD_TOKEN;
const CLIENT_ID = process.env.CLIENT_ID;
const GUILD_ID = process.env.GUILD_ID;

function morir(msg) {
  console.error('[DEPLOY] FALLO: ' + msg);
  process.exit(1);
}

(async () => {
  console.log('[DEPLOY] inicio');

  if (!TOKEN) morir('falta DISCORD_TOKEN en Environment');
  if (!CLIENT_ID) morir('falta CLIENT_ID en Environment');
  if (!GUILD_ID) console.warn('[DEPLOY] aviso: sin GUILD_ID se registra GLOBAL, tarda hasta 1 h');

  const cmds = loadCommands();
  console.log('[DEPLOY] comandos detectados: ' + cmds.length);
  if (!cmds.length) morir('la carpeta src/commands no devolvio ningun comando valido');

  const body = cmds.map(c => c.data.toJSON());
  const rest = new REST().setToken(TOKEN);

  const guildRoute = GUILD_ID ? Routes.applicationGuildCommands(CLIENT_ID, GUILD_ID) : null;
  const globalRoute = Routes.applicationCommands(CLIENT_ID);

  if (guildRoute) {
    console.log('[DEPLOY] borrando set del servidor');
    await rest.put(guildRoute, { body: [] });
  }
  console.log('[DEPLOY] borrando set global');
  await rest.put(globalRoute, { body: [] });

  const destino = guildRoute || globalRoute;
  console.log('[DEPLOY] registrando en ' + (guildRoute ? 'servidor ' + GUILD_ID : 'ambito global'));
  await rest.put(destino, { body });

  const check = await rest.get(destino);
  console.log('[DEPLOY] verificacion: ' + check.map(c => '/' + c.name).join(', '));
  console.log('[DEPLOY] OK');
})().catch(err => {
  const codigo = err?.status ?? err?.rawError?.code ?? '';
  if (err?.status === 401) morir('token invalido o revocado (401). Reset Token y actualiza DISCORD_TOKEN');
  if (err?.status === 403 || err?.status === 404) morir('sin acceso: CLIENT_ID/GUILD_ID incorrectos o el bot no esta en ese servidor (' + err.status + ')');
  morir((codigo ? 'codigo ' + codigo + ' - ' : '') + (err?.message || String(err)));
});