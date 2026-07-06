param(
  [string]$ProjectMemoryRoot = "c:\Users\Administrator\.trae\memory\projects\-e-ProjectTemp-lash-curler",
  [string]$OutDir = "e:\ProjectTemp\lash curler"
)

$inputs = @(
  Join-Path $ProjectMemoryRoot "20260625\session_memory_6a3cd51ead490c42fd6bdbce.jsonl",
  Join-Path $ProjectMemoryRoot "20260626\session_memory_6a3cd51ead490c42fd6bdbce.jsonl"
)

$items = @()
foreach ($p in $inputs) {
  if (Test-Path $p) {
    $items += Get-Content -LiteralPath $p | ForEach-Object { $_ | ConvertFrom-Json }
  }
}

$items = $items | Sort-Object message_summary_time

$md = $items | ForEach-Object {
@"
## $($_.message_summary_time)
- 意图：$($_.intent)
- 动作：$([string]::Join('；', $_.actions))
- 结果：$($_.outcome)
- 经验：$([string]::Join('；', $_.learned))

"@
}

$utf8Out = Join-Path $OutDir "chat_export_utf8.md"
$ansiOut = Join-Path $OutDir "chat_export_ansi.md"

$md | Out-File -LiteralPath $utf8Out -Encoding utf8BOM
$md | Out-File -LiteralPath $ansiOut -Encoding default

Write-Output $utf8Out
Write-Output $ansiOut
