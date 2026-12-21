#!/bin/sh
set -eu

FUSEKI_URL="${FUSEKI_URL:-http://127.0.0.1:3030}"
OTHER_DIR="${OTHER_DIR:-/other}"
MARKER_FILE="${MARKER_FILE:-/fuseki-data/.imported}"

echo "Attente de ${FUSEKI_URL}..."
until curl --noproxy '*' -sf "${FUSEKI_URL}/$/ping" >/dev/null; do
  sleep 1
done

if [ -f "$MARKER_FILE" ]; then
  echo "Déjà importé (${MARKER_FILE}), FIN"
  exit 0
fi

# créer les datasets dans fuseki, par groupes
for dir in /datas "$OTHER_DIR"; do
  [ -d "$dir" ] || continue
  for f in "$dir"/*; do
    [ -f "$f" ] || continue
    base=$(basename "$f")
    case "$base" in
      .*|*.csv) continue ;;
      *.ttl|*.nt) ;;
      *) continue ;;
    esac
    grp=$(echo "$base" | cut -d'_' -f1)
    echo "Création/vérification du dataset ${grp}..."
    curl --noproxy '*' -s -o /dev/null \
      -X POST "${FUSEKI_URL}/$/datasets" \
      -d "dbName=${grp}&dbType=tdb2" || true
  done
done

# import des datasets
for dir in /datas "$OTHER_DIR"; do
  [ -d "$dir" ] || continue
  for f in "$dir"/*; do
    [ -f "$f" ] || continue
    base=$(basename "$f")
    case "$base" in
      .*|*.csv)
        echo "Ignoré : ${dir}/${base}"
        continue
        ;;
      *.nt)  ct="application/n-triples" ;;
      *.ttl) ct="text/turtle" ;;
      *)
        echo "Ignoré (format non RDF) : ${dir}/${base}"
        continue
        ;;
    esac
    grp=$(echo "$base" | cut -d'_' -f1)
    echo "Import de ${dir}/${base} -> ${grp} (${ct})"
    curl --noproxy '*' -sf -X POST "${FUSEKI_URL}/${grp}/data" \
      -H "Content-Type: ${ct}" \
      --data-binary @"$f" >/dev/null
  done
done

# Évite de réimporter à chaque fois qu'on relance
mkdir -p "$(dirname "$MARKER_FILE")"
touch "$MARKER_FILE"
echo "FIN"