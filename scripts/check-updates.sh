#!/usr/bin/env bash
# Mostra i commit nuovi upstream rispetto al commit fissato di ogni submodule.
set -euo pipefail
cd "$(git rev-parse --show-toplevel)"
git submodule update --init --depth 1 >/dev/null
for d in repos/*/; do
  pinned=$(git -C "$d" rev-parse HEAD)
  git -C "$d" fetch --depth=50 -q origin
  n=$(git -C "$d" rev-list --count "$pinned..origin/HEAD" 2>/dev/null || echo "?")
  echo "== $d: $n commit nuovi"
  git -C "$d" log --oneline -10 "$pinned..origin/HEAD" 2>/dev/null || true
done
echo
echo "Per aggiornare un submodule: git -C repos/<nome> checkout origin/HEAD && git add repos/<nome>"
