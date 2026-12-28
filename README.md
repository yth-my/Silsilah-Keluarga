# Silsilah Keluarga

Silsilah keluarga besar Tanjungsari Timur, Subang, dalam bentuk halaman web
yang rapi dibuka di HP — dan proyek Android yang siap di-build menjadi APK
offline (build-nya nanti, atas permintaan Kang).

Ikon website (favicon) berupa **pohon keluarga hijau-emas**, sama temanya
dengan ikon aplikasi Android.

Tampilan awal adalah **menu pilihan** dengan enam menu — **Silsilah
H. Mukhtar**, **Silsilah H. Syuja'i**, **Cari Anggota** (nama/NIS kedua
silsilah), **Galeri Foto**, **Asal-Usul** (keterangan leluhur kedua
silsilah), dan **Usulan / Tambah Data** — di bawahnya sambutan
"Temukan Sejarah Keluarga" dengan ringkasan jumlah anggota. Isi silsilah
tampil dengan urutan persis seperti baris pada file spreadsheet:

- **Silsilah H. Mukhtar** — Raitam (H. Mukhtar) bin Arsim & Hj. Hapsyah,
  89 anggota terdata (83 bernama, 6 NIS belum terdata namanya) dalam
  6 cabang keturunan (NIS 7.1–7.6). Data tahun 1988. Dilengkapi keterangan
  asal-usul: AKI SUTA (ARSIM) BIN AKI SUTI mempunyai anak 7 orang —
  1. KESTI, 2. HJ. SALAMAH, 3. HJ. MARYAM, 4. UWIN, 5. H. SULAEMAN, 6. RAKIS, 7. RAITAM
- **Silsilah H. Syuja'i** — H. Syuja'i bin H. Tarwa & Hj. Rukoyah,
  60 anggota terdata (45 bernama, 15 NIS belum terdata namanya) dalam
  9 cabang keturunan (NIS 1.1–1.9). Data tahun 2025. Dilengkapi keterangan
  asal-usul: H. TARWA mempunyai anak 5 orang —
  1. H. SYUJA'I, 2. CARSIH, 3. RASTEM, 4. KERSIH, 5. CASIM.

Sumber data: spreadsheet **Silsilah Keluarga 2025**, tab `H. Mukhtar` dan
`H. Syuja'i`. Tiap anggota menampilkan NIS (Nomor Induk Silsilah), nama,
dan pasangan/bin/binti bila terdata, tersusun menjorok mengikuti generasi
dan dikelompokkan per cabang yang bisa dibuka-tutup. **Nomor HP dari
spreadsheet tidak ditampilkan** karena repo ini publik.

Layout-nya elegan dan responsif, seimbang di HP tanpa gulir menyamping
(indentasi generasi dibatasi di layar sempit, judul serif, kartu berarsir
lembut), tema hijau-emas, mode gelap mengikuti pengaturan HP. Di bagian atas ada
pencarian nama atau NIS (mis. "Dudung" atau "7.3.4") yang mencari di
**kedua** silsilah — mengetuk hasil pencarian berpindah menu bila perlu,
lalu menggulir halaman ke anggota tersebut.

Setiap tahap/generasi dibedakan warnanya (Kepala cokelat-emas, Generasi 1
hijau, 2 biru, 3 ungu, 4 merah muda, 5+ teal) pada lencana NIS, garis
kiri, dan latar kartu, lengkap dengan legenda warna. Tiap anggota (dan
kepala silsilah) punya tombol **+** untuk menambah anak (NIS berikutnya
otomatis) atau melengkapi/mengubah data yang belum terdata, termasuk
**tanggal lahir** (boleh kosong; tampil di kartu bila diisi). Tambahan itu
tersimpan di perangkat pengisi (localStorage) **dan** terkirim sebagai
usulan ke tab **Usulan Masuk** spreadsheet *Silsilah Keluarga Github*
(lewat Apps Script Web app) untuk diperiksa dulu. Tab utama tidak berubah
otomatis; yang disetujui dipindahkan pengelola ke tab utama, lalu data web
diperbarui — barulah tampil untuk semua. Begitu data resmi spreadsheet sama
dengan perubahan lokal (nama dan pasangan), perubahan lokal itu dibersihkan
otomatis dan tanda *di perangkat ini* hilang; tanggal lahir yang belum ada
di spreadsheet tetap tersimpan lokal dengan tanda kecil di baris tanggalnya.

**Tombol kurangi (−):** tiap anggota juga punya tombol **−** di samping
tombol **+**, untuk berjaga-jaga salah input. Pada tambahan bertanda
*di perangkat ini*, tombol − menghapus tambahan itu (beserta tambahan
turunannya) dari perangkat pengisi setelah konfirmasi; usulan yang sudah
terkirim ke spreadsheet tidak ikut terhapus. Pada anggota resmi, tombol −
**tidak langsung menghapus data**: pengguna bisa mengirim **usulan hapus**
dengan alasan (tercatat di tab *Usulan Masuk* bertanda `[USULAN HAPUS]`,
menunggu diperiksa pengelola) atau membuka **koreksi data**
(lengkapi/ubah). Bila anggota resmi punya perubahan lokal di perangkat,
tombol − juga menawarkan menghapus perubahan itu untuk kembali ke data
spreadsheet.

**Foto profil anggota:** tiap anggota (termasuk kepala silsilah) tampil
dengan lingkaran inisial/foto di kartunya. Pengguna mengetuk tombol **+**
pada orangnya lalu memilih **Foto profil** (atau mengetuk lingkaran
inisialnya), memilih foto — foto dipotong persegi dan diperkecil otomatis
di perangkat, lalu terkirim sebagai usulan (jenis `foto-profil`) ke
subfolder Drive *Foto Profil* di folder Silsilah milik pengelola, tercatat
di tab **Usulan Masuk** (satu tab untuk semua usulan, lengkap dengan kolom
ID Berkas Drive dan Link Foto) berstatus
*Menunggu diperiksa*. Di perangkat pengisi foto langsung terlihat bertanda
*foto menunggu diperiksa*. Untuk semua pengguna, foto baru tampil setelah
pengelola mengubah **Status** baris foto itu di tab *Usulan Masuk* menjadi **Disetujui**
(yang terbaru per anggota yang dipakai); saat disetujui file foto dibuka
"siapa saja yang punya link bisa melihat" supaya bisa tampil di web publik,
dan akses itu ditutup kembali bila status diubah bukan Disetujui. Karena
tidak ada login, siapa pun bisa mengusulkan foto untuk siapa pun — itulah
sebabnya persetujuan pengelola wajib sebelum tampil. Perlu Apps Script
versi foto profil, di-deploy ulang sebagai versi baru (URL `/exec` tetap
sama).

**Galeri Foto:** pengguna bisa menambahkan foto kenangan (boleh lebih dari
satu, diberi keterangan dan pilihan keluarga). Foto diperkecil otomatis,
tersimpan di perangkat pengisi dan langsung tampil di galeri perangkat itu,
serta dikirim sebagai usulan (jenis `foto`) untuk diperiksa pengelola.
Batasnya jujur: foto **belum otomatis tampil bagi pengguna lain** — tampil
untuk semua setelah disetujui dan dipasang pengelola. Agar foto usulan
benar-benar masuk subfolder Drive *Galeri Foto* di folder Silsilah milik pengelola dan tercatat
di tab Usulan Masuk, Apps Script penerima perlu versi galeri (jenis `foto`)
dan di-deploy ulang sebagai versi baru (URL `/exec` tetap sama); sebelum
itu, foto tetap aman tersimpan di perangkat pengisi saja.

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

## Memperbarui data

Perbaiki/tambah data di spreadsheet **Silsilah Keluarga 2025** (tab
`H. Mukhtar` / `H. Syuja'i`), lalu data di halaman web (`DATA` di
`docs/index.html`, disalin sama persis ke `android/assets/index.html`)
perlu diperbarui mengikuti spreadsheet-nya.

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
