#!/usr/bin/env bash

# Focused monitor: the one whose "active" is true
mon=$(mmsg get all-monitors | jq -r '[.. | objects | select(.active? == true)][0].name')

# Fall back to the focused client's monitor if that came back empty
[[ -z $mon || $mon == null ]] && \
  mon=$(mmsg get focusing-client | jq -r '.monitor')

layout=$(mmsg get monitor "$mon" | jq -r '.layout_symbol')

if [[ $layout != "M" ]]; then
  mmsg dispatch setlayout,monocle
elif [[ $mon == "HDMI-A-1" ]]; then
  mmsg dispatch setlayout,vertical_tile
else
  mmsg dispatch setlayout,tile
fi
