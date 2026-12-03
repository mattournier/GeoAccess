# GeoAccess — Cahier des charges

**Version :** 1.0  
**Date :** 03/12/2026  
**Auteur :** Matteo Tournier

## 1. Présentation du projet

GeoAccess est un projet personnel de développement géomatique visant à automatiser l'analyse de l'accessibilité territoriale aux équipements et services de proximité.

## 2. Problématique

Comment concevoir un outil géomatique automatisé permettant d'évaluer, de cartographier et de comparer l'accessibilité aux équipements et services de proximité sur un territoire ?

## 3. Périmètre d'étude

- Territoire : Grenoble-Alpes Métropole.
- Échelles : communale et infracommunale.
- Résolution démographique : carreaux de 200 mètres.
- Système de coordonnées de référence : Lambert-93 (EPSG:2154).
- Catégories étudiées : santé, commerces, mobilité et services publics.

## 4. Objectifs techniques

- Concevoir une base de données spatiale PostgreSQL/PostGIS.
- Automatiser l'acquisition et le nettoyage des données avec Python.
- Développer une chaîne de traitement ETL reproductible.
- Réaliser des analyses spatiales et statistiques.
- Optimiser les requêtes SQL.
- Restituer les résultats dans QGIS et une application web.

## 5. Fonctionnalités

### Version 1.0

- Acquisition automatisée des données.
- Nettoyage et contrôle qualité.
- Intégration dans PostgreSQL/PostGIS.
- Analyse de la répartition des équipements.
- Calcul des distances de proximité.
- Calcul des indicateurs démographiques.
- Visualisation dans QGIS.

### Version 2.0

- Développement d'une API REST.
- Interface cartographique interactive.
- Filtres et indicateurs statistiques.

### Évolutions facultatives

- Calcul de distances sur le réseau piéton.
- Isochrones.
- Mise à jour planifiée des données.
- Généralisation à d'autres territoires.
- Déploiement en ligne.

## 6. Architecture technique

- Python 3.12.6
- PostgreSQL 17.12
- PostGIS 3.5.6
- Pandas et GeoPandas
- Psycopg et SQLAlchemy
- QGIS
- FastAPI
- HTML, CSS, JavaScript et Leaflet
- Git et GitHub

## 7. Organisation des données

La base de données sera organisée en trois schémas :

- raw : données brutes.
- core : données nettoyées et structurées.
- analysis : résultats des traitements spatiaux.

## 8. Contraintes

- Durée : six semaines.
- Temps de travail : deux à trois heures par jour, cinq jours par semaine.
- Utilisation de données ouvertes.
- Reproductibilité des traitements.
- Documentation des sources et des millésimes.
- Protection des identifiants de connexion.

## 9. Limites méthodologiques

La première version du projet étudiera la proximité géographique à vol d'oiseau. Elle ne permettra pas de mesurer directement les temps de déplacement réels ni les autres dimensions de l'accessibilité aux services.

## 10. Livrables

- Base de données spatiale structurée.
- Scripts SQL documentés.
- Scripts Python automatisés.
- Projet cartographique QGIS.
- Documentation technique.
- Application web selon l'avancement.
- Dépôt GitHub reproductible.
- Présentation du projet pour LinkedIn et le CV.

## 11. Critères de réussite

- Possibilité de reproduire les traitements à partir du dépôt GitHub.
- Absence de doublons lors des réimportations.
- Contrôle de la validité des géométries.
- Cohérence des résultats statistiques et spatiaux.
- Documentation des méthodes et des limites.
- Capacité à expliquer et défendre les choix techniques en entretien.