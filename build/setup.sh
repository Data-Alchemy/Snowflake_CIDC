#!/bin/bash
DEFAULT_PYTHON_VERSION="3.10"
PYTHON_VERSION=${1:-$DEFAULT_PYTHON_VERSION}
echo "Setting up Python ${PYTHON_VERSION} for local development"
python -m venv venv
source venv/bin/activate
echo "Upgrading pip and installing required Python packages"
python -m pip install --upgrade pip
pip install snowflake-cli-labs
