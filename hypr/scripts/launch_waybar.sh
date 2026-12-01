#!/bin/bash

# Terminate any existing bars just in case
pkill -9 waybar

while true; do
  # Run waybar normally
  waybar

  # Capture the exact exit code of the crash
  EXIT_CODE=$?

  # If it exits or crashes, thoroughly clear out lingering graphical locks
  pkill -9 waybar

  # Give the compositor 0.5 seconds to refresh your display sockets
  sleep 0.5
done
