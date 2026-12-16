#!/bin/sh
set -eu

if command -v op >/dev/null 2>&1 || [ -x /opt/homebrew/bin/op ]; then
  exit 0
fi

case "$(uname -s)" in
Darwin)
  if [ ! -x /opt/homebrew/bin/brew ]; then
    /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
  fi
  /opt/homebrew/bin/brew install --cask 1password-cli
  ;;
Linux)
  if [ ! -f /etc/fedora-release ]; then
    echo "Unsupported Linux distribution: install the 1Password CLI manually" >&2
    exit 1
  fi
  if [ ! -f /etc/yum.repos.d/1password.repo ]; then
    sudo rpm --import https://downloads.1password.com/linux/keys/1password.asc
    sudo tee /etc/yum.repos.d/1password.repo >/dev/null <<'REPO'
[1password]
name=1password
baseurl=https://downloads.1password.com/linux/rpm/stable/$basearch
enabled=1
gpgcheck=1
repo_gpgcheck=1
gpgkey=https://downloads.1password.com/linux/keys/1password.asc
REPO
  fi
  sudo dnf install -y 1password 1password-cli
  ;;
*)
  echo "Unsupported OS: $(uname -s)" >&2
  exit 1
  ;;
esac

echo "1Password CLI installed. Open 1Password, enable Settings > Developer > Integrate with 1Password CLI, then run chezmoi again." >&2
exit 1
