#!/bin/bash

source "$CONFIG_DIR/colors.sh"

# FOCUSED_WORKSPACE is only set by the AeroSpace trigger, not on startup
FOCUSED="${FOCUSED_WORKSPACE:-$(aerospace list-workspaces --focused)}"

if [ "$1" = "$FOCUSED" ]; then
  sketchybar --set "$NAME" label.color=$ACCENT
else
  sketchybar --set "$NAME" label.color=$DIM
fi
