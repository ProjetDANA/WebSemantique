# Projet DANA

## Description du dataset

Ce jeu de données provient de la source [All Natural Disasters 1900-2021 (EOSDIS)](https://www.kaggle.com/datasets/brsdincer/all-natural-disasters-19002021-eosdis/data).

Chaque catastrophe est modélisée sous la forme d'une entité `dbo:Disaster` et `schema:Event`. La forme des données s'articule autour de quatre dimensions principales :

* **Classification** : L'événement est défini par sa catégorie (`schema:category`), son sous-groupe (`ex:disasterSubgroup`), son type (`dbo:type`) et son sous-type (`ex:disasterSubtype`).


* **Temporalité** : L'occurrence est datée avec précision par l'année (`dbo:year`) et le mois de début (`dbo:month`) ainsi que le jour de début (`dbo:day`). Pour les comparaisons avec d'autre groupes nous avons rajouté (`dbo:date`) au format `AAAA-MM-DD`


* **Géographie** : La localisation inclut les coordonnées (`geo:lat`, `geo:long`), le pays (`dbo:country`), le continent (`dbo:continent`), la région (`dbo:region`) et le code ISO (`dbo:isoCode`).


* **Impact** : Le bilan chiffre le nombre de décès (`dbo:deathToll`), le total des personnes affectées (`ex:totalAffected`) et les dommages financiers (`dbo:damage`).

## Lancement facile

Pour pouvoir exécuter des requêtes sur notre jeu de données, il suffit d'être sur le réseau universitaire et de se connecter à :

* [serveur GRP2](http://podman.ensinfo.sciences.univ-nantes.prive:8310/#/)

Sous réserve que podman soit en ligne et que le réseau de l'Université ne soit pas indisponible ...

## Installation et lancement en local
Si le réseau universitaire ne permet pas d'accéder au conteneur hébergé ci-dessus, voici les étapes d'installation en local (à condition d'avoir accès à internet) :

- Si vous avez Podman (ou Docker) sur votre machine alors vous pourrez lancer directement la commande suivante qui récupère l'image fuseki, y télécharge les datasets et crée les graphes nommés des différents groupes avec qui nous avons liés nos données.

```bash
chmod +x init-fuseki.sh
docker compose up -d
# ou avec Podman :
podman compose up -d
```

- Vous pourrez ensuite vous rendre à l'adresse : `http://127.0.0.1:8310`
- Sélectionnez le graphe `/grp2` (le nôtre) puis testez les différentes requêtes du fichier queries/queries.sparql.