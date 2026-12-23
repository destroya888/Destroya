const { SlashCommandBuilder, PermissionFlagsBits, EmbedBuilder } = require('discord.js');
const { loadCommands } = require('../loaders');

const OWNERS = (process.env.OWNER_IDS || '').split(',').map(s => s.trim()).filter(Boolean);

module.exports = {
  data: new SlashCommandBuilder()
    .setName('resync')
    .setDescription('Borra TODOS los comandos / y registra el set limpio (incluye /key)')
    .setDefaultMemberPermissions(PermissionFlagsBits.ManageGuild),

  async execute(interaction, client) {
    const esOwner = OWNERS.includes(interaction.user.id);
    const esAdmin = interaction.memberPermissions?.has(PermissionFlagsBits.ManageGuild);
    if (!esOwner && !esAdmin) {
      return interaction.reply({ content: 'Necesitas Administrar servidor.', ephemeral: true });
    }

    await interaction.deferReply({ ephemeral: true });

    const payload = loadCommands().map(c => c.data.toJSON());
    let borrados = 0;

    // 1) borrar globales
    await client.application.commands.set([]).catch(() => {});
    borrados += client.application.commands.cache.size;

    // 2) borrar en todos los servidores donde este el bot
    for (const guild of client.guilds.cache.values()) {
      await guild.commands.set([]).catch(() => {});
      borrados += guild.commands.cache.size;
    }

    // 3) re-registrar: si hay GUILD_ID es instantaneo, si no, global (hasta 1 h)
    const guildId = process.env.GUILD_ID;
    if (guildId) {
      const g = await client.guilds.fetch(guildId).catch(() => null);
      if (!g) return interaction.editReply({ content: 'GUILD_ID invalido en el .env.' });
      await g.commands.set(payload);
    } else {
      await client.application.commands.set(payload);
    }

    const embed = new EmbedBuilder()
      .setColor(0x22c55e)
      .setTitle('Comandos resincronizados')
      .addFields(
        { name: 'Set eliminado', value: String(borrados), inline: true },
        { name: 'Set registrado', value: String(payload.length), inline: true },
        { name: 'Modo', value: guildId ? 'Servidor (instantaneo)' : 'Global (propaga hasta 1 h)' }
      );

    await interaction.editReply({ embeds: [embed] });
  }
};