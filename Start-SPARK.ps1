$ErrorActionPreference = "Stop"
$root = Split-Path -Parent $MyInvocation.MyCommand.Path

$launcher = Get-Command py -ErrorAction SilentlyContinue
if ($launcher) {
  $pythonExe = $launcher.Source
  $pythonArgs = @("-3", "-m", "http.server")
} else {
  $python = Get-Command python -ErrorAction SilentlyContinue
  if (-not $python) {
    Write-Host "Python 3 was not found. Install Python 3, then run Start-SPARK.bat again." -ForegroundColor Red
    exit 1
  }
  $pythonExe = $python.Source
  $pythonArgs = @("-m", "http.server")
}

$port = 8080
$listener = $null
while ($port -le 8090) {
  try {
    $listener = [System.Net.Sockets.TcpListener]::new([System.Net.IPAddress]::Loopback, $port)
    $listener.Start()
    $listener.Stop()
    break
  } catch {
    if ($listener) { try { $listener.Stop() } catch {} }
    $listener = $null
    $port++
  }
}
if (-not $listener) {
  Write-Host "Ports 8080–8090 are busy. Close an old SPARK server and try again." -ForegroundColor Red
  exit 1
}

$pythonArgs += @("$port", "--bind", "127.0.0.1")
Write-Host "Starting SPARK from: $root" -ForegroundColor Green
$server = Start-Process -FilePath $pythonExe -ArgumentList $pythonArgs -WorkingDirectory $root -PassThru -NoNewWindow
$url = "http://127.0.0.1:$port/"
$ready = $false
for ($attempt = 0; $attempt -lt 40; $attempt++) {
  if ($server.HasExited) { break }
  Start-Sleep -Milliseconds 250
  try {
    $client = [System.Net.Sockets.TcpClient]::new()
    $client.Connect("127.0.0.1", $port)
    $client.Close()
    $ready = $true
    break
  } catch {}
}
if (-not $ready) {
  if (-not $server.HasExited) { Stop-Process -Id $server.Id -Force }
  Write-Host "The local server did not become ready. Check your Python installation." -ForegroundColor Red
  exit 1
}

Write-Host "SPARK is running at $url" -ForegroundColor Green
Write-Host "This server is bound to this computer only."
Write-Host "Keep this window open while using SPARK. Press Ctrl+C here to stop it."
Start-Process $url
try {
  Wait-Process -Id $server.Id
} finally {
  if (Get-Process -Id $server.Id -ErrorAction SilentlyContinue) {
    Stop-Process -Id $server.Id -Force
  }
}
