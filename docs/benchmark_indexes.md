# Benchmark des index PostgreSQL et PostGIS

## Objectif

Évaluer l'intérêt des index attributaires B-tree et spatiaux GiST dans le cadre du projet GeoAccess.

## Méthodologie

- Jeu de données : 100 000 points générés aléatoirement.
- Système de coordonnées : EPSG:2154 — Lambert-93.
- Recherche attributaire par identifiant.
- Recherche spatiale dans un rayon de 500 mètres avec ST_DWithin.
- Mesure des performances avec EXPLAIN (ANALYZE, BUFFERS).

## Résultats

| Recherche | Sans index | Avec index | Réduction du temps |
|---|---:|---:|---:|
| Attributaire (B-tree) | 15,915 ms | 0,734 ms | 95,39 % |
| Spatiale (GiST) | 22,745 ms | 2,874 ms | 87,36 % |

## Conclusion

Les résultats mettent en évidence une amélioration importante des performances après l'ajout des index. La recherche attributaire est environ 21,7 fois plus rapide et la recherche spatiale environ 7,9 fois plus rapide.

Ces résultats justifient l'intégration d'index attributaires et spatiaux dans la base de données GeoAccess.

## Limites

Les mesures ont été réalisées sur des données synthétiques dans un environnement local. Les performances peuvent varier selon le volume de données, leur distribution, le cache et le plan d'exécution retenu par PostgreSQL. Des mesures répétées seront nécessaires pour consolider ces résultats.