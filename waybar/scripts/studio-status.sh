#!/usr/bin/env bash

state_file="${XDG_RUNTIME_DIR:-/tmp}/studio-mode/enabled"

if [[ -f "$state_file" ]]; then
    printf '%s\n' \
        '{"text":"STUDIO","class":"active","tooltip":"Studio mode active\nBluetooth disabled\nUMC1820 preferred\nSleep blocked"}'
else
    printf '%s\n' \
        '{"text":"NORMAL","class":"inactive","tooltip":"Studio mode inactive"}'
fi
