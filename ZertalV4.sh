#!/data/data/com.termux/files/usr/bin/bash

set -eu

# ==================================================
# ZERTAL TERMINAL V4 INSTALLER
# VERSION 4.0.3
# AUTHOR: AHURA
# EDITION: GOLD
# ==================================================

PROJECT_DIR="$(cd "$(dirname "$0")" && pwd)"

FISH_SOURCE="$PROJECT_DIR/Zertalv4.fish"
LOGO_SOURCE="$PROJECT_DIR/assets/aosow.jpg"

CONFIG_DIR="$HOME/.config/fish"
ASSET_DIR="$CONFIG_DIR/assets"

FISH_TARGET="$CONFIG_DIR/Zertalv4.fish"
LOGO_TARGET="$ASSET_DIR/logo-v4.jpg"

BASHRC="$HOME/.bashrc"

GOLD='\033[1;33m'
WHITE='\033[1;37m'
RED='\033[1;31m'
GRAY='\033[90m'
RESET='\033[0m'

# ---------------- HEADER ----------------

clear

echo -e "${GOLD}"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "          ZERTAL TERMINAL V4"
echo "              INSTALLER"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo -e "${RESET}"

echo -e "${WHITE}Version : ${GOLD}4.0.3${RESET}"
echo -e "${WHITE}Author  : ${GOLD}AHURA${RESET}"
echo -e "${WHITE}Edition : ${GOLD}GOLD${RESET}"
echo

# ---------------- CHECK FILES ----------------

if [ ! -f "$FISH_SOURCE" ]; then
    echo -e "${RED}[ERROR] Zertalv4.fish not found.${RESET}"
    exit 1
fi

if [ ! -f "$LOGO_SOURCE" ]; then
    echo -e "${RED}[ERROR] assets/aosow.jpg not found.${RESET}"
    exit 1
fi

if ! command -v fish >/dev/null 2>&1; then
    echo -e "${RED}[ERROR] Fish is not installed.${RESET}"
    exit 1
fi

# ---------------- VALIDATE FISH ----------------

if ! fish -n "$FISH_SOURCE"; then
    echo -e "${RED}[ERROR] Fish syntax validation failed.${RESET}"
    exit 1
fi

# ---------------- BACKUP ----------------

touch "$BASHRC"

BACKUP="$BASHRC.backup.$(date +%Y%m%d_%H%M%S)"
cp "$BASHRC" "$BACKUP"

echo -e "${GRAY}[BACKUP] $BACKUP${RESET}"

# ---------------- INSTALL FILES ----------------

mkdir -p "$ASSET_DIR"

cp "$FISH_SOURCE" "$FISH_TARGET"
cp "$LOGO_SOURCE" "$LOGO_TARGET"

echo -e "${GOLD}[OK]${RESET} Fish configuration copied."
echo -e "${GOLD}[OK]${RESET} Logo copied."
echo -e "${GOLD}[OK]${RESET} Fish syntax validation passed."

# ---------------- TEMP FILES ----------------

TEMP_CLEAN="$(mktemp)"
TEMP_FINAL="$(mktemp)"

cleanup() {
    rm -f "$TEMP_CLEAN" "$TEMP_FINAL"
}

trap cleanup EXIT

# ---------------- REMOVE OLD STARTUPS ----------------

awk '
{
    if (
        $0 == "# >>> ZERTAL TERMINAL V2 AUTO START >>>" ||
        $0 == "# >>> ZERTAL TERMINAL V3 AUTO START >>>" ||
        $0 == "# >>> ZERTAL TERMINAL V4 AUTO START >>>"
    ) {
        managed = 1
        next
    }

    if (
        $0 == "# <<< ZERTAL TERMINAL V2 AUTO START <<<" ||
        $0 == "# <<< ZERTAL TERMINAL V3 AUTO START <<<" ||
        $0 == "# <<< ZERTAL TERMINAL V4 AUTO START <<<"
    ) {
        managed = 0
        next
    }

    if (managed) {
        next
    }

    if ($0 == "# ZERTAL_TERMINAL2_AUTO_START") {
        legacy = 1
        next
    }

    if (legacy) {
        if ($0 == "fi" || $0 == "  fi") {
            legacy = 0
        }
        next
    }

    print
}
' "$BASHRC" > "$TEMP_CLEAN"

# ---------------- ACTIVATE V4 ONLY ----------------

cat "$TEMP_CLEAN" > "$TEMP_FINAL"

cat >> "$TEMP_FINAL" <<'BLOCK'

# >>> ZERTAL TERMINAL V4 AUTO START >>>
if [ -t 0 ] && [ -z "${ZERTAL_V4_STARTED:-}" ] && [ -x "$PREFIX/bin/fish" ]; then
    export ZERTAL_V4_STARTED=1
    exec "$PREFIX/bin/fish" --init-command "source '$HOME/.config/fish/Zertalv4.fish'"
fi
# <<< ZERTAL TERMINAL V4 AUTO START <<<
BLOCK

# ---------------- APPLY ----------------

mv "$TEMP_FINAL" "$BASHRC"

# ---------------- FINISH ----------------

echo
echo -e "${GOLD}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${RESET}"
echo -e "${GOLD}       ZERTAL TERMINAL V4 INSTALLED${RESET}"
echo -e "${GOLD}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${RESET}"

echo
echo -e "${WHITE}Configuration:${RESET} $FISH_TARGET"
echo -e "${WHITE}Logo:${RESET}          $LOGO_TARGET"
echo -e "${WHITE}Startup:${RESET}       $BASHRC"
echo
echo -e "${GOLD}[OK]${RESET} V2 startup removed."
echo -e "${GOLD}[OK]${RESET} V3 startup removed."
echo -e "${GOLD}[OK]${RESET} V4 startup configured."
echo -e "${GOLD}[OK]${RESET} Previous startup flow replaced."
echo
echo -e "${GRAY}No packages were installed or downloaded.${RESET}"
echo
echo -e "${GOLD}Restart Termux to launch ZERTAL TERMINAL V4.${RESET}"
echo
