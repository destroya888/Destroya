const fs = require('fs');
const path = require('path');

function loadCommands() {
  const dir = path.join(__dirname, 'commands');
  if (!fs.existsSync(dir)) {
    console.error('[loaders] no existe ' + dir);
    return [];
  }
  return fs.readdirSync(dir)
    .filter(f => f.endsWith('.js'))
    .map(f => {
      try {
        return require(path.join(dir, f));
      } catch (err) {
        console.error('[loaders] fallo al cargar ' + f + ': ' + err.message);
        return null;
      }
    })
    .filter(c => c && c.data && c.data.name);
}

module.exports = { loadCommands };