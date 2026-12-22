CREATE DATABASE gestion_YouShop;
CREATE TABLE IF NOT EXISTS catégorie(
    id INT AUTO_INCREMENT PRIMARY KEY,
    nom VARCHAR(255)
);
CREATE TABLE IF NOT EXISTS tags(
id INT AUTO_INCREMENT PRIMARY KEY ,
nom VARCHAR(255)
);
CREATE TABLE IF NOT EXISTS produit(
id INT AUTO_INCREMENT PRIMARY KEY,
nom VARCHAR(255),
 image VARCHAR(255),
  prix INT,
 stock INT,
 description VARCHAR(255),
 idCatégorie INT,
FOREIGN KEY (idCatégorie) REFERENCES catégorie(id)   
);
CREATE TABLE IF NOT EXISTS associé(
    idProduit INT,
    idTags INT,
    PRIMARY KEY (idProduit,idTags),
    FOREIGN KEY (idProduit) REFERENCES produit(id),
    FOREIGN KEY (idTags) REFERENCES tags(id)
);
INSERT INTO catégorie (nom) VALUES
('Informatique'),
('Téléphonie'),
('Accessoires'),
('Gaming'),
('Électroménager');
INSERT INTO tags (nom) VALUES
('Nouveau'),
('Promotion'),
('Meilleure vente'),
('Haute qualité'),
('Populaire');
 INSERT INTO produit
(nom, prix, stock, description, idCatégorie)
VALUES
('Laptop HP', 7500, 10, 'Ordinateur portable HP', 1),
('iPhone 15', 9500, 15, 'Smartphone Apple', 2),
('Souris Logitech', 250, 30, 'Souris sans fil', 3),
('Clavier Gaming', 450, 20, 'Clavier mécanique RGB', 4),
('Machine à laver', 4200, 5, 'Machine à laver automatique', 5),
('Samsung Galaxy S24', 8200, 12, 'Smartphone Samsung', 2),
('Casque Gaming', 600, 18, 'Casque avec microphone', 4);


INSERT INTO associé (idProduit, idTags) VALUES
(1, 1),
(1, 3),
(2, 1),
(2, 2),
(3, 4),
(3, 5),
(4, 3),
(4, 5),
(5, 2),
(6, 1),
(6, 3),
(7, 2),
(7, 4);