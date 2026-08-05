#!/usr/bin/env bash
# ---------------------------------------------------------------------------
# push-to-github.sh
# Vytvori novy GitHub repozitar z teto slozky a nahraje do nej cheatsheet.
#
# Pouziti:
#   1) Otevri terminal ve slozce s temito soubory (index.html, README.md, ...)
#   2) Spust:  bash push-to-github.sh
#
# Pokud mas nainstalovane GitHub CLI (gh) a jsi prihlaseny (gh auth login),
# skript vytvori repozitar automaticky. Jinak ti vypise presne kroky rucne.
# ---------------------------------------------------------------------------
set -e

REPO_NAME="${1:-arsenal-ctf-cheatsheet}"
COMMIT_MSG="Initial commit: ARSENAL CTF & pentest cheatsheet"

echo "==> Repozitar: $REPO_NAME"

# init + prvni commit (idempotentni)
if [ ! -d .git ]; then
  git init
fi
git add index.html README.md LICENSE .gitignore
git commit -m "$COMMIT_MSG" || echo "   (nic noveho k commitu)"
git branch -M main

if command -v gh >/dev/null 2>&1; then
  echo "==> GitHub CLI nalezeno, vytvarim repozitar a pushuji..."
  gh repo create "$REPO_NAME" --public --source=. --remote=origin --push
  echo ""
  echo "HOTOVO. Zapni jeste GitHub Pages:"
  echo "  gh repo view --web    (Settings -> Pages -> Source: main / root)"
else
  echo ""
  echo "GitHub CLI (gh) nenalezeno. Dokonci ve dvou krocich:"
  echo ""
  echo "  1) Vytvor prazdny repozitar na https://github.com/new"
  echo "     (jmeno napr. $REPO_NAME, BEZ README/licence)"
  echo ""
  echo "  2) Spust (nahrad <user> svym GitHub jmenem):"
  echo "       git remote add origin https://github.com/<user>/$REPO_NAME.git"
  echo "       git push -u origin main"
  echo ""
  echo "  3) Zapni GitHub Pages: Settings -> Pages -> Source: main / root"
fi
