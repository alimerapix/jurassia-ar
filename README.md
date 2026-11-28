# 🦖 JURASSIA AR - Interactive Dinosaur Edutainment Experience

> **Pengembangan Buku Cerita Bergambar Bertema Dinosaurus Beserta Visualisasi 3D melalui QR Code untuk Meningkatkan Minat Baca dan Pengetahuan Umum Anak Usia 7-10 Tahun**  
> *Indonesian International Applied Science Project Olympiad (I2ASPO 2026)*  
> **MTs Darul Qur'an Wahid Hasyim Yogyakarta**

---

## 🌟 Fitur Utama

- **Zero-Install WebAR (SLAM & Surface Tracking):** Menampilkan dinosaurus 3D di ruangan nyata via Google ARCore & WebXR menggunakan sensor Kamera & Gyroscope (IMU) tanpa unduh aplikasi.
- **PWA & Akselerasi Offline (Weak Wi-Fi Ready):** Dilengkapi *Service Worker Cache-First* dan *Web App Manifest*. Begitu di-scan via QR Code, seluruh model 3D dan suara tersimpan di *CacheStorage* sehingga tetap lancar tanpa *buffering* dan dapat berjalan 100% OFFLINE.
- **6 Dinosaurus 3D Teroptimasi (<7MB):**
  - 🦖 **T-Rex:** Tekstur PBR Full Color, animasi *idle, bite, roar, attack_tail*.
  - 🦏 **Triceratops:** Perisai leher & tanduk pelindung.
  - 🦕 **Apatosaurus:** Raksasa leher panjang pemakan daun tinggi.
  - 🌊 **Mosasaurus:** Monster laut purba berekor dayung.
  - 🦕🌊 **Thalassomedon:** Reptil laut berleher 6 meter.
  - 🦅 **Archaeopteryx:** Nenek moyang burung dengan sayap berbulu.
- **Narator Cilik Ramah Anak (Fakta Unik):**
  - **👦 Piko:** T-Rex, Mosasaurus, Archaeopteryx.
  - **👧 Riri:** Triceratops, Apatosaurus, Thalassomedon.
- **Suara Raungan Asli (ROWR!):** Suara raungan nyata predator purba berespons instan.
- **Gamifikasi Kuis Seru:** Tebak dinosaurus dengan efek suara perayaan *YAYYY!* (`yayy.mp3`) dan hujan bintang.
- **Background Music (BGM):** Lagu ceria *TV Time Instrumental* (`bgm.mp3`).
- **Sentuhan Interaktif:** Letupan partikel bintang ceria saat layar disentuh.
- **Animasi Loading 3D Melayang:** `cute_plesio.glb` yang melompat dan berputar halus di tengah layar.
- **Mode Juri Ilmiah:** Ringkasan komprehensif makalah riset I2ASPO 2026, Model 4D (Define, Design, Develop, Disseminate), dan arsitektur SLAM.

---

## 🚀 Cara Menjalankan & Menguji

### 1. Uji Coba di Komputer / Laptop (Local Preview):
- Klik 2x file **`JALANKAN_PREVIEW.bat`**.
- Browser akan otomatis terbuka di `http://localhost:8080/`.

### 2. Publikasi ke GitHub Pages (Untuk Juri Lomba):
1. Buat repository baru di [GitHub](https://github.com) (contoh: `jurassia-ar`).
2. Klik 2x file **`SETUP_GITHUB.bat`** di folder ini dan masukkan URL repository.
3. Buka GitHub -> **Settings** -> **Pages** -> pilih branch `main` -> klik **Save**.
4. Website aktif di `https://[username].github.io/jurassia-ar/`.
5. Tampilkan QR Code di buku cerita fisik untuk di-scan juri!

---

## 📂 Struktur Berkas
- `index.html`: Aplikasi utama Jurassia AR WebXR.
- `manifest.json`: Konfigurasi Progressive Web App (PWA).
- `service-worker.js`: Cache-first offline worker untuk akselerasi Wi-Fi lambat.
- `jurassia_optimized_models/`: Model 3D glTF/GLB teroptimasi.
- `sounds/`: Suara raungan asli, narator cilik Piko & Riri, BGM, dan SFX kuis.
- `cute_plesio.glb` & `dino-loading.png`: Aset maskot loading ramah anak.
- `setup_github.ps1` & `SETUP_GITHUB.bat`: Skrip otomatisasi publikasi GitHub.
- `PANDUAN_AR_ANDROID.md`: Panduan lengkap operasional proyek.
