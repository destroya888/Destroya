const { SlashCommandBuilder } = require('discord.js');
const { PANEL } = require('../lib/panel');

module.exports = {
  data: new SlashCommandBuilder()
    .setName('validar')
    .setDescription('Comprueba si una KEY funciona en el panel')
    .addStringOption(o => o.setName('usuario_key').setDescription('KEY de usuario').setRequired(true))
    .addStringOption(o => o.setName('access_key').setDescription('KEY de acceso').setRequired(true)),

  async execute(interaction) {
    await interaction.deferReply({ ephemeral: true });
    const u = interaction.options.getString('usuario_key').trim();
    const a = interaction.options.getString('access_key').trim();

    const url = `${PANEL.supabase}/rest/v1/rpc/validate_access_key` +
      `?p_user_key=${encodeURIComponent(u)}&p_access_key=${encodeURIComponent(a)}`;

    try {
      const r = await fetch(url, {
        headers: { apikey: PANEL.anon, Authorization: `Bearer ${PANEL.anon}` },
        signal: AbortSignal.timeout(10000)
      });
      const j = await r.json();
      if (j && j.success) {
        return interaction.editReply({ content: 'KEY valida. Entra en el panel: ' + PANEL.login });
      }
      return interaction.editReply({ content: 'KEY invalida: ' + (j?.error ?? 'sin detalle') });
    } catch {
      return interaction.editReply({
        content: 'No pude consultar la API (el proyecto Supabase del panel esta caido o tarda). Prueba la KEY directo en el panel: ' + PANEL.login
      });
    }
  }
};