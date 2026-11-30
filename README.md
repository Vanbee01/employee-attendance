# RuangKerja — Sistem Absensi Karyawan

Aplikasi web absensi karyawan berbahasa Indonesia dengan portal Admin dan Karyawan. Dibangun menggunakan React, Vite, dan Lucide.

## Fitur
- Dashboard KPI kehadiran, aktivitas terbaru, dan antrean pengajuan.
- Portal karyawan dengan jam live WIB, absensi masuk/pulang, dan pilihan WFO/WFH/Dinas Luar.
- Deteksi keterlambatan berdasarkan jam masuk yang dapat diatur.
- Riwayat kehadiran, pencarian, filter status, dan ekspor CSV.
- Direktori karyawan: tambah dan hapus data.
- Pengajuan izin, sakit, dan cuti; admin dapat menyetujui atau menolak.
- Pengaturan jam masuk dan nama lokasi kantor.
- Penyimpanan demo melalui localStorage dan tampilan responsif.

## Menjalankan lokal
Node.js 20+ direkomendasikan.

```bash
npm install
npm run dev
```

Build produksi:
```bash
npm run build
npm run start
```

## Akses demo
Aplikasi terbuka dalam Mode Admin. Gunakan tombol Mode Admin/Mode Karyawan pada header atau panel profil untuk berganti tampilan. Data contoh disediakan otomatis.

## Catatan penggunaan
Versi ini adalah demo frontend. Data disimpan di localStorage browser, sehingga belum menjadi database bersama antarperangkat. GPS hanya berupa label lokasi demo dan tidak diverifikasi. Lampiran bukti dan autentikasi server belum terintegrasi. Sebelum penggunaan operasional, sambungkan backend (misalnya Supabase/PostgreSQL), autentikasi, otorisasi server-side, upload file, dan validasi geofence.

## Railway
Railway menjalankan `npm run build` lalu `npm run start`. Aplikasi mendengarkan pada `0.0.0.0:$PORT`.
