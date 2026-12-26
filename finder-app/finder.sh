#!/bin/bash
if [ "$#" -ne 2 ]; then
    echo "Usage: $0 filesdir searchstr" >&2
    exit 1
fi
filesdir=$1
searchstr=$2
if [ ! -d "$filesdir" ]; then
    echo "Error: not a directory" >&2
    exit 1
fi
filesdir=$(cd -- "$filesdir" && pwd -P) || exit 1
X=$(find "$filesdir" -type f -printf '.' | wc -c)
Y=$(find "$filesdir" -type f -exec grep -aFh -- "$searchstr" {} + | wc -l)
echo "The number of files are $X and the number of matching lines are $Y"
