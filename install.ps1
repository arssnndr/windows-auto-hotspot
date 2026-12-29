# Set path script secara dinamis
$scriptPath = Join-Path $PSScriptRoot "enable_hotspot.ps1"
$xmlPath = Join-Path $PSScriptRoot "task.xml"

# Update path di task.xml (jika perlu)
$content = Get-Content $xmlPath
$content = $content -replace 'C:\Users\ariss\AppData\Local\hermes\cache\scratch\enable_hotspot_silent.ps1', $scriptPath
$content | Set-Content $xmlPath

schtasks /create /tn "AutoEnableHotspot" /xml "$xmlPath" /f
Write-Host "Task berhasil dibuat."
