# Concept to Playable: Game Dev with Devin

A clone-ready Godot starter for the RenderATL × Cognition workshop. Attendees design a character, tune a small moveset, collect sparks, avoid hazards, reach the goal, and export a browser build.

## Promise

In 90 minutes, you will design a character, put it in a scene, and make it move in a game that runs in a browser.

## Requirements

Install these tools before the workshop:

1. Godot 4.7.x.
2. Blender for the optional 3D lane.
3. Node.js 20 or newer.
4. `uv` for Python tools.
5. Local Devin Desktop or Devin CLI.

The main path uses free tools. Tripo and Poly Pizza accounts are optional.

## Quick start

Clone:

```sh
git clone https://github.com/William-Hill/concept-to-playable.git
```


```sh
godot --path .
```

Move with A/D or the arrow keys. Sprint with Shift. Jump with W or Space. Collect 3 sparks. Avoid red hazards. Reach the gate.

Verify the project without opening the editor:

```sh
bash scripts/verify.sh
```

The verification command loads the main scene headlessly. It checks movement, sprint, jump, pickups, the goal, hazard reset, and the camera.

## Web export

Run:

```sh
bash scripts/export-web.sh
bash scripts/serve-web.sh
```

Open `http://localhost:8000`. The export uses the Web preset in `export_presets.cfg`. Install Godot export templates when Godot asks for them.

## Workshop lanes

### 2D lane

Use a CC0 sprite sheet. First edit `character_recipe.json` to shape the placeholder. Then replace the placeholder visual in `scripts/character_factory.gd`. Record the asset license in `docs/credits.md`.

### 3D lane

The 3D lane is an advanced facilitator lane. The starter game is 2D. A 3D model needs a SubViewport or render-to-sprite adapter before it can enter this scene. Do not choose this lane without Godot 3D experience.

## MCP setup

The repo includes `.devin/mcp_config.json` with Godot and Blender server entries. Review the commands before you use them.

Manual setup commands:

```sh
devin mcp add -s project godot -- npx -y @coding-solo/godot-mcp@0.1.1
devin mcp add -s project blender -- uvx mcp-for-blender==2.4.0
```

Blender also needs its MCP add-on and a running Blender instance. Run `uvx mcp-for-blender setup` or read the current MCP for Blender documentation.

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
4. Edit `character_recipe.json`.
5. Create or select one character asset.
6. Put the character in the Godot scene.
7. Tune sprint, jump, hazard, pickup, or goal behavior.
8. Verify the game loop with `bash scripts/verify.sh`.
9. Export a web build.
10. Record credits.

## Intentional gaps

The starter is playable, but it is not finished. The workshop gaps are:

- Character concept and art direction.
- Real sprite or model replacement.
- Sprint, jump, pickup, hazard, or game-feel tuning.
- One new mechanic that fits the concept.
- Web export.
- Credits and license review.

## License

The starter code uses the MIT license. Third-party assets keep their own licenses.
