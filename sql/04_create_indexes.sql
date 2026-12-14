CREATE INDEX IF NOT EXISTS idx_equipements_id_type_equipement
ON core.equipements (id_type_equipement);

CREATE INDEX IF NOT EXISTS idx_equipements_id_commune
ON core.equipements (id_commune);

CREATE INDEX IF NOT EXISTS idx_arrets_transport_id_commune
ON core.arrets_transport (id_commune);

CREATE INDEX IF NOT EXISTS idx_communes_geom
ON core.communes
USING GIST (geom);

CREATE INDEX IF NOT EXISTS idx_equipements_geom
ON core.equipements
USING GIST (geom);

CREATE INDEX IF NOT EXISTS idx_carreaux_population_geom
ON core.carreaux_population
USING GIST (geom);

CREATE INDEX IF NOT EXISTS idx_arrets_transport_geom
ON core.arrets_transport
USING GIST (geom);