# docs/ をローカルで表示確認するための簡易サーバー
# 使い方: PowerShell でこのフォルダに移動し、 .\serve-docs.ps1 を実行 → ブラウザで http://localhost:8000/ を開く
# 止めるときは Ctrl+C
param([int]$Port = 8000)
$root = Join-Path (Split-Path -Parent $MyInvocation.MyCommand.Path) 'docs'
$types = @{ '.html'='text/html; charset=utf-8'; '.json'='application/json; charset=utf-8'; '.jpg'='image/jpeg'; '.png'='image/png'; '.webp'='image/webp'; '.css'='text/css'; '.js'='text/javascript' }
$listener = New-Object System.Net.HttpListener
$listener.Prefixes.Add("http://localhost:$Port/")
$listener.Start()
"http://localhost:$Port/ で docs/ を配信しています（Ctrl+C で停止）"
try {
  while ($listener.IsListening) {
    $ctx = $listener.GetContext()
    $path = [Uri]::UnescapeDataString($ctx.Request.Url.AbsolutePath.TrimStart('/'))
    if ($path -eq '') { $path = 'index.html' }
    $file = Join-Path $root $path
    if ((Test-Path $file -PathType Leaf) -and ([IO.Path]::GetFullPath($file).StartsWith([IO.Path]::GetFullPath($root)))) {
      $bytes = [IO.File]::ReadAllBytes($file)
      $ext = [IO.Path]::GetExtension($file).ToLower()
      $ctx.Response.ContentType = if ($types.ContainsKey($ext)) { $types[$ext] } else { 'application/octet-stream' }
      $ctx.Response.OutputStream.Write($bytes, 0, $bytes.Length)
    } else { $ctx.Response.StatusCode = 404 }
    $ctx.Response.Close()
  }
} finally { $listener.Stop() }
