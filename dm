#! /usr/bin/env bash
### Dungeon Master (dm):
### network mapping and reconnaissance for pen tests
### author: J4CKD4W

### Grab ROOTDIR, path variables and necessary libraries
PATHFINDER="$(cd -- "$(dirname -- "$(readlink -f -- "${BASH_SOURCE[0]}")")" > /dev/null 2>&1 && pwd)/lib/pathfinder"
. "$PATHFINDER"
. "$ROOTDIR/lib/messages"

### DO NOT RUN DM AS ROOT
if [ "${EUID:-$(id -u)}" -eq 0 ]; then
  fail "Run as a normal user; dm will ask for sudo only for those functions that require it." >&2
  exit 1
fi

BASEDIR="$(pwd)/dm"
mkdir -p "$BASEDIR"

### export only the run-scoped state that executed scripts need
export ROOTDIR BASEDIR LIBDIR

### LFG!!!
"$ROOTDIR/scripts/selfquery"
"$ROOTDIR/scripts/gatequery"
"$ROOTDIR/scripts/nmapper"
"$ROOTDIR/scripts/grapher"
"$ROOTDIR/scripts/canvasser"

### Obsidian vault created
### Now open obsidian and point it to your working directory
### “Open folder as vault” → select <cwd>/dm/obsidian/
