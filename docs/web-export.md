# Web export

## Steps

1. Run `bash scripts/export-web.sh`.
2. Run `bash scripts/serve-web.sh`.
3. Open `http://localhost:8000`.
4. Move with A/D or the arrow keys.
5. Jump with W or Space.

## Evidence

Record these checks before demo time:

1. The page loads without a console error.
2. The character moves horizontally.
3. The character jumps.
4. The camera follows the character.
5. The credits list has no empty license row.

The export preset uses the single-threaded Web variant. This choice avoids the cross-origin isolation requirement of threaded exports.
