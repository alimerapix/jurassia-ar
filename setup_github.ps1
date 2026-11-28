# Script Setup Otomatis GitHub & GitHub Pages untuk Jurassia AR
# Dijalankan via SETUP_GITHUB.bat

Write-Host "==========================================================" -ForegroundColor Green
Write-Host "       JURASSIA AR - SETUP OTOMATIS GITHUB & GITHUB PAGES  " -ForegroundColor Yellow
Write-Host "==========================================================" -ForegroundColor Green

$folder = $PSScriptRoot
if (-not $folder) { $folder = "C:\Users\Ummu\Documents\Lomba" }
Set-Location $folder

# 1. Cek apakah Git sudah terinstall
$gitInstalled = (Get-Command git -ErrorAction SilentlyContinue)
if (-not $gitInstalled) {
    Write-Host "`n[!] Git belum terdeteksi di komputer Anda." -ForegroundColor Yellow
    Write-Host "[*] Mencoba menginstal Git secara otomatis via winget..." -ForegroundColor Cyan
    try {
        winget install --id Git.Git -e --source winget --accept-source-agreements --accept-package-agreements
        # Refresh PATH environment variable
        $env:Path = [System.Environment]::GetEnvironmentVariable("Path","Machine") + ";" + [System.Environment]::GetEnvironmentVariable("Path","User")
        $gitInstalled = (Get-Command git -ErrorAction SilentlyContinue)
    } catch {
        Write-Warning "Instalasi otomatis membutuhkan persetujuan manual atau koneksi internet."
    }
}

if (-not (Get-Command git -ErrorAction SilentlyContinue)) {
    Write-Host "`n----------------------------------------------------------" -ForegroundColor Red
    Write-Host "PANDUAN CEPAT UPLOAD KE GITHUB (TANPA GIT CLI):" -ForegroundColor White
    Write-Host "1. Buka https://github.com lalu buat repository baru (contoh: jurassia-ar)." -ForegroundColor Cyan
    Write-Host "2. Klik tombol 'uploading an existing file'." -ForegroundColor Cyan
    Write-Host "3. Tarik (drag & drop) file berikut dari folder Lomba:" -ForegroundColor Yellow
    Write-Host "   - index.html" -ForegroundColor White
    Write-Host "   - trex.glb" -ForegroundColor White
    Write-Host "   - README.md" -ForegroundColor White
    Write-Host "   - Folder jurassia_optimized_models" -ForegroundColor White
    Write-Host "4. Klik Commit Changes." -ForegroundColor Green
    Write-Host "5. Buka tab Settings -> Pages -> Source: 'Deploy from a branch' -> main -> Save." -ForegroundColor Yellow
    Write-Host "----------------------------------------------------------`n"
    Read-Host "Tekan Enter untuk keluar"
    exit
}

Write-Host "`n[+] Git terdeteksi! Memulai inisialisasi repository..." -ForegroundColor Green

# 2. Inisialisasi Git jika belum ada
if (-not (Test-Path "$folder\.git")) {
    git init
    Write-Host "[+] Repository Git berhasil dibuat." -ForegroundColor Cyan
}

# 3. Minta URL Repository dari User jika belum diset
$currentRemote = git remote get-url origin 2>$null
if (-not $currentRemote) {
    Write-Host "`nMasukkan URL Repository GitHub Anda (contoh: https://github.com/username/jurassia-ar.git):" -ForegroundColor Yellow
    $repoUrl = Read-Host "URL Repo"
    if ($repoUrl) {
        git remote add origin $repoUrl
        Write-Host "[+] Remote origin berhasil ditambahkan: $repoUrl" -ForegroundColor Green
    } else {
        Write-Warning "URL dilewati. Anda dapat menambahkannya nanti dengan: git remote add origin <URL>"
    }
} else {
    Write-Host "[+] Remote origin yang aktif: $currentRemote" -ForegroundColor Green
}

# 4. Git add & commit
Write-Host "`n[*] Menyiapkan file untuk diunggah..." -ForegroundColor Cyan
git branch -M main
git add index.html trex.glb cute_plesio.glb README.md jurassia_optimized_models sounds dino-loading.png manifest.json service-worker.js .gitignore
git commit -m "Update Jurassia AR: I2ASPO 2026 Kids Edutainment, Piko & Riri Narrators, PWA Offline Service Worker"

# 5. Push ke GitHub
Write-Host "`n[*] Mengunggah ke GitHub (git push -u origin main)..." -ForegroundColor Cyan
git push -u origin main

Write-Host "`n==========================================================" -ForegroundColor Green
Write-Host "LANGKAH TERAKHIR MENGAKTIFKAN GITHUB PAGES:" -ForegroundColor Yellow
Write-Host "1. Buka repo Anda di GitHub melalui browser." -ForegroundColor White
Write-Host "2. Masuk ke menu 'Settings' -> pilih 'Pages' di bilah kiri." -ForegroundColor White
Write-Host "3. Pada 'Branch', pilih 'main' dan folder '/ (root)', lalu klik 'Save'." -ForegroundColor Green
Write-Host "4. Tunggu 1 menit, website Anda siap dibuka di HP Android juri lomba!" -ForegroundColor Yellow
Write-Host "==========================================================" -ForegroundColor Green
Read-Host "`nTekan Enter untuk selesai"

