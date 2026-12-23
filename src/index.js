require('dotenv').config();
const { Client, GatewayIntentBits, Collection, Events } = require('discord.js');
const { loadCommands } = require('./loaders');

for (const v of ['DISCORD_TOKEN', 'CLIENT_ID']) {
  if (!process.env[v]) {
    console.error('[PREFLIGHT] FALLO: falta la variable ' + v + ' en Environment');
    process.exit(1);
  }
}

const client = new Client({ intents: [GatewayIntentBits.Guilds] });
client.commands = new Collection();

const cmds = loadCommands();
if (!cmds.length) console.warn('[PREFLIGHT] aviso: 0 comandos cargados');
for (const cmd of cmds) client.commands.set(cmd.data.name, cmd);
console.log('[PREFLIGHT] comandos cargados: ' + client.commands.size);

client.once(Events.ClientReady, c =>
  console.log(`[OK] ${c.user.tag} online con ${client.commands.size} comandos`));

client.on(Events.InteractionCreate, async interaction => {
  if (!interaction.isChatInputCommand()) return;
  const cmd = client.commands.get(interaction.commandName);
  if (!cmd) return console.log('[CMD] sin handler: ' + interaction.commandName);
  try {
    await cmd.execute(interaction, client);
  } catch (err) {
    console.error('[CMD] error en /' + interaction.commandName, err);
    const p = { content: 'Error interno.', ephemeral: true };
    interaction.deferred || interaction.replied
      ? interaction.editReply(p)
      : interaction.reply(p);
  }
});

process.on('unhandledRejection', e => console.error('[UNHANDLED]', e));

client.login(process.env.DISCORD_TOKEN).catch(err => {
  const m = err?.message || String(err);
  console.error('[LOGIN] FALLO: ' + m);
  if (/token/i.test(m)) console.error('[LOGIN] revisa DISCORD_TOKEN: Reset Token en el portal y pegalo sin espacios');
  process.exit(1);
});