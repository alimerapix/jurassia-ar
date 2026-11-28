# 🦖 PANDUAN LENGKAP JURASSIA AR (EDUKASI DINOSAURUS ANAK)

Dokumen ini berisi panduan teknis dan operasional untuk menguji dan mempublikasikan project **Jurassia AR** ke GitHub Pages dalam ajang **Indonesian International Applied Science Project Olympiad (I2ASPO 2026)**.

---

## 🦕 1. Status Dinosaurus, Model 3D, Suara Asli & Narator Cilik

Setiap dinosaurus memiliki model 3D teroptimasi, suara raungan asli (ROWR!), dan narator cilik khusus yang membacakan **Fakta Unik**:

| Dinosaurus | Model 3D (`jurassia_optimized_models/`) | Suara Raungan (`sounds/`) | Narator Fakta Unik (`sounds/`) | Karakter & Fakta Sains |
| :--- | :--- | :--- | :--- | :--- |
| **🦖 T-Rex** | `trex.glb` (6.69 MB) | `trex.mp3` | **👦 Piko** (`piko-trex.mp3`) | ✅ **PBR Full Color**, animasi `idle`, `bite`, `roar`, `attack_tail`. |
| **🦏 Triceratops** | `triceratops.glb` (3.4 MB) | `triceratops.mp3` | **👧 Riri** (`riri-triceratops.mp3`) | ✅ Perisai leher bertulang & 3 tanduk kokoh. |
| **🦕 Apatosaurus** | `apatosaurus.glb` (1.58 MB) | `apatosaurus.mp3` | **👧 Riri** (`riri-apatosaurus.mp3`) | ✅ Raksasa leher panjang pemakan daun pucuk pohon. |
| **🌊 Mosasaurus** | `mosasaurus.glb` (4.58 MB) | `mosasaurus.mp3` | **👦 Piko** (`piko-mosasaurus.mp3`) | ✅ Penguasa samudra purba dengan gigi ganda tajam. |
| **🦕🌊 Thalassomedon** | `thalassomedon.glb` (3.97 MB) | `thalassomedon.mp3` | **👧 Riri** (`riri-thalassomedon.mp3`) | ✅ Reptil laut purba dengan leher 6 meter & 4 sirip dayung. |
| **🦅 Archaeopteryx** | `archaeopteryx.glb` (4.51 MB) | `archaeopteryx.mp3` | **👦 Piko** (`piko-archaeopteryx.mp3`) | ✅ Nenek moyang burung dengan sayap berbulu purba. |

---

## ✨ 2. Fitur Interaktif Unggulan Ramah Anak

1. **Tombol "Fakta Unik" Narator Cilik:**
   - Tombol **🗣️ Fakta Unik** secara dinamis menampilkan narator bertugas (`👦 Piko` atau `👧 Riri`).
   - Tombol pengalih manual disampingnya telah disederhanakan/dihilangkan sehingga ramah dan intuitif bagi anak-anak.
2. **Akselerasi Wi-Fi Lemah & Full Offline Mode (PWA Service Worker):**
   - Dilengkapi `service-worker.js` dan `manifest.json`.
   - Menggunakan strategi *Cache-First*: Setelah QR code di-scan pertama kali, seluruh aset 3D, suara raungan, dan audio narasi tersimpan di memori perangkat (`CacheStorage`).
   - Pengguna dengan koneksi Wi-Fi lambat tidak akan mengalami *buffering*, bahkan aplikasi tetap dapat dibuka dan dinikmati secara **100% OFFLINE**.
3. **Mode Juri Ilmiah (I2ASPO 2026):**
   - Mengintegrasikan hasil penelitian resmi dari MTs Darul Qur'an Wahid Hasyim Yogyakarta.
   - Menyajikan judul riset, susunan tim peneliti, urgensi literasi sains fase operasional konkret (Piaget), metode R&D Model 4D, serta arsitektur SLAM Surface Tracking & Sensor Fusion.
4. **Efek Kemenangan Kuis (YAYYY!):**
   - Menjawab kuis benar memicu audio sorak riang `Yayyy Sound Effect.mp3` (`yayy.mp3`) dan hujan bintang.
5. **Background Music (BGM):**
   - Musik ceria `TV Time Instrumental.mp3` (`bgm.mp3`) dengan tombol switch `🎵 Musik: ON/OFF`.
6. **Partikel Sentuh / Klik Interaktif:**
   - Letupan bintang ceria (⭐ ✨ 🎈 💖 🌟 🦕) saat layar disentuh.
7. **Animasi Loading 3D Melayang:**
   - Model 3D `cute_plesio.glb` melayang memantul halus selama transisi unduhan.
8. **Tombol ROWR!:**
   - Memainkan raungan asli dengan respons audio instan tanpa jeda.

---

## 🌐 3. Panduan Publikasi ke GitHub Pages

### Langkah 1: Buat Repository di GitHub
1. Buka [https://github.com](https://github.com) lalu login.
2. Klik tombol hijau **New** (Buat Repository Baru).
3. Beri nama repository, contohnya: `jurassia-ar`.
4. Pilih **Public**.
5. Klik **Create repository**, lalu salin URL repository Anda (contoh: `https://github.com/username/jurassia-ar.git`).

### Langkah 2: Jalankan Script Otomatis
1. Buka folder `C:\Users\Ummu\Documents\Lomba`.
2. Klik 2x file **`SETUP_GITHUB.bat`**.
3. Saat diminta memasukkan URL Repo, tempelkan (paste) URL yang disalin di Langkah 1 tadi.
4. Script akan otomatis mengunggah seluruh model 3D teroptimasi, suara asli, gambar, manifest, dan service-worker ke GitHub.

### Langkah 3: Aktifkan GitHub Pages (1 Menit)
1. Buka halaman repository Anda di GitHub.
2. Klik menu **Settings** di kanan atas tab repository ➡️ pilih **Pages** di bilah kiri.
3. Pada bagian **Branch**, pilih `main` dan folder `/(root)`, lalu klik tombol **Save**.
4. Tunggu sekitar 1 menit, Anda akan mendapatkan URL HTTPS publik:
   `https://username.github.io/jurassia-ar/`
5. Cetak atau tampilkan QR code dari URL tersebut pada buku cerita agar juri dapat langsung membuka WebAR di HP Android mereka!
