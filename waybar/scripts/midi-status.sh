#!/usr/bin/env bash

set -u

mapfile -t devices < <(
    aconnect -l 2>/dev/null |
    sed -n "s/^client [0-9]\+: '\([^']*\)'.*/\1/p" |
    grep -Ev '^(System|Midi Through)$'
)

count="${#devices[@]}"

if (( count == 0 )); then
    printf '%s\n' '{"text":"MIDI 0","class":"off","tooltip":"No external MIDI devices"}'
    exit 0
fi

tooltip="$(printf '%s\n' "${devices[@]}" | sed ':a;N;$!ba;s/\n/\\n/g')"

printf '{"text":"MIDI %d","class":"connected","tooltip":"%s"}\n' \
    "$count" "$tooltip"
