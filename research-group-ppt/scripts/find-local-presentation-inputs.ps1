param(
  [Parameter(Mandatory = $false)]
  [string]$Directory = (Get-Location).Path
)

$ErrorActionPreference = 'Stop'
$resolved = [System.IO.Path]::GetFullPath($Directory)
if (-not (Test-Path -LiteralPath $resolved -PathType Container)) {
  throw "Directory does not exist: $resolved"
}

$templateKeyword = -join @([char]0x6A21, [char]0x677F)
$progressKeyword = -join @([char]0x7814, [char]0x7A76, [char]0x8FDB, [char]0x5C55)
$materialsKeyword = -join @([char]0x7D20, [char]0x6750)
$tutorialKeyword = -join @([char]0x6296, [char]0x97F3, [char]0x56FE, [char]0x6587, [char]0x6559, [char]0x7A0B)

function Test-IsExcludedPath($path) {
  return $path -like "*$tutorialKeyword*" -or
    $path -like '*skill-template-test*' -or
    $path -like '*\qa-*' -or
    $path -like '*\cards\*'
}

function Test-IsInMaterialsPath($path) {
  return $path -like "*\$materialsKeyword\*"
}

$pptxFiles = @(Get-ChildItem -LiteralPath $resolved -Recurse -File -Filter '*.pptx' |
  Where-Object {
    $_.Name -notlike '~$*' -and -not (Test-IsExcludedPath $_.FullName)
  })

$exactTemplates = @($pptxFiles | Where-Object { $_.Name -eq "$templateKeyword.pptx" })
$namedTemplates = @($pptxFiles | Where-Object {
  $_.Name -like "*$templateKeyword*" -and $_.Name -ne "$templateKeyword.pptx"
})
$templateCandidates = @($exactTemplates + $namedTemplates | Sort-Object @{
  Expression = { if (Test-IsInMaterialsPath $_.FullName) { 0 } else { 1 } }
}, @{
  Expression = { if ($_.Name -eq "$templateKeyword.pptx") { 0 } else { 1 } }
}, @{
  Expression = { $_.LastWriteTime }
  Descending = $true
})

$progressCandidates = @($pptxFiles | Where-Object {
  $_.Name -like "*$progressKeyword*"
} | Sort-Object @{
  Expression = { if (Test-IsInMaterialsPath $_.FullName) { 0 } else { 1 } }
}, @{
  Expression = { $_.LastWriteTime }
  Descending = $true
})

$htmlCandidates = @(Get-ChildItem -LiteralPath $resolved -Recurse -File -Filter 'index.html' |
  Where-Object { -not (Test-IsExcludedPath $_.FullName) } |
  Sort-Object LastWriteTime -Descending)

function Convert-FileInfo($file) {
  if (-not $file) { return $null }
  return [pscustomobject]@{
    Name = $file.Name
    FullName = $file.FullName
    LastWriteTime = $file.LastWriteTime.ToString('yyyy-MM-dd HH:mm:ss')
    Length = $file.Length
  }
}

[pscustomobject]@{
  Directory = $resolved
  SelectedTemplate = Convert-FileInfo ($templateCandidates | Select-Object -First 1)
  TemplateCandidates = @($templateCandidates | ForEach-Object { Convert-FileInfo $_ })
  SelectedResearchProgress = Convert-FileInfo ($progressCandidates | Select-Object -First 1)
  ResearchProgressCandidates = @($progressCandidates | ForEach-Object { Convert-FileInfo $_ })
  IndexHtmlCandidates = @($htmlCandidates | ForEach-Object { Convert-FileInfo $_ })
} | ConvertTo-Json -Depth 5
