# syntax=docker/dockerfile:1

ARG REGISTRY=docker.io

ARG OS_BASE=archlinux/archlinux
ARG OS_VERSION=base-20261220.0.641360@sha256:9e70a357f286398a4858b8105744945d59a4000270ecf54bae6312732933ca7f

FROM --platform=${BUILDPLATFORM} ${REGISTRY}/${OS_BASE}:${OS_VERSION}

SHELL [ "/bin/bash", "-euo", "pipefail", "-c" ]

WORKDIR /lib/systemd/system/sysinit.target.wants

RUN --mount=type=cache,target=/var/cache/pacman/pkg,sharing=locked <<EOF
pacman --refresh --sync && pacman --needed --noconfirm --sync \
    "python<=3.14.10" \
    "sudo>=1.9.17" \
    "systemd-sysvcompat>=262"
for i in *; do [ "$i" == systemd-tmpfiles-setup.service ] || rm --force "$i"; done
rm --force /etc/systemd/system/*.wants/*
rm --force /lib/systemd/system/anaconda.target.wants/*
rm --force /lib/systemd/system/basic.target.wants/*
rm --force /lib/systemd/system/local-fs.target.wants/*
rm --force /lib/systemd/system/multi-user.target.wants/*
rm --force /lib/systemd/system/sockets.target.wants/*initctl*
rm --force /lib/systemd/system/sockets.target.wants/*udev*
EOF

ENTRYPOINT [ "/sbin/init" ]
