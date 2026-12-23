require('dotenv').config();
const { Client, GatewayIntentBits, Collection, Events } = require('discord.js');
const { loadCommands } = require('./loaders');

const client = new Client({ intents: [GatewayIntentBits.Guilds] });
client.commands = new Collection();

for (const cmd of loadCommands()) client.commands.set(cmd.data.name, cmd);

client.once(Events.ClientReady, c =>
  console.log(`[OK] ${c.user.tag} online con ${client.commands.size} comandos`));

client.on(Events.InteractionCreate, async interaction => {
  if (!interaction.isChatInputCommand()) return;
  const cmd = client.commands.get(interaction.commandName);
  if (!cmd) return;
  try {
    await cmd.execute(interaction, client);
  } catch (err) {
    console.error(err);
    const p = { content: 'Error interno.', ephemeral: true };
    interaction.deferred || interaction.replied
      ? interaction.editReply(p)
      : interaction.reply(p);
  }
});

process.on('unhandledRejection', console.error);

client.login(process.env.DISCORD_TOKEN);