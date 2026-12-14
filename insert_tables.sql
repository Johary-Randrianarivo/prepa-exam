USE cooperative;

INSERT INTO moto (marque, versement_minimum) VALUES
    ('Honda', 25000.00),
    ('Yamaha', 22000.00),
    ('TVS', 18000.00),
    ('Suzuki', 24000.00),
    ('Bajaj', 17500.00),
    ('KTM', 30000.00),
    ('Kawasaki', 28000.00),
    ('Hero', 16500.00),
    ('Aprilia', 26000.00),
    ('Lifan', 15000.00);
INSERT INTO livreur (nom, prenom) VALUES
    ('Rakoto', 'Jean'),
    ('Rabe', 'Hery'),
    ('Randria', 'Miora'),
    ('Andrian', NULL),
    ('Rasoa', 'Fanja'),
    ('Ratsimba', 'Tiana'),
    ('Rafidison', 'Lova');

USE cooperative;

INSERT INTO depot (nom) VALUES
    ('Dépôt Sud'),
    ('Dépôt Nord');

INSERT INTO zone (nom) VALUES
    ('Analakely'),
    ('Ivandry'),
    ('Behoririka'),
    ('67 Ha');

INSERT INTO distance (id_depot, id_zone, km) VALUES
    (1, 1, 8.50),
    (1, 2, 12.00),
    (1, 3, 9.20),
    (1, 4, 6.40),
    (2, 1, 5.10),
    (2, 2, 4.80),
    (2, 3, 3.60),
    (2, 4, 7.30);