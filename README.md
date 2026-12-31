# Projet DANA

## Description du dataset

Ce jeu de données provient de la source [All Natural Disasters 1900-2021 (EOSDIS)](https://www.kaggle.com/datasets/brsdincer/all-natural-disasters-19002021-eosdis/data).

Chaque catastrophe est modélisée sous la forme d'une entité `dbo:Disaster` et `schema:Event`. La forme des données s'articule autour de quatre dimensions principales :

* **Classification** : L'événement est défini par sa catégorie (`schema:category`), son sous-groupe (`ex:disasterSubgroup`), son type (`dbo:type`) et son sous-type (`ex:disasterSubtype`).


* **Temporalité** : L'occurrence est datée avec précision par l'année (`dbo:year`) et le mois de début (`dbo:month`) ainsi que le jour de début (`dbo:day`). Pour les comparaisons avec d'autre groupes nous avons rajouté (`dbo:date`) au format `AAAA-MM-DD`


* **Géographie** : La localisation inclut les coordonnées (`geo:lat`, `geo:long`), le pays (`dbo:country`), le continent (`dbo:continent`), la région (`dbo:region`) et le code ISO (`dbo:isoCode`).


* **Impact** : Le bilan chiffre le nombre de décès (`dbo:deathToll`), le total des personnes affectées (`ex:totalAffected`) et les dommages financiers (`dbo:damage`).

## Lancement facile

Depuis le réseau universitaire, aucune installation n'est nécessaire : connectez-vous au [serveur GRP2](http://podman.ensinfo.sciences.univ-nantes.prive:8310/#/) (sous réserve que le serveur podman et le réseau de l'université soient disponibles).

## Installation en local

### Prérequis
* Podman ou Docker, avec Compose
* Un accès à internet
* Le port `8310` libre
* Uniquement pour régénérer les données : Python 3 et Java (nécessaire à tarql)

### Lancement

Les commandes ci-dessous utilisent Podman. Avec Docker, remplacez `podman` par `docker`.

```bash
git clone git@github.com:ProjetDANA/WebSemantique.git
cd WebSemantique
podman compose up -d
```

Au premier démarrage, les fichiers de `datas/` sont importés dans Fuseki, avec un dataset par groupe (1, 2, 4, 7, 10, 13)

### Requêtes

Rendez-vous sur `http://127.0.0.1:8310`, sélectionnez `/grp2` puis `query`. Vous pouvez alors saisir les requêtes des fichiers suivants :

* [requêtes simples](queries/queries.sparql)
* [requêtes fédérées](queries/federated.sparql)

### Nettoyage

Pour supprimer les conteneurs, les volumes et les images après vos tests :

```bash
podman compose down -v --rmi all
```

## Régénérer les données

Les données formatées sont déjà disponibles dans [datas/grp2_disasters.ttl](datas/grp2_disasters.ttl). Pour les régénérer à partir du [CSV](1900_2021_DISASTERS.csv) :

```bash
python format_dataset.py
tarql-1.2/bin/tarql queries/tarql.sparql > datas/grp2_disasters.ttl
```

Si Fuseki a déjà été lancé, exécutez `podman compose down -v` puis `podman compose up -d` pour importer les nouvelles données.