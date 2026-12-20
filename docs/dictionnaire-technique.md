# Dictionnaire technique (structure SQLite)

Champs, types, nullabilité et clés de la base d'origine ; aucune observation n'est exportée.

## REGION

| Champ | Type SQL | NOT NULL déclaré | Clé primaire |
|---|---|---|---|
| id_region | CHAR(2) | Oui | Oui |
| nom_region | VARCHAR(50) | Oui | Non |

Relations (clés étrangères) :
- Aucune.

## DEPARTEMENT

| Champ | Type SQL | NOT NULL déclaré | Clé primaire |
|---|---|---|---|
| code_departement | VARCHAR(3) | Oui | Oui |
| nom_departement | VARCHAR(60) | Oui | Non |
| id_region | CHAR(2) | Oui | Non |

Relations (clés étrangères) :
- `id_region` → `REGION.id_region`

## COMMUNE

| Champ | Type SQL | NOT NULL déclaré | Clé primaire |
|---|---|---|---|
| id_commune | VARCHAR(6) | Oui | Oui |
| nom_commune | VARCHAR(100) | Oui | Non |
| code_departement | VARCHAR(3) | Oui | Non |
| population_municipale | INTEGER | Oui | Non |

Relations (clés étrangères) :
- `code_departement` → `DEPARTEMENT.code_departement`

## TYPE_LOCAL

| Champ | Type SQL | NOT NULL déclaré | Clé primaire |
|---|---|---|---|
| code_type_local | SMALLINT | Oui | Oui |
| libelle_type | VARCHAR(20) | Oui | Non |

Relations (clés étrangères) :
- Aucune.

## BIEN

| Champ | Type SQL | NOT NULL déclaré | Clé primaire |
|---|---|---|---|
| id_bien | INTEGER | Non | Oui |
| id_commune | VARCHAR(6) | Oui | Non |
| code_type_local | SMALLINT | Oui | Non |
| numero_voie | INTEGER | Non | Non |
| indice_repetition | VARCHAR(5) | Non | Non |
| type_voie | VARCHAR(4) | Non | Non |
| nom_voie | VARCHAR(100) | Oui | Non |
| code_postal | CHAR(5) | Non | Non |
| surface_batie | DECIMAL(10,2) | Oui | Non |
| nombre_pieces | INTEGER | Oui | Non |

Relations (clés étrangères) :
- `code_type_local` → `TYPE_LOCAL.code_type_local`
- `id_commune` → `COMMUNE.id_commune`

## VENTE

| Champ | Type SQL | NOT NULL déclaré | Clé primaire |
|---|---|---|---|
| id_vente | INTEGER | Non | Oui |
| id_bien | INTEGER | Oui | Non |
| date_vente | DATE | Oui | Non |
| valeur_fonciere | DECIMAL(14,2) | Non | Non |
| numero_disposition | INTEGER | Oui | Non |
| ligne_source | INTEGER | Oui | Non |

Relations (clés étrangères) :
- `id_bien` → `BIEN.id_bien`

