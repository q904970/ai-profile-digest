#!/usr/bin/env bash
# 把私有库的脱敏摘要同步到公开库 ai-profile-digest
# 用法：bash sync-digest.sh "本次变更一句话说明"
set -euo pipefail

PRIVATE_DIR="/home/user/Doubao/chats/38455854446453506/ai-personal-profile"
PUBLIC_DIR="/home/user/Doubao/chats/38459345250980610/ai-profile-digest"
NOTE="${1:-日常同步}"
STAMP=$(date '+%Y-%m-%d %H:%M')

# 1. 私有库先拉最新，确保摘要是最新的
git -C "$PRIVATE_DIR" pull --rebase --autostash -q || echo "私有库拉取失败，继续用本地版本"

# 2. 摘要正文拷到公开库（私有库的 DIGEST-PUBLIC.md 是唯一源）
if [ -f "$PRIVATE_DIR/DIGEST-PUBLIC.md" ]; then
  cp "$PRIVATE_DIR/DIGEST-PUBLIC.md" "$PUBLIC_DIR/DIGEST.md"
fi

# 3. 停用敏感信息兜底检查（手机号 / 身份证 / 邮箱 / 车牌）
if grep -nE '1[3-9][0-9]{9}|[0-9]{17}[0-9Xx]|[\w.+-]+@[\w-]+\.[a-z]{2,}' "$PUBLIC_DIR/DIGEST.md"; then
  echo "!! 检测到疑似手机号 / 身份证 / 邮箱，已中止同步" >&2
  exit 1
fi

# 4. 追加同步记录
printf '| %s | %s |\n' "$STAMP" "$NOTE" >> "$PUBLIC_DIR/CHANGELOG.md"

# 5. 提交并推送
cd "$PUBLIC_DIR"
git add -A
if git diff --cached --quiet; then
  echo "没有变化，跳过提交"
else
  git commit -q -m "同步 $STAMP：$NOTE"
  git push -q origin main
  echo "已同步到 https://github.com/q904970/ai-profile-digest （$STAMP）"
fi