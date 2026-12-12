#!/usr/bin/env bash

SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd -P)"

declare -A files=(
    ["bashrc"]="$HOME/.bashrc"
    ["nanorc"]="$HOME/.nanorc"
    ["fastfetch_config.jsonc"]="$HOME/.config/fastfetch/config.jsonc"
    ["profile"]="$HOME/.profile"
)

function create_link() {
    FILE=$1
    DEST=$2
    if [[ -e "$FILE" || -L "$FILE" ]]; then
        echo "$FILE already exists, nothing to do."
    else
        ln -s $FILE $DEST
        if [$_ -eq 0]; then
            echo "Created symlink from $1 to $2. SUCCESS."
        fi
    fi
}

for file in "${!files[@]}"; do
    create_link "$SCRIPT_DIR/$file" "${files[$file]}"
done
