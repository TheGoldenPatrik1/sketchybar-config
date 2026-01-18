# Favorite Apps Launcher Implementation Plan

> **For Claude:** REQUIRED SUB-SKILL: Use superpowers:executing-plans to implement this plan task-by-task.

**Goal:** Add a star-icon button with popup menu to launch Keyboard Maestro and Obsidian

**Architecture:** Create new `items/favorites.lua` with main button item and two popup app items. Main button toggles popup visibility. Each app item launches/focuses the app via `open -a` command.

**Tech Stack:** Lua, SketchyBar API, macOS `open` command

---

## Task 1: Create Main Favorites Button

**Files:**
- Create: `items/favorites.lua`

**Step 1: Create file with main button item**

Create `items/favorites.lua` with this content:

```lua
local colors = require("colors")
local icons = require("icons")
local settings = require("settings")

-- Main favorites button
local favorites = sbar.add("item", "favorites", {
  position = "left",
  icon = {
    string = "⭐",
    font = {
      family = settings.font.text,
      style = settings.font.style_map["Regular"],
      size = 16.0,
    },
    color = colors.white,
    padding_left = 8,
    padding_right = 8,
  },
  label = { drawing = false },
  background = {
    color = colors.bg1,
    border_color = colors.popup.border,
    border_width = 1,
  },
  padding_left = 4,
  padding_right = 4,
})

-- Subscribe to mouse events
favorites:subscribe("mouse.clicked", function(env)
  sbar.set("favorites", { popup = { drawing = "toggle" } })
end)

favorites:subscribe("mouse.entered", function(env)
  sbar.set("favorites", { background = { color = colors.bg2 } })
end)

favorites:subscribe("mouse.exited", function(env)
  sbar.set("favorites", { background = { color = colors.bg1 } })
end)
```

**Step 2: Test the main button**

Run: `sketchybar --reload` (or `brew services restart sketchybar`)

Expected: Error - favorites module not loaded in items/init.lua yet. That's fine, we'll add it next task.

**Step 3: Commit**

```bash
git add items/favorites.lua
git commit -m "feat: add main favorites button with hover effect"
```

---

## Task 2: Integrate Favorites into Items Loader

**Files:**
- Modify: `items/init.lua` (add require after spaces, before front_app)

**Step 1: Read current items/init.lua to find insertion point**

Run: `cat items/init.lua`

Expected: See the list of require() calls loading each item

**Step 2: Add favorites require after spaces**

In `items/init.lua`, find the line with `require("items.spaces")` and add the favorites line right after it.

The section should look like:

```lua
require("items.spaces")
require("items.favorites")
require("items.front_app")
```

**Step 3: Test the button appears**

Run: `sketchybar --reload`

Expected: Star button appears on left side of bar after spaces. Clicking it does nothing yet (no popup items). Hovering changes background color.

**Step 4: Commit**

```bash
git add items/init.lua
git commit -m "feat: integrate favorites button into bar"
```

---

## Task 3: Add Popup Items for Apps

**Files:**
- Modify: `items/favorites.lua` (add popup items after main button)

**Step 1: Add popup items for both apps**

In `items/favorites.lua`, add this code after the main `favorites` item creation (before the subscribe calls):

```lua
-- Get app icon mappings
local app_icons = require("helpers.app_icons")

-- Popup item for Keyboard Maestro
local km_app = sbar.add("item", "favorites.keyboard_maestro", {
  position = "popup.favorites",
  icon = {
    string = app_icons["Keyboard Maestro"] or app_icons["Default"],
    font = {
      family = settings.font.text,
      style = settings.font.style_map["Regular"],
      size = 16.0,
    },
    color = colors.white,
    padding_left = 8,
    padding_right = 8,
  },
  label = {
    string = "Keyboard Maestro",
    font = {
      family = settings.font.text,
      style = settings.font.style_map["Regular"],
      size = 14.0,
    },
    color = colors.white,
    padding_right = 8,
  },
  background = {
    color = colors.popup.bg,
    border_color = colors.popup.border,
    border_width = 1,
  },
  padding_left = 4,
  padding_right = 4,
  width = 180,
})

-- Popup item for Obsidian
local obsidian_app = sbar.add("item", "favorites.obsidian", {
  position = "popup.favorites",
  icon = {
    string = app_icons["Obsidian"] or app_icons["Default"],
    font = {
      family = settings.font.text,
      style = settings.font.style_map["Regular"],
      size = 16.0,
    },
    color = colors.white,
    padding_left = 8,
    padding_right = 8,
  },
  label = {
    string = "Obsidian",
    font = {
      family = settings.font.text,
      style = settings.font.style_map["Regular"],
      size = 14.0,
    },
    color = colors.white,
    padding_right = 8,
  },
  background = {
    color = colors.popup.bg,
    border_color = colors.popup.border,
    border_width = 1,
  },
  padding_left = 4,
  padding_right = 4,
  width = 180,
})
```

**Step 2: Test popup items appear**

Run: `sketchybar --reload`

Expected: Clicking star button now shows popup with two items (Keyboard Maestro and Obsidian). They don't do anything when clicked yet.

**Step 3: Commit**

```bash
git add items/favorites.lua
git commit -m "feat: add popup items for Keyboard Maestro and Obsidian"
```

---

## Task 4: Wire Up App Launch Handlers

**Files:**
- Modify: `items/favorites.lua` (add click handlers to popup items)

**Step 1: Add click handlers for Keyboard Maestro**

In `items/favorites.lua`, add this code right after the `km_app` item creation:

```lua
km_app:subscribe("mouse.clicked", function(env)
  sbar.exec("open -a 'Keyboard Maestro'")
  sbar.set("favorites", { popup = { drawing = false } })
end)

km_app:subscribe("mouse.entered", function(env)
  sbar.set("favorites.keyboard_maestro", { background = { color = colors.bg2 } })
end)

km_app:subscribe("mouse.exited", function(env)
  sbar.set("favorites.keyboard_maestro", { background = { color = colors.popup.bg } })
end)
```

**Step 2: Add click handlers for Obsidian**

In `items/favorites.lua`, add this code right after the `obsidian_app` item creation:

```lua
obsidian_app:subscribe("mouse.clicked", function(env)
  sbar.exec("open -a 'Obsidian'")
  sbar.set("favorites", { popup = { drawing = false } })
end)

obsidian_app:subscribe("mouse.entered", function(env)
  sbar.set("favorites.obsidian", { background = { color = colors.bg2 } })
end)

obsidian_app:subscribe("mouse.exited", function(env)
  sbar.set("favorites.obsidian", { background = { color = colors.popup.bg } })
end)
```

**Step 3: Test app launching**

Run: `sketchybar --reload`

Test sequence:
1. Click star button - popup appears
2. Hover over "Keyboard Maestro" - should highlight
3. Click "Keyboard Maestro" - should launch/focus app, popup closes
4. Click star button again - popup appears
5. Click "Obsidian" - should launch/focus app, popup closes

Expected: Both apps launch/focus correctly, popup closes after clicking, hover effects work

**Step 4: Commit**

```bash
git add items/favorites.lua
git commit -m "feat: wire up app launch handlers with hover effects"
```

---

## Task 5: Add Bracket for Double-Border Effect

**Files:**
- Modify: `items/favorites.lua` (add bracket grouping after event subscriptions)

**Step 1: Add bracket after all subscriptions**

In `items/favorites.lua`, add this code at the very end of the file:

```lua
-- Add bracket for double-border effect (matching spaces style)
sbar.add("bracket", "favorites_bracket", {
  favorites.name,
}, {
  background = {
    color = colors.popup.bg,
    border_color = colors.bg2,
    border_width = 2,
  },
})
```

**Step 2: Test bracket styling**

Run: `sketchybar --reload`

Expected: Star button now has a subtle double-border effect matching the spaces widget style

**Step 3: Commit**

```bash
git add items/favorites.lua
git commit -m "feat: add bracket for double-border visual effect"
```

---

## Task 6: Add Padding Items for Spacing

**Files:**
- Modify: `items/favorites.lua` (add padding items around main button)

**Step 1: Add padding items**

In `items/favorites.lua`, add this code right after requiring the modules (before the main `favorites` item):

```lua
-- Left padding
sbar.add("item", "favorites.padding_left", {
  position = "left",
  width = 4,
})
```

And add this at the very end of the file (after the bracket):

```lua
-- Right padding
sbar.add("item", "favorites.padding_right", {
  position = "left",
  width = 4,
})
```

**Step 2: Update bracket to include padding**

In `items/favorites.lua`, modify the bracket to include padding items:

```lua
-- Add bracket for double-border effect (matching spaces style)
sbar.add("bracket", "favorites_bracket", {
  "favorites.padding_left",
  favorites.name,
  "favorites.padding_right",
}, {
  background = {
    color = colors.popup.bg,
    border_color = colors.bg2,
    border_width = 2,
  },
})
```

**Step 3: Test final spacing**

Run: `sketchybar --reload`

Expected: Star button has nice padding on both sides, matching the visual style of spaces widget

**Step 4: Commit**

```bash
git add items/favorites.lua
git commit -m "feat: add padding items for proper spacing"
```

---

## Task 7: Final Integration Testing

**Files:**
- None (testing only)

**Step 1: Full functionality test**

Run: `sketchybar --reload`

Test checklist:
- [ ] Star button appears on left side after spaces
- [ ] Star button has double-border effect
- [ ] Clicking star opens popup menu
- [ ] Popup shows Keyboard Maestro with icon
- [ ] Popup shows Obsidian with icon
- [ ] Hovering over main button changes background color
- [ ] Hovering over popup items changes background color
- [ ] Clicking Keyboard Maestro launches/focuses app and closes popup
- [ ] Clicking Obsidian launches/focuses app and closes popup
- [ ] Clicking outside popup closes it
- [ ] Visual style matches other widgets

**Step 2: Test with apps not running**

1. Quit Keyboard Maestro if running
2. Click star → click Keyboard Maestro
Expected: App launches

**Step 3: Test with apps already running**

1. Ensure Keyboard Maestro is running
2. Click star → click Keyboard Maestro
Expected: App comes to focus (doesn't launch duplicate)

**Step 4: Final commit (if any adjustments needed)**

If no adjustments needed, this task is complete. Otherwise commit fixes:

```bash
git add items/favorites.lua
git commit -m "fix: final adjustments after integration testing"
```

---

## Completion

After all tasks complete:

1. **Test** - Verify all functionality works as designed
2. **Document** - Ensure design doc matches implementation
3. **Review** - Use @superpowers:requesting-code-review to validate work
4. **Merge** - Use @superpowers:finishing-a-development-branch for integration options
