#!/usr/bin/env bash
# usage: bt-set-default-sink.sh <MAC address>
# waits for the bluez sink for the given device to appear, then makes it the default sink
mac="${1//:/_}"

for i in $(seq 1 20); do
    name=$(pactl list sinks short | awk -v m="bluez_output.$mac" '$2 ~ m {print $2; exit}')
    if [ -n "$name" ]; then
        pactl set-default-sink "$name"
        exit 0
    fi
    sleep 0.3
done
