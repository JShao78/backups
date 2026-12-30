#!/bin/bash
set -euo pipefail

rime_dir="$HOME/.local/share/fcitx5/rime"
app="/Library/Input Methods/Fcitx5.app"
fcitx_curl="$app/Contents/bin/fcitx5-curl"

if [[ ! -x "$fcitx_curl" ]] || [[ ! -e "$rime_dir/.git" ]]; then
    echo "未找到小企鹅或雾凇拼音的 Git 安装目录。" >&2
    exit 1
fi

echo "正在更新小企鹅的雾凇拼音……"
git -C "$rime_dir" pull --ff-only origin main

if ! "$fcitx_curl" /config/addon/rime --fail --max-time 2 >/dev/null; then
    /usr/bin/open -g -a "$app"
    for attempt in {1..10}; do
        if "$fcitx_curl" /config/addon/rime --fail --max-time 2 >/dev/null; then
            break
        fi
        if [[ "$attempt" -eq 10 ]]; then
            echo "小企鹅的中州韵插件未就绪，请切换到小企鹅后再运行一次。" >&2
            exit 1
        fi
        sleep 1
    done
fi

"$fcitx_curl" /config/addon/rime/deploy --fail --show-error --max-time 180 -X POST -d '{}'
echo "已同步官方词库，已请求小企鹅重新部署。"
