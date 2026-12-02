# site/ の内容から、GitHub Pages にそのまま置ける docs/ フォルダを作る
# 使い方: PowerShell でこのファイルのあるフォルダに移動し、 .\build-pages.ps1 を実行
$ErrorActionPreference = 'Stop'
$root = Split-Path -Parent $MyInvocation.MyCommand.Path
$src  = Join-Path $root 'site'
$out  = Join-Path $root 'docs'

if (Test-Path $out) { Remove-Item $out -Recurse -Force }
New-Item -ItemType Directory -Force $out | Out-Null

# 画像とデータをコピー
Copy-Item (Join-Path $src 'img')  (Join-Path $out 'img')  -Recurse
Copy-Item (Join-Path $src 'data') (Join-Path $out 'data') -Recurse

# claude.ai 用の index.html を、単独で動く HTML 文書に整える
$page = [IO.File]::ReadAllText((Join-Path $src 'index.html'), [Text.Encoding]::UTF8)
$page = $page -replace '<meta name="claude:viewport-fit-sides"[^>]*>\r?\n?', ''
$cut  = $page.IndexOf('</style>') + '</style>'.Length
$head = $page.Substring(0, $cut)
$body = $page.Substring($cut)

$doc = @"
<!doctype html>
<html lang="ja">
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1, viewport-fit=cover">
<meta property="og:type" content="website">
<meta property="og:title" content="神崎琴音 KANZAKI KOTONE">
<meta property="og:description" content="俳優、歌い手、書き手。神崎琴音の仕事と生活と、生存の記録。">
<style>body{margin:0}[hidden]{display:none!important}</style>
$head
</head>
<body>
$body
</body>
</html>
"@
[IO.File]::WriteAllText((Join-Path $out 'index.html'), $doc, (New-Object Text.UTF8Encoding $false))

# GitHub Pages の Jekyll 処理を止める（ファイルをそのまま配信させる）
[IO.File]::WriteAllText((Join-Path $out '.nojekyll'), '', (New-Object Text.UTF8Encoding $false))

$files = Get-ChildItem $out -Recurse -File
"docs/ を作成しました: $($files.Count) ファイル, $([Math]::Round(($files | Measure-Object Length -Sum).Sum / 1MB, 1)) MB"
