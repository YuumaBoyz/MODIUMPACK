param(
  [string]$SourceDir = "$PSScriptRoot\..\mods_payload",
  [string]$OutZip = "$PSScriptRoot\..\mods_payload\mods_payload.zip"
)
Write-Host "[MODIUM] Building local mods payload..."
Add-Type -AssemblyName System.IO.Compression.FileSystem
if (Test-Path $OutZip) { Remove-Item $OutZip -Force }
[System.IO.Compression.ZipFile]::CreateFromDirectory($SourceDir, $OutZip)
Write-Host "[MODIUM] Done: $OutZip"
