#!/usr/bin/env bash
set -euo pipefail

echo "== Hermes Family Starter Kit =="

mkdir -p "$HOME/.hermes/skills" "$HOME/Desktop/second-brain"

if ! command -v brew >/dev/null 2>&1; then
  echo "Homebrew is not installed. Install it from https://brew.sh, then rerun this script."
else
  brew list git >/dev/null 2>&1 || brew install git
  brew list ripgrep >/dev/null 2>&1 || brew install ripgrep
  brew list node >/dev/null 2>&1 || brew install node
fi

if ! command -v hermes >/dev/null 2>&1; then
  curl -fsSL https://raw.githubusercontent.com/NousResearch/hermes-agent/main/scripts/install.sh | bash -s -- --skip-setup
fi

cp templates/AGENTS.md "$HOME/.hermes/AGENTS.md"

mkdir -p "$HOME/.hermes/skills/design-baseline" "$HOME/.hermes/skills/second-brain-lite"
cp skills/design-baseline/SKILL.md "$HOME/.hermes/skills/design-baseline/SKILL.md"
cp skills/second-brain-lite/SKILL.md "$HOME/.hermes/skills/second-brain-lite/SKILL.md"

if [ ! -f "$HOME/Desktop/second-brain/00-INDEX.md" ]; then
  cp templates/second-brain-index.md "$HOME/Desktop/second-brain/00-INDEX.md"
fi

echo ""
echo "Next:"
echo "1. Run: hermes setup"
echo "2. Add your own API/model credentials."
echo "3. Run: hermes doctor"

