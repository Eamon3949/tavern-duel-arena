#!/usr/bin/env bash
set -uo pipefail
echo "=== 提交字段清单 ==="
cat <<'EOF'
项目名:        Tavern Duel Arena
代码仓库:      https://github.com/Eamon3949/tavern-duel-arena
部署链接:      https://onyx.testnets.gno.land/r/g196ke3ypjh04jts7qjez74cgsd09ufuednn2f3m/duels
Realm 路径:    gno.land/r/g196ke3ypjh04jts7qjez74cgsd09ufuednn2f3m/duels
演示视频:      D:\Documents\Default Project\tavern-duels\video\tavern-duel-arena-demo.mp4 (42s, 2.2MB)
钱包地址:      g196ke3ypjh04jts7qjez74cgsd09ufuednn2f3m
EOF
echo "=== 视频文件确认 ==="
ls -la "/mnt/d/Documents/Default Project/tavern-duels/video/tavern-duel-arena-demo.mp4"