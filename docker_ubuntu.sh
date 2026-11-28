#!/usr/bin/env bash
docker run -it --rm --name qemu -e "BOOT=mint" -p 8006:8006 --device=/dev/kvm --device=/dev/net/tun --cap-add NET_ADMIN -v "${PWD:-.}/mint:/storage" --stop-timeout 300 docker.io/qemux/qemu
