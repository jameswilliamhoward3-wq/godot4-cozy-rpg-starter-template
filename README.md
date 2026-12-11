# Godot 4 Cozy Top-Down RPG Starter Template (16×16 Pixel Art Ready)

A lightweight, zero-dependency **MIT-licensed Godot 4 starter template** for 16×16 cozy RPGs, farming sims, and coastal town games. Open `project.godot` in Godot 4.3+ and start building immediately without boilerplate.

![Pixel Borough 16x16 Connected Coastal Town, Tavern Interior, and Farmland Demo](docs/pixel_borough_demo_preview.gif)

*Live browser demo showing connected town exteriors, tavern interior transitions, animated townsfolk, and farming built on the same 16×16 structure: [Play in your browser](https://jameswilliamhoward3-wq.github.io/pixel-borough-showcase/demo/).*

## What's Included (100% MIT GDScript & Scenes)

- **Pixel-Perfect `320×180` Integer Scaling (`project.godot`):** Pre-configured nearest-neighbor texture filtering (`default_texture_filter=0`), integer viewport scaling, and 2D transform/vertex pixel snapping.
- **4-Direction Top-Down Player (`scripts/PBTopDownPlayer.gd`):** Clean `CharacterBody2D` movement, directional facing (`up/down/left/right`), optional `AnimatedSprite2D` animation hooks (`idle_*` / `walk_*`), and proximity interaction (`ui_accept`).
- **Interactive Crop Plots (`scripts/PBFarmPlot.gd`):** Full cozy farming lifecycle (`Untilled -> Tilled -> Planted -> Watered -> Ready -> Harvest`) that deposits harvested items directly into your hotbar inventory and serializes cleanly to JSON.
- **8-Slot Hotbar Inventory (`scripts/PBHotbarInventory.gd`):** Item stacking, removal, slot selection, signal-driven updates, and JSON serialization.
- **Typewriter Portrait Dialogue (`scripts/PBDialogueBox.gd` + `scripts/PBInteractableNPC.gd`):** Ready-to-style dialogue panel with `32×32` portrait socket, typewriter character reveal, `advance_line()`, and `dialogue_finished` signal.
- **Bidirectional Doorway Zone Portals (`scripts/PBZonePortal.gd`):** Connected `scenes/StarterDemo.tscn` (Outdoor Yard) ↔ `scenes/InteriorDemo.tscn` (Indoor Room) with `spawn_tag` tracking.
- **JSON Disk Save/Load Autoload (`scripts/PBSaveManager.gd`):** Saves and restores active scene, player coordinates, hotbar inventory, and farm plot stages to `user://pb_save.json`.

## Pairing With 16×16 Pixel-Art Assets

This repository ships code and scene structure only (MIT license) so you can drop in your own artwork or test it immediately with free 16×16 coastal tilesets:

- **Free 16×16 Starter Tileset:** [Pixel Borough: Corner Lot Starter (Free)](https://pixel-borough.itch.io/corner-lot-starter) — 144 original 16×16 tiles + Tiled maps to test scale and Y-sorting.
- **Live Browser Ecosystem Demo:** [Play the Pixel Borough HTML5 Demo](https://jameswilliamhoward3-wq.github.io/pixel-borough-showcase/demo/) — explore connected town, tavern interior, and farm zones right in your browser.
- **Godot 4 TileMapLayer & Y-Sort Guide:** [Read the Free Godot 4 Setup Guide](https://jameswilliamhoward3-wq.github.io/pixel-borough-showcase/guides/godot-4-16x16-tilemaplayer-ysort-guide.html)
- **Full Matching 16×16 Coastal Art & 9-Slice UI Ecosystem:** [Browse Pixel Borough on itch.io](https://pixel-borough.itch.io/) *(itch.io Winter Sale 2026 — Dec 17, 18:00 UTC to Jan 5, 18:00 UTC: [30% off individual packs or all 6 paid packs for $22.49](https://itch.io/s/232388/pixel-borough-winter-sale-2026-30-off-2249-bundle))*

## Quick Start

1. Clone or download this repository and open `project.godot` in **Godot 4.3+**.
2. Open `scenes/StarterDemo.tscn` to inspect the Y-sorted hierarchy (`Player`, `BakerNPC`, `WheatPlot1`, `WheatPlot2`, `TavernDoorPortal`, and `HUD/DialogueBox`).
3. Drop your `TileMapLayer` tilesets under `StarterDemo` (`GroundLayer` at `z_index = 0`, props inside the Y-sorted root) and attach an `AnimatedSprite2D` (`offset = Vector2(0, -8)` for `16×24` characters) to `Player`.

## License

MIT License — see [LICENSE](LICENSE). Built with clean GDScript and verified under headless Godot 4.
