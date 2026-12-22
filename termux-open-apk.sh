#!/data/data/com.termux/files/usr/bin/bash
set -u

printf '\n\033[1;36m=== FIZZOS LAUNCHER INSTALL HELPER ===\033[0m\n'
printf 'Helper ini membuka installer Android. APK tetap perlu dikonfirmasi di layar HP.\n\n'

if ! command -v termux-open >/dev/null 2>&1; then
  printf 'Perintah termux-open tidak ditemukan. Pastikan Termux/termux-tools terpasang.\n'
  exit 1
fi

termux-setup-storage >/dev/null 2>&1 || true

APK=""
for DIR in "$PWD" "$HOME/storage/downloads" "$HOME/storage/shared/Download"; do
  [ -d "$DIR" ] || continue
  APK="$(find -L "$DIR" -maxdepth 3 -type f \
    \( -iname 'FizzOS-Launcher.apk' -o -iname 'app-debug.apk' \) \
    -print -quit 2>/dev/null)"
  [ -n "$APK" ] && break
done

if [ -z "$APK" ]; then
  printf '\033[1;33mAPK belum ditemukan.\033[0m\n'
  printf 'ZIP proyek ini berisi source code, bukan APK siap instal.\n'
  printf 'Build proyek lewat GitHub Actions, unduh artifact FizzOS-Launcher-APK,\n'
  printf 'ekstrak FizzOS-Launcher.apk ke folder Download, lalu jalankan skrip ini lagi.\n'
  exit 2
fi

printf 'APK ditemukan: %s\n' "$APK"
printf 'Membuka installer paket Android...\n'
termux-open "$APK"
