param(
  [Parameter(Mandatory = $false)]
  [string]$Directory = (Get-Location).Path
)

$ErrorActionPreference = 'Stop'
$resolved = [System.IO.Path]::GetFullPath($Directory)
if (-not (Test-Path -LiteralPath $resolved -PathType Container)) {
  throw "Directory does not exist: $resolved"
}

$keyword = -join @([char]0x7814, [char]0x7A76, [char]0x8FDB, [char]0x5C55)
$files = Get-ChildItem -LiteralPath $resolved -File -Filter '*.pptx' |
  Where-Object { $_.Name -like "*$keyword*" } |
  Sort-Object LastWriteTime -Descending

if (-not $files) {
  throw "No research-progress PPTX files found in: $resolved"
}

$latest = $files | Select-Object -First 1
[pscustomobject]@{
  Name = $latest.Name
  FullName = $latest.FullName
  LastWriteTime = $latest.LastWriteTime.ToString('yyyy-MM-dd HH:mm:ss')
  Length = $latest.Length
} | ConvertTo-Json -Compress
