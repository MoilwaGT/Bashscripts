#!/bin/bash

#Script created by Gregory Moilwa with the aid of copilot
#Created on the 25/11/2026
#The script was designed to mass rename a bunch of files that have a header that I want to remove


ROOT_DIR="FILEPATH"

find "$ROOT_DIR" -type f | while read -r file
do
    dir=$(dirname "$file")
    filename=$(basename "$file")

    newname=$(echo "$filename" | sed -E 's/^.*(Oct_|Nov_)//')

    if [ "$filename" != "$newname" ]; then

        target="$dir/$newname"

        if [ -e "$target" ]; then
            echo "SKIPPED: Target already exists"
            echo "  $target"
            continue
        fi

        if mv "$file" "$target"; then
            echo "OK: $filename -> $newname"
        else
            echo "FAILED: $file"
        fi
    fi
done