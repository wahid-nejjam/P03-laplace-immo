PRAGMA foreign_keys=ON;

CREATE TABLE BIEN (
 id_bien INTEGER PRIMARY KEY,
 id_commune VARCHAR(6) NOT NULL REFERENCES COMMUNE(id_commune),
 code_type_local SMALLINT NOT NULL REFERENCES TYPE_LOCAL(code_type_local),
 numero_voie INTEGER,
 indice_repetition VARCHAR(5),
 type_voie VARCHAR(4),
 nom_voie VARCHAR(100) NOT NULL,
 code_postal CHAR(5) CHECK(code_postal IS NULL OR (length(code_postal)=5 AND code_postal NOT GLOB '*[^0-9]*')),
 surface_batie DECIMAL(10,2) NOT NULL CHECK(surface_batie > 0),
 nombre_pieces INTEGER NOT NULL CHECK(nombre_pieces >= 0)
);

CREATE TABLE COMMUNE (
 id_commune VARCHAR(6) PRIMARY KEY NOT NULL CHECK(length(id_commune) IN (5,6)),
 nom_commune VARCHAR(100) NOT NULL,
 code_departement VARCHAR(3) NOT NULL REFERENCES DEPARTEMENT(code_departement),
 population_municipale INTEGER NOT NULL CHECK(population_municipale >= 0)
);

CREATE TABLE DEPARTEMENT (
 code_departement VARCHAR(3) PRIMARY KEY NOT NULL CHECK(length(code_departement) IN (2,3)),
 nom_departement VARCHAR(60) NOT NULL,
 id_region CHAR(2) NOT NULL REFERENCES REGION(id_region)
);

CREATE TABLE REGION (
 id_region CHAR(2) PRIMARY KEY NOT NULL CHECK(length(id_region)=2),
 nom_region VARCHAR(50) NOT NULL
);

CREATE TABLE TYPE_LOCAL (
 code_type_local SMALLINT PRIMARY KEY NOT NULL,
 libelle_type VARCHAR(20) NOT NULL
);

CREATE TABLE VENTE (
 id_vente INTEGER PRIMARY KEY,
 id_bien INTEGER NOT NULL REFERENCES BIEN(id_bien),
 date_vente DATE NOT NULL CHECK(date_vente >= '2020-01-01' AND date_vente < '2020-07-01'),
 valeur_fonciere DECIMAL(14,2) CHECK(valeur_fonciere IS NULL OR valeur_fonciere > 0),
 numero_disposition INTEGER NOT NULL,
 ligne_source INTEGER NOT NULL UNIQUE
);
