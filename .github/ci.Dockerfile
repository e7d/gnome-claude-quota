FROM archlinux:base@sha256:7ce4d7b3fadf988721f261c0905557907eaa30f6edc3ada279b0515cdfe567bc

RUN --mount=type=cache,target=/var/cache/pacman/pkg \
    pacman -Syu --noconfirm --needed \
        adwaita-icon-theme \
        cantarell-fonts \
        dbus \
        dconf \
        diffutils \
        gnome-backgrounds \
        gnome-shell \
        imagemagick \
        mesa \
        nodejs \
        noto-fonts \
        noto-fonts-emoji \
        npm \
        python-dbusmock \
        shellcheck \
        ttf-dejavu \
    && rm -rf /var/lib/pacman/sync/* \
    && fc-cache -f \
    && useradd -m ci \
    && install -d -m 700 -o ci -g ci /run/user/1000 \
    && install -d -o ci -g ci /work

ENV XDG_RUNTIME_DIR=/run/user/1000
USER ci
WORKDIR /work
