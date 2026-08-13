# Development guide

This repository includes the final distributable pet and all 57 editable source
frames. You can create a derivative version with any raster image editor that
supports transparent PNG.

No private photographs, social-media files, image-generation work files, or
machine-specific source assets are required.

## Repository layout

```text
pet/
  pet.json                 Codex pet manifest
  spritesheet.png          File loaded by Codex
previews/
  contact-sheet.png        Overview of all animation states
  *.gif                    Animation previews
source/frames/
  idle/                    Six editable PNG frames
  running-right/           Eight editable PNG frames
  running-left/            Eight editable PNG frames
  waving/                  Four editable PNG frames
  jumping/                 Five editable PNG frames
  failed/                  Eight editable PNG frames
  waiting/                 Six editable PNG frames
  running/                 Six editable PNG frames
  review/                  Six editable PNG frames
```

## Editing a frame

1. Open the PNG you want to change under `source/frames/<state>/`.
2. Keep the canvas exactly `192 x 208` pixels.
3. Keep the background transparent.
4. Keep the character and attached animation effects inside the canvas. Do not
   crop the hair, accessories, feet, laboratory props, gas, or comedy effects.
5. Preserve the character scale and baseline across adjacent frames unless the
   movement intentionally requires a change.
6. Export the edited frame as a 32-bit RGBA PNG at its original path.

Use the GIF under `previews/` to understand the intended movement before editing
an animation state. The GIF itself is only a preview; Codex reads the PNG atlas.

## Rebuilding the spritesheet manually

The atlas is a transparent `1536 x 1872` image divided into an `8 x 9` grid.
Each cell is `192 x 208` pixels.

1. Create a transparent `1536 x 1872` canvas.
2. Add guides every 192 pixels horizontally and every 208 pixels vertically.
3. Place each PNG into the matching row and column described in
   [SPRITE-SPEC.md](SPRITE-SPEC.md).
4. Align every frame to its cell without resizing it.
5. Leave all unused cells fully transparent.
6. Export the result as RGBA PNG to `pet/spritesheet.png`.

Most editors can perform this with a grid, guides, or an atlas/spritesheet export
feature. The exact editor is your choice; the dimensions and row order are the
required parts.

## Creating a derivative pet

If your version should install beside Ranran instead of replacing it, update
these fields in `pet/pet.json`:

- `id`: use a unique lowercase identifier, such as `my-ranran`.
- `displayName`: choose the name shown in Codex.
- `description`: describe your version.
- `spriteVersionNumber`: keep this fixed at `1` for this Codex atlas format.

Keep `spritesheetPath` set to `spritesheet.png` while using the packaged PNG.
Do not use `spriteVersionNumber` as a release or cache-busting version number.

The install and uninstall scripts in this repository target the `ranran` ID. If
you change the ID, update the final folder name and expected manifest ID in all
four scripts before using them.

## Checking your result

Before publishing a derivative version, verify all of the following:

- The atlas is exactly `1536 x 1872`.
- Every used cell contains one complete `192 x 208` frame.
- Unused cells are fully transparent.
- All nine states keep the intended frame counts and row order.
- The character does not unexpectedly change size or position between frames.
- Directional states face the correct direction.
- No frame contains a solid background, editor guides, or cropped artwork.
- `pet.json` is valid JSON and points to `spritesheet.png`.
- Installation works after refreshing the Custom pets section in Codex.

## Publishing changes

The scripts and documentation use the MIT License. The artwork uses CC BY 4.0.
When distributing edited artwork, retain the credit `Ranran Codex Pet by
HexJuly`, link to the original repository or project page and the CC BY 4.0
license, and state that your version was modified.
