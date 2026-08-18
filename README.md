# Ranran Codex Pet

**English** | [简体中文](README.zh-CN.md)

![Nine-state overview](previews/contact-sheet.png)

## Nine Animation States

| State | Preview | Design |
| --- | --- | --- |
| `idle` | ![idle](previews/idle.gif) | Lab-idol idle pose |
| `jumping` | ![jumping](previews/jumping.gif) | Splashes poop from a beaker onto the screen, then slides down it |
| `waving` | ![waving](previews/waving.gif) | Idol-style wave |
| `running` | ![running](previews/running.gif) | Spins a lab microphone in the left hand while poop spins on the right |
| `running-left` | ![running-left](previews/running-left.gif) | Releases a large gray fart and flies left |
| `running-right` | ![running-right](previews/running-right.gif) | Releases a large gray fart and flies right |
| `waiting` | ![waiting](previews/waiting.gif) | Conducts a bizarre biological experiment |
| `review` | ![review](previews/review.gif) | Pokes the screen with a realistically proportioned pipette |
| `failed` | ![failed](previews/failed.gif) | A darkly comic finish after the experiment fails |

The animations use held frames and repeated keyframes to control timing and keep important actions visible.

## Installation

### Use Ranran Without Codex

If you do not have Codex installed, you can still use Ranran as a standalone desktop pet on Windows:

1. Download and install the latest release of [Codex Pet Desktop](https://github.com/jieyangxchen/codex-pet-desktop/releases).
2. Download **[ranran-1.0.0.petpack](petpacks/ranran-1.0.0.petpack)** from this repository.
3. Open Codex Pet Desktop and import the downloaded `.petpack` file.

To find the file manually on GitHub, open the `petpacks` folder in this repository, select `ranran-1.0.0.petpack`, and click **Download raw file** in the upper-right corner. The bold link above opens the same file directly.

Codex Pet Desktop is a separate open-source desktop application and does not require Codex to run.

### Windows

Open PowerShell in the repository directory and run:

```powershell
.\scripts\install.ps1
```

### macOS / Linux

```sh
sh ./scripts/install.sh
```

### Manual Installation

Copy the two files from `pet/` to:

```text
~/.codex/pets/ranran/
|-- pet.json
`-- spritesheet.png
```

After installation, open Codex:

1. Go to **Settings -> Personalization -> Pets**.
2. Click **Refresh**.
3. Select **Ranran**, then click **Wake Pet**.

## Uninstallation

Windows PowerShell:

```powershell
.\scripts\uninstall.ps1
```

macOS / Linux:

```sh
sh ./scripts/uninstall.sh
```

The uninstall script removes `pets/ranran` only after verifying that its manifest ID is `ranran`. After uninstalling, return to the pet settings and click **Refresh**.

## Spritesheet Specifications

- Spritesheet: `1536 x 1872` RGBA PNG
- Grid: `8 columns x 9 rows`
- Cell size: `192 x 208`
- Unused cells: fully transparent
- State order: `idle`, `jumping`, `waving`, `running`, `running-left`, `running-right`, `waiting`, `review`, `failed`

## License

The installation scripts and documentation are provided under the [MIT License](LICENSE). The character, artwork, and animation assets are not covered by the MIT License. See [LICENSE-ASSETS.md](LICENSE-ASSETS.md) for details.
