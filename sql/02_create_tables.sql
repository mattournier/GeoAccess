-- DROP TABLE IF EXISTS core.communes;
CREATE TABLE IF NOT EXISTS core.communes (
    id_commune INTEGER GENERATED ALWAYS AS IDENTITY,
    code_insee VARCHAR(5) UNIQUE NOT NULL,
    nom VARCHAR(150) NOT NULL,
    population INTEGER,
    annee_population SMALLINT,
    geom GEOMETRY(MultiPolygon, 2154) NOT NULL,

    CONSTRAINT communes_pkey PRIMARY KEY (id_commune),

    CONSTRAINT communes_pop_check CHECK (population >= 0)
);

-- DROP TABLE IF EXISTS core.type_equipements;
CREATE TABLE IF NOT EXISTS core.types_equipements (
    id_type_equipement INTEGER GENERATED ALWAYS AS IDENTITY,
    code_type VARCHAR(20) UNIQUE NOT NULL,
    libelle VARCHAR(150) NOT NULL,
    categorie VARCHAR(100) NOT NULL,

    CONSTRAINT types_equipements_pkey PRIMARY KEY (id_type_equipement)
);

-- DROP TABLE IF EXISTS core.equipements;
CREATE TABLE IF NOT EXISTS core.equipements (
    id_equipement BIGINT GENERATED ALWAYS AS IDENTITY,
    id_type_equipement INTEGER NOT NULL,
    id_commune INTEGER,
    nom VARCHAR(255),
    identifiant_source TEXT,
    source VARCHAR(100) NOT NULL,
    millesime SMALLINT,
    geom GEOMETRY(Point, 2154) NOT NULL,

    CONSTRAINT equipements_pkey PRIMARY KEY (id_equipement),

    CONSTRAINT type_equipement_fkey FOREIGN KEY (id_type_equipement) REFERENCES core.types_equipements(id_type_equipement),

    CONSTRAINT equipements_commune_fkey FOREIGN KEY (id_commune) REFERENCES core.communes(id_commune),

    CONSTRAINT equipements_source_unique UNIQUE (identifiant_source, source)
);

-- DROP TABLE IF EXISTS core.carreaux_population;
CREATE TABLE IF NOT EXISTS core.carreaux_population (
    id_carreau TEXT,
    population NUMERIC,
    millesime SMALLINT NOT NULL,
    geom GEOMETRY (Polygon, 2154) NOT NULL,

    CONSTRAINT carreaux_population_pkey PRIMARY KEY (id_carreau),

    CONSTRAINT carreaux_pop_check CHECK (population >= 0)
);

-- DROP TABLE IF EXISTS core.arrets_transport;
CREATE TABLE IF NOT EXISTS core.arrets_transport (
    id_arret TEXT,
    libelle VARCHAR(255) NOT NULL,
    id_commune INTEGER,
    geom GEOMETRY (Point, 2154) NOT NULL,

    CONSTRAINT arrets_transport_pkey PRIMARY KEY (id_arret),

    CONSTRAINT arrets_transport_commune_fkey FOREIGN KEY (id_commune) REFERENCES core.communes(id_commune)
);


