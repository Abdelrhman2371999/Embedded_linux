#!/bin/bash
# Add environment variables to ~/.bashrc, with a backup. Safe to run more than once.
# Usage: ./setup_environment.sh

set -euo pipefail

BASHRC_FILE="$HOME/.bashrc"
BACKUP_DIR="$HOME/.bashrc_backups"

touch "$BASHRC_FILE"
mkdir -p "$BACKUP_DIR"
backup="$BACKUP_DIR/bashrc_$(date '+%Y%m%d_%H%M%S')"
cp "$BASHRC_FILE" "$backup"
echo "Backup: $backup"

add_env_variable() {
    local name="$1" value="$2"
    if grep -q "^export $name=" "$BASHRC_FILE"; then
        echo "Skipped $name, it is already set"
    else
        echo "export $name=\"$value\"" >> "$BASHRC_FILE"
        echo "Added $name"
    fi
}

add_env_variable "HELLO" "$(hostname)"
add_env_variable "LOCAL" "$(whoami)"
add_env_variable "EDITOR" "nano"
add_env_variable "VISUAL" "vim"
add_env_variable "PAGER" "less"

echo "Done. Apply the changes with: source ~/.bashrc"
