#!/bin/bash

mkdir -p images

while IFS= read -r img; do
    rel_path="${img#writeups/md/}"
    rel_path_dot="./$rel_path"

    matches=$(grep -R -F -l "$rel_path" writeups/md/*.md)
    matches_dot=$(grep -R -F -l "$rel_path_dot" writeups/md/*.md)

    if [ -n "$matches" ] || [ -n "$matches_dot" ]; then

        # 年月抽出
        if [[ "$img" =~ /([0-9]{4})/([0-9]{2})/ ]]; then
            year="${BASH_REMATCH[1]}"
            month="${BASH_REMATCH[2]}"
            prefix="${year}_${month}"
        else
            prefix="unknown"
        fi

        # md5（先頭8桁）
        hash=$(md5sum "$img" | cut -c1-8)

        # 拡張子
        ext="${img##*.}"

        new_name="${prefix}_${hash}.${ext}"
        new_path="images/${new_name}"

        echo "Moving: $img -> $new_path"

        # ファイル移動
        mv "$img" "$new_path"

        # md 内リンク書き換え
        grep -R -F -l "$rel_path" writeups/md/*.md | \
            xargs sed -i "s#${rel_path}#${new_path}#g"

        grep -R -F -l "$rel_path_dot" writeups/md/*.md | \
            xargs sed -i "s#${rel_path_dot}#${new_path}#g"

    fi

done < img_list.txt
