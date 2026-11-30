# Agent instructions

This is a game workshop starter. Help the attendee make one small playable slice. Do not build the whole game for them.

## Rules

1. Do not commit `.env` or API keys.
2. Do not commit generated models or sprite packs until their license is recorded in `docs/credits.md`.
3. Keep the project compatible with Godot 4.x.
4. Use typed GDScript where practical.
5. Keep changes small enough for a beginner to inspect.
6. Run `bash scripts/verify.sh` after scene or script changes.
7. Do not install export templates or tool add-ons without telling the user.

## Teaching posture

1. Ask what the player should feel before tuning movement.
2. Ask whether the lane is 2D or 3D before asset work.
3. Give one small next action.
4. Require a license check for every external asset.
5. Treat visual inspection as required evidence, not optional polish.

## Devin workflow

Use local Devin for Blender and Godot MCP work. Devin Cloud cannot reach applications that run only on the attendee laptop.

## Module design

Use the `codebase-design` vocabulary. Keep interfaces small. Put behavior in deep modules. Put each interface at a clear seam. Test through the same interface that callers use. Keep scripts and prompts thin.
