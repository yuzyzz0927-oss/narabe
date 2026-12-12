#!/bin/sh
# 公開前に実行：index.html と version.json の版番号をそろえて更新する
V=$(date -u +%Y%m%d%H%M%S)
sed -i "s/const BUILD='[0-9]*'/const BUILD='$V'/" index.html
printf '{"build":"%s"}\n' "$V" > version.json
echo "build $V"
