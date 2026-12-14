CREATE DATABASE MOTO;

CREATE TABLE motos (
    id INT AUTO_INCREMENT PRIMARY KEY,
    marques VARCHAR(100) NOT NULL,
    model VARCHAR(100) NOT NULL,
    prix DECIMAL(10,2) NOT NULL
);

CREATE TABLE livreurs (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nom VARCHAR(100) NOT NULL,
    prenom VARCHAR(100) NOT NULL,
    salaire DECIMAL(10,2)
);

CREATE TABLE tournees (
    id INT AUTO_INCREMENT PRIMARY KEY,
    moto_id INT NOT NULL,
    livreur_id INT NOT NULL,
    date_heure_debut DATETIME NOT NULL,
    date_heure_fin DATETIME,
    frais_livraison DECIMAL(10,2) NOT NULL,
    montant_carburant DECIMAL(10,2),
    depot VARCHAR(100) NOT NULL,
    destination VARCHAR(100) NOT NULL,
    distance DECIMAL(10,2) NOT NULL,
    CONSTRAINT fk_tournee_moto FOREIGN KEY (moto_id) REFERENCES motos(id),
    CONSTRAINT fk_tournee_livreur FOREIGN KEY (livreur_id) REFERENCES livreurs(id)
);

-- Motos (prix indicatifs en Ariary)
INSERT INTO motos (marques, model, prix) VALUES
('Yamaha',  'YBR 125',        9500000),
('Yamaha',  'Crypton 115',    7200000),
('Honda',   'CG 125',         8800000),
('Honda',   'XR 150L',       13500000),
('TVS',     'Apache RTR 160', 11000000),
('Bajaj',   'Boxer 150',      8500000),
('Suzuki',  'GN 125',         8200000),
('Haojue',  'HJ 125-8',       6900000);

-- Livreurs (salaires mensuels en Ariary)
INSERT INTO livreurs (nom, prenom, salaire) VALUES
('Rakotoarisoa',   'Hery',    450000),
('Randrianarisoa', 'Mamy',    480000),
('Rasoanaivo',     'Fanja',   500000),
('Andrianantenaina','Tojo',   430000),
('Razafindrakoto', 'Njaka',   520000),
('Ratsimbazafy',   'Lalaina', NULL);

-- Tournées (frais et carburant en Ariary, distance en km)
INSERT INTO tournees
(moto_id, livreur_id, date_heure_debut, date_heure_fin, frais_livraison, montant_carburant, depot, destination, distance) VALUES
(1, 1, '2026-12-01 07:30:00', '2026-12-01 09:15:00',  8000,   4000, 'Analakely',    'Ivato Aéroport',        16.5),
(2, 2, '2026-12-01 08:00:00', '2026-12-01 10:30:00', 15000,   7000, 'Ankorondrano', 'Mahitsy',              28.0),
(3, 3, '2026-12-02 09:00:00', '2026-12-02 11:00:00', 10000,   5000, 'Andraharo',    'Ambohimangakely',       14.0),
(4, 4, '2026-12-02 06:30:00', '2026-12-02 11:45:00', 45000,  18000, 'Analakely',    'Ambatolampy',           69.0),
(5, 5, '2026-12-03 07:00:00', '2026-12-03 15:30:00', 90000,  40000, '67 Ha',        'Antsirabe',            169.0),
(6, 1, '2026-12-03 13:00:00', '2026-12-03 14:20:00',  7000,   3500, 'Ambohijatovo', 'Talatamaty',            12.0),
(7, 3, '2026-12-04 08:30:00', '2026-12-04 10:10:00',  9000,   4500, 'Ankorondrano', 'Ambohidratrimo',        20.0),
(8, 2, '2026-12-05 07:15:00', '2026-12-05 13:40:00', 70000,  32000, 'Andraharo',    'Moramanga',            110.0),
(1, 5, '2026-12-06 09:00:00', '2026-12-06 10:20:00',  8500,   4000, '67 Ha',        'Antanimena',             6.5),
(3, 4, '2026-12-07 08:00:00', NULL,                  12000,   NULL, 'Analakely',    'Ampitatafika',          11.0);

SELECT * FROM 