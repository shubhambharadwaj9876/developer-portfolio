#!/bin/bash

TARGET_DIR="${1:-.}"

mkdir -p "$TARGET_DIR/text_files" "$TARGET_DIR/script_files"

for file in "$TARGET_DIR"/*.txt; do
    [ -e "$file" ] && mv "$file" "$TARGET_DIR/text_files/"
done

for file in "$TARGET_DIR"/*.sh; do
    [ -e "$file" ] && mv "$file" "$TARGET_DIR/script_files/"
done

echo "Organized files in $TARGET_DIR"
