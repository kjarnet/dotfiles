#!/usr/bin/env bash
#
# Bootstrap this machine from the dotfiles repository using mise.
#
# On a fresh machine, install mise first:
#   curl https://mise.run | sh
#   export PATH="$HOME/.local/bin:$PATH"
#
# Then either clone this repository and run this script, or run the equivalent
# one-liner:
#   mise bootstrap --from https://github.com/kjarnet/dotfiles.git \
#     --from-dir ~/.dotfiles \
#     --config-dir system/mise.config-symlink \
#     --prompt-vars

set -euo pipefail

REPO_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd -P)"
REPO_URL="$(git -C "$REPO_ROOT" remote get-url origin 2>/dev/null || printf '%s' 'https://github.com/kjarnet/dotfiles.git')"

if ! command -v mise >/dev/null 2>&1; then
  cat >&2 <<'EOF'
mise is required. Install it first:
  curl https://mise.run | sh
Then add ~/.local/bin to PATH (or use Homebrew/apt) and re-run this script.
EOF
  exit 1
fi

if ! mise bootstrap --help >/dev/null 2>&1; then
  cat >&2 <<'EOF'
This version of mise does not have `mise bootstrap` yet.
Update mise (`mise self-update` or `brew upgrade mise`) and re-run this script.
EOF
  exit 1
fi

# Ask for the personal values that must not live in this public repository.
# Answers are stored in mise's state directory, not in the checkout.
if [[ -t 0 && -t 1 ]]; then
  mise -C "$REPO_ROOT" vars prompt
fi

exec mise -C "$REPO_ROOT" bootstrap \
  --from "$REPO_URL" \
  --from-dir "$REPO_ROOT" \
  --config-dir system/mise.config-symlink \
  --prompt-vars \
  "$@"
