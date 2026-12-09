# Tally specification and installation

Public specification, Homebrew cask and standalone Claude Code cloud hooks for
[OpenOrigins Tally](https://openorigins.com/tally).

- [Agent log specification](Tally-SPEC.md) — version 0.2, draft for public comment.
- [Cloud hook setup](claude/cloud_hooks/cloud_hook_installation.md) — the separate
  HTTP-hook option for supported Claude Code cloud sessions.
- [OpenOrigins dashboard](https://dashboard.openorigins.com/) — create an account,
  generate an Agent API key and download the Tally desktop app.

## Downloads

Install **Tally Desktop 0.1.22** to connect Claude Code, Codex and Cursor.
Sign in to OpenOrigins from Tally to use the Agent API key on your account.

| Platform | Download |
| --- | --- |
| macOS Desktop, Apple silicon | [tally-desktop-macos-arm64.dmg](https://cdn.openorigins.com/releases/desktop-v0.1.22/tally-desktop-macos-arm64.dmg) |
| macOS Desktop, Intel | [tally-desktop-macos-x86_64.dmg](https://cdn.openorigins.com/releases/desktop-v0.1.22/tally-desktop-macos-x86_64.dmg) |
| Windows Desktop, x64 | [tally-desktop-windows-x86_64-setup.exe](https://cdn.openorigins.com/releases/desktop-v0.1.22/tally-desktop-windows-x86_64-setup.exe) |
| Windows portable, x64 | [tally-desktop-windows-x86_64.zip](https://cdn.openorigins.com/releases/desktop-v0.1.22/tally-desktop-windows-x86_64.zip) |
| Linux Desktop, x64 | [tally-desktop-linux-x86_64.tar.gz](https://cdn.openorigins.com/releases/desktop-v0.1.22/tally-desktop-linux-x86_64.tar.gz) |
| Python / LangGraph | [tally_langgraph-0.1.3-py3-none-any.whl](https://cdn.openorigins.com/releases/v0.1.21/tally_langgraph-0.1.3-py3-none-any.whl) |
| Claude Code cloud sessions | [tally-claude-cloud-hooks.zip](https://cdn.openorigins.com/releases/v0.1.21/tally-claude-cloud-hooks.zip) |

Verify downloads with the [Desktop checksums](https://cdn.openorigins.com/releases/desktop-v0.1.22/SHA256SUMS)
or the [integration checksums](https://cdn.openorigins.com/releases/v0.1.21/SHA256SUMS).

On macOS, open the signed and notarized DMG and drag Tally to Applications. Use
Settings to update a running Desktop installation. On Windows, run the signed
Setup EXE. Setup closes the official running portable app, installs and restarts
Tally while keeping your settings, agent connections and journal. To use the
portable ZIP, keep both EXEs in the same folder. Use Setup for a running upgrade.

On Linux, extract the tarball and run `Tally/tally-desktop`, keeping
`tally-hook` beside it. Linux Desktop requires glibc 2.35 and WebKitGTK 4.1.
It is unsigned. Use the release page for Windows and Linux updates.

Tally refreshes the hooks for connected agents on startup with the helper
bundled with the app. The standalone Linux installer remains in the
[0.1.21 integration release](https://github.com/OpenOrigins/tally-spec/releases/tag/v0.1.21).

After connecting your agents, restart the selected client. Codex users
must install Codex CLI first, review the OpenOrigins Tally hooks in the CLI and
trust them before reopening Codex Desktop. See the public
[setup guide](https://openorigins.gitbook.io/v1/tally/setup#step-6-connect-your-client).

## Homebrew on macOS

Homebrew installs the Tally desktop app and its bundled hooks on macOS.

```sh
brew tap openorigins/tally https://github.com/OpenOrigins/tally-spec
brew install --cask openorigins/tally/tally
```

The cask records the release version and separate SHA-256 checksums for Apple
Silicon and Intel. Updates are published only after verifying the release
files. Run `brew update` and `brew upgrade --cask openorigins/tally/tally` to
update an installation. The upgrade from the 0.1.21 cask replaces the integration installer with
the desktop app.

If you already tapped the old Tally source repository, replace the tap checkout.
This keeps the installed app; save any local edits to the old tap first.

```sh
brew untap --force openorigins/tally
brew tap openorigins/tally https://github.com/OpenOrigins/tally-spec
```

## Python / LangGraph

Install the wheel above in your application's environment. Set `TALLY_API_KEY`
to the Agent API key from the dashboard through your environment or secret
manager, then add a fresh callback to each graph invocation:

```python
from tally_langgraph import TallyClient

tally = TallyClient.from_env()
result = graph.invoke(inputs, config={"callbacks": [tally.callback(source="my-app")]})
# At application shutdown:
tally.close(timeout=10)
```

Append the callback if your application already has callbacks. The same
configuration works with `ainvoke()` and `astream()`. The default state directory
is `.tally/langgraph`; exclude `.tally/` from Git and use a persistent local volume
in deployments. Undelivered records stay in its local SQLite outbox for retry.

## Claude Code cloud hooks

The files under `claude/cloud_hooks/` are a separate integration for
single-repository cloud sessions outside Claude Projects. Follow their setup
guide before enabling them. The direct HTTP option does not report token counts
or keep a local delivery queue; use the desktop app for local token capture.

`settings.local.json` is an empty template. Keep API keys outside version control.

## Licenses

The specification identifies its license as CC BY 4.0. The cask and cloud-hook
code are distributed under the [Apache License 2.0](LICENSE).
