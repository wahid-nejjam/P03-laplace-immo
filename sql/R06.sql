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
SELECT id_vente AS Vente, nom_region AS Region,
       nom_commune AS Commune, surface_batie AS Surface_m2,
       valeur_fonciere AS Montant_eur
FROM observations
WHERE code_type_local = 2 AND valeur_fonciere IS NOT NULL
ORDER BY valeur_fonciere DESC, id_vente
LIMIT 10;
