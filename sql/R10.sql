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
, prix AS (
    SELECT AVG(CASE WHEN nombre_pieces = 2 THEN
                   1.0 * valeur_fonciere / surface_batie END) AS Deux_pieces,
           AVG(CASE WHEN nombre_pieces = 3 THEN
                   1.0 * valeur_fonciere / surface_batie END) AS Trois_pieces
    FROM observations
    WHERE code_type_local = 2 AND nombre_pieces IN (2, 3)
      AND valeur_fonciere IS NOT NULL AND surface_batie > 0
)
SELECT Deux_pieces AS Prix_m2_2_pieces_eur,
       Trois_pieces AS Prix_m2_3_pieces_eur,
       100.0 * (Deux_pieces - Trois_pieces) / NULLIF(Trois_pieces, 0) AS Ecart_pct
FROM prix;
