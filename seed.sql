USE boutique;

-- 5 clients (au moins 4 demandés).
INSERT INTO clients (nom, prenom, email) VALUES
('El Amrani', 'Youssef', 'youssef.elamrani@example.com'),
('Benali', 'Salma', 'salma.benali@example.com'),
('Tazi', 'Omar', 'omar.tazi@example.com'),
('Idrissi', 'Fatima', 'fatima.idrissi@example.com'),
('Alaoui', 'Karim', 'karim.alaoui@example.com');

-- 3 cartes de fidélité (clients 1, 2 et 3 ; ).
INSERT INTO cartes_fidelite (numero_carte, date_creation, id_client) VALUES
('CARTE-0001', '2024-01-15', 1),
('CARTE-0002', '2024-03-02', 2),
('CARTE-0003', '2024-06-20', 3);


INSERT INTO commandes (date_commande, montant_total, id_client) VALUES
('2025-01-10', 85.00, 1),
('2025-02-14', 150.00, 1),
('2025-03-05', 120.00, 2),
('2025-04-18', 220.50, 4),
('2025-05-22', 45.00, 4),
('2025-06-30', 99.99, 5);
