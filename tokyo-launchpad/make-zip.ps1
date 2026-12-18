$ErrorActionPreference = "Stop"

$projectDirectory = $PSScriptRoot
$outputDirectory = Split-Path -Parent $projectDirectory
$zipPath = Join-Path $outputDirectory "tokyo-launchpad.zip"

if (Test-Path -LiteralPath $zipPath) {
    Remove-Item -LiteralPath $zipPath -Force
}

Add-Type -AssemblyName System.IO.Compression.FileSystem
[System.IO.Compression.ZipFile]::CreateFromDirectory(
    $projectDirectory,
    $zipPath,
    [System.IO.Compression.CompressionLevel]::Optimal,
    $false
)

Write-Output "Created $zipPath"
