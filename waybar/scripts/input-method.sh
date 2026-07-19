#!/usr/bin/env bash

method="$(fcitx5-remote -n 2>/dev/null || true)"

case "$method" in
    keyboard-us|keyboard-us-*)
        text="EN"
        tooltip="English keyboard"
        class="english"
        ;;

    pinyin|pinyin-enhanced|shuangpin)
        text="中文"
        tooltip="Chinese input: ${method}"
        class="chinese"
        ;;

    mozc)
        text="日本語"
        tooltip="Japanese input: Mozc"
        class="japanese"
        ;;

    hangul)
        text="한국어"
        tooltip="Korean input"
        class="korean"
        ;;

    "")
        text="--"
        tooltip="fcitx5 is not running"
        class="inactive"
        ;;

    *)
        text="$method"
        tooltip="Input method: ${method}"
        class="other"
        ;;
esac

printf '{"text":"%s","tooltip":"%s","class":"%s"}\n' \
    "$text" "$tooltip" "$class"
