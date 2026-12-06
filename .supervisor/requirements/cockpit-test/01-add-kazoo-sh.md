# Add kazoo.sh that prints bzz

## Status: pending

## Story
As the sandbox owner, I want a `kazoo.sh` script that prints `bzz`, so the cockpit-started /automate run has one small, checkable change.

## Acceptance criteria
- [ ] `kazoo.sh` exists at the repo root, is executable, and `bash kazoo.sh` prints exactly `bzz`.
- [ ] A test `kazoo.test.js` runs `kazoo.sh` and checks its output; `npm test` runs it alongside the existing tests.
- [ ] `npm test` passes and the PR's `ci` check is green.

## Touches
- kazoo.sh
- kazoo.test.js
- package.json

## Validation
1. `npm test` passes locally.
