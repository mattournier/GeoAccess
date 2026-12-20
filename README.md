
# GeoAccess — Observatoire territorial de l'accessibilité

## Présentation

GeoAccess est un projet personnel de développement géomatique visant à automatiser l'analyse spatiale de l'accessibilité aux équipements et services de proximité.

Le territoire d'expérimentation est Grenoble-Alpes Métropole, composée de 49 communes.

Le projet repose sur l'exploitation de données ouvertes, la conception d'une base de données spatiale, l'automatisation des traitements et la restitution cartographique des résultats.

## Objectifs

- Concevoir et administrer une base de données spatiale.
- Automatiser l'acquisition, la transformation et l'intégration de données Open Data.
- Mettre en place des pipelines ETL reproductibles.
- Garantir la qualité et l'intégrité des données géographiques.
- Réaliser des analyses spatiales et statistiques avec PostGIS.
- Optimiser les performances des requêtes SQL.
- Produire des indicateurs d'accessibilité territoriale.
- Développer une API REST et une interface cartographique interactive.

## Technologies

### Base de données
- PostgreSQL 17.12
- PostGIS 3.5.6
- SQL

### Programmation et traitement des données
- Python 3.12.6
- Pandas
- GeoPandas
- Shapely
- PyProj
- Psycopg
- SQLAlchemy
- GeoAlchemy2

### Cartographie et développement web
- QGIS
- HTML / CSS / JavaScript (à venir)
- Leaflet (à venir)
- FastAPI (à venir)

### Environnement de développement
- Visual Studio Code
- Git / GitHub
- pgAdmin 4

## Architecture de la base de données

La base PostgreSQL/PostGIS est organisée autour de trois schémas :

| Schéma | Description |
|---|---|
| `raw` | Données sources et tables intermédiaires de chargement |
| `core` | Données nettoyées, structurées et validées |
| `analysis` | Résultats des analyses spatiales et indicateurs territoriaux |

Le modèle relationnel repose notamment sur cinq tables métier :

- `core.communes`
- `core.types_equipements`
- `core.equipements`
- `core.carreaux_population`
- `core.arrets_transport`

La base intègre des contraintes d'intégrité relationnelle, des index attributaires B-tree, des index spatiaux GiST, ainsi que des vues SQL.

Le système de coordonnées de référence est le Lambert-93 (EPSG:2154).

## Sources de données

| Producteur | Jeu de données | Millésime | Statut |
|---|---|---|---|
| IGN | ADMIN EXPRESS COG | 2026 | Intégré |
| INSEE | Base permanente des équipements | 2025 | À intégrer |
| INSEE | Filosofi - Carreaux de population à 200 m | 2021 | À intégrer |
| M Réso | Données de transport GTFS | À déterminer | À intégrer |
| OpenStreetMap | Réseau viaire et piéton | À déterminer | Facultatif |

## Pipeline ETL

Le premier pipeline de traitement concerne les limites administratives des communes de Grenoble-Alpes Métropole.

### Extraction

- Lecture du GeoPackage ADMIN EXPRESS COG de l'IGN.
- Exploration des données géographiques avec GeoPandas.
- Sélection des communes de Grenoble-Alpes Métropole à partir de leur code SIREN intercommunal.

### Transformation

- Sélection et renommage des attributs.
- Conversion des types de données.
- Extraction de l'année de référence des populations.
- Contrôles qualité automatisés.
- Vérification des géométries et du système de coordonnées.
- Export des données nettoyées au format GeoPackage.

### Chargement

- Connexion à PostgreSQL avec SQLAlchemy.
- Chargement dans la table intermédiaire `raw.communes_ign`.
- Intégration dans `core.communes` avec une requête UPSERT.
- Gestion transactionnelle des opérations.
- Conservation des identifiants internes et prévention des doublons lors des réimportations.

## Premiers résultats

L'intégration des données administratives IGN a permis d'obtenir les résultats suivants :

| Indicateur | Résultat |
|---|---:|
| Communes sources | 34 746 |
| Communes sélectionnées | 49 |
| Population totale issue du fichier source | 450 608 habitants |
| Codes INSEE distincts | 49 |
| Doublons | 0 |
| Valeurs manquantes | 0 |
| Géométries invalides | 0 |
| Géométries vides | 0 |
| Type géométrique | MultiPolygon |
| Système de coordonnées | EPSG:2154 |

## Optimisation des performances

Un benchmark a été réalisé sur un jeu de 100 000 points synthétiques afin d'évaluer l'intérêt des index attributaires et spatiaux.

Les performances ont été mesurées avec `EXPLAIN (ANALYZE, BUFFERS)`.

| Type de recherche | Sans index | Avec index | Accélération |
|---|---:|---:|---:|
| Attributaire - B-tree | 15,915 ms | 0,734 ms | x21,68 |
| Spatiale - GiST | 22,745 ms | 2,874 ms | x7,91 |

Ces mesures expérimentales illustrent l'intérêt de l'indexation pour optimiser certaines requêtes attributaires et spatiales.

Les performances peuvent varier selon le volume de données, leur distribution, le cache et le plan d'exécution choisi par PostgreSQL.

## Organisation du projet

    GeoAccess/
    ├── api/
    ├── data/
    │   ├── raw/
    │   └── processed/
    ├── docs/
    ├── qgis/
    ├── scripts/
    │   ├── test_connection.py
    │   ├── db_connection.py
    │   ├── explore_communes.py
    │   └── import_communes.py
    ├── sql/
    │   ├── analyses/
    │   ├── benchmarks/
    │   └── imports/
    ├── tests/
    ├── web/
    ├── .env.example
    ├── .gitignore
    ├── requirements.txt
    └── README.md

Les données volumineuses, les identifiants de connexion et l'environnement virtuel Python sont exclus du versionnement.

## État du projet

En cours de développement — Décembre 2026.

### Phase 1 — Environnement et conception

- [x] Configuration de l'environnement de développement
- [x] Connexion Python à PostgreSQL
- [x] Connexion QGIS à PostGIS
- [x] Rédaction du cahier des charges
- [x] Modélisation de la base de données
- [x] Création des schémas et tables métier
- [x] Mise en place des contraintes relationnelles
- [x] Création des index attributaires et spatiaux
- [x] Benchmark des performances
- [x] Création des premières vues SQL

### Phase 2 — Acquisition et intégration des données

- [x] Acquisition des données administratives IGN
- [x] Extraction des 49 communes de Grenoble-Alpes Métropole
- [x] Nettoyage et validation des données administratives
- [x] Export du GeoPackage nettoyé
- [x] Intégration automatisée des communes dans PostgreSQL/PostGIS
- [x] Mise en place d'un UPSERT transactionnel
- [ ] Regroupement des traitements dans un pipeline ETL unique
- [ ] Intégration des équipements INSEE
- [ ] Intégration des carreaux de population
- [ ] Intégration des arrêts de transport

### Phase 3 — Analyses spatiales

- [ ] Analyse de la répartition des équipements
- [ ] Calcul des densités d'équipements
- [ ] Calcul des distances de proximité
- [ ] Identification des secteurs insuffisamment desservis
- [ ] Calcul des indicateurs démographiques
- [ ] Production cartographique dans QGIS

### Phase 4 — Développement web

- [ ] Développement d'une API REST
- [ ] Développement d'une interface cartographique interactive
- [ ] Création de filtres et d'indicateurs dynamiques
- [ ] Documentation technique finale
- [ ] Valorisation du projet sur GitHub et LinkedIn

## Limites méthodologiques

La première version du projet étudiera la proximité géographique à vol d'oiseau.

Elle ne prendra pas directement en compte les temps de déplacement réels, le réseau piéton, les horaires d'ouverture, le relief ou la capacité d'accueil des équipements.

Ces dimensions pourront faire l'objet d'évolutions ultérieures.

## Auteur

**Matteo Tournier**

Géomaticien, diplômé du Master GEOMAS — Université Grenoble Alpes.

Projet personnel de perfectionnement en développement géomatique, gestion de bases de données spatiales et automatisation des traitements géographiques.
