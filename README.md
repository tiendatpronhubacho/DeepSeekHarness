# DeepSeekHarness

An iOS WebView client for the upstream DeepSeek Harness Web UI, backed by a remotely hosted DeepSeek Harness service.

## Architecture

- **iOS:** SwiftUI shell + WKWebView. The app displays the upstream Web UI; it does not run Node.js or the agent runtime on the phone.
- **Backend:** DeepSeek Harness runs on Render.
- **Source of truth:** The upstream project remains at https://github.com/deepseek-ai/deepseek-harness. This repository contains only the deployment scaffold and iOS client.

## Project status

This repository is being initialized in stages.

1. Backend deployment scaffold.
2. Verify the Render service and its persistent-storage/authentication requirements.
3. Add the SwiftUI/WKWebView iOS project.
4. Add GitHub Actions to build an unsigned IPA for ESign.

## Important deployment notes

DeepSeek Harness is in developer preview and may introduce compatibility-breaking changes. Pin a tested upstream release or commit before production use.

The upstream Web UI uses a process-specific launch URL/token. Do not assume that loading the bare Render domain in WKWebView is sufficient. The iOS integration must obtain and handle the authenticated launch URL securely; do not commit that URL, API keys, or access tokens.

The Render free plan is intended only for an initial connectivity experiment. It may spin down and its filesystem is ephemeral. Agent sessions, profiles, and uploaded data must not be treated as durable unless a persistent disk or external storage has been configured.

## Upstream

- Repository: https://github.com/deepseek-ai/deepseek-harness
- Documentation: https://deepseek-harness.github.io/deepseek-harness/
- License: the upstream repository currently declares MIT. Third-party dependencies retain their own licenses.

## Secrets

Never commit model API keys, Render credentials, GitHub tokens, launch URLs, or private keys. Configure secrets through Render's Environment settings or GitHub Actions secrets when needed.
