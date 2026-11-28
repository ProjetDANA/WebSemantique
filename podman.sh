#!/bin/bash
podman rm -f fuseki-federe

podman run -d --name fuseki-federe \
  --restart=always \
  -p 8310:3030 \
  -v ./shiro.ini:/fuseki/shiro.ini:Z \
  -v fuseki_data:/fuseki/databases \
  docker.io/stain/jena-fuseki:latest

echo "Attente de Fuseki"
until curl --noproxy '*' -s -f "http://127.0.0.1:8310/\$/ping" > /dev/null; do
  sleep 1
done

# Créer les datasets
for grp in $(ls datas | cut -d'_' -f1 | sort -u); do
  echo "Création du dataset $grp..."
  curl --noproxy '*' -s -o /dev/null -w " -> HTTP %{http_code}\n" \
    -X POST "http://127.0.0.1:8310/\$/datasets" \
    -d "dbName=${grp}&dbType=tdb2"
done

# Imports fichiers par dataset de groupe
for f in datas/*; do
  grp=$(basename "$f" | cut -d'_' -f1)
  ct=$([[ "$f" == *.nt ]] && echo "application/n-triples" || echo "text/turtle")
  echo "Import de $f -> $grp"
  curl --noproxy '*' -s -o /dev/null -w " -> HTTP %{http_code}\n" \
    -X POST "http://127.0.0.1:8310/${grp}/data" \
    -H "Content-Type: $ct" \
    --data-binary @"$f"
done