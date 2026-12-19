
# ==========================================================
# ZERTAL TERMINAL V4.0.3
# GOLD EDITION | AHURA
# ==========================================================

# -------------------- COLORS --------------------

set -g Z_GOLD (set_color --bold yellow)
set -g Z_WHITE (set_color --bold white)
set -g Z_DIM (set_color brblack)
set -g Z_RESET (set_color normal)

# -------------------- MATRIX INTRO --------------------

function zertal_matrix
    set -l width (tput cols 2>/dev/null)
    test -n "$width"; or set width 80
    test "$width" -gt 100; and set width 100

    clear
    set_color red

    for frame in (seq 1 12)
        for row in (seq 1 8)
            set -l line ""

            for col in (seq 1 $width)
                set line "$line"(random 0 1)
            end

            printf '%s\n' "$line"
        end

        sleep 0.045
        printf '\033[8A'
    end

    set_color normal
    sleep 0.25
    clear
end

# -------------------- BATTERY --------------------

function zertal_get_battery
    set -l battery_path /sys/class/power_supply/battery/capacity

    if test -r "$battery_path"
        set -l value (string trim (cat "$battery_path" 2>/dev/null))

        if string match -rq '^[0-9]+$' -- "$value"
            echo "$value"
            return
        end
    end

    echo "N/A"
end

# -------------------- STORAGE --------------------

function zertal_get_storage
    df -k "$HOME" 2>/dev/null | tail -n 1 | awk '{
        gsub(/%/, "", $5)
        print $5, $2, $3, $4
    }'
end

# -------------------- PROGRESS BAR --------------------

function zertal_bar
    set -l value "$argv[1]"
    set -l width 20

    if not string match -rq '^[0-9]+$' -- "$value"
        set_color brblack
        printf 'N/A'
        set_color normal
        return
    end

    set -l filled (math "round($value * $width / 100)")
    set -l empty (math "$width - $filled")

    test $filled -lt 0; and set filled 0
    test $filled -gt $width; and set filled $width

    set_color --bold yellow
    printf '%s' (string repeat -n $filled '━')

    set_color brblack
    printf '%s' (string repeat -n $empty '━')

    set_color --bold yellow
    printf ' %s%%' "$value"

    set_color normal
end

# -------------------- INFORMATION PANEL --------------------

function zertal_get_info
    set -l username "AHURA"
    set -l namefile "$HOME/.config/fish/zertal_name"

    if test -f "$namefile"
        set -l saved_name (string trim (cat "$namefile"))
        test -n "$saved_name"; and set username "$saved_name"
    end

    set -l model (getprop ro.product.model 2>/dev/null)
    set -l brand (getprop ro.product.manufacturer 2>/dev/null)
    set -l android (getprop ro.build.version.release 2>/dev/null)
    set -l kernel (uname -r)
    set -l arch (uname -m)

    test -n "$model"; or set model "Unknown"
    test -n "$brand"; or set brand "Unknown"
    test -n "$android"; or set android "Unknown"

    set -l battery (zertal_get_battery)
    set -l disk (zertal_get_storage)

    set -l storage "N/A"
    set -l total "N/A"
    set -l used "N/A"
    set -l free "N/A"

    if test (count $disk) -ge 4
        set storage "$disk[1]"

        if string match -rq '^[0-9]+$' -- "$disk[2]"
            set total (math "round($disk[2] / 1048576 * 10) / 10")
            set used (math "round($disk[3] / 1048576 * 10) / 10")
            set free (math "round($disk[4] / 1048576 * 10) / 10")
        end
    end

    set -l date_now (date '+%Y-%m-%d')
    set -l time_now (date '+%H:%M:%S')

    # HEADER
    set_color --bold yellow
    printf 'ZERTAL TERMINAL V4\n'

    set_color brblack
    printf 'GOLD EDITION\n'
    printf '━━━━━━━━━━━━━━━━━━━━━━━━━━━━\n'

    # DEVICE INFORMATION
    set_color white
    printf 'USER        : '

    set_color --bold yellow
    printf '%s\n' "$username"

    set_color white
    printf 'DEVICE      : %s\n' "$model"
    printf 'MANUFACTURER: %s\n' "$brand"
    printf 'ANDROID     : %s\n' "$android"
    printf 'KERNEL      : %s\n' "$kernel"
    printf 'ARCHITECTURE: %s\n' "$arch"

    set_color brblack
    printf '━━━━━━━━━━━━━━━━━━━━━━━━━━━━\n'

    # BATTERY
    set_color white
    printf 'BATTERY     : '
    zertal_bar "$battery"
    printf '\n'

    # STORAGE
    set_color white
    printf 'STORAGE     : '
    zertal_bar "$storage"
    printf '\n'

    set_color white
    printf 'USED        : %s GB\n' "$used"
    printf 'AVAILABLE   : %s GB\n' "$free"
    printf 'TOTAL       : %s GB\n' "$total"

    set_color brblack
    printf '━━━━━━━━━━━━━━━━━━━━━━━━━━━━\n'

    # SYSTEM
    set_color white
    printf 'PLATFORM    : TERMUX\n'
    printf 'SHELL       : FISH\n'
    printf 'VERSION     : '

    set_color --bold yellow
    printf '4.0.3\n'

    set_color white
    printf 'RELEASE     : 2026\n'
    printf 'DATE        : %s\n' "$date_now"
    printf 'TIME        : '

    set_color --bold yellow
    printf '%s\n' "$time_now"

    set_color brblack
    printf '━━━━━━━━━━━━━━━━━━━━━━━━━━━━\n'

    set_color --bold yellow
    printf 'AHURA | ZERTAL\n'

    set_color normal
end

# -------------------- LOGO + INFORMATION --------------------

function zertal_show_banner
    set -l logo "$HOME/.config/fish/assets/logo-v4.jpg"

    if not test -f "$logo"
        set_color yellow
        printf '[ERROR] Logo not found:\n%s\n' "$logo"
        set_color normal
        return
    end

    if not type -q chafa
        set_color yellow
        printf '[ERROR] Chafa is not installed.\n'
        set_color normal
        return
    end

    set -l logo_tmp (mktemp)
    set -l info_tmp (mktemp)

    chafa --colors=full --size=34x24 "$logo" > "$logo_tmp" 2>/dev/null
    zertal_get_info > "$info_tmp"

    paste -d ' ' "$logo_tmp" "$info_tmp"

    rm -f "$logo_tmp" "$info_tmp"
end

# -------------------- STARTUP --------------------

function fish_greeting
    zertal_matrix
    zertal_show_banner
    printf '\n'
end

# -------------------- CUSTOM PROMPT --------------------

function fish_prompt
    set -l current_path (prompt_pwd)
    set -l current_time (date '+%H:%M:%S')

    printf '\n'

    set_color --bold white
    printf '┌──(Zertal)-['

    set_color --bold yellow
    printf '%s' "$current_path"

    set_color --bold white
    printf ']\n├──['

    set_color --bold yellow
    printf '%s' "$current_time"

    set_color --bold white
    printf ']\n└─> '

    set_color normal
end
