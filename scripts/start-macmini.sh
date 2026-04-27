#!/usr/bin/env bash

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_ROOT="$(cd "$SCRIPT_DIR/.." && pwd)"

export NODE_ENV="${NODE_ENV:-production}"
export PORT="${PORT:-3010}"
export HOSTNAME="${HOSTNAME:-127.0.0.1}"
export MISSION_CONTROL_DATA_DIR="${MISSION_CONTROL_DATA_DIR:-/Users/futuristasai/.openclaw/mission-control-builderz}"
export OPENCLAW_STATE_DIR="${OPENCLAW_STATE_DIR:-/Users/futuristasai/.openclaw}"
export OPENCLAW_CONFIG_PATH="${OPENCLAW_CONFIG_PATH:-/Users/futuristasai/.openclaw/openclaw.json}"
export OPENCLAW_WORKSPACE_DIR="${OPENCLAW_WORKSPACE_DIR:-/Users/futuristasai/.openclaw/workspace}"
export OPENCLAW_GATEWAY_HOST="${OPENCLAW_GATEWAY_HOST:-127.0.0.1}"
export OPENCLAW_GATEWAY_PORT="${OPENCLAW_GATEWAY_PORT:-18789}"
export NEXT_PUBLIC_GATEWAY_HOST="${NEXT_PUBLIC_GATEWAY_HOST:-127.0.0.1}"
export NEXT_PUBLIC_GATEWAY_PORT="${NEXT_PUBLIC_GATEWAY_PORT:-18789}"
export NEXT_PUBLIC_GATEWAY_PROTOCOL="${NEXT_PUBLIC_GATEWAY_PROTOCOL:-ws}"
export NEXT_PUBLIC_GATEWAY_CLIENT_ID="${NEXT_PUBLIC_GATEWAY_CLIENT_ID:-openclaw-control-ui}"
export MC_ALLOWED_HOSTS="${MC_ALLOWED_HOSTS:-localhost,127.0.0.1,::1}"
export MC_COOKIE_SAMESITE="${MC_COOKIE_SAMESITE:-strict}"
export MC_ENABLE_LOCAL_AGENT_SYNC="${MC_ENABLE_LOCAL_AGENT_SYNC:-false}"
export MC_ENABLE_GATEWAY_AGENT_SYNC="${MC_ENABLE_GATEWAY_AGENT_SYNC:-true}"
export MC_OPENCLAW_AGENT_IDS="${MC_OPENCLAW_AGENT_IDS:-main,byte,dink-wink,dipsy,finn,claw,aurora,traffic,raspador}"
export MC_OPENCLAW_AGENT_DISPLAY_NAMES="${MC_OPENCLAW_AGENT_DISPLAY_NAMES:-main=Aninha,byte=Byte,dink-wink=Dink-wink,dipsy=dipsy,finn=finn,claw=claw,aurora=aurora,traffic=Zezinho,raspador=raspador}"

mkdir -p "$MISSION_CONTROL_DATA_DIR"

exec bash "$PROJECT_ROOT/scripts/start-standalone.sh"
