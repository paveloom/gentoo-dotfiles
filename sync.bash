#!/usr/bin/env bash

set -e

PREFIX="/"
ROOT="$(realpath -e "$0" | xargs dirname)"

rsync() {
    local backup_dir="${ROOT}/backups/${timestamp}"

    local no_chmod=true
    local no_chown=true

    for arg in "$@"; do
        case "$arg" in
        --chmod | --chmod=*)
            no_chmod=false
            ;;
        --chown | --chown=*)
            no_chown=false
            ;;
        esac
    done

    flags=()

    if "$no_chmod"; then
        flags+=("--chmod=D755,F644,Fa+X")
    fi

    if "$no_chown"; then
        flags+=("--chown=root:root")
    fi

    sudo /usr/bin/rsync -rltD --delete \
        -R --no-implied-dirs \
        --out-format="%o %f" \
        --backup --backup-dir="${backup_dir}" \
        "${flags[@]}" \
        "${@}" "${PREFIX}"
}

main() {
    sudo -v || exit

    declare -g timestamp
    timestamp=$(date +'%Y-%m-%d-%H-%M-%S')

    rsync \
        "etc/bash/" \
        "etc/eixrc" \
        "etc/env.d/99custom" \
        "etc/fish/" \
        "etc/fstab" \
        "etc/kernel/cmdline" \
        "etc/locale.conf" \
        "etc/locale.gen" \
        "etc/nftables/" \
        "etc/nginx/conf.d/" \
        "etc/nginx/nginx.conf" \
        "etc/pam.d/system-login" \
        "etc/portage/" \
        "etc/ripgrep/" \
        "etc/scx_loader/" \
        "etc/speech-dispatcher/" \
        "etc/systemd/coredump.conf.d/" \
        "etc/systemd/journald.conf.d/" \
        "etc/systemd/system.conf.d/" \
        "etc/systemd/system/acme.sh.service" \
        "etc/systemd/system/acme.sh.timer" \
        "etc/systemd/system/byparr.service.d/" \
        "etc/systemd/system/flaresolverr.service.d/" \
        "etc/systemd/system/nftables.service.d/" \
        "etc/systemd/system/nginx.service.d/" \
        "etc/systemd/system/qbittorrent-nox@qbittorrent.service.d/" \
        "etc/systemd/system/steve.service.d/" \
        "etc/vim/" \
        "usr/share/i18n/locales/en_RU" \
        "usr/share/i18n/SUPPORTED"

    rsync --chown=paveloom:paveloom \
        "home/paveloom/.bash_logout" \
        "home/paveloom/.bash_profile" \
        "home/paveloom/.bashrc" \
        "home/paveloom/.config/clangd/" \
        "home/paveloom/.config/codebook/" \
        "home/paveloom/.config/cosmic/com.system76.CosmicTerm/v1/color_schemes_light" \
        "home/paveloom/.config/emacs/" \
        "home/paveloom/.config/fish/" \
        "home/paveloom/.config/fontconfig/" \
        "home/paveloom/.config/foot/" \
        "home/paveloom/.config/git/" \
        "home/paveloom/.config/halloy/" \
        "home/paveloom/.config/helix/" \
        "home/paveloom/.config/inputactions/" \
        "home/paveloom/.config/jj/" \
        "home/paveloom/.config/labwc/" \
        "home/paveloom/.config/lazygit/" \
        "home/paveloom/.config/lf/" \
        "home/paveloom/.config/mpv/" \
        "home/paveloom/.config/nvim/" \
        "home/paveloom/.config/plasma-localerc" \
        "home/paveloom/.config/sway/" \
        "home/paveloom/.config/swaylock/" \
        "home/paveloom/.config/systemd/user/piper@.service" \
        "home/paveloom/.config/tmux/" \
        "home/paveloom/.config/yambar/" \
        "home/paveloom/.config/zed/" \
        "home/paveloom/.gnupg/gpg-agent.conf" \
        "home/paveloom/.lldbinit" \
        "home/paveloom/.local/share/applications/org.kde.falkon.bash" \
        "home/paveloom/.local/share/applications/org.kde.falkon.desktop" \
        "home/paveloom/.local/share/applications/qdirstat.desktop" \
        "home/paveloom/.npmrc" \
        "home/paveloom/.ssh/config"

    rsync --chown=plasmalogin:plasmalogin \
        "var/lib/plasmalogin/.config/plasma-localerc"

    rsync --chown=root:portage \
        "var/lib/portage/world"
}

main
