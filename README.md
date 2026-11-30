# Concept to Playable: Game Dev with Devin

A clone-ready Godot starter for the RenderATL × Cognition workshop. Attendees design a character, put it in a scene, make it move, and export a browser build.

## Promise

In 90 minutes, you will design a character, put it in a scene, and make it move in a game that runs in a browser.

## Requirements

Install these tools before the workshop:

1. Godot 4.x.
2. Blender for the optional 3D lane.
3. Node.js 20 or newer.
4. `uv` for Python tools.
5. Local Devin Desktop or Devin CLI.

The main path uses free tools. Tripo and Poly Pizza accounts are optional.

## Quick start

```sh
godot --path .
```

Move with A/D or the arrow keys. Jump with W or Space.

Verify the project without opening the editor:

```sh
bash scripts/verify.sh
```

The verification command loads the main scene headlessly and checks the player and camera.

## Workshop lanes

### 2D lane

Use a CC0 sprite sheet. Replace the placeholder polygon in `scripts/player.gd`. Record the asset license in `docs/credits.md`.

### 3D lane

Use Tripo or another approved generator for the model. Rig it, export a Godot-compatible file, and place it in the scene. Record credits and license terms.

## MCP setup

The repo includes `.devin/mcp_config.json` with Godot and Blender server entries. Review the commands before you use them.

Manual setup commands:

```sh
devin mcp add -s project godot -- npx -y @coding-solo/godot-mcp
devin mcp add -s project blender -- uvx mcp-for-blender
```

For Tripo, use the current official Tripo Studio MCP or CLI documentation. Do not put API keys in `.devin/mcp_config.json`. Put local secrets in `.env` or Devin secrets.

## Teaching files

- `MISSION.md`, `RESOURCES.md`, `lessons/`, and `learning-records/` use the workshop teaching format.
- `docs/architecture.md` maps the deep modules and seams.
- `docs/devin-workflows.md` covers current Devin Cloud sessions, Bots, Memory, MCP, and Local Hands.
- `docs/renderatl-university-content.json` is a draft content record for RenderATL University.

## Workshop flow

1. Write the one-page concept in `docs/concept-template.md`.
2. Write a small art bible.
3. Choose 2D or 3D.
4. Create or select one character asset.
5. Put the character in the Godot scene.
6. Verify movement with `bash scripts/verify.sh`.
7. Export a web build.
8. Record credits.

## Intentional gaps

The starter is playable, but it is not finished. The workshop gaps are:

- Character concept and art direction.
- Real sprite or model replacement.
- Jump, movement, or game-feel tuning.
- Web export.
- Credits and license review.

## License

The starter code uses the MIT license. Third-party assets keep their own licenses.
