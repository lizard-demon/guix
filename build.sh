#!/bin/sh
set -e
EXTRA_DIR="$HOME/.guix-extra-profiles"
HERE=$(pwd)

case "${1:-all}" in
    pull)    guix pull -C channels.scm ;;
    system)  sudo -E guix system reconfigure system.scm ;;
    home)    guix home reconfigure home.scm ;;
    profiles)
        for d in profiles/*; do
            [ -d "$d" ] || continue
            name=$(basename "$d")
            echo "Building profile: $name"

            mkdir -p "$EXTRA_DIR/$name"
            
            MANIFEST="$HERE/profiles/$name/manifest.scm"
            CHANNELS="$HERE/profiles/$name/channels.scm"
            PROFILE_PATH="$EXTRA_DIR/$name/$name"

            if [ -f "$CHANNELS" ]; then
                echo "  -> Found channels.scm, using time-machine..."
                guix time-machine -C "$CHANNELS" -- \
                     package -m "$MANIFEST" -p "$PROFILE_PATH"
            else
                echo "  -> No channels.scm found, using system default..."
                guix package -m "$MANIFEST" -p "$PROFILE_PATH"
            fi
        done ;;
    all)     $0 pull && $0 system && $0 home && $0 profiles ;;
    *)       echo "Usage: $0 [pull|system|home|profiles|all]"; exit 1 ;;
esac
