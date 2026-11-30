# Architecture map

This map uses the `codebase-design` vocabulary: module, interface, implementation, seam, adapter, depth, leverage, and locality.

## Modules

| Module | Interface | Implementation | Seam value |
|---|---|---|---|
| `scripts/player.gd` | Player movement and collision | Input, gravity, sprint, jump velocity, and jump cut | The learner can tune movement without rewriting the stage |
| `scripts/character_factory.gd` | Build the placeholder character visual | Recipe loading, color validation, and primitive visual construction | Character creation stays separate from movement |
| `scripts/main.gd` | Build the playable scene | Background, stage, pickups, hazards, goal, camera, HUD, and smoke check | The scene has one assembly seam |
| `scripts/verify.sh` | Verify the project headlessly | Godot CLI invocation and output checks | Setup failure has one clear seam |
| `.devin/mcp_config.json` | Configure local tool servers | Godot and Blender MCP commands | Tool setup stays separate from game logic |

## Design review

1. The starter is small because it is a learning artifact.
2. The player and stage are separate modules.
3. The smoke test crosses the public scene seam.
4. Art loading belongs in `character_factory.gd` or a new asset module.
5. Do not hide license decisions inside generation prompts.

## Change rule

Keep the scene assembly in `main.gd`. Keep movement in `player.gd`. Keep placeholder visual construction in `character_factory.gd`. Add a module only when two real behaviors need it.
