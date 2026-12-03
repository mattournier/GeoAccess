# GeoAccess — Sources de données

## Catalogue des données

| Source | Jeu de données | Millésime | Statut |
|---|---|---|---|
| IGN | ADMIN EXPRESS | À déterminer | À récupérer |
| INSEE | Base permanente des équipements | 2025 | À récupérer |
| INSEE | Filosofi — Carreaux 200 m | 2021 | À récupérer |
| M Réso | GTFS | À dater lors du téléchargement | À récupérer |
| OpenStreetMap | Réseau viaire | À déterminer | Facultatif |

## Liens officiels

- IGN : https://geoservices.ign.fr/adminexpress
- BPE : https://www.insee.fr/fr/statistiques/8217525
- Filosofi : https://www.insee.fr/fr/statistiques/8735162
- GTFS : https://transport.data.gouv.fr/
- OpenStreetMap : https://download.geofabrik.de/

## Informations à documenter pour chaque jeu de données

- Producteur
- URL de téléchargement
- Date de téléchargement
- Millésime
- Licence
- Format
- Système de coordonnées
- Type de géométrie
- Nombre d'enregistrements
- Structure attributaire
- Qualité des données
- Traitements réalisés

## Règles de gestion

Les données originales sont conservées dans data/raw.

Les données transformées sont conservées dans data/processed.

Les données volumineuses ne sont pas publiées sur GitHub.

Les scripts de téléchargement et de traitement doivent permettre de reproduire les résultats.

Les différences de millésimes et les limites méthodologiques doivent être documentées.