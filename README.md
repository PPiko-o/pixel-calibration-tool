# Pixel Calibration Tool

A lightweight AutoHotkey v2 script for pinpointing exact screen pixel coordinates and colors — useful for UI automation, pixel-based detection scripts, color picking, and general screen calibration work.

## Features

- **Magnified live view**: press `F2` to toggle a zoomed-in window that follows your cursor, showing a high-res magnified capture of the screen around it.
- **Exact pixel targeting**: Captures are aligned so the cursor's exact pixel is highlighted with a single-cell crosshair — no more guessing between adjacent pixels.
- **Live coordinates + color**: Displays the cursor's `(x, y)` position and the pixel's hex color, styled in that pixel's actual color.
- **Slow-mo cursor**: Automatically reduces mouse speed while active, making it much easier to land on a single pixel precisely.
- **Smart positioning**: The zoom window appears above the cursor by default, falling back below if too close to the top of the screen.

## Requirements

- [AutoHotkey v2.0](https://www.autohotkey.com/)
- Windows

## Usage

1. Run `PixelZoom.ahk` (requires AutoHotkey v2 installed).
2. Press `F2` to toggle the magnifier on/off.
3. Move your mouse over the pixel you want to inspect — the window shows the magnified view, coordinates, and hex color live.
4. Press `Esc` to exit the script.

## Configuration

Open `PixelZoom.ahk` and adjust the constants at the top:

| Variable | Description | Default |
|---|---|---|
| `zoomFactor` | Magnification level (how large each pixel renders) | `16` |
| `captureSize` | Number of screen pixels captured around the cursor (must be **odd** so the cursor pixel lands exactly on a center cell) | `21` |
| `slowMouseSpeed` | Windows mouse speed (1–20) while the tool is active | `3` |

## Why this exists

Built to make precise pixel calibration painless — when you need exact coordinates and colors for a script and being off by even a pixel causes problems, this tool lets you hover the exact spot you need and read back its precise position and color instantly.

## License

MIT — see [LICENSE](LICENSE).
# Pixel Calibration Tool

A lightweight AutoHotkey v2 script for pinpointing exact screen pixel coordinates and colors — built for calibrating pixels and the hex code if needed

## Features

- **Magnified live view**: press `F2` to toggle a zoomed-in window that follows your cursor, showing a high-res magnified capture of the screen around it.
- **Exact pixel targeting**: Captures are aligned so the cursor's exact pixel is highlighted with a single-cell crosshair — no more guessing between adjacent pixels.
- **Live coordinates + color**: Displays the cursor's `(x, y)` position and the pixel's hex color, styled in that pixel's actual color.
- **Slow-mo cursor**: Automatically reduces mouse speed while active, making it much easier to land on a single pixel precisely.
- **Smart positioning**: The zoom window appears above the cursor by default, falling back below if too close to the top of the screen.

## Requirements

- [AutoHotkey v2.0](https://www.autohotkey.com/)
- Windows

## Usage

1. Run `PixelZoom.ahk` (requires AutoHotkey v2 installed).
2. Press `F2` to toggle the magnifier on/off.
3. Move your mouse over the pixel you want to inspect — the window shows the magnified view, coordinates, and hex color live.
4. Press `Esc` to exit the script.

## Configuration

Open `PixelZoom.ahk` and adjust the constants at the top:

| Variable | Description | Default |
|---|---|---|
| `zoomFactor` | Magnification level (how large each pixel renders) | `16` |
| `captureSize` | Number of screen pixels captured around the cursor (must be **odd** so the cursor pixel lands exactly on a center cell) | `21` |
| `slowMouseSpeed` | Windows mouse speed (1–20) while the tool is active | `3` |

## Why this exists

Originally built to calibrate coordinates for pixel-based state detection (e.g. ability cooldown icons in a game macro), where being off by even a couple pixels can cause misreads. This tool makes it trivial to hover the exact pixel you need and read back its precise coordinates and color.

## License

MIT — see [LICENSE](LICENSE).
