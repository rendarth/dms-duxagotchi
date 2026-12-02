# Duxagotchi

A 1-bit desktop pet for [Dux Modular Shell (DMS)](https://github.com/duxlabs-dev/dux-shell) — feed it, scrub it, cuddle it, and let it roam and climb across your windows.

![Duxagotchi Screenshot](screenshot.png)

## Features

- **Bar widget & popout home:** Lives in your DankBar; left-click opens its home card, right-click gives it a quick pet.
- **Growth stages:** Progresses from Egg → Baby → Child → Teen → Adult (with a 1-bit Dux Labs penguin theme).
- **System-flavored needs:** Pending package updates (`checkupdates`) make it hungrier faster; orphaned packages (`pacman -Qdtq`) make it get dirty faster (degrades gracefully on non-Arch distros).
- **Desktop roaming:** Once it reaches Child stage, enable roaming in plugin settings to let it walk and climb across your screen.
- **Sound effects & notifications:** Optional `pw-play` sound effects and `dms notify` evolution announcements.

## Requirements

- DMS `>= 2.1.0`
- `pw-play` (`pipewire-audio`) for sound effects
- Optional (Arch-based distros): `pacman-contrib` (`checkupdates`) and `pacman`

## State & Settings

- Settings are managed through DMS Plugin Settings (`roamEnabled`, `roamScale`, `roamScreen`, `soundVolume`).
- Pet state is persisted at `~/.local/state/dms/plugins/duxagotchi_state.json`.

## Credits & License

Ported to Dux Modular Shell from [SLcode777/omagotchi](https://github.com/SLcode777/omagotchi) by **SLcode777**.  
See [CREDITS.md](CREDITS.md) for sound credits and [LICENSE](LICENSE) for license details.
