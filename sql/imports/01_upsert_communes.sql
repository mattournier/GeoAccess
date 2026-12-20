INSERT INTO core.communes (
    code_insee,
    nom,
    population,
    annee_population,
    geom
)
SELECT
    code_insee,
    nom,
    population,
    annee_population,
    geom
FROM raw.communes_ign

ON CONFLICT (code_insee)
DO UPDATE SET
    nom = EXCLUDED.nom,
    population = EXCLUDED.population,
    annee_population = EXCLUDED.annee_population,
    geom = EXCLUDED.geom

RETURNING code_insee, nom;