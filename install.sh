#!/usr/bin/env bash
# Symlink dotfiles into ~/.config
set -euo pipefail

DOTFILES_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
CONFIG_DIR="${XDG_CONFIG_HOME:-$HOME/.config}"
BACKUP_DIR="$HOME/.dotfiles-backup/$(date +%Y%m%d-%H%M%S)"

CONFIGS=(nvim fish kitty tmux)

link() {
    local src="$1" dest="$2"

    if [ -L "$dest" ]; then
        if [ "$(readlink "$dest")" = "$src" ]; then
            echo "  ok    $dest"
            return
        fi
        rm "$dest"
    elif [ -e "$dest" ]; then
        mkdir -p "$BACKUP_DIR"
        echo "  backup $dest -> $BACKUP_DIR/"
        mv "$dest" "$BACKUP_DIR/"
    fi

    ln -s "$src" "$dest"
    echo "  link  $dest -> $src"
}

mkdir -p "$CONFIG_DIR"

for cfg in "${CONFIGS[@]}"; do
    echo "$cfg:"
    link "$DOTFILES_DIR/$cfg" "$CONFIG_DIR/$cfg"
done

echo "Done."
