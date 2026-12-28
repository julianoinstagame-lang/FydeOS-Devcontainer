#!/usr/bin/env bash
set -e

apt-get update
DEBIAN_FRONTEND=noninteractive apt-get install -y --no-install-recommends \
  qemu-system-x86 \
  ovmf \
  novnc \
  websockify \
  wget \
  ca-certificates

apt-get clean
rm -rf /var/lib/apt/lists/*
