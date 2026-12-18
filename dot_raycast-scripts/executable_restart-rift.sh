#!/bin/bash

# Required parameters:
# @raycast.schemaVersion 1
# @raycast.title Restart Rift
# @raycast.mode compact

# Optional parameters:
# @raycast.packageName Rift

# Documentation:
# @raycast.description Start or restart the Rift window manager service
# @raycast.author Francois Pasquier

if /opt/homebrew/bin/brew services restart acsandmann/tap/rift >/dev/null 2>&1; then
  echo "Rift restarted"
else
  echo "Could not restart Rift"
  exit 1
fi
