#!/bin/bash

# Exits the script immediately if any command fails
set -e

# Checks that the user provided a directory to search
# $1 is the first argument passed to the script on the command line
if [ -z "$1" ]; then
    # Prints usage instructions if no argument was given
    echo "Usage: $0 /path/to/media"
    exit 1
fi

# Stores the target directory in a named variable for readability
SEARCH_DIR="$1"

# Confirms the given path actually exists and is a directory
if [ ! -d "$SEARCH_DIR" ]; then
    echo "Error: '$SEARCH_DIR' is not a valid directory."
    exit 1
fi

echo "Searching for symlinks under: $SEARCH_DIR"
echo "----------------------------------------"

# Finds every symlink recursively under the given directory
# -type l matches symbolic links specifically
# -printf formats each result to also show what it points to
find "$SEARCH_DIR" -type l -printf '%p -> %l\n'

echo "----------------------------------------"

# Counts the total number of symlinks found
# wc -l counts the number of lines, which equals the number of matches
COUNT=$(find "$SEARCH_DIR" -type l | wc -l)

echo "Total symlinks found: $COUNT"
