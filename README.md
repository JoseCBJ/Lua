# Lua Learning Journey: VLC Genre Randomizer Extension

This repository documents my hands-on learning progress with **Lua**, structured around building a custom **VLC Media Player extension** capable of filtering and randomizing playlist playback based on musical genres.

## 🎯 Goal
Develop a functional `.lua` extension for VLC Media Player that reads playlist metadata (`genre`), filters tracks according to user selection, and randomizes playback without immediate repetition.

## 🗺️ Learning Roadmap

- [x] **Step 1: Lua Syntax Fundamentals** — Dynamic typing, `local` vs. global scoping, relational/logical operators (`~=`, `and`, `or`, `not`), string concatenation (`..`), and control flow (`if / elseif / else / end`).
- [x] **Step 2: Tables (Core Data Structure)** — 1-based indexing, hybrid arrays/dictionaries, `table.insert`, length operator (`#`), and sequential iteration with `ipairs`.
- [ ] **Step 3: Functions & Modularization** — First-class functions, `local function` scoping, multiple return values, and randomization (`math.randomseed`, `math.random`).
- [ ] **Step 4: VLC Extension Architecture** — Script lifecycle (`descriptor()`, `activate()`, `deactivate()`), installation directories, and debug logging.
- [ ] **Step 5: VLC Internal API** — Reading playlist items (`vlc.playlist`), extracting ID3 metadata tags, and controlling playback.
- [ ] **Step 6: Graphical User Interface** — Building interactive controls (`vlc.dialog`), dropdown menus, and action buttons.
- [ ] **Step 7: Final Integration** — Connecting genre filtering and randomization logic to the VLC interface.

## 📂 Repository Structure

```text
├── 01-syntax-basics/       # Conditional logic, operators, and local scope exercises
├── 02-tables-iteration/    # Playlist mock data filtering using tables and ipairs
└── vlc-extension/          # (Upcoming) Main VLC Media Player extension script

```

## 🛠️ Development Environment

* **Editor:** Visual Studio Code
* **Recommended Extensions:**
* [Lua (sumneko / Lua Language Server)](https://marketplace.visualstudio.com/items?itemName=sumneko.lua)
* [Lua Debug (actboy168)](https://marketplace.visualstudio.com/items?itemName=actboy168.lua-debug)


* **Workspace Configuration (`.vscode/settings.json`):**
{
  "Lua.diagnostics.globals": ["vlc"],
  "Lua.runtime.version": "Lua 5.2"
}




---

*Built as a practical study repository targeting Lua 5.1/5.2 compatibility for VLC Media Player.*

```

```
