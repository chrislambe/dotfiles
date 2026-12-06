#!/bin/sh
# Fresh-machine installer:
#   /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/chrislambe/dotfiles/master/install.sh)"
set -e

if [ "$(uname -s)" = "Darwin" ]; then
  # must agree to Xcode license to install Homebrew
  sudo xcodebuild -license accept

  if ! command -v brew >/dev/null 2>&1; then
    echo "Installing homebrew"
    /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
  fi
  if ! command -v brew >/dev/null 2>&1; then
    eval "$(/opt/homebrew/bin/brew shellenv)"
  fi

  brew install chezmoi 1password-cli
fi

# Secrets in .zshrc come from 1Password; make sure `op` is signed in first.
if command -v op >/dev/null 2>&1 && ! op whoami >/dev/null 2>&1; then
  echo "Sign in to 1Password CLI (or enable the desktop app integration), then press enter."
  read -r _
fi

chezmoi init --apply chrislambe
