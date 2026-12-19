#!/data/data/com.termux/files/usr/bin/bash

set -eu

# ==================================================
# ZERTAL TERMINAL V4 INSTALLER
# VERSION: 4.0.3
# AUTHOR: AHURA | GOLD EDITION
# ==================================================

PROJECT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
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

clear
printf '%b\n' "$GOLD" '━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━' '          ZERTAL TERMINAL V4' '              INSTALLER' '━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━' "$RESET"
printf '%b\n' "${WHITE}Version : ${GOLD}4.0.3${RESET}" "${WHITE}Author  : ${GOLD}AHURA${RESET}" "${WHITE}Edition : ${GOLD}GOLD${RESET}"
echo

# Check required project files and Fish.
if [ ! -f "$FISH_SOURCE" ]; then
    printf '%b\n' "${RED}[ERROR] Zertalv4.fish not found: $FISH_SOURCE${RESET}"
    exit 1
fi

if [ ! -f "$LOGO_SOURCE" ]; then
    printf '%b\n' "${RED}[ERROR] assets/aosow.jpg not found: $LOGO_SOURCE${RESET}"
    exit 1
fi

if ! command -v fish >/dev/null 2>&1; then
    printf '%b\n' "${RED}[ERROR] Fish is not installed. No packages were installed.${RESET}"
    exit 1
fi

if ! fish -n "$FISH_SOURCE"; then
    printf '%b\n' "${RED}[ERROR] Fish syntax validation failed.${RESET}"
    exit 1
fi

if ! command -v chafa >/dev/null 2>&1; then
    printf '%b\n' "${GRAY}[WARNING] Chafa is not installed; logo display may be unavailable.${RESET}"
fi

# Back up .bashrc before changing it.
touch "$BASHRC"
BACKUP="$BASHRC.backup.$(date +%Y%m%d_%H%M%S).$$"
cp "$BASHRC" "$BACKUP"
printf '%b\n' "${GRAY}[BACKUP] $BACKUP${RESET}"

# Install V4 Fish configuration and logo.
mkdir -p "$ASSET_DIR"
cp "$FISH_SOURCE" "$FISH_TARGET"
cp "$LOGO_SOURCE" "$LOGO_TARGET"
printf '%b\n' "${GOLD}[OK]${RESET} Fish configuration copied." "${GOLD}[OK]${RESET} Logo copied." "${GOLD}[OK]${RESET} Fish syntax validation passed."

TEMP_CLEAN="$(mktemp)"
TEMP_FINAL="$(mktemp)"
cleanup() {
    rm -f "$TEMP_CLEAN" "$TEMP_FINAL"
}
trap cleanup EXIT HUP INT TERM

# Remove managed V2/V3/V4 startup blocks and the older unmarked V2 block.
# Conditions are deliberately kept on single lines for Android awk compatibility.
if ! awk '
{
    if ($0 == "# >>> ZERTAL TERMINAL V2 AUTO START >>>" || $0 == "# >>> ZERTAL TERMINAL V3 AUTO START >>>" || $0 == "# >>> ZERTAL TERMINAL V4 AUTO START >>>") {
        managed = 1
        next
    }

    if ($0 == "# <<< ZERTAL TERMINAL V2 AUTO START <<<" || $0 == "# <<< ZERTAL TERMINAL V3 AUTO START <<<" || $0 == "# <<< ZERTAL TERMINAL V4 AUTO START <<<") {
        managed = 0
        next
    }

    if (managed == 1) {
        next
    }

    if ($0 == "# ZERTAL_TERMINAL2_AUTO_START") {
        legacy = 1
        next
    }

    if (legacy == 1) {
        if ($0 ~ /^[[:space:]]*fi[[:space:]]*$/) {
            legacy = 0
        }
        next
    }

    print
}
' "$BASHRC" > "$TEMP_CLEAN"; then
    printf '%b\n' "${RED}[ERROR] Could not clean previous startup entries. .bashrc was not replaced.${RESET}"
    exit 1
fi

# Add V4 as the only active Zertal startup.
cat "$TEMP_CLEAN" > "$TEMP_FINAL"
cat >> "$TEMP_FINAL" <<'BLOCK'

# >>> ZERTAL TERMINAL V4 AUTO START >>>
if [ -t 0 ] && [ -z "${ZERTAL_V4_STARTED:-}" ] && [ -x "$PREFIX/bin/fish" ]; then
    export ZERTAL_V4_STARTED=1
    exec "$PREFIX/bin/fish" --init-command "source '$HOME/.config/fish/Zertalv4.fish'"
fi
# <<< ZERTAL TERMINAL V4 AUTO START <<<
BLOCK

mv "$TEMP_FINAL" "$BASHRC"

printf '\n%b\n' "$GOLD" '━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━' '       ZERTAL TERMINAL V4 INSTALLED' '━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━' "$RESET"
printf '%b\n' "${WHITE}Configuration:${RESET} $FISH_TARGET" "${WHITE}Logo:${RESET}          $LOGO_TARGET" "${WHITE}Startup:${RESET}       $BASHRC"
echo
echo "[OK] V2 startup removed."
echo "[OK] Previous V3/V4 startup entries removed."
echo "[OK] V4 is now the only active Zertal startup."
echo "[INFO] Backup: $BACKUP"
echo "[INFO] No packages were installed or downloaded."
echo
echo "Restart Termux to launch ZERTAL TERMINAL V4."
