CREATE DATABASE IF NOT EXISTS cooperative;
USE cooperative;

CREATE TABLE moto (
    id_moto INT AUTO_INCREMENT PRIMARY KEY,
    marque VARCHAR(50) NOT NULL,
    versement_minimum DECIMAL(10,2) NOT NULL
);

CREATE TABLE livreur (
    id_livreur INT AUTO_INCREMENT PRIMARY KEY,
    nom VARCHAR(50) NOT NULL,
    prenom VARCHAR(50)
);

CREATE TABLE depot (
    id_depot INT AUTO_INCREMENT PRIMARY KEY,
    nom VARCHAR(50) NOT NULL
);

CREATE TABLE zone (
    id_zone INT AUTO_INCREMENT PRIMARY KEY,
    nom VARCHAR(50) NOT NULL
);

CREATE TABLE distance (
    id_depot INT,
    id_zone INT,
    km DECIMAL(5,2) NOT NULL,
    PRIMARY KEY (id_depot, id_zone),
    FOREIGN KEY (id_depot) REFERENCES depot(id_depot),
    FOREIGN KEY (id_zone) REFERENCES zone(id_zone)
);

CREATE TABLE tournee (
    id_tournee INT AUTO_INCREMENT PRIMARY KEY,
    date_heure_debut DATETIME NOT NULL,
    date_heure_fin DATETIME NOT NULL,
    recette DECIMAL(10,2) NOT NULL,
    montant_carburant DECIMAL(10,2) NOT NULL,
    id_moto INT NOT NULL,
    id_livreur INT NOT NULL,
    id_depot INT NOT NULL,
    id_zone INT NOT NULL,
    CHECK (date_heure_fin > date_heure_debut),
    FOREIGN KEY (id_moto) REFERENCES moto(id_moto),
    FOREIGN KEY (id_livreur) REFERENCES livreur(id_livreur),
    FOREIGN KEY (id_depot, id_zone) REFERENCES distance(id_depot, id_zone)
);

CREATE TABLE panne (
    id_panne INT AUTO_INCREMENT PRIMARY KEY,
    date_debut DATE NOT NULL,
    date_fin DATE,
    id_moto INT NOT NULL,
    FOREIGN KEY (id_moto) REFERENCES moto(id_moto)
);

CREATE TABLE salaire (
    id_salaire INT AUTO_INCREMENT PRIMARY KEY,
    date_salaire DATE NOT NULL,
    taux_applique DECIMAL(5,2) NOT NULL,
    montant DECIMAL(10,2) NOT NULL,
    id_livreur INT NOT NULL,
    UNIQUE (id_livreur, date_salaire),
    FOREIGN KEY (id_livreur) REFERENCES livreur(id_livreur)
);

CREATE TABLE parametre_salaire (
    id_parametre INT AUTO_INCREMENT PRIMARY KEY,
    date_application DATE NOT NULL UNIQUE,
    taux_atteint DECIMAL(5,2) NOT NULL,
    taux_non_atteint DECIMAL(5,2) NOT NULL
);