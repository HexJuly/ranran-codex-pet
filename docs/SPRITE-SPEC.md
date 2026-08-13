# Spritesheet specification

Ranran uses the standard Codex custom-pet `8 x 9` atlas layout. This format
requires `spriteVersionNumber` to remain fixed at `1`.

## Canvas and cells

| Property | Value |
| --- | --- |
| Atlas size | `1536 x 1872` |
| Grid | `8 columns x 9 rows` |
| Cell size | `192 x 208` |
| Color | RGBA |
| Output | PNG with transparency |

Cell coordinates use a zero-based column and row:

```text
x = column * 192
y = row * 208
```

The PNG filenames are one-based for readability: `01.png` is column 0,
`02.png` is column 1, and so on.

## Animation rows

| Row | State | Frames | Source directory | Used columns |
| ---: | --- | ---: | --- | --- |
| 0 | `idle` | 6 | `source/frames/idle/` | 0-5 |
| 1 | `running-right` | 8 | `source/frames/running-right/` | 0-7 |
| 2 | `running-left` | 8 | `source/frames/running-left/` | 0-7 |
| 3 | `waving` | 4 | `source/frames/waving/` | 0-3 |
| 4 | `jumping` | 5 | `source/frames/jumping/` | 0-4 |
| 5 | `failed` | 8 | `source/frames/failed/` | 0-7 |
| 6 | `waiting` | 6 | `source/frames/waiting/` | 0-5 |
| 7 | `running` | 6 | `source/frames/running/` | 0-5 |
| 8 | `review` | 6 | `source/frames/review/` | 0-5 |

All cells after the final used column in a row must remain fully transparent.
Do not repeat the last frame into unused cells.

## State meanings

- `idle`: default laboratory-idol loop.
- `running-right`: a gray fart propels Ranran toward the right.
- `running-left`: a gray fart propels Ranran toward the left.
- `waving`: idol-style greeting or acknowledgement.
- `jumping`: a beaker throws the sample onto the screen and it slides down.
- `failed`: the experiment fails and ends in monochrome.
- `waiting`: waiting for user input or approval with a strange biology bit.
- `running`: active work; the laboratory microphone and sample spin.
- `review`: Ranran pokes toward the screen with a micropipette.

## Transparency rules

- The canvas outside the sprite must have alpha `0`.
- Do not add a white, black, checkerboard, or chroma-key background.
- Avoid isolated edge pixels and semitransparent color fringes.
- Keep effects inside the same `192 x 208` cell as the character.
- Never let artwork overlap a neighboring cell.

## Manifest

The matching `pet/pet.json` currently contains:

```json
{
  "id": "ranran",
  "displayName": "然然",
  "description": "心动太上皇",
  "spriteVersionNumber": 1,
  "spritesheetPath": "spritesheet.png"
}
```

Change `id`, `displayName`, and `description` for a derivative pet. Keep
`spriteVersionNumber` fixed at `1`.
