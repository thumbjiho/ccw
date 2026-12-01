#!/bin/zsh
# SourDonut 디자인 시스템의 CSS 를 web/sourdonut/ 에 받아 둔다. 버전은 태그로 고정한다.
# 사용: zsh scripts/sync_sourdonut.sh v0.1.0
set -e
VER=${1:?태그를 주세요, 예: v0.1.0}
OUT=${0:A:h:h}/web/sourdonut
mkdir -p "$OUT"
for f in tokens.css components.css; do
  { echo "/* SourDonut $VER — https://github.com/thumbjiho/sourdonut/blob/$VER/system/$f · 고치지 말고 scripts/sync_sourdonut.sh 로 다시 받는다 */"
    curl -fsSL "https://raw.githubusercontent.com/thumbjiho/sourdonut/$VER/system/$f"; } > "$OUT/$f"
done
echo "$VER" > "$OUT/VERSION"
echo "web/sourdonut <- $VER"
