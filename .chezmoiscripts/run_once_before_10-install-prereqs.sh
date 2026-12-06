#!/bin/sh
# Runs once per machine, before dotfiles are written.
set -e

if ! test -e "$HOME/.oh-my-zsh"; then
  echo "Installing oh-my-zsh"
  # KEEP_ZSHRC/RUNZSH: don't clobber the chezmoi-managed .zshrc or drop into a new shell
  KEEP_ZSHRC=yes RUNZSH=no CHSH=no \
    sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)"
fi

if [ "$(uname -s)" = "Darwin" ] && ! command -v brew >/dev/null 2>&1 && [ ! -x /opt/homebrew/bin/brew ]; then
  echo "Installing homebrew"
  /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
fi
