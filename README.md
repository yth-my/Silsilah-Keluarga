# Silsilah Keluarga

Silsilah keluarga Kang & Atikah beserta anak-anak, dalam bentuk halaman web
yang rapi dibuka di HP.

## Versi web (GitHub Pages)

https://yth-my.github.io/Silsilah-Keluarga/

Aktifkan di repo ini: **Settings → Pages → Source: Deploy from a branch →
branch `main`, folder `/docs` → Save**. Tunggu 1–2 menit sampai
"Your site is live at" muncul.

## Menambah anggota

- **Dari halaman web:** tombol "＋ Tambah Anggota Keluarga" — tersimpan di
  perangkat yang mengisi saja.
- **Permanen untuk semua pengunjung:** tambahkan data ke daftar `KELUARGA`
  di `docs/index.html`, formatnya:

  ```js
  { nama:"Nama Lengkap", peran:"Anak", lahir:"YYYY-MM-DD", jk:"L", kelompok:"anak" },
  ```

  `kelompok` diisi `"orangtua"` atau `"anak"`, `jk` diisi `"L"` atau `"P"`,
  dan `lencana` boleh ditambah bila perlu (mis. `"Kembar"`).
  Tanggal lahir, weton, dan umur dihitung otomatis di halaman.

Tanpa NIK dan alamat rinci — hanya nama, hubungan, dan tanggal lahir.
