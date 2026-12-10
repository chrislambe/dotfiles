#!/bin/sh
# Fresh-machine installer:
#   /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/chrislambe/dotfiles/master/install.sh)"
set -e

if [ "$(uname -s)" = "Darwin" ]; then
  # Homebrew requires the Xcode license to be accepted, but only when full
  # Xcode.app is the active developer dir. With just the Command Line Tools
  # (or nothing installed yet) `xcodebuild` is a stub that errors/prompts, and
  # the Homebrew installer will install the CLT itself.
  case "$(xcode-select -p 2>/dev/null)" in
    *.app/*) sudo xcodebuild -license accept ;;
  esac

  if ! command -v brew >/dev/null 2>&1; then
    echo "Installing homebrew"
    /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
  fi
  if ! command -v brew >/dev/null 2>&1; then
    eval "$(/opt/homebrew/bin/brew shellenv)"
  fi

  brew install chezmoi 1password 1password-cli
fi

# Secrets in .zshrc come from 1Password; make sure `op` is signed in first.
if command -v op >/dev/null 2>&1 && ! op whoami >/dev/null 2>&1; then
  echo "Sign in to 1Password CLI (or enable the desktop app integration), then press enter."
  read -r _
fi

chezmoi init --apply chrislambe
