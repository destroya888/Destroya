const fs = require('fs');
const path = require('path');

function loadCommands() {
  const dir = path.join(__dirname, 'commands');
  return fs.readdirSync(dir)
    .filter(f => f.endsWith('.js'))
    .map(f => require(path.join(dir, f)))
    .filter(c => c && c.data && c.data.name);
}

module.exports = { loadCommands };