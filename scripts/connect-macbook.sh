#!/bin/bash

# RustDesk Auto-Connect Script
# Connects to Russell's MacBook Pro

CONNECTION_ID="230523486"

echo "Connecting to Russell's MacBook Pro (ID: $CONNECTION_ID)..."

# First, kill any existing RustDesk GUI windows
pkill -f "rustdesk" 2>/dev/null
sleep 1

# Launch RustDesk directly with connection URL format
# RustDesk supports rustdesk:// protocol for direct connections
echo "Launching RustDesk with direct connection..."
rustdesk "rustdesk://$CONNECTION_ID" >/dev/null 2>&1 &

# Alternative: If the above doesn't work, fall back to GUI automation
if [ $? -ne 0 ]; then
    echo "Direct connection failed, trying GUI automation..."

    # Launch RustDesk normally
    rustdesk >/dev/null 2>&1 &
    sleep 3

    # Find and focus the window
    WINDOW_ID=$(xdotool search --class "rustdesk" 2>/dev/null | head -1)
    if [ ! -z "$WINDOW_ID" ]; then
        xdotool windowactivate "$WINDOW_ID"
        sleep 1

        # Enter the connection ID in the input field
        xdotool type "$CONNECTION_ID"
        sleep 0.5

        # Press Enter to connect
        xdotool key Return
    fi
fi

echo "Connection command sent to russell@russells-macbook-pro.local"
echo "Please enter password if prompted"