#!/bin/zsh
# 推送 CarWithin 修复版到你的 GitHub fork（tyash120）
# 用法：在终端里运行  zsh push_to_fork.sh  然后按提示粘贴 token（输入不可见，属正常）
set -e
cd "$(dirname "$0")"   # 进入脚本所在目录（仓库根）

REPO="tyash120/CarWithin-VOGE-SR250GTPro2"

printf "请粘贴你的 GitHub token（github_pat_ 开头，输入时屏幕不显示）："
read -s "TOKEN"
echo ""

[ -n "$TOKEN" ] || { echo "❌ token 为空，退出"; exit 1 }

echo "→ 正在推送到 https://github.com/$REPO ..."
# 用 token 组装临时推送地址，推送后立即清出内存
git push "https://x-access-token:${TOKEN}@github.com/${REPO}.git" main:main

unset TOKEN
echo ""
echo "✅ 推送完成！接下来："
echo "   1. 打开 https://github.com/${REPO}/actions"
echo "   2. 左侧选「Build unsigned IPA」→ 右侧「Run workflow」"
echo "   3. 等 10~15 分钟，运行页底部 Artifacts 下载 IPA"
