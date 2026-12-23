#!/bin/bash
# 双击运行：
#   1. 给 小说/ 打一个 git 提交（有改动才提交）
#   2. 把整个仓库（含全部历史）导出成一个 .bundle 文件到桌面
#
# .bundle 是单文件，中文名不会乱。拷到另一台电脑后：
#   git clone 小说-xxxx.bundle 小说
#
# 注意：另一台电脑要先装 git（Windows 装 Git for Windows 即可）。

cd "$(dirname "$0")" || exit 1

STAMP=$(date +%Y%m%d-%H%M)

git add -A
if git diff --cached --quiet; then
  echo "没有新改动，只导出当前历史。"
else
  git commit -q -m "备份 $STAMP"
  echo "已提交：备份 $STAMP"
fi

DEST="$HOME/Desktop/小说备份"
mkdir -p "$DEST"
OUT="$DEST/小说-$STAMP.bundle"
git bundle create "$OUT" --all >/dev/null

echo ""
echo "已导出："
echo "  $OUT"
echo ""
echo "  共 $(git rev-list --count HEAD) 个提交，最新一条：$(git log -1 --format=%s)"
echo ""
echo "到另一台电脑后（需装 git）："
echo "  git clone 小说-$STAMP.bundle 小说"
echo ""
read -n 1 -s -r -p "按任意键关闭窗口"
