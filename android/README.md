# Silsilah Keluarga — proyek Android (siap build, belum di-build)

Proyek APK offline dari versi web Silsilah Keluarga (`docs/index.html` di
repo ini). **APK-nya belum di-build** — Kang meminta build-nya nanti saja.

- Package: `id.edunusa.silsilahkeluarga`
- Versi awal: 1.0 (versionCode 1), minSdk 24, targetSdk 34
- Tanpa izin internet — sepenuhnya offline, isi sama dengan versi web.
- Tombol Back HP: menutup form tambah anggota dulu, baru keluar aplikasi.
- Ikon: pohon keluarga emas di hijau tua (adaptive icon, API 26+).

## Isi folder

- `AndroidManifest.xml` — package, versi, label, ikon.
- `src/id/edunusa/silsilahkeluarga/MainActivity.java` — WebView offline
  membuka `assets/index.html`.
- `assets/index.html` — salinan persis `docs/index.html` (versi web).
  **Kalau versi web berubah, salin ulang file ini sebelum build.**
- `res/` — ikon adaptif vector.
- `build.sh` — build tanpa Gradle (aapt2 + javac + d8 + zipalign +
  apksigner), pola yang sama dengan Easy Cube.
- `.gitignore` — keystore, password, hasil build tidak masuk repo.

## Cara build nanti (saat Kang meminta)

1. Siapkan `tools/jdk` dan `tools/sdk` lokal (atau symlink ke toolchain).
2. Set password keystore lewat environment `KS_PASS` atau file lokal
   `.keystore-pass`. Keystore dibuat otomatis saat build pertama
   (alias `silsilah`) dan **wajib disimpan** — update berikutnya harus
   memakai keystore yang sama agar bisa menimpa versi lama.
   Keystore dan password tidak pernah masuk repo/chat.
3. Jalankan `./build.sh`. Hasil: `build/silsilah-keluarga-v1.0.apk`.

Catatan ikon: PNG mipmap untuk API 24–25 belum ada di repo (push teks
saja); ikon adaptif vector untuk API 26+ sudah lengkap. Buat PNG-nya
lokal saat build bila perlu mendukung API 24–25.

Alternatif build di GitHub Actions: file `build-apk.yml` di root repo
siap ditempel Kang ke `.github/workflows/build.yml` (Muse tidak bisa
push file workflow). Workflow itu build APK debug dan mengunggahnya
sebagai artifact.
