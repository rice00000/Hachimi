param(
  [int]$Port = 8000,
  [switch]$NoBrowser
)

$ErrorActionPreference = "Stop"
$root = Split-Path -Parent $MyInvocation.MyCommand.Path
$url = "http://127.0.0.1:$Port/index.html"

Set-Location $root

Write-Host "Preview server running at: $url by Wei Xu"
Write-Host "Press Ctrl+C to stop."

if (-not $NoBrowser) {
  Start-Process $url
}

python -m http.server $Port --bind 127.0.0.1
