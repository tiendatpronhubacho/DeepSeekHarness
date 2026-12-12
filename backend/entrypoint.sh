#!/bin/sh
set -eu

: "${PORT:=10000}"
: "${RENDER_EXTERNAL_URL:?Render must provide RENDER_EXTERNAL_URL}"
: "${RENDER_EXTERNAL_HOSTNAME:?Render must provide RENDER_EXTERNAL_HOSTNAME}"

# DeepSeek Harness requires one concrete local interface address.
HOST_IP="$(node -e '
const os = require("node:os");
const interfaces = Object.values(os.networkInterfaces()).flat().filter(Boolean);
const address = interfaces.find(x => x.family === "IPv4" && !x.internal);
if (!address) {
  console.error("No non-loopback IPv4 interface was found.");
  process.exit(1);
}
process.stdout.write(address.address);
')"

echo "Starting DeepSeek Harness on ${HOST_IP}:${PORT}"
echo "Public origin: ${RENDER_EXTERNAL_URL}"
echo "Trusted authority: ${RENDER_EXTERNAL_HOSTNAME}"

# Pin the Developer Preview CLI version so a redeploy is reproducible.
exec npx --yes @deepseek-ai/dsh@0.3.0-alpha.1 web \
  --no-open \
  --host "${HOST_IP}" \
  --port "${PORT}" \
  --public-url "${RENDER_EXTERNAL_URL}" \
  --trusted-host "${RENDER_EXTERNAL_HOSTNAME}"
