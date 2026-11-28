#!/usr/bin/env bash
docker run -it --rm --name macos -e "VERSION=13" -p 8005:8005 --device=/dev/kvm --device=/dev/net/tun --cap-add NET_ADMIN -v "${PWD:-.}/macos:/storage" --stop-timeout 3000 docker.io/dockurr/macos
