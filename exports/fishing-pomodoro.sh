#!/bin/sh
printf '\033c\033]0;%s\a' fishing-pomodoro-godot
base_path="$(dirname "$(realpath "$0")")"
"$base_path/fishing-pomodoro.x86_64" "$@"
