# MeloMovie

Aplikasi streaming film & drama berbasis Flutter yang ramah lansia dan penyandang disabilitas.

🌐 **Live (GitHub Pages):** https://astti8.github.io/Project_MeloMovie_Asti/

## Fitur

- Katalog film & drama dengan banner "Naik Daun Bulan Ini" dan rekomendasi
- Filter berdasarkan jenis, genre, dan negara + pencarian judul/pemain
- Detail film: poster, sinopsis, produser, sutradara, pemain, durasi, tahun, rating
- Pemutar video (`video_player`) dengan kontrol play/pause dan maju/mundur 10 detik
- Langganan: pilih paket, metode pembayaran, QRIS (kode QR), proses, dan struk transaksi
- Halaman akun: profil, aturan aplikasi, bahasa (ID/EN/MS), panduan aksesibilitas
- Aksesibilitas: pengatur ukuran teks, mode kontras tinggi, label semantik

## Struktur

```
lib/
├── data/movies.dart        # data katalog film
├── l10n/strings.dart       # terjemahan ID / EN / MS
├── models/movie.dart
├── screens/                # welcome, auth, home, detail, player, payment, account
├── services/app_state.dart # state login, langganan, bahasa, aksesibilitas
└── widgets/common.dart     # NetImage, MovieCard
```

## Menjalankan

```bash
flutter pub get
flutter run -d chrome     # versi web
flutter run               # Android / iOS / desktop
flutter test
```

## Deploy ke GitHub Pages

Workflow `.github/workflows/deploy-web.yml` otomatis build web dan deploy ke GitHub Pages
setiap kali ada push ke branch `main`.

Agar berhasil, di repo GitHub buka **Settings → Pages → Build and deployment** dan pilih
**Source: GitHub Actions**.

Build manual:

```bash
flutter build web --release --base-href /Project_MeloMovie_Asti/
```

## Build APK

Workflow `.github/workflows/build-apk.yml` membuat APK release dan mengunggahnya sebagai artifact.
