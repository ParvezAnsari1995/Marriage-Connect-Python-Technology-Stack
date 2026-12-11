# One-time setup for Windows (PowerShell). Run from the Marriage-Connect folder:
#   powershell -ExecutionPolicy Bypass -File .\scripts\setup_windows.ps1
$ErrorActionPreference = "Stop"
Set-Location (Split-Path -Parent $PSScriptRoot)

if (-not (Test-Path ".env")) {
    Copy-Item ".env.example" ".env"
    Write-Host ".env created from .env.example. Open it and set your passwords, then run this script again." -ForegroundColor Yellow
    exit 1
}

if (-not (Test-Path ".venv")) {
    python -m venv .venv
}

& .\.venv\Scripts\Activate.ps1
python -m pip install --upgrade pip
pip install -r requirements.txt

python manage.py makemigrations core
python manage.py migrate
Write-Host "Setup complete. Run .\scripts\run_windows.ps1 to start the website." -ForegroundColor Green
