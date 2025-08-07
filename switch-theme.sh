#!/bin/bash

# Hyprland Theme Switcher Script
# Usage: ./switch-theme.sh [theme-name]

THEMES_DIR="$HOME/.config/hypr/themes"
SELECTOR_FILE="$THEMES_DIR/theme-selector.conf"

# Available themes
AVAILABLE_THEMES=("kamigawa-dragon" "gruvbox")

# Function to display usage
show_usage() {
    echo "Usage: $0 [theme-name]"
    echo ""
    echo "Available themes:"
    for theme in "${AVAILABLE_THEMES[@]}"; do
        echo "  - $theme"
    done
    echo ""
    echo "If no theme is specified, you'll be prompted to choose one."
}

# Function to list themes and let user choose
choose_theme() {
    echo "Available themes:"
    for i in "${!AVAILABLE_THEMES[@]}"; do
        echo "$((i+1)). ${AVAILABLE_THEMES[i]}"
    done
    echo ""
    read -p "Enter theme number (1-${#AVAILABLE_THEMES[@]}): " choice

    if [[ "$choice" =~ ^[0-9]+$ ]] && [ "$choice" -ge 1 ] && [ "$choice" -le "${#AVAILABLE_THEMES[@]}" ]; then
        selected_theme="${AVAILABLE_THEMES[$((choice-1))]}"
    else
        echo "Invalid choice. Exiting."
        exit 1
    fi
}

# Function to update theme selector
update_theme() {
    local theme="$1"

    # Check if theme file exists
    if [ ! -f "$THEMES_DIR/$theme.conf" ]; then
        echo "Error: Theme '$theme' not found!"
        echo "Available themes: ${AVAILABLE_THEMES[*]}"
        exit 1
    fi

    # Create new theme selector content
    cat > "$SELECTOR_FILE" << EOF
# Theme Selector Configuration
# Change the theme by uncommenting the desired theme line below

# Available themes:
# - kamigawa-dragon: Original color scheme from your config
# - gruvbox: Dark Gruvbox color scheme

# Current active theme (uncomment one):
source = ~/.config/hypr/themes/$theme.conf
EOF

    # Add commented out other themes
    for available_theme in "${AVAILABLE_THEMES[@]}"; do
        if [ "$available_theme" != "$theme" ]; then
            echo "# source = ~/.config/hypr/themes/$available_theme.conf" >> "$SELECTOR_FILE"
        fi
    done

    # Add base theme load
    echo "" >> "$SELECTOR_FILE"
    echo "# Load the base theme configuration" >> "$SELECTOR_FILE"
    echo "source = ~/.config/hypr/themes/base-theme.conf" >> "$SELECTOR_FILE"

    echo "Theme switched to: $theme"
    echo "Reloading Hyprland configuration..."

    # Reload Hyprland if it's running
    if pgrep -x "Hyprland" > /dev/null; then
        hyprctl reload
        echo "Hyprland configuration reloaded!"
    else
        echo "Hyprland is not running. Changes will take effect on next start."
    fi
}

# Main script logic
if [ $# -eq 0 ]; then
    # No arguments provided, show interactive menu
    choose_theme
    update_theme "$selected_theme"
elif [ "$1" = "-h" ] || [ "$1" = "--help" ]; then
    # Show help
    show_usage
elif [[ " ${AVAILABLE_THEMES[*]} " =~ " $1 " ]]; then
    # Valid theme provided
    update_theme "$1"
else
    # Invalid theme provided
    echo "Error: Unknown theme '$1'"
    echo ""
    show_usage
    exit 1
fi
