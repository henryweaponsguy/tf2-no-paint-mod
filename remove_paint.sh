#!/bin/bash

# Paint region pattern
pattern='"ItemTintColor"[[:space:]]*\{[[:space:]]*"resultVar"[[:space:]]*"\$colortint_tmp"[[:space:]]*\}'

# Find all files and process them
find "$1" -type f | while read -r file; do
    if grep -Pzo "$pattern" "$file" > /dev/null; then
        # Preserve directory structure in output
        rel_path="${file#$1/}"
        dest_path="$2/$rel_path"
        mkdir -p "$(dirname "$dest_path")"
        cp "$file" "$dest_path"

        # Remove the matched pattern from the copied file
        perl -0777 -i -pe "s/$pattern//g" "$dest_path"
        echo "Processed: $dest_path"
    fi
done
