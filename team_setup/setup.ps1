$ErrorActionPreference = "Stop"
Set-Location "$PSScriptRoot\.."

conda env create -f environment.yml

if ($LASTEXITCODE -ne 0) {
    throw "Environment creation failed."
}

conda run -n lerobot python -m pip install -e . --no-deps

if ($LASTEXITCODE -ne 0) {
    throw "LeRobot installation failed."
}

Write-Host "LeRobot setup complete!"