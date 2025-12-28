#!/bin/bash

# See: https://github.com/anthropics/claude-code/issues/12962

# Procedure:
# - Find all .claude directories in all subdirectories (ignoring ./.claude in project root)
# - For each found .claude directory:
#   - If settings.json does not exist, copy it from ./.claude/settings.json
#   - If settings.json does exist, prompt user whether to update (Y/n).
#     - If the "-f|force" flag is present, update without prompting.

set -e

# Parse command line arguments
FORCE=false
if [[ "$1" == "-f" ]] || [[ "$1" == "--force" ]]; then
    FORCE=true
fi

# Get the script directory and project root
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_ROOT="$(cd "$SCRIPT_DIR/.." && pwd)"
SOURCE_SETTINGS="$PROJECT_ROOT/.claude/settings.json"

# Check if source settings.json exists
if [[ ! -f "$SOURCE_SETTINGS" ]]; then
    echo "Error: Source settings file not found at $SOURCE_SETTINGS"
    exit 1
fi

# Find all .claude directories, excluding the root one
# Use -mindepth 2 to skip ./.claude
find "$PROJECT_ROOT" -mindepth 2 -type d -name ".claude" | while read -r claude_dir; do
    target_settings="$claude_dir/settings.json"

    if [[ ! -f "$target_settings" ]]; then
        # settings.json doesn't exist, copy it
        echo "Creating $target_settings"
        cp "$SOURCE_SETTINGS" "$target_settings"
    else
        # settings.json exists
        if [[ "$FORCE" == true ]]; then
            # Force flag present, update without prompting
            echo "Updating $target_settings (forced)"
            cp "$SOURCE_SETTINGS" "$target_settings"
        else
            # Prompt user
            echo -n "Update $target_settings? (Y/n): "
            read -r response < /dev/tty
            # Default to 'Y' if empty response
            response=${response:-Y}
            if [[ "$response" =~ ^[Yy]$ ]]; then
                echo "Updating $target_settings"
                cp "$SOURCE_SETTINGS" "$target_settings"
            else
                echo "Skipping $target_settings"
            fi
        fi
    fi
done

echo "Done syncing Claude settings."
