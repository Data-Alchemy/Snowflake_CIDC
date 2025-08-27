
param(
    [string]$CONFIG_FILE = "./app/env/dev_config.toml"
)
$ErrorActionPreference = "Stop"



# Script to deploy artifacts for CICD pipeline.
# This script will iterate over the files in the Artifacts directories
# and pass each file name to the snow command.



# Define directories
$ARTIFACTS_DIR = "./release/Artifacts"
$ADDED_DIR = Join-Path -Path $ARTIFACTS_DIR -ChildPath "added"
$MODIFIED_DIR = Join-Path -Path $ARTIFACTS_DIR -ChildPath "modified"
$DELETED_DIR = Join-Path -Path $ARTIFACTS_DIR -ChildPath "deleted"



# Function to deploy files using the snow command
function Deploy-File {
    param (
        [string]$File
    )
    
    Write-Host "Deploying file: $File"
    snow --config-file "$CONFIG_FILE" sql --filename """$file"""
}
Write-Host "----Preforming prerun steps----"
snow --config-file "$CONFIG_FILE" sql --filename "./app/prepare_data.sql"

Write-Host "----Deploying Added Files----"
Get-ChildItem -Path $ADDED_DIR -File | ForEach-Object {
    Deploy-File -File $_.FullName
}

Write-Host "----Deploying Modified Files----"
Get-ChildItem -Path $MODIFIED_DIR -File | ForEach-Object {
    Deploy-File -File $_.FullName
}

# Deletions not allowed for now
# Write-Host "----Handling Deleted Files----"
# Get-ChildItem -Path $DELETED_DIR -File | ForEach-Object {
#     Deploy-File -File $_.FullName
# }

Write-Host "----Deployment Complete----"
