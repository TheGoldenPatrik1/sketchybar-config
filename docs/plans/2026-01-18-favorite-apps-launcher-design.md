# Favorite Apps Launcher Design

**Date:** 2026-01-18
**Feature:** Popup menu launcher for favorite applications

## Overview

Add a star-icon button to the left side of the sketchybar that opens a popup menu with favorite apps (Keyboard Maestro and Obsidian). Clicking an app launches it if not running, or focuses it if already running.

## Architecture & Components

### 1. Main Button (`favorites` item)
- Shows a star icon (⭐) on the left side of the bar
- Positioned after the spaces widget
- Clicking toggles the popup menu open/closed
- Styled consistently with existing widgets (matching colors, padding, brackets)

### 2. Popup Menu (popup items)
- Contains two clickable items: "Keyboard Maestro" and "Obsidian"
- Each item shows the app's icon (from `app_icons.lua`) and name
- Appears below the main button when clicked
- Disappears when you click outside or select an app

### 3. Launch Logic (click scripts)
- Uses `open -a "App Name"` command which:
  - Focuses the app if already running
  - Launches it if not running
  - Works even if the app is hidden or minimized

## File Structure

- **New file:** `items/favorites.lua`
- **Modified:** `items/init.lua` (add require line after spaces, before front_app)
- No changes needed to existing files

## Visual Styling

### Main Button Appearance
- **Icon**: Star symbol "⭐" (or SF Symbol equivalent from `icons.lua`)
- **Background**: Double-border effect using bracket (matching spaces style)
- **Colors**: `colors.popup.bg` for background, `colors.bg1` for border
- **Padding**: 4px padding items on each side for spacing
- **Hover effect**: Background changes to `colors.bg2` on mouse enter

### Popup Menu Appearance
- **Position**: Directly below the main button
- **Width**: 180px (comfortable for app names)
- **Each app item shows**:
  - App icon (left) from `app_icons.lua`
  - App name (right) in white text
  - Full-width clickable area
- **Hover**: Each app highlights on mouse hover
- **Spacing**: 8px padding inside, 4px between items

### Color Consistency
- Background: `colors.popup.bg` (dark gray with transparency)
- Border: `colors.popup.border` (lighter gray)
- Text: `colors.white` for labels
- Hover: `colors.bg2` for interactive feedback

## Event Handling & Interactions

### Main Button Events

**Mouse Click** (`mouse.clicked`):
- Left click toggles popup visibility
- Uses `sbar.set("favorites", { popup.drawing = "toggle" })`
- No action on right click

**Mouse Enter/Exit** (`mouse.entered`, `mouse.exited`):
- Changes background color on hover for visual feedback
- `mouse.entered` → lighter background (`colors.bg2`)
- `mouse.exited` → normal background (`colors.bg1`)

### Popup App Item Events

**Mouse Click** (`mouse.clicked`):
- Executes: `open -a "Keyboard Maestro"` or `open -a "Obsidian"`
- Immediately hides the popup after launching
- Uses `sbar.exec()` to run the command asynchronously

**Mouse Hover** (`mouse.entered`, `mouse.exited`):
- Highlights the app item on hover
- Visual feedback for which app you're about to click

### Auto-hide Behavior
- Popup closes when you click an app
- Clicking outside the popup closes it (standard sketchybar behavior)
- Clicking the main button again toggles it closed

## Implementation Pattern

Following the established sketchybar patterns from existing widgets:

1. **Item Creation**: Use `sbar.add("item", "favorites")` for main button
2. **Popup Items**: Use `sbar.add("item", "favorites.app_name", { position = "popup.favorites" })`
3. **Styling**: Use bracket grouping for double-border effect
4. **Icons**: Look up from existing `app_icons.lua` mappings
5. **Subscriptions**: Subscribe to `mouse.clicked`, `mouse.entered`, `mouse.exited`
6. **Launch**: Use `sbar.exec("open -a 'App Name'")` pattern

## App Configuration

Initial favorite apps:
- Keyboard Maestro
- Obsidian

Future enhancement: Make this configurable via `settings.lua` for easy customization.

## Testing

1. Verify star button appears after spaces widget
2. Click star button - popup should appear
3. Hover over apps - should highlight
4. Click Keyboard Maestro - should launch/focus app, popup closes
5. Click Obsidian - should launch/focus app, popup closes
6. Click outside popup - should close without action
7. Verify icons display correctly from `app_icons.lua`
