#!/bin/sh
set -eu

OPTIONS_FILE="/data/options.json"
CONFIG_DIR="/data/mobox"
RUNTIME_DIR="/tmp/mobox"

mkdir -p "${CONFIG_DIR}" "${RUNTIME_DIR}"

ADMIN_PW=""
SERVER_URL="https://api.mobox.dev"
if [ -f "${OPTIONS_FILE}" ]; then
  ADMIN_PW="$(jq -r '.admin_password // ""' "${OPTIONS_FILE}")"
  CFG_SERVER="$(jq -r '.server_url // ""' "${OPTIONS_FILE}")"
  if [ -n "${CFG_SERVER}" ]; then
    SERVER_URL="${CFG_SERVER}"
  fi
fi

if [ -z "${ADMIN_PW}" ]; then
  ADMIN_PW="mobox1234"
fi

export MOBOX_MODE="ha_addon"

if [ ! -f "${CONFIG_DIR}/tunnel.json" ] || [ ! -f "${CONFIG_DIR}/mesh.json" ]; then
  echo "[mobox-ha] Initializing MoBox configuration in ${CONFIG_DIR} ..."
  PW_FILE="${RUNTIME_DIR}/.init-pw"
  umask 077
  printf '%s\n' "${ADMIN_PW}" > "${PW_FILE}"
  /usr/bin/mobox-agent \
    --init \
    --config-dir "${CONFIG_DIR}" \
    --runtime-dir "${RUNTIME_DIR}" \
    --server "${SERVER_URL}" \
    --listen "0.0.0.0:17890" \
    --allowed-hosts "homeassistant.local,homeassistant,mobox.local,mobox.lan,mobox,localhost" \
    --password-file "${PW_FILE}"
  rm -f "${PW_FILE}"
fi

exec /usr/bin/mobox-agent \
  --config-dir "${CONFIG_DIR}" \
  --runtime-dir "${RUNTIME_DIR}" \
  --listen "0.0.0.0:17890" \
  --allowed-hosts "homeassistant.local,homeassistant,mobox.local,mobox.lan,mobox,localhost"
