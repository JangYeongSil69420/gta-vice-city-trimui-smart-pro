GTA VICE CITY for TrimUI Smart Pro (CrossMix-OS)
================================================
Runs the original Vice City from YOUR OWN PC game files, using the open-source reVC engine
compiled natively for the console's ARM chip (no Wine, no emulation).
The game's .exe is only used to find your game folder - the engine itself does the running.

INSTALL
1. Copy the folder "GTAViceCity" (this folder) to  SDCARD/Apps/  on the console's SD card.
   IMPORTANT: keep the folder name "GTAViceCity" with NO SPACES.
   The TrimUI Apps menu builds its launch command from the folder name without quotes,
   so a folder name containing a space (like "GTA Vice City") makes the menu show LOADING
   and drop straight back to the main screen without ever running launch.sh.
   The name shown in the menu comes from "label" in config.json, so it still reads
   "GTA Vice City".
2. Copy your PC Vice City folder (the one containing gta-vc.exe, models, data, audio ...)
   anywhere on the SD card, e.g.  SDCARD/Roms/PORTS/Vice City/
3. On the console open Apps > GTA Vice City.  It finds gta-vc.exe by itself.
   First launch copies a few small engine files into your game folder
   (your originals are saved in the "reVC_original_backup" folder there).

CONTROLS
Menus and gameplay use the built-in pad.
  A     shoot, and start side missions (taxi, police, ambulance, fire, pizza ...)
  R1    shoot as well
  D-pad walk / drive, same as the left stick
If buttons feel wrong, set them once in the game:
  Settings > Controller Setup > Re-define Controls (use the Joypad option).
The game remembers it in reVC.ini.

SPEED SETTINGS  (edit settings.cfg with any text editor)
  RES=854x480      lower (640x360) = faster, higher (1280x720) = sharper but slower
  DRAW_DISTANCE    lower = faster
  FRAME_LIMITER=1  30 FPS cap like the original

IF SOMETHING GOES WRONG
Open log.txt in this folder after a failed launch and send it to whoever is helping you.
Common causes: game folder not found (set GAME_DIR in settings.cfg), or the first launch
needs the original game files to be complete (models/gta3.img, audio, data ...).

NOTES
- Built from the re3/reVC source and a small SDL2 adapter written for this console.
- Needs the original game files; none are included.
