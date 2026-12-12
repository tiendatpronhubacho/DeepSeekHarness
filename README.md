# DeepSeekHarness

An unsigned iOS WebView client for the DeepSeek Harness Web UI, with its backend hosted separately on Render.

## Repository layout

- `ios/`: SwiftUI + WKWebView client (iOS 16+), generated with XcodeGen.
- `.github/workflows/build-ipa.yml`: macOS GitHub Actions workflow that builds and packages an unsigned IPA.
- `backend/` and `render.yaml`: Render deployment scaffold for the upstream Harness CLI.

## Build an IPA on GitHub

1. Open the **Actions** tab in this repository.
2. Select **Build DeepSeekHarness IPA**.
3. Choose **Run workflow** and optionally enter the Render HTTPS URL.
4. Wait for the job to finish successfully.
5. Open the completed run and download the `DeepSeekHarness-unsigned-ipa` artifact.
6. Extract the artifact ZIP to get `DeepSeekHarness-unsigned.ipa`, then import it into ESign and sign/install it.

The workflow also runs automatically when files under `ios/` or the workflow itself change on `main`.

You can optionally set a repository Actions variable named `BACKEND_URL`. If it is not set, enter the Render URL in the app's server settings screen. The app accepts HTTPS URLs only.

## Architecture and important limitations

- The iPhone app is a WebView shell. Node.js, the Harness CLI, and agent execution run on Render, not on the phone.
- The app currently loads the configured backend root URL. The upstream Harness Web UI uses a process-specific authenticated launch URL; therefore the current Render scaffold is not yet a complete authenticated mobile bootstrap. A secure server-side bootstrap/session handoff must be implemented and tested before treating this as a working production client.
- The Render free plan may spin down and has ephemeral storage. Do not assume sessions, profiles, or uploaded data are durable.
- The upstream project is in developer preview. Pin and test upstream versions before upgrading.

## Upstream

- https://github.com/deepseek-ai/deepseek-harness
- https://deepseek-harness.github.io/deepseek-harness/


## Full upstream source

The complete upstream DeepSeek Harness repository is synchronized into `upstream/` by **Sync upstream DeepSeek Harness source**. Run it from the GitHub Actions tab using **Run workflow**. It also checks for upstream changes every Monday and commits updated source snapshots to `upstream/`.

The upstream files are kept in a dedicated folder so their original directory layout, package manifests, documentation, and license files remain intact without overwriting this repository's iOS client, Render deployment files, or custom workflows.

This is a source snapshot, not a fork relationship: the original upstream Git history is not copied. The upstream project remains the canonical source.

## Security

Never commit model API keys, Render credentials, GitHub tokens, launch URLs, or private keys. Use Render Environment settings or GitHub Actions secrets/variables as appropriate.
