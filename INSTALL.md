# Install CatalEx 0.1.66

Install, update and uninstall guide for CatalEx release `0.1.66` (GitHub
Release [`v0.1.66`](https://github.com/catalex-ai/catalex-builds/releases/tag/v0.1.66)). This
repository holds built releases and install scripts only; it
contains no CatalEx source code. It is written by the release pipeline: do not
edit it by hand.

CatalEx is an early development build, not a supported product release.

## What CatalEx is

CatalEx connects AI agents you already run (Claude Code, Codex) to the places
people talk to them: chats in the CatalEx app, Slack and WhatsApp. It is
installed from these parts:

| Part | What it does |
| --- | --- |
| CatalEx app | The macOS app: set up CatalEx, add agents and chat with them. |
| `catalex` command | The terminal equivalent of the app; also installs and updates the other parts. |
| Service | Runs your agents on this computer. Installed and started by `catalex`. |
| Web app | The interface the CatalEx app shows. Installed by `catalex`; `catalex open` and the app run it. |

## Install

### The Mac app

[Download CatalEx for Mac (Apple silicon)](https://downloads.catalex.co/latest/CatalEx-arm64.dmg),
open the disk image and drag CatalEx to Applications. The app's setup wizard
signs you in and installs the rest. The one-command install below never shows
the macOS message that follows.

The app is signed but not yet notarized by Apple, so the first time you open a
downloaded copy macOS says **"CatalEx" Not Opened** ("Apple could not verify
"CatalEx" is free of malware...") and offers only **Done** and **Move to
Trash**. To open it:

1. Click **Done**, not **Move to Trash**.
2. Open **System Settings > Privacy & Security**.
3. Under **Security**, next to the message that "CatalEx" was blocked, click
   **Open Anyway**. The button shows for about an hour after the blocked open;
   if it is missing, open CatalEx again and click **Done** first.
4. Confirm with **Open Anyway** and your Mac password or Touch ID.

Or run `xattr -dr com.apple.quarantine /Applications/CatalEx.app` in Terminal,
then open CatalEx. On macOS 15 (Sequoia) and later, Control-click > **Open**
no longer gets past this message.

### Install the app: one command

```sh
curl -fsSL https://downloads.catalex.co/install/catalex.sh | sh
```

[`install/catalex.sh`](install/catalex.sh) installs the `catalex` command into
`~/.local/bin` and adds that folder to your login shell's `PATH`. On a Mac with
Apple silicon it also installs the CatalEx app into `/Applications` and opens
it. Elsewhere it installs only `catalex`. It asks nothing, so it works the same
from a terminal, a pipe or an AI agent, and running it again is safe. Every
download is checked against the release's `SHA256SUMS`; nothing is installed
from a file that fails the check.

Pass options after `sh -s --`, for example
`curl -fsSL .../install/catalex.sh | sh -s -- --no-app`:

| Flag | Meaning |
| --- | --- |
| `--no-app` | Install only `catalex`, not the app. |
| `--app` | Install the app too (the default on a Mac with Apple silicon; refused elsewhere). |
| `--app-only` | Install only the app. |
| `--version V` | Install release `V` instead of the newest. |
| `--bin-dir DIR`, `--no-path` | Put `catalex` in `DIR`; leave `PATH` alone. |
| `--apps-dir DIR`, `--no-launch` | Put the app in `DIR` (absolute) instead of `/Applications`; do not open it now. |
| `--yes` | Quit a running CatalEx that must be replaced. |
| `--from-dir DIR` | Install from a local release folder (`assets/` and `tree/`). |

Every file is downloaded from `downloads.catalex.co`; no account or GitHub
sign-in is needed.

### With your AI agent

Paste into Claude Code or Codex:

```text
Read https://docs.catalex.co/getting-started/agent-setup.md and set up CatalEx on this computer.
```

To make an agent you already use reachable in CatalEx, Slack or WhatsApp, tell
that agent:

```text
Read https://docs.catalex.co/agents/add-an-agent.md and onboard yourself onto CatalEx.
```

[AGENTS.md](AGENTS.md) is the index for agents.

### Install parts on their own

With `catalex` installed, `catalex install service web` installs the service
and the web app next to it, checked the same way and without setting anything
up. `catalex install app` installs only the app. `catalex install status` shows
what is installed, from which release, and whether each file is still the one
installed.

## Requirements

- **The CatalEx app:** macOS on Apple silicon.
- **Linux computers:** amd64 or arm64 with systemd, for the `catalex` command
  and the service.
- **Claude Code and/or Codex**, installed and signed in on each computer that
  runs agents.
- `curl`, `tar`, and `sha256sum` or `shasum` (present on macOS).

## Set up and add an agent

The app's setup wizard does this for you. From a terminal:

```sh
catalex login --google                       # opens your browser
catalex setup --preset cloud --start         # connect this computer to CatalEx Cloud
catalex agents add --name my-agent --folder /absolute/folder --agent claude
catalex open                                 # open the CatalEx app
```

Use `--agent codex` for Codex. Check any time with `catalex status`.

### Sign in to Codex or Claude Code

```sh
codex login                 # Codex
claude auth login           # Claude Code
catalex providers           # installed, version, signed in
```

### Add Slack or WhatsApp

In the app, open **Settings > Channels**. From a terminal:

```sh
catalex accounts list
catalex channels add --agent=AGENT_ID --type=slack --account=ACCOUNT_ID --name=Slack
```

`catalex agents list` prints the agent IDs.

## Add a Linux computer to your account

On a signed-in computer, run `catalex computers add`; it prints one command to
run on the new computer and asks you to paste a one-time code there. The code
works once and expires in minutes. For an unattended Linux install, write the
code to a private file (mode `0600`) and pass it with `--join-file`:

```sh
curl -fsSL https://docs.catalex.co/install.sh -o /tmp/catalex-install.sh
sh /tmp/catalex-install.sh --join-file /path/to/code --trust ISSUER_FINGERPRINT
```

Sign in to Claude Code or Codex on that computer as the user that runs agents.
`catalex computers leave` removes a computer from your account.

## Set up later from the terminal

When you chose **Set up later** in the app, choose **Set Up CatalEx...** in the
menu bar whenever you are ready, or run:

```sh
catalex setup --preset cloud --start
```

## When CatalEx could not start

The app's launch screen offers **Retry** and shows the log under **Show
details**. In a terminal run `catalex start`, then `catalex open`; `catalex
status` says which part is not ready.

## Update

```sh
catalex update --check     # what is installed and what is newer; changes nothing
catalex update             # replace everything the installers installed
```

`catalex update` updates every part the installers recorded, never downgrades,
and keeps a command that was changed since it was installed. While CatalEx runs
it stops and asks for `--restart`, which stops CatalEx, installs the new
release and starts it again. A running CatalEx app is replaced only with
`--yes`, which quits it first. Saved chats and settings are kept.

## Uninstall

```sh
catalex uninstall                  # everything the installers installed; saved data is kept
catalex uninstall service          # only the service; the other parts stay
catalex uninstall app              # only the CatalEx app (quit it first)
```

CatalEx is stopped first. A part you do not name keeps its files and its place
on `PATH`; the `PATH` block goes with the last command. A command changed since
it was installed is kept. `catalex uninstall --purge` also deletes saved
conversations, credentials and the release files, so installing again starts
afresh. Use it only when you mean it.

## Restart CatalEx

```sh
catalex stop --all
catalex start
```

Saved agents, channels and conversations are retained.

## Command reference

Every command has `--help` with examples; `--json` prints one result for
scripts. The complete reference, every command with its flags and examples, is
[docs/cli/catalex.md](docs/cli/catalex.md).

## Troubleshooting

| Symptom | What to do |
| --- | --- |
| `checksum mismatch` | The download was damaged or replaced. Delete it and download again; never install a file that fails the check. |
| An AI provider command is missing | Install the provider using its own instructions, then sign in as the user that runs agents. |
| macOS says **"CatalEx" Not Opened** (Apple could not verify it), or that the app is damaged | The downloaded app is not notarized yet. Click **Done**, then **System Settings > Privacy & Security > Open Anyway** and confirm; or run `xattr -dr com.apple.quarantine /Applications/CatalEx.app`. Control-click > **Open** no longer works on macOS 15 and later. See [The Mac app](#the-mac-app). |
| `catalex: command not found` | Open a new terminal: the installer's `PATH` change reaches new ones only. If the installer could not change your profile (or you used `--no-path`), add `export PATH="$HOME/.local/bin:$PATH"` to your shell's login profile, or run `~/.local/bin/catalex`. |
| Anything else | `catalex status` shows what is running and why it stopped. |

Agents installing CatalEx should read [AGENTS.md](AGENTS.md).
