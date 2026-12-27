#!/bin/bash
set -e
cd "$(dirname "$0")"

# opis commita: z argumentu albo z pytania
msg="$*"
if [ -z "$msg" ]; then
    read -rp "Opis commita: " msg
fi
if [ -z "$msg" ]; then
    echo "Pusty opis, przerywam."
    exit 1
fi

cd x86_64

# baza od nowa ze wszystkich paczek
rm -f 67repo.db* 67repo.files*
repo-add -p 67repo.db.tar.gz *.pkg.tar.zst

# zwykłe pliki zamiast dowiązań (przed commitem)
for f in db files; do
    rm -f "67repo.$f"
    cp "67repo.$f.tar.gz" "67repo.$f"
done
cd ..

git add .
git diff --cached --quiet || git commit -m "$msg"
git push origin main
