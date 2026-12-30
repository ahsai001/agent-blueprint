#!/usr/bin/env bash
# ==============================================================================
# Installer script for agent-blueprint
# Creates a global symlink so the `agent-init` command can be run from anywhere
# ==============================================================================

set -e

REPO_DIR="$( cd -P "$( dirname "${BASH_SOURCE[0]}" )" >/dev/null 2>&1 && pwd )"
chmod +x "$REPO_DIR/agent-init.sh"

# Installation target: ~/.local/bin
INSTALL_DIR="$HOME/.local/bin"

if [ ! -d "$INSTALL_DIR" ]; then
  mkdir -p "$INSTALL_DIR"
fi

TARGET_BIN="$INSTALL_DIR/agent-init"

rm -f "$TARGET_BIN"
ln -s "$REPO_DIR/agent-init.sh" "$TARGET_BIN"

echo "✅ Successfully installed 'agent-init' to: $TARGET_BIN"

# Check if ~/.local/bin is in $PATH
if [[ ":$PATH:" != *":$HOME/.local/bin:"* ]]; then
  echo ""
  echo "⚠️  Note: Make sure '$HOME/.local/bin' is in your shell PATH."
  echo "Add the following line to ~/.zshrc or ~/.bashrc if not already present:"
  echo '  export PATH="$HOME/.local/bin:$PATH"'
fi

echo ""
echo "You can now run the following command from any project folder:"
echo "  agent-init"
