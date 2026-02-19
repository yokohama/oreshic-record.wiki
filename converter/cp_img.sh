#!/bin/bash

mkdir -p images

find writeups/md/img -type f | while read -r img; do

    if [[ "$img" =~ /([0-9]{4})/([0-9]{2})/ ]]; then
        year="${BASH_REMATCH[1]}"
        month="${BASH_REMATCH[2]}"
        prefix="${year}_${month}"
    else
        prefix="unknown"
    fi

    hash=$(md5sum "$img" | cut -c1-8)
    ext="${img##*.}"

    new_path="images/${prefix}_${hash}.${ext}"

    # 同一内容がすでにある場合は移動しない
    if [ -f "$new_path" ]; then
        echo "SKIP (duplicate): $img"
    else
        echo "Moving: $img -> $new_path"
        cp "$img" "$new_path"
    fi

done
