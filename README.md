# dotfiles

Personal dev environment setup for GitHub Codespaces.

`install.sh` runs automatically whenever I create a new Codespace, so tools
like Claude Code are always present without manual reinstalls.

## Setup (one time)

1. Push this repo as **`dotfiles`** (public) under my account.
2. github.com → **Settings → Codespaces** → enable
   **"Automatically install dotfiles"**.

That's it. Every new Codespace runs `install.sh` on creation.

## What it installs

- **Claude Code** (native installer)

Add more tools to `install.sh` as needed — it's idempotent, so it's safe to
re-run.
