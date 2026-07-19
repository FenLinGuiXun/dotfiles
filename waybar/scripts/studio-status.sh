#!/usr/bin/env bash

state_dir="${XDG_RUNTIME_DIR:-/tmp}/daw-studio-mode"

if [[ -f "$state_dir/enabled" ]]; then
    printf '%s\n' '{"text":"STUDIO","class":"active","tooltip":"Studio mode enabled\nClick to return to normal mode"}'
else
    printf '%s\n' '{"text":"NORMAL","class":"inactive","tooltip":"Click to enable studio mode"}'
fi
