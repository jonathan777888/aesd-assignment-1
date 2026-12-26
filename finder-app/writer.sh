#!/bin/bash
if [ "$#" -ne 2 ]; then
    echo "Usage: $0 writefile writestr" >&2
    exit 1
fi
writefile=$1
writestr=$2
if ! mkdir -p -- "$(dirname -- "$writefile")"; then
    echo "Error: cannot create directory" >&2
    exit 1
fi
if ! printf '%s\n' "$writestr" > "$writefile"; then
    echo "Error: cannot create file" >&2
    exit 1
fi
