#!/bin/bash

MODE="$(aerospace list-modes --current)"

if [ "$MODE" = "main" ]; then
  sketchybar --set "$NAME" drawing=off
else
  sketchybar --set "$NAME" drawing=on label="$MODE"
fi
