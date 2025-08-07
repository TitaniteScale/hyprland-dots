# Hyprpaper Configuration Guide

This guide will help you set up and manage wallpapers using hyprpaper in your Hyprland environment.

## Overview

Hyprpaper is the official wallpaper utility for Hyprland. It's lightweight, fast, and integrates seamlessly with the Hyprland compositor. This configuration uses a custom startup script that automatically picks a random wallpaper on each boot.

## Current Setup

Your hyprpaper is configured to:
- Autostart with Hyprland using a custom script (`start-hyprpaper.sh`)
- Automatically pick a random `wall-` prefixed wallpaper on startup
- Load all available wallpapers from `~/.config/hypr/`
- Enable IPC for runtime wallpaper switching

## How It Works

The system uses a startup script (`start-hyprpaper.sh`) that:
1. Scans for all `wall-` prefixed image files in `~/.config/hypr/`
2. Picks one at random
3. Generates `hyprpaper.conf` dynamically
4. Starts hyprpaper with the random wallpaper

## Configuration Files

### Generated Configuration
The `hyprpaper.conf` file is automatically generated on each startup. Here's what each section does:

### Preloading Wallpapers
```
preload = ~/.config/hypr/wall0.png
```
- Loads wallpapers into memory for instant switching
- Add a `preload` line for each wallpaper you want to use
- Preloaded wallpapers can be switched to without delay

### Setting Wallpapers
```
wallpaper = ,~/.config/hypr/wall0.png
```
- Format: `wallpaper = monitor,path`
- Use `,` for all monitors or specify monitor name (e.g., `DP-1`, `HDMI-A-1`)
- You can set different wallpapers for different monitors

### IPC Settings
```
ipc = on
```
- Enables runtime control via `hyprctl`
- Allows switching wallpapers without restarting hyprpaper

## Adding New Wallpapers

### Step 1: Add Your Image
1. Copy your wallpaper image to `~/.config/hypr/`
2. **Important**: Name it with the `wall-` prefix (e.g., `wall-sunset.jpg`, `wall-mountains.png`)
3. Supported formats: PNG, JPEG, WEBP

### Step 2: Apply Changes
Since the configuration is generated automatically, you just need to restart hyprpaper:

**Method 1: Restart the script (Recommended)**
```bash
~/.config/hypr/start-hyprpaper.sh
```

**Method 2: Use IPC (for immediate switching)**
```bash
# Switch to your new wallpaper immediately
hyprctl hyprpaper wallpaper ",~/.config/hypr/wall-your-new-wallpaper.jpg"
```

**Method 3: Restart Hyprland**
```bash
# This will restart everything and pick a new random wallpaper
hyprctl reload
```

### Step 3: Enjoy Random Selection
Your new wallpaper will now be included in the random selection pool and may be chosen on the next startup!

## Runtime Wallpaper Management

### Switching Wallpapers
```bash
# Switch wallpaper on all monitors
hyprctl hyprpaper wallpaper ",~/.config/hypr/wall2.png"

# Switch wallpaper on specific monitor
hyprctl hyprpaper wallpaper "DP-1,~/.config/hypr/wall0.png"
```

### Loading New Wallpapers
```bash
# Preload a new wallpaper without restarting
hyprctl hyprpaper preload "~/.config/hypr/new-wallpaper.png"

# Then set it
hyprctl hyprpaper wallpaper ",~/.config/hypr/new-wallpaper.png"
```

### Unloading Wallpapers
```bash
# Unload a wallpaper from memory
hyprctl hyprpaper unload "~/.config/hypr/old-wallpaper.png"
```

## Multi-Monitor Setup

If you have multiple monitors, you can set different wallpapers for each:

### Find Your Monitor Names
```bash
hyprctl monitors
```

### Set Different Wallpapers
```
# In hyprpaper.conf
wallpaper = DP-1,~/.config/hypr/wall0.png
wallpaper = HDMI-A-1,~/.config/hypr/wall2.png
```

## Troubleshooting

### Hyprpaper Not Starting
1. Check if it's in your autostart:
   ```bash
   grep hyprpaper ~/.config/hypr/hyprland.conf
   ```
2. Start manually to see errors:
   ```bash
   hyprpaper
   ```

### Wallpaper Not Changing
1. Make sure the file path is correct
2. Check if the wallpaper is preloaded
3. Verify file permissions:
   ```bash
   ls -la ~/.config/hypr/*.png
   ```

### IPC Not Working
1. Restart hyprpaper:
   ```bash
   pkill hyprpaper && hyprpaper &
   ```
2. Check if IPC is enabled in config

## Useful Commands

```bash
# List currently loaded wallpapers
hyprctl hyprpaper listloaded

# List active wallpapers
hyprctl hyprpaper listactive

# Reload hyprpaper config
pkill hyprpaper && hyprpaper &

# Check hyprpaper status
pgrep hyprpaper
```

## Tips

1. **Performance**: Keep only wallpapers you actively use preloaded
2. **File Organization**: Create subdirectories for different wallpaper categories
3. **Automation**: Use scripts to randomly switch wallpapers
4. **File Formats**: PNG files typically load faster than JPEG
5. **Resolution**: Use wallpapers that match your monitor resolution for best quality

## Current Wallpapers

Your current wallpaper collection includes:
- `wall0.png` - Part of random rotation
- `wall2.png` - Part of random rotation
- `lockdead.png` - Available but not in rotation (doesn't start with 'wall-')
- `lockdead2.png` - Available but not in rotation (doesn't start with 'wall-')

**Note**: Only files starting with `wall-` are included in the random selection. Rename files to `wall-lockdead.png` if you want them in the rotation.

## Manual Random Wallpaper Switching

You can manually switch to a random wallpaper without restarting:

```bash
#!/bin/bash
# Save as ~/.config/hypr/random-wallpaper.sh

WALLPAPER_DIR="$HOME/.config/hypr"
WALLPAPERS=($(find "$WALLPAPER_DIR" -maxdepth 1 -name "wall-*" -type f \( -iname "*.png" -o -iname "*.jpg" -o -iname "*.jpeg" -o -iname "*.webp" \)))

# Pick random wallpaper
RANDOM_WALLPAPER=${WALLPAPERS[$RANDOM % ${#WALLPAPERS[@]}]}

# Set wallpaper
hyprctl hyprpaper wallpaper ",$RANDOM_WALLPAPER"

echo "Switched to: $(basename "$RANDOM_WALLPAPER")"
```

Make it executable and optionally add to your keybinds:
```bash
chmod +x ~/.config/hypr/random-wallpaper.sh

# Add to hyprland.conf:
bind = $mainMod, W, exec, ~/.config/hypr/random-wallpaper.sh
```

## Startup Script Details

The `start-hyprpaper.sh` script automatically:
- Finds all `wall-*` files in your config directory
- Falls back to `wall*` files if no `wall-*` files exist
- Picks one randomly for startup
- Preloads all found wallpapers for fast switching
- Generates a fresh `hyprpaper.conf` each time
