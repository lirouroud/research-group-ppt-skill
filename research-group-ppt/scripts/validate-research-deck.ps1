param(
  [Parameter(Mandatory = $true)]
  [string]$Deck,

  [Parameter(Mandatory = $false)]
  [ValidateSet('A', 'B')]
  [string]$Style = 'B',

  [Parameter(Mandatory = $false)]
  [int]$ExpectedSlides = 10
)

$ErrorActionPreference = 'Stop'
$deckPath = [System.IO.Path]::GetFullPath($Deck)
if (-not (Test-Path -LiteralPath $deckPath -PathType Leaf)) {
  throw "Deck does not exist: $deckPath"
}

$html = Get-Content -LiteralPath $deckPath -Raw -Encoding utf8
$countableHtml = [regex]::Replace($html, '(?s)<!--.*?-->', '')
$placeholderCount = ([regex]::Matches($html, '\[必填\]|\[选填\]')).Count
$slideCount = ([regex]::Matches($countableHtml, '<section class="slide(?:\s|")')).Count
$registeredSlideCount = ([regex]::Matches($countableHtml, '<section class="slide[^"]*"[^>]*data-layout="S\d+"')).Count
$root = Split-Path -Parent $deckPath
$refs = [regex]::Matches($html, 'images/[A-Za-z0-9._-]+') |
  ForEach-Object { $_.Value } |
  Sort-Object -Unique
$missing = @($refs | Where-Object { -not (Test-Path -LiteralPath (Join-Path $root $_)) })

if ($placeholderCount -ne 0) {
  throw "Template placeholders remain: $placeholderCount"
}
if ($slideCount -ne $ExpectedSlides) {
  throw "Expected $ExpectedSlides slides, found: $slideCount"
}
if ($missing.Count -ne 0) {
  throw "Missing image reference(s): $($missing -join ', ')"
}

if ($Style -eq 'B') {
  $upstreamCandidates = @(
    (Join-Path $HOME '.claude\skills\guizang-ppt-skill'),
    (Join-Path $HOME '.codex\skills\guizang-ppt-skill')
  )
  $upstream = $upstreamCandidates | Where-Object {
    Test-Path -LiteralPath (Join-Path $_ 'scripts\validate-swiss-deck.mjs')
  } | Select-Object -First 1

  if (-not $upstream) {
    throw 'guizang-ppt-skill validator not found under ~/.claude/skills or ~/.codex/skills'
  }

  & node (Join-Path $upstream 'scripts\validate-swiss-deck.mjs') $deckPath
  if ($LASTEXITCODE -ne 0) {
    exit $LASTEXITCODE
  }

  if ($registeredSlideCount -ne $ExpectedSlides) {
    throw "Style B requires $ExpectedSlides registered slides, found: $registeredSlideCount"
  }
}

[pscustomobject]@{
  Deck = $deckPath
  Style = $Style
  Slides = $slideCount
  RegisteredSlides = $registeredSlideCount
  Placeholders = $placeholderCount
  ReferencedImages = @($refs).Count
  MissingImages = $missing.Count
} | ConvertTo-Json -Compress
