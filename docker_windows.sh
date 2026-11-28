#!/usr/bin/env bash
docker run -it --rm --name windows -e "VERSION=10l" -p 8006:8006 --device=/dev/kvm --device=/dev/net/tun --cap-add NET_ADMIN -v "${PWD:-.}/windows:/storage" -v "${PWD:-.}/shared-windows:/shared" --stop-timeout 600 docker.io/dockurr/windows
