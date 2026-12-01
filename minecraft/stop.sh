#!/usr/bin/env bash
set -euo pipefail

cd "$(dirname "$0")"

MINECRAFT_UID="$(id -u minecraft)"
MINECRAFT_GID="$(id -g minecraft)"
MINECRAFT_DATA_LOCATION="/srv/minecraft/server1"
export MINECRAFT_UID MINECRAFT_GID MINECRAFT_DATA_LOCATION

exec docker compose stop minecraft
