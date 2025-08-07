# Hyprland Theme System

This directory contains a modular theme system for your Hyprland configuration. The theming has been separated from the main configuration to make it easy to switch between different visual styles.

## Structure

- `base-theme.conf` - Contains all the visual configuration options with variables
- `theme-selector.conf` - Controls which theme is currently active
- `kamigawa-dragon.conf` - Original color scheme from your config
- `gruvbox.conf` - Dark Gruvbox color scheme
- `README.md` - This documentation file

## How It Works

The theme system uses Hyprland's variable system and file sourcing to modularize theming:

1. **Theme files** (e.g., `gruvbox.conf`) define color and appearance variables
2. **Base theme** (`base-theme.conf`) uses these variables in the actual configuration
3. **Theme selector** (`theme-selector.conf`) chooses which theme to load

## Available Themes

### Kamigawa Dragon
Your original color scheme with warm, earthy tones:
- Active border: Multi-tone gradient (browns/oranges)
- Inactive border: Dark gray
- Shadow: Deep brown
- Rounding: 10px

### Gruvbox
Dark retro groove color scheme:
- Active border: Yellow/red/green gradient
- Inactive border: Dark gray-brown
- Shadow: Dark background
- Rounding: 8px
- Slightly reduced gaps and opacity

## Switching Themes

### Method 1: Using the Script (Recommended)

Use the provided theme switcher script:

```bash
# Interactive selection
./switch-theme.sh

# Direct theme selection
./switch-theme.sh gruvbox
./switch-theme.sh kamigawa-dragon

# Show help
./switch-theme.sh --help
```

### Method 2: Manual Editing

Edit `theme-selector.conf` and uncomment the desired theme line:

```conf
# Current active theme (uncomment one):
source = ~/.config/hypr/themes/gruvbox.conf
# source = ~/.config/hypr/themes/kamigawa-dragon.conf
```

Then reload Hyprland: `hyprctl reload`

## Creating New Themes

To create a new theme:

1. Copy an existing theme file (e.g., `cp gruvbox.conf my-theme.conf`)
2. Modify the color and appearance variables
3. Add the new theme to the `AVAILABLE_THEMES` array in `switch-theme.sh`
4. Update `theme-selector.conf` to include the new option

### Theme Variables

Each theme file should define these variables:

```conf
# Color Variables
$active_border = rgba(...)     # Border color for focused windows
$inactive_border = rgba(...)   # Border color for unfocused windows
$shadow_color = rgba(...)      # Window shadow color

# Appearance Variables
$rounding = 8                  # Corner rounding radius
$active_opacity = 1.0          # Opacity for focused windows
$inactive_opacity = 0.95       # Opacity for unfocused windows

# Gap Variables
$gaps_in = 4                   # Inner gaps between windows
$gaps_out = 16                 # Outer gaps around screen edges
$border_size = 2               # Border thickness
```

## Color Format

Colors use RGBA format: `rgba(RRGGBBaa)` where:
- RR, GG, BB are hex values (00-FF) for red, green, blue
- aa is the alpha (transparency) value in hex (00-FF)

For gradients, use: `rgba(...) rgba(...) rgba(...) angle`

## Integration

The theme system is automatically loaded by the main `hyprland.conf` via:

```conf
# Load theme system
source = ~/.config/hypr/themes/theme-selector.conf
```

This ensures your chosen theme is applied every time Hyprland starts.