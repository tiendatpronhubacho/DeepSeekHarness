# Render backend

This container runs the published DeepSeek Harness CLI package on Render.

## Runtime

- Node.js 24.22.3
- DeepSeek Harness CLI: resolved from the npm `latest` dist-tag at container startup
- Render-provided `PORT`, `RENDER_EXTERNAL_URL`, and `RENDER_EXTERNAL_HOSTNAME`

The entrypoint discovers one concrete non-loopback IPv4 address because the current Harness Web listener rejects wildcard bind addresses. It advertises the Render HTTPS URL and trusts the Render hostname.

## Deploy

1. In Render, choose **New + → Blueprint**.
2. Connect this private GitHub repository.
3. Render detects `render.yaml`; review the service before applying.
4. Wait for the first deploy, then open the generated Render URL.

## Limitations of the initial free-plan scaffold

- Free instances can spin down when idle.
- The filesystem is ephemeral; do not store valuable sessions or user data here.
- This is a backend smoke-test scaffold, not the final iOS login/bootstrap architecture.
- The Harness startup URL contains a process credential. Do not copy it into source files, logs shared publicly, screenshots, or chat.
- Do not expose the service to other users until an explicit access-control layer and durable storage strategy have been designed.

## Next step

Before connecting the iOS WebView, implement a protected bootstrap flow for the process-specific launch URL. The app must authenticate to that flow and then load the returned URL. Loading the bare Render root is not a substitute for the authenticated startup handoff.
