#!/bin/bash

SCRIPT1="./start_examples_plugins_viz_plugin_channel_pub.sh"
SCRIPT2="./start_examples_plugins_viz_plugin_channel_sub.sh"
SCRIPT3="./start_examples_plugins_viz_plugin_rpc_client.sh"
SCRIPT4="./start_examples_plugins_viz_plugin_rpc_server.sh"

pids=()

# Trap function
cleanup() {
    echo "Ctrl+C pressed. Terminating background scripts..."
    for pid in "${pids[@]}"; do
        echo "Killing PID: $pid"
        kill "$pid" # Send SIGTERM
    done
    exit 0 # Exit the main script
}

trap cleanup SIGINT SIGTERM # Catch Ctrl+C and general termination signals

echo "Starting scripts in background..."

$SCRIPT1 &
pids+=($!)
echo "Started $SCRIPT1 with PID $!"

$SCRIPT2 &
pids+=($!)
echo "Started $SCRIPT2 with PID $!"

$SCRIPT3 &
pids+=($!)
echo "Started $SCRIPT3 with PID $!"

$SCRIPT4 &
pids+=($!)
echo "Started $SCRIPT4 with PID $!"

echo "All scripts started. PIDs: ${pids[*]}"
echo "Press Ctrl+C to stop all scripts."

wait
echo "All scripts have finished or been terminated." # This line might not be reached if trap exits