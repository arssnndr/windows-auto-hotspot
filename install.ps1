$scriptPath = Join-Path $PSScriptRoot "enable_hotspot.ps1"
$action = "powershell.exe -NoProfile -ExecutionPolicy Bypass -WindowStyle Hidden -File `"$scriptPath`""

schtasks /create /tn "AutoEnableHotspot" /tr $action /sc ONEVENT /ec "Microsoft-Windows-WLAN-AutoConfig/Operational" /mo "*[System[(EventID=8001)]]" /f
if ($LASTEXITCODE -eq 0) {
    Write-Host "Task AutoEnableHotspot berhasil dibuat."
} else {
    exit $LASTEXITCODE
}
