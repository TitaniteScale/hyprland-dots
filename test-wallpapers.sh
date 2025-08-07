#!/bin/bash

# Test script to verify wallpaper functionality
# Run this after rebooting to check if the random wallpaper system is working

echo "=== Hyprpaper Wallpaper Test ==="
echo

# Check if hyprpaper is running
if pgrep hyprpaper > /dev/null; then
    echo "✅ hyprpaper is running"
else
    echo "❌ hyprpaper is NOT running"
    echo "   Try running: ~/.config/hypr/start-hyprpaper.sh"
    exit 1
fi

echo

# Check wallpaper files
HYPR_DIR="$HOME/.config/hypr"
WALLPAPERS=($(find "$HYPR_DIR" -maxdepth 1 -name "wall*" -type f \( -iname "*.png" -o -iname "*.jpg" -o -iname "*.jpeg" -o -iname "*.webp" \)))

echo "📁 Found wallpaper files:"
for wallpaper in "${WALLPAPERS[@]}"; do
    echo "   - $(basename "$wallpaper")"
done
echo

# Check current hyprpaper config
if [ -f "$HYPR_DIR/hyprpaper.conf" ]; then
    echo "📄 Current hyprpaper.conf:"
    echo "   Preloaded wallpapers:"
    grep "^preload" "$HYPR_DIR/hyprpaper.conf" | while read line; do
        file=$(echo "$line" | sed 's/.*\///')
        echo "   - $file"
    done
    echo
    echo "   Active wallpaper:"
    active=$(grep "^wallpaper" "$HYPR_DIR/hyprpaper.conf" | head -1 | sed 's/.*\///')
    echo "   - $active"
else
    echo "❌ hyprpaper.conf not found"
    exit 1
fi

echo

# Test IPC connection
echo "🔌 Testing IPC connection..."
if hyprctl hyprpaper listloaded > /dev/null 2>&1; then
    echo "✅ IPC connection working"
    echo
    echo "📋 Loaded wallpapers in memory:"
    hyprctl hyprpaper listloaded | while read line; do
        if [[ "$line" == *"wall"* ]]; then
            file=$(echo "$line" | sed 's/.*\///')
            echo "   - $file"
        fi
    done
else
    echo "❌ IPC connection failed"
    echo "   hyprpaper might not be properly started"
fi

echo

# Test wallpaper switching
echo "🔄 Testing wallpaper switching..."
if [ ${#WALLPAPERS[@]} -gt 1 ]; then
    for wallpaper in "${WALLPAPERS[@]}"; do
        echo "   Switching to $(basename "$wallpaper")..."
        if hyprctl hyprpaper wallpaper ",$wallpaper" > /dev/null 2>&1; then
            echo "   ✅ Success"
        else
            echo "   ❌ Failed"
        fi
        sleep 2
    done
else
    echo "   ⚠️  Only one wallpaper found, cannot test switching"
fi

echo

# Manual switching commands
echo "🎯 Manual switching commands:"
for wallpaper in "${WALLPAPERS[@]}"; do
    echo "   hyprctl hyprpaper wallpaper \",$wallpaper\""
done

echo
echo "🔄 To get a new random wallpaper:"
echo "   ~/.config/hypr/start-hyprpaper.sh"

echo
echo "=== Test Complete ==="
