Write-Output "=================================================="
Write-Output "SETUP: boot_denops"
Write-Output "=================================================="

$startupPath = "$HOME\AppData\Roaming\Microsoft\Windows\Start Menu\Programs\Startup\boot_denops.vbs"

$denoPath = (gcm deno | Select-Object -ExpandProperty Source)
[Environment]::SetEnvironmentVariable("DENO_RUNTIME_PATH", $denoPath, "User")

Write-Output "denoPath: $denoPath"

Set-Content -Path $startupPath  -Value 'Set ws = CreateObject("Wscript.Shell")' -Encoding UTF8
Add-Content -Path $startupPath  -Value "ws.run ""cmd /c $HOME\.config\nvim\boot_denops.bat"", vbhide" -Encoding UTF8

Write-Output "finished and all correct"

