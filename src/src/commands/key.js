const {
  SlashCommandBuilder, EmbedBuilder,
  ActionRowBuilder, ButtonBuilder, ButtonStyle
} = require('discord.js');
const { PANEL } = require('../lib/panel');

module.exports = {
  data: new SlashCommandBuilder()
    .setName('key')
    .setDescription('Entrega el enlace del panel Mikasa Auxilio')
    .addStringOption(o => o
      .setName('tipo')
      .setDescription('Que enlace quieres entregar')
      .addChoices(
        { name: 'Panel (login)', value: 'login' },
        { name: 'Tienda', value: 'store' }
      ))
    .addUserOption(o => o
      .setName('usuario')
      .setDescription('Mencionar a alguien')),

  async execute(interaction) {
    const tipo = interaction.options.getString('tipo') ?? 'login';
    const alvo = interaction.options.getUser('usuario');
    const url = tipo === 'store' ? PANEL.store : PANEL.login;

    const embed = new EmbedBuilder()
      .setColor(0xa855f7)
      .setTitle('Mikasa Auxilio')
      .setDescription(
        `Enlace: ${url}\n\n` +
        'Abre en el **navegador del celular** (Chrome/Safari), no en el navegador interno de Discord.\n' +
        'En Android: mantener pulsado el enlace y elegir "Abrir en Chrome".\n' +
        'En iPhone: tocar los tres puntos y "Abrir en Safari".'
      )
      .setFooter({ text: 'Requiere KEY de usuario + KEY de acceso' });

    const row = new ActionRowBuilder().addComponents(
      new ButtonBuilder().setLabel('Abrir panel').setStyle(ButtonStyle.Link).setURL(PANEL.login),
      new ButtonBuilder().setLabel('Tienda').setStyle(ButtonStyle.Link).setURL(PANEL.store)
    );

    await interaction.reply({
      content: alvo ? `${alvo}` : undefined,
      embeds: [embed],
      components: [row]
    });
  }
};