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
, moyennes AS (
    SELECT code_departement, id_commune, nom_commune,
           COUNT(*) AS Nombre_prix_valides,
           AVG(valeur_fonciere) AS Valeur_fonciere_moyenne_eur
    FROM observations
    WHERE code_departement IN ('06', '13', '33', '59', '69')
      AND valeur_fonciere IS NOT NULL
    GROUP BY code_departement, id_commune, nom_commune
), classees AS (
    SELECT *, ROW_NUMBER() OVER (
        PARTITION BY code_departement
        ORDER BY Valeur_fonciere_moyenne_eur DESC, id_commune
    ) AS Rang
    FROM moyennes
)
SELECT code_departement AS Departement, Rang,
       nom_commune AS Commune, Nombre_prix_valides,
       Valeur_fonciere_moyenne_eur
FROM classees
WHERE Rang <= 3
ORDER BY Departement, Rang;
