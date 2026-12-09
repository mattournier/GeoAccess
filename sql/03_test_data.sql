INSERT INTO core.types_equipements (code_type, libelle, categorie)
VALUES 
    ('S001', 'Pharmacie', 'Santé'),
    ('S002', 'Médecin généraliste', 'Santé'),
    ('C001', 'Boulangerie', 'Commerce'),
    ('C002', 'Supermarché', 'Commerce'),
    ('P001', 'Mairie', 'Service public')
RETURNING *;

UPDATE core.types_equipements
SET libelle = 'Grande surface'
WHERE libelle = 'Supermarché'
RETURNING *;

UPDATE core.types_equipements
SET categorie = 'Commerces de proximité'
WHERE categorie = 'Commerce'
RETURNING *;

DELETE FROM core.types_equipements
WHERE code_type = 'P001'
RETURNING *;

BEGIN;

UPDATE core.types_equipements
SET categorie = 'TEST'
RETURNING *;

SELECT * FROM core.types_equipements;

ROLLBACK;

SELECT * FROM core.types_equipements;


