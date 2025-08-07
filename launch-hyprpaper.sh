#!/bin/bash

# Simple and reliable hyprpaper launcher
# This script prioritizes getting hyprpaper running over fancy features

HYPR_DIR="$HOME/.config/hypr"
CONFIG_FILE="$HYPR_DIR/hyprpaper.conf"

# Kill any existing hyprpaper
pkill hyprpaper 2>/dev/null
sleep 1

# Find wallpapers (prefer wall* pattern for simplicity)
WALLPAPERS=($(find "$HYPR_DIR" -maxdepth 1 -name "wall*" -type f \( -iname "*.png" -o -iname "*.jpg" -o -iname "*.jpeg" -o -iname "*.webp" \) | sort))

# If no wallpapers found, exit
if [ ${#WALLPAPERS[@]} -eq 0 ]; then
    echo "No wallpapers found"
    exit 1
fi

# Pick random wallpaper
SELECTED=${WALLPAPERS[$RANDOM % ${#WALLPAPERS[@]}]}

# Create simple config
cat > "$CONFIG_FILE" << EOF
# Simple hyprpaper config
preload = $SELECTED
wallpaper = ,$SELECTED
ipc = on
splash = false
EOF

# Start hyprpaper
exec hyprpaper
