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
       population_municipale AS Population_municipale,
       COUNT(*) AS Nombre_transactions,
       1000.0 * COUNT(*) / population_municipale AS Transactions_pour_1000
FROM observations
WHERE population_municipale > 10000
GROUP BY id_commune, nom_commune, code_departement, population_municipale
ORDER BY Transactions_pour_1000 DESC, Code_commune
LIMIT 20;
