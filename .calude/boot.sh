#!/bin/bash
# boot.sh — runs after every snapshot restore in /invoke.
# Boots services, reconciles drift via the `changed` helper, then runs
# long-lived (typically `bin/dev &` + `wait`).
# Edit this file, then commit and push to keep changes.
# See also: .calude/snapshot.sh (runs once when the snapshot is built).
set -euo pipefail

cd "$HOME/workspace/ruby"
changed ruby/Gemfile.lock && bundle install

cd "$HOME/workspace/js"
changed js/yarn.lock js/package.json && yarn install

cd "$HOME/workspace/ruby"
bundle exec rackup -o 0.0.0.0 &

cd "$HOME/workspace/js"
yarn start &

wait