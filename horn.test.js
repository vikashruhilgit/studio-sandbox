const assert = require('assert');
const { execFileSync } = require('child_process');
const path = require('path');

const out = execFileSync('bash', [path.join(__dirname, 'horn.sh')], { encoding: 'utf8' });
assert.strictEqual(out, 'honk\n');
