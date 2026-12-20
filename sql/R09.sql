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
SELECT id_commune AS Code_commune, nom_commune AS Commune,
       code_departement AS Departement,
       COUNT(*) AS Nombre_ventes_T1
FROM observations
WHERE date_vente < '2020-04-01'
GROUP BY id_commune, nom_commune, code_departement
HAVING COUNT(*) >= 50
ORDER BY Nombre_ventes_T1 DESC, Code_commune;
