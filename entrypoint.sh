#!/bin/sh
# Exit immediately if a command exits with a non-zero status
set -e

echo "--- Starting Entrypoint Script ---"

# Example task: Set a default name if the environment variable is missing
if [ -z "$USER_NAME" ]; then
    export USER_NAME="Guest"
fi

echo "Hello, $USER_NAME! Preparing the application..."

# "exec" replaces the shell process with the command passed to the script.
# "$@" represents the arguments passed from the Dockerfile CMD or command line.
exec "$@"