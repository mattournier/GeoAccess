import geopandas as gpd
import pandas as pd
from pathlib import Path

# Définition des chemins
ROOT_DIR = Path(__file__).resolve().parent.parent

DATA_DIR = ROOT_DIR / "data" / "raw" / "ign" / "admin_express"

# Recherche du fichier GeoPackage
fichiers = list(DATA_DIR.rglob("*.gpkg"))

if len(fichiers) == 0:
    raise FileNotFoundError("Aucun fichier GeoPackage trouvé.")

elif len(fichiers) > 1:
    raise ValueError("Plusieurs fichiers GeoPackage trouvés.")

chemin = fichiers[0]

print(f"Fichier trouvé : {chemin}")

# Exploration des couches
print(gpd.list_layers(chemin))

# Chargement de la couche des communes
gdf = gpd.read_file(chemin, layer="COMMUNE")

# Exploration des données
#print(gdf.head())

#print(f"Nombre de lignes : {len(gdf)}")

print(f"Noms des colonnes : {gdf.columns.tolist()}")

#print(f"SCR : {gdf.crs}")

#print(f"Types géométriques : {gdf.geom_type.unique()}")

#print(f"Nombre de valeurs manquantes :\n{gdf.isna().sum()}")

print(gdf["statut"].unique())

print(gdf[["date_du_recensement", "codes_siren_des_epci"]].head(10))

print(gdf["code_insee"].nunique())

gdf_isere = gdf[
    gdf["code_insee_du_departement"]== "38"
].copy()

print(gdf_isere["nom_officiel"].unique())

print(gdf_isere["nom_officiel"].head())

gdf_grandes_communes = gdf_isere[
    gdf_isere["population"] >= 20000
]

print(gdf_grandes_communes[["nom_officiel", "code_insee", "population"]].sort_values("population", ascending=False))

### TRAITEMENT DES DONNÉES
print(gdf_isere.loc[gdf_isere["code_insee"] == "38185","codes_siren_des_epci"])

SIREN_METROPOLE = "200040715"

gdf_grenoble_metro = gdf_isere[
    gdf_isere["codes_siren_des_epci"] == SIREN_METROPOLE
].copy()

print(f"Nombre de communes : {len(gdf_grenoble_metro)}")

gdf_communes = gdf_grenoble_metro[
    ["code_insee", "nom_officiel", "population", "date_du_recensement", "geometry"]
].copy()

gdf_communes = gdf_communes.rename(
    columns={"nom_officiel" : "nom"}
)

gdf_communes = gdf_communes.rename_geometry("geom")

gdf_communes["annee_population"] = pd.to_datetime(
    gdf_communes["date_du_recensement"]
).dt.year

gdf_communes = gdf_communes.drop(
    columns=["date_du_recensement"]
)

print(gdf_communes)

gdf_communes = gdf_communes.astype({
    "annee_population" : "Int16",
    "population" : "Int32"
})

print(gdf_communes.dtypes)

### CONTROLE QUALITE
print(f"Nombre de communes : {len(gdf_communes)}")
print(f"Nombre de codes INSEE distincts : {gdf_communes["code_insee"].nunique()}")
print(f"Nombre de codes INSEE dupliqués : {gdf_communes["code_insee"].duplicated().sum()}")
print(f"Nombre de valeurs manquantes : {gdf_communes.isna().sum()}")
print(f"Population négatives : {(gdf_communes["population"] < 0).sum()}")
print(f"Nombre de géométries invalides : {(~gdf_communes["geom"].is_valid).sum()}")
print(f"Nombre de géométries vides : {gdf_communes["geom"].is_empty.sum()}")
print(f"Types géométriques : {gdf_communes.geom_type.unique()}")
print(f"SCR : {gdf_communes.crs.to_epsg()}")
print(f"Population totales de l'aire Grenobloise : {gdf_communes["population"].sum()}")

### VALIDATION AUTOMATIQUE DES DONNÉES

# Nombre de communes
if len(gdf_communes) != 49:
    raise ValueError("Le nombre de communes est incorrect.")

# Unicité des codes INSEE
if gdf_communes["code_insee"].duplicated().any():
    raise ValueError("Codes INSEE dupliqués.")

# Attributs obligatoires
if (
    gdf_communes["code_insee"].isna().any() or gdf_communes["nom"].isna().any()
):
    raise ValueError("Codes INSEE ou noms manquants.")

# Nombre de codes INSEE distincts
if gdf_communes["code_insee"].nunique() != 49:
    raise ValueError("Nombre de codes INSEE distincts incorrect.")

# Géométries manquantes
if gdf_communes.geometry.isna().any():
    raise ValueError("Géométries manquantes.")

# Géométries invalides ou vides
if (
    (~gdf_communes.is_valid).any() or gdf_communes.is_empty.any()
):
    raise ValueError("Géométries invalides ou vides.")

# Système de coordonnées
if (
    gdf_communes.crs is None
    or gdf_communes.crs.to_epsg() != 2154
):
    raise ValueError("EPSG incorrect.")

# Populations négatives
if (gdf_communes["population"] < 0).any():
    raise ValueError("Populations négatives détectées.")

# Types géométriques
if not (gdf_communes.geom_type == "MultiPolygon").all():
    raise ValueError("Types de géométries incorrects.")

print("Tous les contrôles qualité ont été validés.")

OUTPUT_DIR = ROOT_DIR / "data" / "processed"

OUTPUT_DIR.mkdir(parents=True, exist_ok=True)

OUTPUT_FILE = OUTPUT_DIR / "communes_grenoble_metro.gpkg"

gdf_communes.to_file(
    OUTPUT_FILE,
    layer="communes",
    driver="GPKG",
    index=False
)

print(f"Export réussi : {OUTPUT_FILE}")