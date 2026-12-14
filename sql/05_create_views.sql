CREATE OR REPLACE VIEW core.v_equipements_complets AS
SELECT
e.id_equipement,
e.nom,
t.code_type,
t.libelle,
t.categorie,
e.source,
e.millesime,
e.geom
FROM core.equipements e
JOIN core.types_equipements t
ON e.id_type_equipement = t.id_type_equipement;

CREATE OR REPLACE VIEW core.v_equipements_sante AS
SELECT *
FROM core.v_equipements_complets
WHERE categorie = 'Santé';

CREATE OR REPLACE VIEW analysis.v_nombre_equipements_communes AS
SELECT
c.id_commune,
c.nom,
c.population,
COUNT(e.id_equipement) AS nombre_equipements,
c.geom
FROM core.communes c
LEFT JOIN core.equipements e
ON c.id_commune = e.id_commune
GROUP BY c.id_commune, c.nom, c.population, c.geom;

CREATE MATERIALIZED VIEW IF NOT EXISTS analysis.mv_nombre_equipements_communes AS
SELECT
id_commune,
nom,
population,
nombre_equipements,
geom
FROM analysis.v_nombre_equipements_communes;

CREATE UNIQUE INDEX IF NOT EXISTS idx_mv_nombre_equipements_communes_id_commune
ON analysis.mv_nombre_equipements_communes (id_commune);

CREATE INDEX IF NOT EXISTS idx_mv_nombre_equipements_communes_geom
ON analysis.mv_nombre_equipements_communes
USING GIST (geom);

REFRESH MATERIALIZED VIEW CONCURRENTLY analysis.mv_nombre_equipements_communes;