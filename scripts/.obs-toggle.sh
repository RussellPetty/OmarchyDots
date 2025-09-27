#!/bin/bash
if obs-cli Record GetState | grep -q '"outputActive": true'; then
    obs-cli Record Stop
else
    obs --startrecording --minimize-to-tray &
fi
