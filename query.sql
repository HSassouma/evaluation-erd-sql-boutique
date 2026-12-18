USE boutique;

-- 1. Lister tous les clients.
SELECT nom, prenom, email
FROM clients;

-- 2. Lister les commandes d'au moins 100 MAD par montant décroissant.
SELECT date_commande, montant_total
FROM commandes
WHERE montant_total >= 100
ORDER BY montant_total DESC;

-- 3. Lister les clients qui ont une carte de fidélité.
SELECT c.nom, c.prenom, cf.numero_carte
FROM clients AS c
INNER JOIN cartes_fidelite AS cf ON cf.id_client = c.id_client
ORDER BY c.id_client;

-- 4. Compter les commandes de chaque client, y compris les clients sans commande.
SELECT c.nom, c.prenom, COUNT(cmd.id_commande) AS nombre_commandes
FROM clients AS c
LEFT JOIN commandes AS cmd ON cmd.id_client = c.id_client
GROUP BY c.id_client, c.nom, c.prenom
ORDER BY c.id_client;

-- 5. Calculer le montant total des commandes.
SELECT SUM(montant_total) AS montant_total_ventes
FROM commandes;

-- 6. Trouver le montant de la commande la plus chère.
SELECT MAX(montant_total) AS montant_commande_plus_chere
FROM commandes;

-- 7. Lister les clients ayant au moins deux commandes par nombre de commandes décroissant.
SELECT c.nom, c.prenom, COUNT(cmd.id_commande) AS nombre_commandes
FROM clients AS c
INNER JOIN commandes AS cmd ON cmd.id_client = c.id_client
GROUP BY c.id_client, c.nom, c.prenom
HAVING COUNT(cmd.id_commande) >= 2
ORDER BY nombre_commandes DESC, c.nom ASC;

-- 8a. Insérer une commande de 120 MAD pour un client existant (client 1).
INSERT INTO commandes (id_commande, date_commande, montant_total, id_client)
VALUES (7, '2025-07-01', 120.00, 1);

-- 8b. Modifier le montant de cette commande à 150 MAD.
UPDATE commandes
SET montant_total = 150.00
WHERE id_commande = 7;

-- 8c. Supprimer cette même commande.
DELETE FROM commandes
WHERE id_commande = 7;
