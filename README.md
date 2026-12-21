<div align="right">
  <img src="icon.png" width="112" alt="GTA Vice City app icon">
</div>

# GTA Vice City — TrimUI Smart Pro Port

**Play Grand Theft Auto: Vice City natively on your TrimUI Smart Pro — using your own PC game files and the open-source reVC engine.**

![Platform](https://img.shields.io/badge/Platform-TrimUI%20Smart%20Pro%20%7C%20CrossMix--OS-2ea043?style=flat-square)
![Engine](https://img.shields.io/badge/Engine-reVC%20%C2%B7%20native%20AArch64-f78166?style=flat-square)
![Game data](https://img.shields.io/badge/Game%20data-Not%20included-critical?style=flat-square)

> [!IMPORTANT]
> **This repository contains NO Grand Theft Auto: Vice City game files.**
> Game data (executables, `gta3.img`, audio, maps, cutscenes, …) is copyrighted and must come from **your own legally owned PC copy** of the game. This repo only ships the ready-to-use port: the engine binary, its bundled libraries, the smart launcher, settings and the small reVC replacement assets that the launcher installs for you.

---

## Overview

This is a ready-to-use port of **Grand Theft Auto: Vice City** for the **TrimUI Smart Pro** handheld running **CrossMix-OS**.

It runs the original PC game data through the open-source **reVC** engine, compiled **natively for the console's 64-bit ARM (AArch64) processor** — no Wine, no x86 emulation, no RetroArch core and no BIOS required.

The launcher takes care of everything else: it finds your Vice City folder on the SD card, backs up the few files it needs to replace, installs the reVC-compatible assets once, generates the engine configuration and starts the game.

---

## Screenshots

![GTA Vice City running on the TrimUI Smart Pro](screenshots/1.jpg)
![GTA Vice City running on the TrimUI Smart Pro](screenshots/2.jpg)
![GTA Vice City running on the TrimUI Smart Pro](screenshots/3.jpg)

---

## Features

- **Native AArch64 performance** — the reVC engine runs directly on the console's ARM64 CPU, no emulation layer.
- **Self-contained runtime** — all extra shared libraries (OpenAL Soft, mpg123, libstdc++, libgcc, ALSA/sndio shims, …) are bundled in `lib/` and loaded ahead of the system ones. Nothing to install on the firmware side.
- **Automatic game discovery** — finds `gta-vc.exe` anywhere in the usual SD card locations, or you can point it to the folder yourself with `GAME_DIR`.
- **Non-destructive one-time setup** — replaced game files are backed up to `reVC_original_backup/` inside your game folder; the patch is applied only once (`.revc_installed` marker).
- **Video & performance tuning without editing the engine** — resolution, draw distance, 30 FPS limiter and VSync are configured in plain-text `settings.cfg`.
- **On-screen resolution scaling** — render at `640x360`, `854x480` (default) or `1280x720` and let the console scale to its 1280×720 screen.
- **Gamepad-friendly** — works with the built-in controls; remap in-game once if the layout feels off, saved automatically in `reVC.ini`.
- **Optional custom controller mapping** — drop SDL GameControllerDB mappings into `controller_mapping.txt` if you want to override buttons at the SDL level.
- **Intro movies skipped** (`NoMovies = 1`), version text and trails disabled for a clean, fast handheld experience.
- **Simple text log** — every launch writes `log.txt` next to the app, so problems are easy to diagnose.
- **Multi-language text** — reVC text dictionaries included for English, French, German, Italian, Russian and Spanish.

---

## Requirements

| | |
|---|---|
| **Console** | TrimUI Smart Pro running **CrossMix-OS** (firmware provides SDL2 in `/usr/trimui/lib`) |
| **Game** | A legally owned PC copy of **Grand Theft Auto: Vice City** — the complete installed folder (~1.5 GB) containing `gta-vc.exe`, `models/`, `Audio/`, `data/`, … |
| **Storage** | microSD card used by the console; ~1.6 GB free for the game plus ~20 MB for this port |
| **Not needed** | BIOS files, RetroArch, PortMaster runtimes, Wine, emulators |

---

## Installation

### 1. Copy the app folder to the SD card

Put the contents of this repository into a folder named **`GTAViceCity`** inside `Apps/` on the console's SD card:

```
SDCARD/Apps/GTAViceCity/
├── bin/
├── gamefiles/
├── lib/
├── config.json
├── controller_mapping.txt
├── icon.png
├── launch.sh
├── settings.cfg
└── ...
```

You can get the files in either of these ways:

```sh
# Option A — clone straight to a folder with the correct name
git clone https://github.com/JangYeongSil69420/gta-vice-city-trimui-smart-pro.git GTAViceCity
```

Or on GitHub click **Code → Download ZIP**, extract it, and **rename** the extracted folder (`gta-vice-city-trimui-smart-pro-main`) to `GTAViceCity`.

> [!WARNING]
> **The app folder's name must not contain spaces.**
> The TrimUI MainUI builds its launch command from the folder name without quotes, so a folder such as `GTA Vice City` (with spaces) causes the console to show `LOADING` for a moment and drop straight back to the main menu — `launch.sh` never even starts and no `log.txt` is created.
> Use **`GTAViceCity`** (or any other space-free name). The name displayed in the Apps menu comes from `config.json`, so it still reads **“GTA Vice City”**.

### 2. Copy your own Vice City game folder to the SD card

Copy your PC installation folder — the one that directly contains `gta-vc.exe` — anywhere onto the SD card. A sensible place is:

```
SDCARD/Roms/PORTS/Grand Theft Auto Vice City/
```

Spaces in *this* folder's name are fine (the launcher quotes it correctly).

Example SD card layout:

```
SDCARD/
├── Apps/
│   └── GTAViceCity/                        ← this repository (NO SPACES in folder name)
│       ├── bin/reVC
│       ├── lib/
│       ├── gamefiles/
│       ├── launch.sh
│       └── ...
└── Roms/
    └── PORTS/
        └── Grand Theft Auto Vice City/     ← your own PC copy (spaces OK here)
            ├── gta-vc.exe
            ├── models/                     (gta3.img, gta3.dir, coll/, …)
            ├── data/
            ├── Audio/
            ├── TEXT/
            ├── anim/  Icons/  movies/  mp3/  mss/  skins/  txd/
            └── ...
```

> [!NOTE]
> `gta-vc.exe` is only used as a marker so the launcher can recognise your game folder — the original Windows executable is **not** run. The reVC engine does the running.

### 3. Launch from the Apps menu

On the console open **Apps → GTA Vice City**. That's it — no extra setup is required.

On the **first launch** the launcher automatically:

1. **Finds your game folder** by looking for `gta-vc.exe` (see [How the launcher finds your game](#how-the-launcher-finds-your-game) below).
2. **Installs the reVC replacement assets once.** Files in `gamefiles/` that would overwrite existing game files are first copied to `<game folder>/reVC_original_backup/`, then `gamefiles/` is copied into the game folder and a `.revc_installed` marker is written.
3. **Writes `reVC.ini`** in the game folder using your settings from `settings.cfg` (resolution, frame limiter, VSync, draw distance).
4. **Starts the engine** (`bin/reVC`) from inside the game folder with the bundled libraries from `lib/`.

Every launch is logged to `Apps/GTAViceCity/log.txt`. Later launches skip the install/copy steps and start the game directly.

---

## Controls

- **Menus and gameplay** use the TrimUI Smart Pro's built-in gamepad.
- **Default layout:** A = shoot, and A also starts side missions (taxi, police, ambulance, fire, pizza…) while you are in the right vehicle. **R1 shoots too.** The **D-pad walks and drives** just like the left stick.
- If the button layout doesn't feel right, remap it once inside the game:
  **Settings → Controller Setup → Re-define Controls → Joypad**.
  The game remembers your layout in `reVC.ini` inside the game folder.
- **Custom SDL mapping (optional):** `controller_mapping.txt` next to `launch.sh` can hold one or more SDL
  [GameControllerDB](https://github.com/mdqinc/SDL_GameControllerDB) mapping lines. Any non-comment, non-empty line is passed to the engine as `SDL_GAMECONTROLLERCONFIG`. The shipped file contains only comments, so the game's own controller setup is used by default.
- **Save games** are written by reVC into your game folder (its "user files" directory), alongside `reVC.ini`.

### Fixes in this build

- **Character centered:** the "mobile" colour filter no longer shifts the view - the engine now keeps its screen size in sync with the console's real 1280x720 framebuffer.
- **Shots hit the aiming circle:** the bullet ray is computed exactly from the crosshair position and the current projection.
- **Missions on A:** A starts side missions (taxi, police, ambulance, fire, pizza ...) in addition to shooting; **R1** shoots too.
- **D-pad moves:** the D-pad now walks and drives exactly like the left stick.
- **GLES mipmaps:** textures generate their mip chain on the GPU on GLES, avoiding corrupt/cropped mip levels.

---

## Configuration — `settings.cfg`

Edit `Apps/GTAViceCity/settings.cfg` with any text editor on the SD card (keep Unix/LF line endings). Defaults:

| Option | Default | Description |
|---|---|---|
| `RES` | `854x480` | Render resolution, scaled to the console's 1280×720 screen. `640x360` = fastest, `854x480` = balanced, `1280x720` = sharpest but slowest. |
| `DRAW_DISTANCE` | `1.0` | World draw distance: `0.925` (shortest, fastest) … `1.8` (longest, slowest). Lower is faster. |
| `FRAME_LIMITER` | `1` | `1` = cap at 30 FPS like the original console release; `0` = uncapped. |
| `VSYNC` | `1` | `1` = vertical sync on; `0` = off. |
| `GAME_DIR` | *(empty)* | Leave empty to auto-detect your game. Or set the full path of the folder that contains `gta-vc.exe`, e.g. `GAME_DIR=/mnt/SDCARD/Roms/PORTS/Vice City`. |

Details:

- The launcher reads `settings.cfg`, then on every run it updates `Width` / `Height` in `<game folder>/reVC.ini` from `RES`, so resolution changes apply on the next launch.
- `DRAW_DISTANCE`, `FRAME_LIMITER` and `VSYNC` are written into `reVC.ini` when that file is first created. To apply changes to those three later, **delete `reVC.ini` in your game folder** once — the launcher recreates it from `settings.cfg` on the next launch. (Note: in-game remapped controls are also stored in `reVC.ini`, so you would need to redo the controller setup afterwards.)
- You can also fine-tune `reVC.ini` directly; it is the engine's own settings file (`[VideoMode]`, `[Graphics]`, `[Display]`, `[General]`).

---

## How the launcher finds your game

`launch.sh` checks these in order and uses the first folder containing `gta-vc.exe`:

1. `GAME_DIR` from `settings.cfg`
2. The path saved from the previous launch in `Apps/GTAViceCity/game_path.txt`
3. Auto-scan of: `Apps/GTAViceCity/game/`, `SDCARD/Roms/PORTS/`, `SDCARD/Roms/WINDOWS/`, `SDCARD/Roms/`, `SDCARD/`, and `/mnt/UDISK/` (up to 5 folders deep)

If nothing is found, the launcher stops and writes `ERROR: gta-vc.exe not found …` to `log.txt`.

---

## Project Structure

```
GTAViceCity/
├── bin/
│   └── reVC                        # Native AArch64 reVC engine (ELF, ~6.5 MB)
├── lib/                            # Bundled AArch64 runtime libraries (loaded via LD_LIBRARY_PATH)
│   ├── libopenal.so.1              #   OpenAL Soft — 3D audio / music
│   ├── libmpg123.so.0              #   MP3 decoder for radio stations
│   ├── libstdc++.so.6              #   C++ runtime
│   ├── libgcc_s.so.1               #   GCC runtime
│   ├── libasound.so.2              #   ALSA library
│   ├── libbsd.so.0                 #   BSD compatibility helpers
│   └── libsndio.so.7.0             #   sndio audio library
├── gamefiles/                      # Small reVC replacement assets, installed once into your game folder
│   ├── data/freeroam_miami.scm     #   reVC free-roam script
│   ├── models/                     #   reVC fonts, front-end, HUD, particle, generic & button textures (.txd)
│   │   ├── fonts_r.txd
│   │   ├── frontend_ds2.txd  frontend_ds3.txd  frontend_ds4.txd
│   │   ├── frontend_x360.txd  frontend_xone.txd
│   │   ├── generic.txd  particle.txd
│   │   └── ps3btns.txd  x360btns.txd
│   └── TEXT/                       #   reVC text dictionaries (.gxt)
│       └── american.gxt  french.gxt  german.gxt  italian.gxt  russian.gxt  spanish.gxt
├── launch.sh                       # Smart launcher: find game → install patch once → write INI → run engine
├── settings.cfg                    # User-tunable resolution / draw distance / frame limiter / VSync / GAME_DIR
├── controller_mapping.txt          # Optional SDL GameControllerDB mapping (comments only by default)
├── config.json                     # TrimUI MainUI app manifest (label "GTA Vice City", icon, launch.sh)
├── icon.png                        # App icon shown in the Apps menu
├── README.md                       # This file
└── README.txt                      # Short text version of this guide (handy on the console)
```

### What happens at launch

```
MainUI (Apps → GTA Vice City)
        │
        ▼
launch.sh
 ├─ 1. read settings.cfg
 ├─ 2. locate gta-vc.exe  →  save game_path.txt
 ├─ 3. first run only: back up replaced files → reVC_original_backup/
 │                       copy gamefiles/ → game folder → .revc_installed
 ├─ 4. write / update reVC.ini (resolution, limiter, VSync, draw distance)
 ├─ 5. export LD_LIBRARY_PATH=./lib + SDL_GAMECONTROLLERCONFIG (if set)
 └─ 6. cd <game folder> && bin/reVC
```

---

## Troubleshooting

### The app flashes `LOADING` and returns to the main menu

Almost always the **app folder name contains a space** (for example `GTA Vice City`). Rename the folder on the SD card to `GTAViceCity` — no spaces — then safely eject the card, reinsert it, **reboot the console** (the Apps list is rescanned at boot) and launch again. If it still fails, check whether `SDCARD/Apps/GTAViceCity/log.txt` exists and what it says.

### `log.txt` says `ERROR: gta-vc.exe not found`

- Your game folder isn't in one of the scanned locations, or `gta-vc.exe` isn't directly at the top level of the folder you copied (for example an extra nested folder from extracting an archive). Move the folder so `gta-vc.exe` is directly inside it, and place it under `SDCARD/Roms/PORTS/` or anywhere else convenient on the SD card.
- Or set the exact path in `settings.cfg`:
  `GAME_DIR=/mnt/SDCARD/Roms/PORTS/Grand Theft Auto Vice City`
- If you moved the game folder, delete `Apps/GTAViceCity/game_path.txt` so the launcher scans again. (`GAME_DIR` takes priority over the saved path.)

### The game exits or crashes right after `Starting reVC …`

Open `Apps/GTAViceCity/log.txt` — the engine's exit code is at the end. The usual cause is an incomplete game folder: reVC needs the full original PC installation, including `models/gta3.img`, `models/gta3.dir`, `models/coll/`, `models/generic.txd`, `models/particle.txd`, `data/`, `Audio/`, `TEXT/`, `anim/`, `txd/`, `skins/`, `movies/`, `mp3/` and `Icons/`. Re-copy the complete folder from your PC.

### Choppy or low frame rate

Edit `settings.cfg` and try, in order:

1. `RES=640x360` (applies on the next launch automatically)
2. Delete `reVC.ini` in the game folder, then set `DRAW_DISTANCE=1.0` or lower (minimum `0.925`) and `FRAME_LIMITER=1`, `VSYNC=1` in `settings.cfg`, and launch again.

### No sound

Check the console's volume first. The engine outputs audio through the bundled OpenAL Soft (`libopenal.so.1`). If the game stays silent, include the last lines of `log.txt` in a bug report.

### Buttons feel wrong or don't respond

In game: **Settings → Controller Setup → Re-define Controls → Joypad**. Your layout is stored in `reVC.ini` and reused on future launches.

### Restoring your original files / starting over

| Goal | What to do |
|---|---|
| Restore the files replaced by the patch | Copy everything from `<game folder>/reVC_original_backup/` back into `<game folder>/`, overwriting the patched files. |
| Re-install the patch from `gamefiles/` | Delete `<game folder>/.revc_installed`, then launch again. |
| Force game folder re-detection | Delete `Apps/GTAViceCity/game_path.txt` (and clear `GAME_DIR` if you set it). |
| Reset engine settings | Delete `<game folder>/reVC.ini`; it is regenerated from `settings.cfg` on the next launch. |
| Completely remove the port | Delete `Apps/GTAViceCity/` from the SD card. Optionally restore `reVC_original_backup/` and remove `reVC.ini`, `.revc_installed` and `reVC_original_backup/` from your game folder. |

---

## Credits

- **reVC / re3** — the open-source reverse-engineered Grand Theft Auto III / Vice City engine by the re3 project (aap, Fire_Head, erorcun, Nick007J, Serge and many contributors). This port uses the reVC (`miami`) engine; build paths in the binary reference [Cai1Hsu's re3 fork](https://github.com/Cai1Hsu/re3).
- **SDL2** — windowing, input and OpenGL context.
- **OpenAL Soft** — 3D audio and music playback (`libopenal.so.1`).
- **mpg123** — MP3 decoding for the radio stations.
- **libsndio, ALSA (`libasound`), libbsd, libstdc++, libgcc** — bundled runtime libraries.
- **Rockstar North / Rockstar Games** — the original *Grand Theft Auto: Vice City*.

This repository hosts the ready-to-play port package (binary, libraries, launcher and settings). It does not include the engine's source code — see the upstream re3/reVC project and its community forks for source.

---

## Legal & Disclaimer

- **No game files are included or distributed here.** This repository contains only the port's own launcher, configuration, compiled open-source reVC engine, runtime libraries and small reVC replacement assets (`gamefiles/`).
- You **must** own a legitimate PC copy of *Grand Theft Auto: Vice City* to use this port. Do not download the game from unofficial sources.
- This is an unofficial, fan-made community port. It is **not affiliated with, endorsed by, or sponsored by** Rockstar Games or Take-Two Interactive. *Grand Theft Auto* and *Vice City* are trademarks of Take-Two Interactive.
- The re3/reVC code is intended for educational, documentation and modding purposes; please respect its authors' wishes and the rights of the game's copyright holders.
- Back up your game folder before use. This port is provided **as is**, without warranty of any kind — use it at your own risk.

---

*If this port works for you, enjoy the ride through 1986 Miami — and if something breaks, open an issue with your `Apps/GTAViceCity/log.txt` attached.*
