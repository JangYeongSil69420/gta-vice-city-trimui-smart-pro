#!/bin/sh
# GTA Vice City launcher (reVC native engine) for TrimUI Smart Pro / CrossMix-OS
# Finds your PC game folder (the one with gta-vc.exe), installs the engine patch files once, then starts the game.

APPDIR="$(cd "$(dirname "$0")" && pwd)"
LOG="$APPDIR/log.txt"
exec >"$LOG" 2>&1
echo "== GTA Vice City launcher  $(date 2>/dev/null)"

# ---- user settings (edit settings.cfg) ----
RES=854x480
DRAW_DISTANCE=1.0
FRAME_LIMITER=1
VSYNC=1
GAME_DIR=
[ -f "$APPDIR/settings.cfg" ] && . "$APPDIR/settings.cfg"

# ---- 1. find the game folder ----
is_game_dir() { [ -n "$1" ] && [ -d "$1" ] && [ -n "$(find "$1" -maxdepth 1 -iname 'gta-vc.exe' 2>/dev/null | head -1)" ]; }

GAMEDIR=""
if is_game_dir "$GAME_DIR"; then GAMEDIR="$GAME_DIR"; fi
if [ -z "$GAMEDIR" ] && [ -f "$APPDIR/game_path.txt" ]; then
	p="$(head -1 "$APPDIR/game_path.txt" | tr -d '\r')"
	is_game_dir "$p" && GAMEDIR="$p"
fi
if [ -z "$GAMEDIR" ]; then
	for root in "$APPDIR/game" /mnt/SDCARD/Roms/PORTS /mnt/SDCARD/Roms/WINDOWS /mnt/SDCARD/Roms /mnt/SDCARD /mnt/UDISK; do
		[ -d "$root" ] || continue
		hit="$(find "$root" -maxdepth 5 -iname 'gta-vc.exe' 2>/dev/null | head -1)"
		if [ -n "$hit" ]; then GAMEDIR="$(dirname "$hit")"; break; fi
	done
fi
if [ -z "$GAMEDIR" ]; then
	echo "ERROR: gta-vc.exe not found. Copy your Vice City folder to the SD card (anywhere) and launch again."
	exit 1
fi
echo "Game folder: $GAMEDIR"
echo "$GAMEDIR" > "$APPDIR/game_path.txt"

# ---- 2. one-time install of the reVC patch files (originals are backed up) ----
MARK="$GAMEDIR/.revc_installed"
if [ ! -f "$MARK" ]; then
	echo "Installing reVC files..."
	BK="$GAMEDIR/reVC_original_backup"
	mkdir -p "$BK"
	( cd "$APPDIR/gamefiles" && find . -type f ) | while read -r f; do
		if [ -e "$GAMEDIR/$f" ]; then
			mkdir -p "$BK/$(dirname "$f")"
			cp -p "$GAMEDIR/$f" "$BK/$f"
		fi
	done
	cp -r "$APPDIR/gamefiles/." "$GAMEDIR/" && echo ok > "$MARK"
fi

# ---- 3. settings file for the engine ----
W="${RES%x*}"; H="${RES#*x}"
INI="$GAMEDIR/reVC.ini"
if [ ! -f "$INI" ]; then
	cat > "$INI" <<INIEOF
[VideoMode]
Width = $W
Height = $H
Depth = 32

[Graphics]
FrameLimiter = $FRAME_LIMITER
VSync = $VSYNC
Trails = 0

[Display]
DrawDistance = $DRAW_DISTANCE

[General]
DrawVersionText = 0
NoMovies = 1
INIEOF
else
	sed -i "s/^Width *=.*/Width = $W/; s/^Height *=.*/Height = $H/" "$INI"
fi

# ---- 4. environment ----
export LD_LIBRARY_PATH="${LD_LIBRARY_PATH:+$LD_LIBRARY_PATH:}$APPDIR/lib"
export REVC_RES="$RES"
if [ -f "$APPDIR/controller_mapping.txt" ]; then
	m="$(grep -v '^#' "$APPDIR/controller_mapping.txt" | grep -v '^[[:space:]]*$')"
	[ -n "$m" ] && export SDL_GAMECONTROLLERCONFIG="$m"
fi

# ---- 5. go ----
cd "$GAMEDIR" || exit 1
chmod +x "$APPDIR/bin/reVC" 2>/dev/null
echo "Starting reVC at $RES"
"$APPDIR/bin/reVC"
echo "reVC exited with code $?"
