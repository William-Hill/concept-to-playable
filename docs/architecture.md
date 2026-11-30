# Architecture map

This map uses the `codebase-design` vocabulary: module, interface, implementation, seam, adapter, depth, leverage, and locality.

## Modules

| Module | Interface | Implementation | Seam value |
|---|---|---|---|
| `scripts/player.gd` | Player movement and collision | Input, gravity, jump velocity, and placeholder visual | The learner can replace art without rewriting the stage |
| `scripts/main.gd` | Build the playable scene | Background, stage, camera, HUD, and smoke check | The scene has one assembly seam |
| `scripts/verify.sh` | Verify the project headlessly | Godot CLI invocation and output checks | Setup failure has one clear seam |
| `.devin/mcp_config.json` | Configure local tool servers | Godot and Blender MCP commands | Tool setup stays separate from game logic |

## Design review

1. The starter is small because it is a learning artifact.
2. The player and stage are separate modules.
3. The smoke test crosses the public scene seam.
4. Future art loading belongs in the player module or a new asset module.
5. Do not hide license decisions inside generation prompts.

## Change rule

Keep the scene assembly in `main.gd`. Keep movement in `player.gd`. Add a module only when two real behaviors need it.
