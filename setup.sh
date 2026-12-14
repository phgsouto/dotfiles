#!/usr/bin/env bash

SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd -P)"

declare -A files=(
    ["bashrc"]="$HOME/.bashrc"
    ["nanorc"]="$HOME/.nanorc"
    ["fastfetch_config.jsonc"]="$HOME/.config/fastfetch/config.jsonc"
    ["profile"]="$HOME/.profile"
    ["tmux.conf"]="$HOME/.config/tmux/tmux.conf"
    ["vimrc"]="$HOME/.config/vim/vimrc"
)

for file in "${!files[@]}"; do
    file_name_orig="$SCRIPT_DIR/$file"
    file_name_dest="${files[$file]}"
    mkdir -p $(dirname $file_name_dest)
    ln -snf "$SCRIPT_DIR/$file" "${files[$file]}"
done
