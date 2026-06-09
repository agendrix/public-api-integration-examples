#!/bin/bash
# snapshot.sh — runs once during /warm to build the snapshot baseline.
# Output of this script is what gets baked into the persisted snapshot.
# Edit this file, then commit and push to keep changes.
# See also: .calude/boot.sh (runs after every snapshot restore).
set -euo pipefail

cd "$HOME/workspace/ruby"
changed ruby/Gemfile.lock && bundle install

cd "$HOME/workspace/js"
changed js/yarn.lock js/package.json && yarn install