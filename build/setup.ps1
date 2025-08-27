param(
    [string]$PythonVersion = "3.10"
)
Write-Host "Setting up Python $PythonVersion for local environment"
py -${PythonVersion} -m venv venv
$venvActivate = ".\venv\Scripts\Activate.ps1"
if (Test-Path $venvActivate) {
    & $venvActivate
} else {
    Write-Host "Could not find the virtual environment activation script. Please ensure you are in the correct directory."
    exit 1
}
Write-Host "Upgrading pip and installing required Python packages"
python -m pip install --upgrade pip
pip install snowflake-cli-labs pandas
Write-Host "Python $PythonVersion environment setup is complete."
