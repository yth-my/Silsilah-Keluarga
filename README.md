# Silsilah Keluarga

Pohon silsilah keluarga Kang & Atikah beserta anak-anaknya, dalam bentuk
halaman web yang rapi dibuka di HP — dan proyek Android yang siap
di-build menjadi APK offline (build-nya nanti, atas permintaan Kang).

Tanpa NIK dan alamat rinci — hanya nama, hubungan keluarga, dan tanggal
lahir.

## Isi

- **Ayah** — Dudung Abdul Rohman, lahir 5 November 1985 (Selasa Legi)
- **Ibu** — Atikah, lahir 14 Mei 1989 (Minggu Pahing)
- **Anak-anak**
  - Ahmad Rifqy Rayhan — 6 Desember 2010
  - Muhammad Subhan Hanif — 11 November 2016
  - Farah Fairuz Fadiyah — 7 Oktober 2020 (kembar)
  - Fahad Fakhri Fauzan — 7 Oktober 2020 (kembar)

Tiap kartu menampilkan nomor silsilah, avatar inisial, nama, peran, tanggal
lahir, weton, dan umur yang dihitung otomatis. Tema hijau-emas, mode gelap
mengikuti pengaturan HP.

Layout-nya responsif dan seimbang di HP: Ayah–Ibu dua kartu sama lebar,
anak-anak tersusun 2×2 sama lebar di layar HP dan 4 sejajar di layar lebar,
tanpa gulir menyamping. Di bagian atas ada pencarian nama atau nomor
silsilah (mis. "Farah", "5", atau "05") — kartu yang cocok disorot, dan
mengetuk hasil pencarian menggulir halaman ke kartu tersebut.

## Versi web (GitHub Pages)

https://yth-my.github.io/Silsilah-Keluarga/

Aktifkan di repo ini: **Settings → Pages → Source: Deploy from a branch →
branch `main`, folder `/docs` → Save**. Tunggu 1–2 menit sampai
"Your site is live at" muncul, lalu buka linknya untuk memastikan sebelum
disebar.

Catatan: di paket gratis GitHub Pages perlu repo publik. Isinya nama dan
tanggal lahir keluarga — keputusan publik/privat ada di Kang. Membuat repo
privat lagi akan mematikan link Pages-nya.

Sumber versi web: `docs/index.html` (+ `docs/.nojekyll`).

## Menambah anggota

- **Dari halaman web:** tombol "＋ Tambah Anggota Keluarga" — tersimpan di
  perangkat yang mengisi saja (localStorage), tidak terlihat pengunjung
  lain, dan otomatis mendapat nomor silsilah berikutnya.
- **Permanen untuk semua pengunjung:** tambahkan data ke daftar `KELUARGA`
  di `docs/index.html`, formatnya:

  ```js
  { nomor:"07", nama:"Nama Lengkap", peran:"Anak", lahir:"YYYY-MM-DD", jk:"L", kelompok:"anak" },
  ```

  `nomor` adalah nomor silsilah unik untuk pencarian (bila dikosongkan,
  nomor urut berikutnya diberikan otomatis), `kelompok` diisi `"orangtua"`
  atau `"anak"`, `jk` diisi `"L"` atau `"P"`, dan `lencana` boleh ditambah
  bila perlu (mis. `"Kembar"`). Tanggal lahir, weton, dan umur dihitung
  otomatis di halaman.

Setelah mengubah `docs/index.html`, salin ulang ke
`android/assets/index.html` supaya versi APK nanti isinya sama.

## Versi Android / APK (siap build, belum di-build)

Folder `android/` berisi proyek APK offline lengkap:

- Package `id.edunusa.silsilahkeluarga`, versi awal 1.0 (versionCode 1),
  minSdk 24, targetSdk 34, tanpa izin internet.
- `MainActivity.java` membuka `assets/index.html` (salinan versi web) di
  WebView; tombol Back menutup form tambah anggota dulu, baru keluar.
- Ikon pohon keluarga emas di hijau tua (adaptive icon).
- `build.sh` — build tanpa Gradle (aapt2 + javac + d8 + zipalign +
  apksigner), pola yang sama dengan Easy Cube. Password keystore lewat
  environment `KS_PASS` atau file lokal `.keystore-pass`; keystore dan
  password tidak pernah masuk repo.
- `build-apk.yml` di root repo — workflow GitHub Actions siap ditempel
  Kang ke `.github/workflows/build.yml` bila ingin build di GitHub
  (Muse tidak bisa push file workflow).

Detail cara build ada di `android/README.md`. **APK belum di-build** —
build dilakukan nanti saat Kang meminta.

## Struktur repo

```
README.md                  dokumentasi ini
build-apk.yml              workflow Actions siap tempel (opsional)
docs/
  index.html               versi web (GitHub Pages)
  .nojekyll
android/
  README.md                dokumentasi proyek Android
  AndroidManifest.xml
  build.sh                 script build APK
  assets/index.html        salinan docs/index.html untuk APK
  src/id/edunusa/silsilahkeluarga/MainActivity.java
  res/                     ikon adaptif
```
