#!/bin/bash

# Function to replace environment variables in a file
replace_env_vars() {
    local env=$1
    local file=$2
    local env_file="env_replacements.json"
    
    # Read JSON and extract the environment variables for the specified environment
    keys=$(jq -r --arg env "$env" '.[$env] | keys[]' $env_file)
    
    for key in $keys; do
        value=$(jq -r --arg env "$env" --arg key "$key" '.[$env][$key]' $env_file)
        sed -i "s/{{$key}}/$value/g" $file
    done
}

# Usage check
if [ "$#" -ne 2 ]; then
    echo "Usage: $0 <environment> <file>"
    exit 1
fi

# Assign arguments to variables
ENVIRONMENT=$1
FILE=$2

# Check if the file exists
if [ ! -f "$FILE" ]; then
    echo "File not found!"
    exit 1
fi

# Replace environment variables in the specified file
replace_env_vars $ENVIRONMENT $FILE

echo "Environment variables replaced for $ENVIRONMENT in $FILE"
