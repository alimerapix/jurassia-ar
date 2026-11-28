# Script Server Web Lokal Jurassia AR untuk Pengujian Real-Time di PC & Android
# Dibuat untuk Project Lomba

Write-Host "==========================================================" -ForegroundColor Green
Write-Host "       JURASSIA AR - LOCAL SERVER PREVIEW                 " -ForegroundColor Yellow
Write-Host "==========================================================" -ForegroundColor Green

$port = 8080
$folder = $PSScriptRoot
if (-not $folder) { $folder = (Get-Location).Path }

# Dapatkan IP Address Lokal WiFi / LAN
$localIP = (Get-NetIPAddress -AddressFamily IPv4 | Where-Object { 
    $_.InterfaceAlias -notmatch "Loopback|vEthernet|Virtual" -and $_.IPAddress -notlike "169.254*" 
} | Select-Object -First 1).IPAddress

if (-not $localIP) { $localIP = "localhost" }

Write-Host "`n[+] Folder Aktif : $folder" -ForegroundColor Cyan
Write-Host "[+] Local URL (PC)   : http://localhost:$port" -ForegroundColor Green
Write-Host "[+] Mobile URL (HP)  : http://$($localIP):$port" -ForegroundColor Yellow
Write-Host "`n--> Buka kamera HP Android Anda atau ketik URL Mobile di Chrome HP." -ForegroundColor White
Write-Host "--> Tekan CTRL + C di jendela ini untuk mematikan server.`n" -ForegroundColor Gray

# Buka otomatis di browser PC
Start-Process "http://localhost:$port"

# Inisialisasi HTTP Listener
$listener = New-Object System.Net.HttpListener
$listener.Prefixes.Add("http://*:$port/")
try {
    $listener.Start()
} catch {
    Write-Warning "Port $port mungkin memerlukan izin Administrator atau sedang digunakan. Mencoba http://localhost:$port/"
    $listener = New-Object System.Net.HttpListener
    $listener.Prefixes.Add("http://localhost:$port/")
    $listener.Start()
}

$mimeTypes = @{
    ".html" = "text/html; charset=utf-8"
    ".css"  = "text/css"
    ".js"   = "application/javascript"
    ".json" = "application/json"
    ".png"  = "image/png"
    ".jpg"  = "image/jpeg"
    ".jpeg" = "image/jpeg"
    ".webp" = "image/webp"
    ".glb"  = "model/gltf-binary"
    ".gltf" = "model/gltf+json"
    ".mp3"  = "audio/mpeg"
    ".wav"  = "audio/wav"
}

while ($listener.IsListening) {
    try {
        $context = $listener.GetContext()
        $request = $context.Request
        $response = $context.Response

        $urlPath = $request.Url.LocalPath.TrimStart('/')
        if ([string]::IsNullOrWhiteSpace($urlPath)) { $urlPath = "index.html" }
        $urlPath = [System.Uri]::UnescapeDataString($urlPath)

        $filePath = Join-Path $folder $urlPath.Replace('/', '\')

        if (Test-Path $filePath -PathType Leaf) {
            $ext = [System.IO.Path]::GetExtension($filePath).ToLower()
            $contentType = if ($mimeTypes.ContainsKey($ext)) { $mimeTypes[$ext] } else { "application/octet-stream" }
            $response.ContentType = $contentType
            $response.AddHeader("Access-Control-Allow-Origin", "*")
            $response.AddHeader("Cache-Control", "public, max-age=86400")

            $bytes = [System.IO.File]::ReadAllBytes($filePath)
            $response.ContentLength64 = $bytes.Length
            $response.OutputStream.Write($bytes, 0, $bytes.Length)
        } else {
            $response.StatusCode = 404
            $msg = [System.Text.Encoding]::UTF8.GetBytes("404 - File Not Found: $urlPath")
            $response.OutputStream.Write($msg, 0, $msg.Length)
        }
        $response.Close()
    } catch {
        # ignore context cancellation on exit
    }
}

