FROM artixlinux/artixlinux:base AS base

FROM base AS builder
# Update package database and install extra compression/lookup utilities
# (base-devel already includes makepkg, gcc, make, fakeroot, debugedit, and tar)
RUN --mount=type=bind,from=mirrors,source=artixrolling.mirrorlist,target=/etc/pacman.d/mirrorlist pacman -Syu --noconfirm sudo gcc make git debugedit fakeroot patch autoconf automake pkg-config libtool bzip2 which && \
    pacman -Scc --noconfirm
# Create a non-root 'builder' user because makepkg refuses to run as root
RUN groupadd -g 10001 builder && \
    useradd -u 10001 -d /home/builder -g builder builder && \
    echo "builder ALL=(ALL) NOPASSWD: ALL" >> /etc/sudoers

FROM builder
