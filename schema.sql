
CREATE DATABASE boutique
USE boutique;

-- Table des clients.
CREATE TABLE clients (
    id_client INT AUTO_INCREMENT PRIMARY KEY,
    nom VARCHAR(50) NOT NULL,
    prenom VARCHAR(50) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE
)

-- Table des cartes de fidélité.
CREATE TABLE cartes_fidelite (
    id_carte INT AUTO_INCREMENT PRIMARY KEY,
    numero_carte VARCHAR(30) NOT NULL UNIQUE,
    date_creation DATE NOT NULL,
    id_client INT NOT NULL UNIQUE,
    CONSTRAINT fk_cartes_fidelite_client
        FOREIGN KEY (id_client) REFERENCES clients (id_client)
        ON DELETE RESTRICT
        ON UPDATE CASCADE
)

-- Table des commandes.
CREATE TABLE commandes (
    id_commande INT AUTO_INCREMENT PRIMARY KEY,
    date_commande DATE NOT NULL,
    montant_total DECIMAL(10, 2) NOT NULL CHECK (montant_total >= 0),
    id_client INT NOT NULL,
    CONSTRAINT fk_commandes_client
        FOREIGN KEY (id_client) REFERENCES clients (id_client)
        ON DELETE RESTRICT
        ON UPDATE CASCADE
) 
