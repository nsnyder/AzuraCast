#!/bin/bash

# Exits immediately if any command fails
set -e

# Checks that both a source and destination were provided
if [ -z "$1" ] || [ -z "$2" ]; then
    echo "Usage: $0 /path/to/symlinked/folder /path/to/resolved/output/folder"
    exit 1
fi

# Stores the arguments in named variables for readability
SOURCE_DIR="$1"
DEST_DIR="$2"

# Confirms the source folder actually exists
if [ ! -d "$SOURCE_DIR" ]; then
    echo "Error: '$SOURCE_DIR' is not a valid directory."
    exit 1
fi

echo "Resolving symlinks from '$SOURCE_DIR' into '$DEST_DIR'..."

# Creates the destination folder if it doesn't already exist
mkdir -p "$DEST_DIR"

# Copies the folder's contents, following symlinks so real files land
# in the destination instead of links pointing back to the originals
# -a preserves permissions, timestamps, and ownership where possible
# -L (dereference) makes cp copy the actual target content of any symlink
cp -aL "$SOURCE_DIR"/. "$DEST_DIR"/

echo "Done. Resolved copy is ready at: $DEST_DIR"
