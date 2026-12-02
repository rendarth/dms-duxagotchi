# Duxagotchi

A 1-bit desktop pet for [DankMaterialShell (DMS)](https://github.com/AvengeMedia/DankMaterialShell), ported from Omagotchi by SLcode777.

Feed it, scrub it, cuddle it, and send it out to roam your desktop.

## Features

- **Bar widget & popout**: Lives in DankBar; left-click opens the care panel, right-click gives a quick pet on the head.
- **Persistent daemon**: Runs as a DMS composite plugin (`daemon` + `dankbar-widget`), so the pet continues aging even if you remove the bar widget.
- **Desktop roaming**: Sends the pet out onto a click-through overlay to wander the bottom edge of your screen, play with a ball, and nap.
  - **Window climbing (MangoWM only)**: Uses DMS's `MangoService` window geometry to climb up window sides and walk along their tops. On other compositors (`niri`, `hyprland`, `sway`, `labwc`, `miracle`), the pet walks the screen floor.
- **System-aware needs (Arch Linux)**: Every 30 minutes, runs `checkupdates` (from `pacman-contrib`, which syncs a temporary copy of repo databases from your configured mirrors) to check pending updates and `pacman -Qdtq` to check orphaned packages. On non-Arch systems, these checks are skipped and the pet's needs still work normally.

## Requirements

- DankMaterialShell `>= 2.1.0`
- `pw-play` (PipeWire) for sound effects
- Optional (Arch Linux): `pacman-contrib` (`checkupdates`) and `pacman` for pending-update and orphan effects

## Installation

Install from the DMS Plugin Registry in DMS Settings -> Plugins, or manually clone into your DMS plugins directory:

```bash
git clone https://github.com/rendarth/dms-duxagotchi ~/.config/DankMaterialShell/plugins/duxagotchi
```

Then enable **Duxagotchi** in DMS Settings -> Plugins and add the widget to DankBar.

### Removal

Disable and uninstall **Duxagotchi** from DMS Settings -> Plugins, or remove `~/.config/DankMaterialShell/plugins/duxagotchi`.

## Commands executed

The daemon (`DuxagotchiDaemon.qml`) invokes:

- `checkupdates` — checks pending official Arch updates every 30 minutes (downloads repo databases into a temporary directory via `pacman-contrib`)
- `pacman -Qdtq` — checks orphaned packages (Arch Linux)
- `pw-play` — plays sound effects from `sounds/`
- `dms notify` — sends desktop notifications for pet events

## State and settings

- **Pet state**: Saved via DMS `PluginService.savePluginState` at `~/.local/state/dms/plugins/duxagotchi_state.json`.
- **Plugin settings**: Saved via DMS `PluginService.savePluginData` (sound volume, roaming screen preference, etc.).

## Credits

See [CREDITS.md](CREDITS.md) for sound effect licenses and attributions.
