#!/bin/bash

# Script to roll back artifacts for ADF CICD pipeline.
# This script will iterate over the files in the rollback directory
# and pass each file name to the snow command for rollback.

set -e

# Define directories
ARTIFACTS_DIR="../release/Artifacts"
ROLLBACK_DIR="$ARTIFACTS_DIR/rollback"
REMOVE_FILE="$ROLLBACK_DIR/remove_artifacts.txt"
CONFIG_FILE="./env/dev_config.toml"

# Function to deploy files using the snow command
deploy_file() {
  local file=$1
  echo "Rolling back file: $file"
  snow --config-file "$CONFIG_FILE" --filename "$file"
}

echo "----Rolling Back Files----"
for file in "$ROLLBACK_DIR"/*; do
  if [ -f "$file" ] && [[ "$file" != "$REMOVE_FILE" ]]; then
    deploy_file "$file"
  fi
done

#deletes not allowed
# echo "----Handling Files to Remove----"
# if [ -f "$REMOVE_FILE" ]; then
#   while IFS= read -r line; do
#     file_to_remove=$(echo "$line" | sed 's/drop //')
#     echo "Removing file: $file_to_remove"
#     snow --config-file "$CONFIG_FILE" --filename "$file_to_remove" --remove
#   done < "$REMOVE_FILE"
# fi

echo "----Rollback Complete----"
