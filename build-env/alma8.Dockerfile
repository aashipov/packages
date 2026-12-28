FROM almalinux:8 AS base

FROM base AS builder
RUN dnf config-manager --set-enabled powertools && \
    dnf install -y dnf-plugins-core epel-release rpm-build rpmdevtools spectool tar bzip2 which && \
    dnf clean all

FROM builder
