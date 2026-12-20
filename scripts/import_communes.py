import geopandas as gpd
from pathlib import Path
from db_connection import get_engine
from sqlalchemy import text

# Définition des chemins
ROOT_DIR = Path(__file__).resolve().parent.parent

INPUT_FILE = (
    ROOT_DIR / "data" / "processed"
    / "communes_grenoble_metro.gpkg"
)

INPUT_SQL_FILE = (
    ROOT_DIR / "sql" / "imports"
    / "01_upsert_communes.sql"
)

# Vérification des fichiers
if not INPUT_FILE.is_file():
    raise FileNotFoundError(
        "GeoPackage des communes introuvable."
    )

if not INPUT_SQL_FILE.is_file():
    raise FileNotFoundError(
        "Fichier SQL introuvable."
    )

# Chargement des données
gdf = gpd.read_file(INPUT_FILE, layer="communes")

gdf = gdf.rename_geometry("geom")

if len(gdf) != 49:
    raise ValueError("Nombre de communes incorrect.")

# Lecture de la requête SQL
requete = INPUT_SQL_FILE.read_text(encoding="utf-8")

# Connexion à PostgreSQL
engine = get_engine()

try:
    with engine.begin() as conn:

        # Importation dans la table intermédiaire
        gdf.to_postgis(
            name="communes_ign",
            con=conn,
            schema="raw",
            if_exists="replace",
            index=False
        )

        print("Chargement dans raw.communes_ign effectué.")

        # UPSERT vers la table métier
        resultat = conn.execute(text(requete))

        print(f"Nombre de communes traitées : {resultat.rowcount}")

    print("Transaction validée.")
    print("Importation des communes réussie.")

finally:
    engine.dispose()