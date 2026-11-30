# Asset pipeline

## 2D main path

1. Choose a CC0 sprite sheet.
2. Record the source and license in `docs/credits.md`.
3. Import the sheet into `assets/`.
4. Replace the placeholder polygon in `scripts/player.gd`.
5. Verify movement headlessly.
6. Inspect the game visually.

## 3D main path

1. Write a character prompt from the concept and art bible.
2. Generate the model with Tripo or another approved tool.
3. Rig the model.
4. Export a Godot-compatible file.
5. Record tool, license, and attribution in `docs/credits.md`.
6. Inspect scale, materials, animation, and camera framing in Godot.

## MCP tools

- Blender: `uvx mcp-for-blender`.
- Godot: `npx -y @coding-solo/godot-mcp`.
- Tripo: use the current official Studio MCP or CLI instructions.

Confirm the tool version before the event. MCP interfaces change quickly.
