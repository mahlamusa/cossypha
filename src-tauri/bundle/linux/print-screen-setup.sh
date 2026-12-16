#!/bin/sh
# Bind (or unbind) the Print Screen key so it opens Cossypha.
#
# Usage:
#   print-screen-setup.sh install                bind Print for the current user
#   print-screen-setup.sh remove                 restore the previous Print binding
#   print-screen-setup.sh status                 show the binding state for this user
#   print-screen-setup.sh remove-all-users       (root) remove for every user who
#                                                installed it, logged in or not
#
# The binding runs $COSSYPHA_BIN --screenshot (default /usr/bin/cossypha);
# set it to an absolute path for an AppImage or a source build. The old
# LINUX_CAPTURE_BIN is still read as a fallback. Wayland sessions are refused:
# the app captures through X11.
#
# The app was called Linux Capture before. install also cleans up after it for
# the current user: it drops the old linux-capture-screenshot GNOME entry and
# the old ~/.config/linux-capture/ marker folder, carrying over the saved
# shortcuts so remove can still give Print back to the desktop.
#
# GNOME gets a gsettings custom keybinding, and Print is taken out of GNOME's
# own screenshot shortcut (the shell grabs it first otherwise); the original
# shortcut is saved and restored on remove. XFCE gets an xfconf command entry;
# the previous command is saved and restored on remove. Cinnamon, KDE Plasma
# and other desktops are not scripted: the steps to configure in the desktop's
# keyboard settings are printed instead.
#
# The script is idempotent and only ever touches its own keybinding entry and
# the Print key of the desktop's screenshot shortcut.

set -u

APP_BIN="${COSSYPHA_BIN:-${LINUX_CAPTURE_BIN:-/usr/bin/cossypha}}"
case "$APP_BIN" in
    *" "*) APP_COMMAND="\"$APP_BIN\" --screenshot" ;;
    *) APP_COMMAND="$APP_BIN --screenshot" ;;
esac
# Always under ~/.config (not $XDG_CONFIG_HOME) so remove-all-users finds it.
# HOME may be unset when a package manager runs the root subcommands.
MARKER_DIR="${HOME:-/nonexistent}/.config/cossypha"
MARKER="$MARKER_DIR/print-screen-installed"
OLD_MARKER_DIR="${HOME:-/nonexistent}/.config/linux-capture"
GNOME_BASE="org.gnome.settings-daemon.plugins.media-keys"
GNOME_ENTRY="/org/gnome/settings-daemon/plugins/media-keys/custom-keybindings/cossypha-screenshot/"
OLD_GNOME_ENTRY="/org/gnome/settings-daemon/plugins/media-keys/custom-keybindings/linux-capture-screenshot/"
# GNOME's own screenshot shortcuts that hold Print: the shell's screenshot UI
# (GNOME 42+) and the settings-daemon key of older releases.
GNOME_PRINT_KEYS="org.gnome.shell.keybindings:show-screenshot-ui $GNOME_BASE:screenshot"
XFCE_PROP="/commands/custom/Print"

say() { printf '%s\n' "$*"; }

# Map a desktop name (XDG_CURRENT_DESKTOP style) to what this script handles.
detect_desktop() {
    local upper
    upper=$(printf '%s' "${1:-}" | tr '[:lower:]' '[:upper:]')
    case "$upper" in
        *CINNAMON*) echo cinnamon ;;
        *GNOME*) echo gnome ;;
        *XFCE*) echo xfce ;;
        *KDE*|*PLASMA*) echo kde ;;
        *) echo other ;;
    esac
}

manual_hint() {
    say "Desktop '$1' is not configured automatically."
    say "To use Print Screen with Cossypha, open your desktop's"
    say "keyboard settings, remove Print from its own screenshot shortcut,"
    say "and bind the Print key to:"
    say "  $APP_COMMAND"
}

gnome_list() { gsettings get "$GNOME_BASE" custom-keybindings; }

gnome_has_entry() {
    gnome_list 2>/dev/null | grep -qF "'$1'"
}

gnome_is_installed() {
    gnome_has_entry "$GNOME_ENTRY"
}

# Add the entry to the custom list once, but always (re)write its settings,
# so re-running install with another COSSYPHA_BIN updates the command.
gnome_install() {
    local list new command
    if ! gnome_is_installed; then
        list=$(gnome_list) || return 1
        list=${list#@as }
        case "$list" in
            "[]"|"") new="['$GNOME_ENTRY']" ;;
            *) new="${list%\]}, '$GNOME_ENTRY']" ;;
        esac
        gsettings set "$GNOME_BASE" custom-keybindings "$new" || return 1
    fi
    # A GVariant string literal: gsettings would reject a bare value that
    # starts with a quote (a path with spaces).
    # shellcheck disable=SC1003 # the quote is closed and reopened on purpose
    command="'$(printf '%s' "$APP_COMMAND" | sed 's/[\\'\'']/\\&/g')'"
    gsettings set "$GNOME_BASE.custom-keybinding:$GNOME_ENTRY" name "Cossypha Screenshot" &&
    gsettings set "$GNOME_BASE.custom-keybinding:$GNOME_ENTRY" command "$command" &&
    gsettings set "$GNOME_BASE.custom-keybinding:$GNOME_ENTRY" binding "Print"
}

# Take one custom keybinding entry out of the list and reset its settings.
gnome_drop_entry() {
    local entry="$1" list new
    gnome_has_entry "$entry" || return 0
    list=$(gnome_list) || return 1
    new=$(printf '%s' "$list" | sed "s|, '$entry'||; s|'$entry', ||; s|'$entry'||")
    gsettings set "$GNOME_BASE" custom-keybindings "$new" || return 1
    gsettings reset "$GNOME_BASE.custom-keybinding:$entry" name 2>/dev/null
    gsettings reset "$GNOME_BASE.custom-keybinding:$entry" command 2>/dev/null
    gsettings reset "$GNOME_BASE.custom-keybinding:$entry" binding 2>/dev/null
    return 0
}

gnome_remove() {
    gnome_drop_entry "$GNOME_ENTRY"
}

# Whether the user never changed a key (it still follows the schema default).
# Both GNOME_PRINT_KEYS schemas live at their id's dconf path.
gnome_key_is_default() {
    command -v dconf >/dev/null 2>&1 || return 1
    [ -z "$(dconf read "/$(printf '%s' "$1" | tr . /)/$2" 2>/dev/null)" ]
}

# Take Print out of GNOME's own screenshot shortcuts, saving each original
# value once so remove can put it back (an empty save means the default).
gnome_release_print() {
    local pair schema key saved value new created
    for pair in $GNOME_PRINT_KEYS; do
        schema=${pair%%:*}
        key=${pair#*:}
        saved="$MARKER_DIR/saved.$schema.$key"
        value=$(gsettings get "$schema" "$key" 2>/dev/null) || continue
        case "$value" in
            *"'Print'"*) ;;
            *) continue ;;
        esac
        # Keep an existing save: it holds the value from before any binding
        created=
        if [ ! -f "$saved" ]; then
            mkdir -p "$MARKER_DIR"
            if gnome_key_is_default "$schema" "$key"; then
                : > "$saved"
            else
                printf '%s' "$value" > "$saved"
            fi
            created=1
        fi
        new=$(printf '%s' "$value" | sed "s/'Print', //; s/, 'Print'//; s/'Print'//")
        [ -n "$new" ] || new="''"
        if ! gsettings set "$schema" "$key" "$new"; then
            [ -z "$created" ] || rm -f "$saved"
            return 1
        fi
    done
    return 0
}

# Put back each saved shortcut; a save is only deleted once restored.
gnome_restore_print() {
    local pair schema key saved failed=0
    for pair in $GNOME_PRINT_KEYS; do
        schema=${pair%%:*}
        key=${pair#*:}
        saved="$MARKER_DIR/saved.$schema.$key"
        [ -f "$saved" ] || continue
        if [ -s "$saved" ]; then
            gsettings set "$schema" "$key" "$(cat "$saved")" 2>/dev/null || { failed=1; continue; }
        else
            gsettings reset "$schema" "$key" 2>/dev/null || { failed=1; continue; }
        fi
        rm -f "$saved"
    done
    return "$failed"
}

xfce_install() {
    local old=""
    [ -f "$MARKER.xfce" ] || {
        old=$(xfconf-query -c xfce4-keyboard-shortcuts -p "$XFCE_PROP" 2>/dev/null) || old=""
        mkdir -p "$MARKER_DIR"
        printf '%s' "$old" > "$MARKER.xfce"
    }
    xfconf-query -c xfce4-keyboard-shortcuts -p "$XFCE_PROP" --create -t string -s "$APP_COMMAND"
}

xfce_remove() {
    if [ -f "$MARKER.xfce" ]; then
        local old
        old=$(cat "$MARKER.xfce")
        # Keep the saved command until it is restored, so remove can be retried
        if [ -n "$old" ]; then
            xfconf-query -c xfce4-keyboard-shortcuts -p "$XFCE_PROP" -s "$old"
        else
            xfconf-query -c xfce4-keyboard-shortcuts -p "$XFCE_PROP" -r
        fi 2>/dev/null || return 1
        rm -f "$MARKER.xfce"
    fi
}

# The Linux Capture helper's saved shortcuts (GNOME's own Print keys, the
# previous XFCE command) are copied to the new marker folder unless that has
# its own, so remove still restores what the user had before either app.
# COPIED lists the copied file names, so a failed install can take them back.
COPIED=
copy_old_saved() {
    local f
    [ -d "$OLD_MARKER_DIR" ] || return 0
    for f in "$OLD_MARKER_DIR"/saved.* "$OLD_MARKER_DIR/print-screen-installed.xfce"; do
        [ -f "$f" ] || continue
        [ -e "$MARKER_DIR/${f##*/}" ] && continue
        mkdir -p "$MARKER_DIR" && cp -p "$f" "$MARKER_DIR/${f##*/}" &&
            COPIED="$COPIED ${f##*/}"
    done
    return 0
}

forget_copies() {
    local f
    for f in $COPIED; do rm -f "$MARKER_DIR/$f"; done
    COPIED=
}

# Drop the Linux Capture helper's state, once this script's own binding (or
# its removal) has succeeded. Its GNOME entry points at a binary that no
# longer exists.
drop_old_install() {
    if command -v gsettings >/dev/null 2>&1; then
        gnome_drop_entry "$OLD_GNOME_ENTRY" || return 1
    fi
    rm -rf "$OLD_MARKER_DIR"
}

user_install() {
    local de
    case "$APP_BIN" in
        /*) ;;
        *) say "COSSYPHA_BIN must be an absolute path (got '$APP_BIN')."; return 1 ;;
    esac
    if [ ! -x "$APP_BIN" ]; then
        say "$APP_BIN is missing or not executable, so Print was left alone."
        say "For an AppImage or a source build, point COSSYPHA_BIN at it:"
        say "  COSSYPHA_BIN=/path/to/Cossypha.AppImage sh $0 install"
        return 1
    fi
    if [ "${XDG_SESSION_TYPE:-}" = wayland ]; then
        say "This is a Wayland session. Cossypha takes screenshots through X11,"
        say "so Print was left with the desktop's own screenshot tool."
        return 1
    fi
    copy_old_saved
    de=$(detect_desktop "${XDG_CURRENT_DESKTOP:-${DESKTOP_SESSION:-}}")
    case "$de" in
        gnome)
            # Marker first, so remove-all-users also undoes a half-finished install
            mkdir -p "$MARKER_DIR"; touch "$MARKER"
            if gnome_install; then
                drop_old_install || true
                if gnome_release_print; then
                    say "Print Screen now opens Cossypha (custom gsettings keybinding)."
                else
                    say "Bound Print, but could not take it out of GNOME's own screenshot"
                    say "shortcut, so GNOME's screenshot tool may still open instead."
                fi
            else
                say "Could not set the GNOME keybinding (gsettings failed), so"
                say "Print was left alone."
                gnome_remove; rm -f "$MARKER"; forget_copies
                return 1
            fi
            ;;
        xfce)
            if command -v xfconf-query >/dev/null 2>&1 && xfce_install; then
                touch "$MARKER"
                drop_old_install || true
                say "Print Screen now opens Cossypha (XFCE keyboard shortcut)."
            else
                say "Could not set the XFCE shortcut."
                forget_copies; manual_hint "xfce"; return 1
            fi
            ;;
        *) forget_copies; manual_hint "$de"; return 2 ;;
    esac
}

# Undo whatever this script set up, whatever desktop is detected now: the
# session's desktop name may be unknown (e.g. when run for a logged-out user).
# On failure the marker and saved values stay, so remove can be run again.
user_remove() {
    local failed=0
    copy_old_saved
    if command -v gsettings >/dev/null 2>&1; then
        gnome_remove || failed=1
        gnome_restore_print || failed=1
    fi
    if command -v xfconf-query >/dev/null 2>&1; then
        xfce_remove || failed=1
    fi
    [ "$failed" = 1 ] || drop_old_install || failed=1
    if [ "$failed" = 1 ]; then
        say "Could not restore every Print Screen binding; run '$0 remove' again"
        say "from your desktop session."
        return 1
    fi
    rm -f "$MARKER"
    say "Print Screen binding restored."
}

user_status() {
    local de state
    de=$(detect_desktop "${XDG_CURRENT_DESKTOP:-${DESKTOP_SESSION:-}}")
    state="not configured"
    case "$de" in
        gnome) gnome_is_installed && state="configured" ;;
        xfce) [ -f "$MARKER" ] && state="configured" ;;
        *) state="manual setup required" ;;
    esac
    say "$state ($de)"
}

# A property (Type, Desktop) of a user's graphical login session, if any.
session_prop() {
    local user="$1" prop="$2" sess name type
    command -v loginctl >/dev/null 2>&1 || return 0
    for sess in $(loginctl list-sessions --no-legend 2>/dev/null | awk '{print $1}'); do
        name=$(loginctl show-session "$sess" -p Name 2>/dev/null | awk -F= '{print $2}')
        type=$(loginctl show-session "$sess" -p Type 2>/dev/null | awk -F= '{print $2}')
        [ "$name" = "$user" ] || continue
        case "$type" in
            x11|wayland) ;;
            *) continue ;;
        esac
        loginctl show-session "$sess" -p "$prop" 2>/dev/null | awk -F= '{print $2}'
        return 0
    done
}

# Desktop of a user's graphical login session. loginctl's Desktop is often a
# distro name (ubuntu, pop, zorin) or empty, so fall back to the running shell.
session_desktop() {
    local user="$1" desktop
    desktop=$(session_prop "$user" Desktop)
    if [ "$(detect_desktop "$desktop")" = other ]; then
        if pgrep -u "$user" -x gnome-shell >/dev/null 2>&1; then desktop=GNOME
        elif pgrep -u "$user" -x xfce4-session >/dev/null 2>&1; then desktop=XFCE
        elif pgrep -u "$user" -x plasmashell >/dev/null 2>&1; then desktop=KDE
        elif pgrep -u "$user" -x cinnamon >/dev/null 2>&1; then desktop=X-Cinnamon
        fi
    fi
    printf '%s' "$desktop"
}

# Run this script's install/remove as another user, on their session bus when
# they are logged in, or on a private bus (dconf/xfconf still write to their
# home) when they are not.
run_as_user() {
    local user="$1" action="$2" uid home desktop stype
    uid=$(id -u "$user" 2>/dev/null) || { say "[$action] unknown user $user"; return 1; }
    home=$(getent passwd "$user" | cut -d: -f6)
    desktop=$(session_desktop "$user")
    stype=$(session_prop "$user" Type)
    say "[$action] user $user (desktop ${desktop:-unknown})"
    if [ -S "/run/user/$uid/bus" ]; then
        set -- env XDG_RUNTIME_DIR="/run/user/$uid" \
            DBUS_SESSION_BUS_ADDRESS="unix:path=/run/user/$uid/bus" \
            COSSYPHA_BIN="$APP_BIN" HOME="$home" XDG_CONFIG_HOME="$home/.config" \
            XDG_CURRENT_DESKTOP="$desktop" XDG_SESSION_TYPE="$stype" sh "$0" "$action"
    elif command -v dbus-run-session >/dev/null 2>&1; then
        set -- env -u XDG_RUNTIME_DIR -u DBUS_SESSION_BUS_ADDRESS \
            COSSYPHA_BIN="$APP_BIN" HOME="$home" XDG_CONFIG_HOME="$home/.config" \
            XDG_CURRENT_DESKTOP="$desktop" XDG_SESSION_TYPE="$stype" dbus-run-session -- sh "$0" "$action"
    else
        say "[$action] user $user has no session bus and dbus-run-session is missing; skipped."
        say "  As $user, run: sh $0 $action"
        return 1
    fi
    if [ "$(id -u)" = "$uid" ]; then
        "$@"
    else
        runuser -u "$user" -- "$@"
    fi
}

# Every user whose config holds the install marker, or Linux Capture's if its
# own removal did not run, logged in or not.
remove_all_users() {
    local user home
    getent passwd | while IFS=: read -r user _ _ _ _ home _; do
        home=${home:-/nonexistent}
        [ -f "$home/.config/cossypha/print-screen-installed" ] ||
            [ -f "$home/.config/linux-capture/print-screen-installed" ] || continue
        run_as_user "$user" remove || true
    done
}

case "${1:-}" in
    install) user_install ;;
    remove) user_remove ;;
    status) user_status ;;
    remove-all-users) remove_all_users ;;
    *)
        say "Usage: $0 {install|remove|status|remove-all-users}"
        exit 64
        ;;
esac
