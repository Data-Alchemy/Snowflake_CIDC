#!/bin/bash

# Script to collect deployment artifacts for CICD pipeline.
# This script will grab all the files generated in a specific commit within the 'app' folder,
# and save them into separate folders based on their git action (added, modified, deleted).
# The files in the artifact folders will not retain their directory structure.
# Deleted files are listed first, followed by files sorted by the time they were last edited.

set -e

# Detect operating system to use the appropriate stat command
if [[ "$OSTYPE" == "linux-gnu"* ]]; then
  STAT_CMD="stat -c %Y"
elif [[ "$OSTYPE" == "darwin"* ]]; then
  STAT_CMD="stat -f %m"
elif [[ "$OSTYPE" == "msys"* || "$OSTYPE" == "cygwin"* || "$OSTYPE" == "win32"* ]]; then
  STAT_CMD="stat --format=%Y"
else
  echo "Unsupported OS: $OSTYPE"
  exit 1
fi


# Define directories
ARTIFACTS_DIR="./release/Artifacts"
ADDED_DIR="$ARTIFACTS_DIR/added"
MODIFIED_DIR="$ARTIFACTS_DIR/modified"
DELETED_DIR="$ARTIFACTS_DIR/deleted"
ROLLBACK_DIR="$ARTIFACTS_DIR/rollback"
MANIFEST_FILE="./release/Artifacts_Manifest.txt"

# Remove existing Artifacts directory and manifest file
rm -rf "$ARTIFACTS_DIR"
rm -f "$MANIFEST_FILE"

# Create new Artifacts directories
mkdir -p "$ADDED_DIR"
mkdir -p "$MODIFIED_DIR"
mkdir -p "$DELETED_DIR"
mkdir -p "$ROLLBACK_DIR"

# Capture all files that have been added, modified, or deleted in the last commit within the 'app' folder
git diff --name-status HEAD~1 HEAD -- app/ > "$MANIFEST_FILE.unsorted"

if [ ! -s "$MANIFEST_FILE.unsorted" ]; then
  echo "No deployment artifacts found in the 'app' folder. Nothing to deploy. Exiting script."
  export DEPLOY_ARTIFACTS=0
  exit 0
fi

echo "----Sorting Files by Last Edited Time with Deleted Files First----"

# Create a temporary file to store the sorted results
SORTED_MANIFEST_FILE="./release/Sorted_Artifacts_Manifest.txt"

# Sort the manifest file: deleted files first, then by modification time
while IFS=$'\t' read -r status file; do
  if [ "$status" == "D" ]; then
    # Deleted files: sort with priority (prefix with 0)
    echo -e "0\t$status\t$file"
  else
    # Non-deleted files: sort by modification time (prefix with 1)
    if [ -f "$file" ]; then
      mod_time=$($STAT_CMD "$file")
    else
      mod_time=$(date +%s -d '1970-01-01 00:00:00')
    fi
    echo -e "1\t$mod_time\t$status\t$file"
  fi
done < "$MANIFEST_FILE.unsorted" | sort -k1,1 -k2,2n > "$SORTED_MANIFEST_FILE"

# Replace the unsorted manifest file with the sorted one
mv "$SORTED_MANIFEST_FILE" "$MANIFEST_FILE"

echo "----Processing Files in 'app' Folder----"

# Read the sorted manifest file line by line
while IFS=$'\t' read -r _ _ status file; do
  filename=$(basename "$file")
  case "$status" in
    A)  # Added files
        echo "Staging added file: $file"
        cp -r "$file" "$ADDED_DIR/$filename"
        ;;
    M)  # Modified files
        echo "Staging modified file: $file"
        cp -r "$file" "$MODIFIED_DIR/$filename"
        if git show HEAD~1:"$file" > /dev/null 2>&1; then
            echo "Saving previous version of modified file: $file to rollback folder"
            git show HEAD~1:"$file" > "$ROLLBACK_DIR/$filename"
        fi
        ;;
    D)  # Deleted files
        echo "Recording deleted file: $file"
        echo "$file" > "$DELETED_DIR/$filename"

        # Save the previous version of the deleted file to the rollback directory
        if git show HEAD~1:"$file" > /dev/null 2>&1; then
            echo "Saving previous version of deleted file: $file to rollback folder"
            git show HEAD~1:"$file" > "$ROLLBACK_DIR/$filename"
        fi
        ;;
  esac
done < "$MANIFEST_FILE"

# Clean up the unsorted manifest file
rm -f "$MANIFEST_FILE.unsorted"

echo "----Artifact Collection Complete----"

export DEPLOY_ARTIFACTS=1
