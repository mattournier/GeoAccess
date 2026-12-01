
import os
import psycopg
from dotenv import load_dotenv

load_dotenv()

try:
    with psycopg.connect(
        host=os.getenv("DB_HOST"),
        port=os.getenv("DB_PORT"),
        dbname=os.getenv("DB_NAME"),
        user=os.getenv("DB_USER"),
        password=os.getenv("DB_PASSWORD")
    ) as conn:

        print("Connexion à PostgreSQL réussie !")

        with conn.cursor() as cur:

            cur.execute("SELECT version();")
            resultat = cur.fetchone()
            print("PostgreSQL :", resultat[0])

            cur.execute("SELECT PostGIS_Full_Version();")
            resultat = cur.fetchone()
            print("PostGIS :", resultat[0])

except psycopg.Error as erreur:
    print("Erreur :", erreur)
