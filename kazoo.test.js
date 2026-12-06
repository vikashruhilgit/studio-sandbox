const { spawnSync } = require('child_process');
const assert = require('assert');
const path = require('path');

const result = spawnSync('bash', [path.join(__dirname, 'kazoo.sh')], { encoding: 'utf8' });

assert.strictEqual(result.status, 0, 'kazoo.sh should exit 0');
assert.strictEqual(result.stdout.trim(), 'bzz', 'kazoo.sh should print bzz');
console.log('kazoo.test.js ok');
