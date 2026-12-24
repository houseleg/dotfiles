#!/bin/bash

function free_space() {
    df -h "${HOME}" | awk 'NR==2 {print $4}'
}

function clean() {
    if ! command -v "$1" > /dev/null; then
        echo "$1 not found; skipping"
        return
    fi

    echo "==> $*"
    "$@" || echo "failed: $*" >&2
}

before=$(free_space)

clean npm cache clean --force
clean uv cache clean
clean brew cleanup --prune=all
clean mise prune

echo "Free space: ${before} -> $(free_space)"
