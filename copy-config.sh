#!/bin/bash

# Function to backup a directory if it exists
backup_dir() {
    local target_dir=$1
    if [ -d "$target_dir" ]; then
        echo "$target_dir exists."
        
        # Find next available backup name
        local base_backup="${target_dir}-backup"
        local backup_dir="$base_backup"
        local i=1
        while [ -d "$backup_dir" ]; do
            backup_dir="${base_backup}-${i}"
            ((i++))
        done
        
        read -p "Do you want to backup and replace it with new config? (y/n): " choice
        if [[ "$choice" =~ ^[Yy]$ ]]; then
            mv "$target_dir" "$backup_dir"
            echo "Backed up $target_dir to $backup_dir"
        else
            echo "Skipping $target_dir"
            return 1
        fi
    fi
    return 0
}

# Get the directory where the script is located
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

# Source directories (in the same dir as the script)
SRC_CONFIG="$SCRIPT_DIR/config-nvim"
SRC_LOCALS=("local-start-nvim" "local-share-nvim" "local-state-nvim")

# Target directories
TARGET_CONFIG="$HOME/.config/nvim"
TARGET_LOCALS=("$HOME/.local/start/nvim" "$HOME/.local/share/nvim" "$HOME/.local/state/nvim")

# Backup and copy for ~/.config/nvim
if backup_dir "$TARGET_CONFIG"; then
    mkdir -p "$TARGET_CONFIG"
    cp -r "$SRC_CONFIG/"* "$TARGET_CONFIG/"
    echo "Copied new nvim config to $TARGET_CONFIG"
fi

# Backup and copy for local directories
for i in "${!SRC_LOCALS[@]}"; do
    SRC_DIR="$SCRIPT_DIR/${SRC_LOCALS[$i]}"
    TARGET_DIR="${TARGET_LOCALS[$i]}"
    
    if backup_dir "$TARGET_DIR"; then
        mkdir -p "$TARGET_DIR"
        cp -r "$SRC_DIR/"* "$TARGET_DIR/"
        echo "Copied new nvim local files from $SRC_DIR to $TARGET_DIR"
    fi
done

echo "Done."
