
#!/data/data/com.termux/files/usr/bin/bash

# ==========================================================
# ZERTAL TERMINAL V4.0.3
# INSTALLER | GOLD EDITION
# AHURA
# ==========================================================

VERSION="4.0.3"
PROJECT_DIR="$(cd "$(dirname "$0")" 2>/dev/null && pwd)"
FISH_SOURCE="$PROJECT_DIR/Zertalv4.fish"
ASSET_SOURCE="$PROJECT_DIR/assets/aosow.jpg"

CONFIG_DIR="$HOME/.config/fish"
ASSET_DIR="$CONFIG_DIR/assets"
FISH_TARGET="$CONFIG_DIR/Zertalv4.fish"
LOGO_TARGET="$ASSET_DIR/logo-v4.jpg"
BASHRC="$HOME/.bashrc"

START_MARKER="# >>> ZERTAL TERMINAL V4 AUTO START >>>"
END_MARKER="# <<< ZERTAL TERMINAL V4 AUTO START <<<"

# -------------------- COLORS --------------------

GOLD='\033[1;33m'
WHITE='\033[1;37m'
RED='\033[1;31m'
GRAY='\033[90m'
RESET='\033[0m'

# -------------------- HEADER --------------------

clear

echo -e "${GOLD}"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "          ZERTAL TERMINAL V4"
echo "              INSTALLER"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo -e "${RESET}"

echo -e "${WHITE}Version : ${GOLD}$VERSION${RESET}"
echo -e "${WHITE}Author  : ${GOLD}AHURA${RESET}"
echo -e "${WHITE}Edition : ${GOLD}GOLD${RESET}"
echo

# -------------------- CHECK FILES --------------------

if [ ! -f "$FISH_SOURCE" ]; then
    echo -e "${RED}[ERROR] Zertalv4.fish not found.${RESET}"
    echo "Expected: $FISH_SOURCE"
    exit 1
fi

if [ ! -f "$ASSET_SOURCE" ]; then
    echo -e "${RED}[ERROR] assets/aosow.jpg not found.${RESET}"
    echo "Place the logo inside the assets folder."
    exit 1
fi

# -------------------- CHECK DEPENDENCIES --------------------

if ! command -v fish >/dev/null 2>&1; then
    echo -e "${RED}[ERROR] Fish shell is not installed.${RESET}"
    echo "Install Fish manually before running this installer."
    exit 1
fi

if ! command -v chafa >/dev/null 2>&1; then
    echo -e "${GRAY}[WARNING] Chafa is not installed.${RESET}"
    echo "The logo cannot be displayed until Chafa is available."
fi

# -------------------- BACKUP --------------------

if [ -f "$BASHRC" ]; then
    BACKUP="$BASHRC.backup.$(date +%Y%m%d_%H%M%S)"
    cp "$BASHRC" "$BACKUP"
    echo -e "${GRAY}[BACKUP] $BACKUP${RESET}"
fi

# -------------------- CREATE DIRECTORIES --------------------

mkdir -p "$CONFIG_DIR"
mkdir -p "$ASSET_DIR"

# -------------------- COPY FILES --------------------

cp "$FISH_SOURCE" "$FISH_TARGET"
cp "$ASSET_SOURCE" "$LOGO_TARGET"

echo -e "${GOLD}[OK]${RESET} Fish configuration copied."
echo -e "${GOLD}[OK]${RESET} Logo copied."

# -------------------- VALIDATE FISH SOURCE --------------------

if ! fish -n "$FISH_TARGET"; then
    echo -e "${RED}[ERROR] Fish syntax validation failed.${RESET}"
    echo "The installed configuration may need correction."
    exit 1
fi

echo -e "${GOLD}[OK]${RESET} Fish syntax validation passed."

# -------------------- UPDATE BASHRC --------------------

touch "$BASHRC"

TEMP_BASHRC="$(mktemp)"

if grep -Fq "$START_MARKER" "$BASHRC"; then
    awk -v start="$START_MARKER" -v finish="$END_MARKER" '
        $0 == start { inside=1; next }
        $0 == finish { inside=0; next }
        !inside { print }
    ' "$BASHRC" > "$TEMP_BASHRC"
else
    cp "$BASHRC" "$TEMP_BASHRC"
fi

cat >> "$TEMP_BASHRC" <<'EOF'

# >>> ZERTAL TERMINAL V4 AUTO START >>>
if [ -t 0 ] && [ -z "${ZERTAL_V4_STARTED:-}" ] && command -v fish >/dev/null 2>&1; then
    export ZERTAL_V4_STARTED=1
    exec fish --init-command "source '$HOME/.config/fish/Zertalv4.fish'"
fi
# <<< ZERTAL TERMINAL V4 AUTO START <<<
EOF

mv "$TEMP_BASHRC" "$BASHRC"

# -------------------- FINISH --------------------

echo
echo -e "${GOLD}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${RESET}"
echo -e "${GOLD}       ZERTAL TERMINAL V4 INSTALLED${RESET}"
echo -e "${GOLD}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${RESET}"

echo
echo -e "${WHITE}Configuration:${RESET} $FISH_TARGET"
echo -e "${WHITE}Logo:${RESET}          $LOGO_TARGET"
echo -e "${WHITE}Startup:${RESET}       $BASHRC"
echo

echo -e "${GRAY}No packages were installed or downloaded.${RESET}"
echo -e "${GOLD}Restart Termux to launch ZERTAL TERMINAL V4.${RESET}"
echo
