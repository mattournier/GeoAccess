WITH pop_moyenne AS (
    SELECT AVG(population) AS moyenne
    FROM core.communes
)
SELECT
    nom,
    population,
    geom
FROM core.communes
WHERE population > (
    SELECT moyenne
    FROM pop_moyenne
)
ORDER BY population DESC;

WITH type_sante AS (
    SELECT id_type_equipement,
    categorie
    FROM core.types_equipements
    WHERE categorie = 'Santé'
)
SELECT *
FROM core.equipements
WHERE id_type_equipement IN (
    SELECT id_type_equipement
    FROM type_sante
);

WITH stats_equipements AS (
    SELECT
    id_commune,
    COUNT(id_equipement) AS nombre_equipements
    FROM core.equipements
    GROUP BY id_commune
)
SELECT
    c.nom,
    c.population,
    COALESCE(s.nombre_equipements, 0) AS nombre_equipements,
    c.geom
FROM core.communes c
LEFT JOIN stats_equipements s
ON c.id_commune = s.id_commune;

WITH stats_equipements AS (
    SELECT
    id_commune,
    COUNT(id_equipement) AS nombre_equipements
    FROM core.equipements
    GROUP BY id_commune
)
SELECT
    c.nom,
    c.population,
    COALESCE(s.nombre_equipements, 0) AS nombre_equipements,
    ROUND(COALESCE(s.nombre_equipements, 0) * 1000.0 / NULLIF(c.population, 0), 2) AS nb_equip_habs,
    c.geom
FROM core.communes c
LEFT JOIN stats_equipements s
ON c.id_commune = s.id_commune;
