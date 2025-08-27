#!/bin/bash

# Script to deploy artifacts for ADF CICD pipeline.
# This script will iterate over the files in the Artifacts directories
# and pass each file name to the snow command.

set -e

# Define directories
ARTIFACTS_DIR="./release/Artifacts"
ADDED_DIR="$ARTIFACTS_DIR/added"
MODIFIED_DIR="$ARTIFACTS_DIR/modified"
DELETED_DIR="$ARTIFACTS_DIR/deleted"

# Accept CONFIG_FILE as a parameter with a default value
CONFIG_FILE=${1:-"./app/env/dev_config.toml"}

# Function to deploy files using the snow command
deploy_file() {
  local file=$1
  echo "Deploying file: $file"
  snow --config-file "$CONFIG_FILE" sql --filename "$file"
}

echo "----Performing prerun steps----"
snow --config-file "$CONFIG_FILE" sql --filename "./app/prepare_data.sql"

echo "----Deploying Added Files----"
for file in "$ADDED_DIR"/*; do
  if [ -f "$file" ]; then
    deploy_file "$file"
  fi
done

echo "----Deploying Modified Files----"
for file in "$MODIFIED_DIR"/*; do
  if [ -f "$file" ]; then
    deploy_file "$file"
  fi
done

# Deletions not allowed for now
# echo "----Handling Deleted Files----"
# for file in "$DELETED_DIR"/*; do
#   if [ -f "$file" ]; then
#     deploy_file "$file"
#   fi
# done

echo "----Deployment Complete----"
