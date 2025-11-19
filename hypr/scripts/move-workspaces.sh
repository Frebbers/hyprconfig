#!/usr/bin/env bash

LAPTOP="eDP-1"
EXTERNAL="DP-2"

#only run if external monitor is active
if hyprctl monitors -j | jq -e ".[] | select(.name == \"$EXTERNAL\")" >/dev/null; then
  # Get the list of all workspaces currently on the laptop screen
  WORKSPACES=$(hyprctl workspaces -j | jq -r ".[] | select(.monitor == \"$LAPTOP\") | .id")

  for ws in $WORKSPACES; do # Move them all to the external monitor
      hyprctl dispatch moveworkspacetomonitor "$ws $EXTERNAL"
  done
fi
