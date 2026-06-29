#!/usr/bin/env bash
#
# Dotfiles install script — runs automatically on every Codespace creation
# once you enable Settings → Codespaces → "Automatically install dotfiles".
#
# Safe to re-run: every step is idempotent.

set -euo pipefail

echo "==> Running dotfiles install.sh"

# --- Claude Code -------------------------------------------------------------
# The native installer drops the binary in ~/.local/share/claude and symlinks
# it into ~/.local/bin/claude.
if command -v claude >/dev/null 2>&1; then
  echo "==> Claude Code already installed: $(claude --version 2>/dev/null || echo present)"
else
  echo "==> Installing Claude Code"
  curl -fsSL https://claude.ai/install.sh | bash
fi

# Make sure ~/.local/bin is on PATH for future shells (codespaces usually
# already do this, but this makes the script self-contained).
if ! grep -qs 'HOME/.local/bin' "${HOME}/.bashrc" 2>/dev/null; then
  echo 'export PATH="$HOME/.local/bin:$PATH"' >> "${HOME}/.bashrc"
fi

# --- Add anything else you reinstall every time below ------------------------
# Examples (uncomment / edit as you like):
#
#   # global npm tools
#   npm install -g pnpm typescript
#
#   # python tooling
#   pipx install ruff uv
#
#   # git config
#   git config --global pull.rebase true
#   git config --global init.defaultBranch main

echo "==> dotfiles install.sh complete"
