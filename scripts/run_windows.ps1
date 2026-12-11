# Start the Django development server. Run from the Marriage-Connect folder:
#   powershell -ExecutionPolicy Bypass -File .\scripts\run_windows.ps1
$ErrorActionPreference = "Stop"
Set-Location (Split-Path -Parent $PSScriptRoot)

if (-not (Test-Path ".venv")) {
    Write-Host "Run setup_windows.ps1 first." -ForegroundColor Red
    exit 1
}

& .\.venv\Scripts\Activate.ps1
python manage.py runserver 0.0.0.0:8000
