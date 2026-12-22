# FizzOS BootHome v0.2

FizzOS Launcher Android bertema cyber untuk uji coba pada Android 7+ termasuk Redmi 4A. Tidak memerlukan root atau unlock bootloader.

## Fitur
- Bisa dipilih sebagai Home/launcher default Android.
- Jam dan tanggal lokal.
- Daftar aplikasi terpasang dengan ikon dan pencarian.
- Ketuk ikon untuk membuka aplikasi; tekan lama untuk detail paket.
- Tombol **PILIH HOME** untuk membuka pengaturan launcher default jika ROM mendukung intent tersebut.
- Pengaturan Android dan muat ulang daftar aplikasi.
- UI gelap dengan aksen cyan; tanpa library eksternal.

## Build APK
Proyek ini berisi source code, bukan APK siap instal. Upload seluruh isi folder ke repository GitHub, termasuk `.github/workflows/android.yml`. Buka **Actions → Build FizzOS Launcher APK → Run workflow**. Unduh artifact `FizzOS-Launcher-APK`; di dalamnya ada `FizzOS-Launcher.apk`.

## Instalasi dari Termux
Letakkan APK di folder Download, lalu dari folder proyek jalankan:

```bash
bash termux-open-apk.sh
```

Skrip akan membuka installer Android. Pemasangan harus dikonfirmasi pengguna di Android; Termux non-root tidak dapat memasang APK secara diam-diam atau mengganti Home default tanpa izin.

## Jadikan launcher default dan coba boot
Setelah memasang APK, tekan Home dan pilih FizzOS Launcher → **Selalu**. Jika pemilih tidak muncul, buka aplikasi FizzOS lalu tekan **PILIH HOME** dan pilih FizzOS di pengaturan Home/launcher default. Sesudah itu restart HP. Android/MIUI tetap boot seperti biasa, lalu menampilkan FizzOS setelah proses boot selesai.

Untuk kembali ke MIUI, pilih System Launcher/MIUI Launcher di pengaturan launcher default atau hapus aplikasi FizzOS.

## Batasan
Ini adalah launcher yang berjalan di atas Android, bukan sistem operasi/kernel pengganti. Animasi boot Android tidak diubah. Belum diuji di perangkat fisik; build perlu diverifikasi lewat GitHub Actions dan diuji di HP target.
