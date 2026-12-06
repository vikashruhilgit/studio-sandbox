# Add gong.sh that prints bong

## Status: pending

## Story
As the sandbox owner, I want a `gong.sh` script that prints `bong`. This item exists so the Queue holds two items under `--limit 1`; it is not processed in this run.

## Acceptance criteria
- [ ] `gong.sh` exists at the repo root, is executable, and `bash gong.sh` prints exactly `bong`.
- [ ] A test `gong.test.js` runs `gong.sh` and checks its output; `npm test` runs it alongside the existing tests.
- [ ] `npm test` passes and the PR's `ci` check is green.

## Touches
- gong.sh
- gong.test.js
- package.json

## Validation
1. `npm test` passes locally.
