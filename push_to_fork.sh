#!/bin/zsh
# 推送 CarWithin 修复版到你的 GitHub fork（tyash120）
# 用法：在终端里运行  zsh push_to_fork.sh  然后按提示粘贴 token（输入不可见，属正常）
set -e
cd "$(dirname "$0")"   # 进入脚本所在目录（仓库根）

REPO="tyash120/CarWithin-VOGE-SR250GTPro2"
BRANCH="main"   # v1.0.9 基础 + 闪屏修复（v1.2.2 编译撑爆免费 CI 内存，已回退）

printf "请粘贴你的 GitHub token（github_pat_ 开头，输入时屏幕不显示）："
read -s "TOKEN"
echo ""

[ -n "$TOKEN" ] || { echo "❌ token 为空，退出"; exit 1 }

echo "→ 正在推送 $BRANCH 到 https://github.com/$REPO ..."
# 用 token 组装临时推送地址，推送后立即清出内存
# --force：远端内容相同也强制发送一次事件，确保 push 触发重新编译
git push --force "https://x-access-token:${TOKEN}@github.com/${REPO}.git" "$BRANCH:$BRANCH"

unset TOKEN
echo ""
echo "✅ 推送完成！$BRANCH 已推到你的 fork，Actions 会自动开始编译。"
echo "   约 5~10 分钟后到 Actions 页看新运行，Artifacts 下载新 IPA。"
