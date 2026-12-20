WITH observations AS (
    SELECT v.id_vente, v.date_vente, v.valeur_fonciere,
           b.code_type_local, b.nombre_pieces, b.surface_batie,
           c.id_commune, c.nom_commune, c.population_municipale,
           d.code_departement, d.nom_departement,
           r.id_region, r.nom_region
    FROM VENTE AS v
    JOIN BIEN AS b ON b.id_bien = v.id_bien
    JOIN COMMUNE AS c ON c.id_commune = b.id_commune
    JOIN DEPARTEMENT AS d ON d.code_departement = c.code_departement
    JOIN REGION AS r ON r.id_region = d.id_region
    WHERE v.date_vente >= '2020-01-01'
      AND v.date_vente < '2020-07-01'
)
SELECT code_departement AS Departement,
       nom_departement AS Nom_departement,
       COUNT(*) AS Nombre_prix_valides,
       AVG(1.0 * valeur_fonciere / surface_batie) AS Prix_m2_moyen_eur
FROM observations
WHERE valeur_fonciere IS NOT NULL AND surface_batie > 0
GROUP BY code_departement, nom_departement
ORDER BY Prix_m2_moyen_eur DESC, Departement
LIMIT 10;
