#!/bin/sh
# Usage: ./deploy.sh [pull|system|home|all]
set -e

case "${1:-all}" in
    pull)   guix pull -C channels.scm ;;
    system) sudo -E guix system reconfigure system.scm ;;
    home)   guix home reconfigure home.scm ;;
    all)    $0 pull && $0 system && $0 home ;;
    *)      echo "Usage: $0 [pull|system|home|all]"; exit 1 ;;
esac
