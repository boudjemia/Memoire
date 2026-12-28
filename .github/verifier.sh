#!/usr/bin/env bash
# Compile le modèle avec chacune de ses options et contrôle le journal LaTeX.
# Usage : .github/verifier.sh        (depuis la racine du dépôt)
set -u

racine=$(cd "$(dirname "$0")/.." && pwd)
travail=$(mktemp -d)
trap 'rm -rf "$travail"' EXIT
echecs=0

verifier() {
  local options=$1 nom=${1:-defaut}
  local dossier="$travail/${nom//,/-}"
  mkdir -p "$dossier"
  (cd "$racine" && tar --exclude=.git --exclude=memoire.pdf --exclude='*.aux' \
    --exclude='*.fdb_latexmk' --exclude='*.bbl' -cf - .) | tar -xf - -C "$dossier"
  sed -i.orig "s/documentclass\[12pt\]/documentclass[12pt${options:+,$options}]/" "$dossier/memoire.tex"

  if ! (cd "$dossier" && latexmk -norc -r latexmkrc > sortie.txt 2>&1); then
    echo "ECHEC  $nom : la compilation s'arrête"
    grep -E '^!|\.(tex|cls):[0-9]+:' "$dossier/memoire.log" | head -10
    echecs=$((echecs + 1))
    return
  fi

  # Renvois ou citations introuvables, étiquettes en double, débordements, etc.
  # (imakeidx rappelle de lancer makeindex : latexmk s'en est déjà chargé)
  local alertes
  alertes=$(grep -E '^(LaTeX|Package|Class) .*(Warning|Error)|^Overfull|multiply' "$dossier/memoire.log" |
    grep -v 'Package imakeidx')
  alertes+=$(grep -E 'WARN|ERROR' "$dossier/memoire.blg" || true)
  if [ -n "$alertes" ]; then
    echo "ALERTE $nom"
    echo "$alertes" | sort -u | head -10
    echecs=$((echecs + 1))
  else
    local pages
    pages=$(grep -oE '\([0-9]+ pages' "$dossier/memoire.log" | tail -1 | tr -d '(')
    echo "OK     $nom ($pages)"
  fi
}

verifier ""
for option in rectoverso ecran compact index sansconseils; do
  verifier "$option"
done
verifier "rectoverso,compact,index,sansconseils"

[ "$echecs" -eq 0 ] || { echo "$echecs configuration(s) en erreur"; exit 1; }
