#!/bin/sh
# Mengunggah proyek ARUS KAS ke GitHub dari Termux (atau terminal lain) dalam satu perintah.
# Setelah terunggah, GitHub otomatis membuat APK lewat tab Actions.
#
# Pemakaian:
#   sh kirim-ke-github.sh USERNAME NAMA_REPO TOKEN
#
# Contoh:
#   sh kirim-ke-github.sh budi aruskas ghp_xxxxxxxxxxxx
#
# Syarat: repositori kosong sudah dibuat di GitHub, dan TOKEN punya izin "repo" dan "workflow".

set -e

if [ "$#" -lt 3 ]; then
  echo "Pemakaian: sh kirim-ke-github.sh USERNAME NAMA_REPO TOKEN"
  exit 1
fi

USERNAME="$1"
REPO="$2"
TOKEN="$3"

cd "$(dirname "$0")"

if ! command -v git >/dev/null 2>&1; then
  echo "Memasang git..."
  pkg install -y git
fi

[ -d .git ] || git init -b main
git config user.name "$USERNAME"
git config user.email "$USERNAME@users.noreply.github.com"

git add -A
if ! git diff --cached --quiet; then
  git commit -m "ARUS KAS"
fi
git branch -M main

echo "Mengunggah ke github.com/$USERNAME/$REPO ..."
# Token dipakai sekali untuk mengunggah dan tidak disimpan di konfigurasi git.
git push "https://$USERNAME:$TOKEN@github.com/$USERNAME/$REPO.git" main

echo ""
echo "Selesai. Pantau pembuatan APK di:"
echo "https://github.com/$USERNAME/$REPO/actions"
echo "Setelah build selesai, unduh artefak 'aruskas-apk' dari halaman run-nya."
