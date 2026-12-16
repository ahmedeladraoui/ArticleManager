-- _____________create database___________________________
CREATE DATABASE articleManager;                         --|
use articleManager;                                     --|
create TABLE categorie(                                 --|
    id int PRIMARY key AUTO_INCREMENT,                  --|
    nom varchar(100) not null,                          --|
    description varchar(500) not null                   --|
);                                                      --|
create table article(                                   --|
    id int PRIMARY KEY AUTO_INCREMENT,                  --|
    reference varchar(100) UNIQUE NOT NULL,             --|
    nom varchar(100) not null,                          --|
    description varchar(500) not null,                  --|
    prix DECIMAL(10,2) not null,                        --| 
    quantite int not null,                              --|
    data_creation date not null,                        --|  
    categorie_id int not null,                          --|  
    foreign key (categorie_id) REFERENCES categorie(id) --|
);                                                      --|
-- _______________________________________________________

-- _____add check for two columns prix and quantite______
alter table article ADD CHECK (prix > 0);              --|
alter table article ADD check (quantite >= 0);         --|
--_______________________________________________________

--_______insert data into article and categorie___________________________________________________________________________
insert into categorie(nom,description) VALUES                                                                           --|
('Smart Electronics','Discover innovative electronic devices and smart gadgets designed to make everyday life easier.'),--|
('Urban Fashion','Explore modern clothing and accessories that combine comfort, style, and the latest trends.'),        --|
('Fitness & Wellness','Browse sports equipment and wellness products to support a healthy and active lifestyle.'),      --|
('Home Essentials','Find practical and stylish products to improve your home and everyday living.'),                    --|
('Tech Accessories','Discover useful accessories for smartphones, computers, and other electronic devices.');           --| 
                                                                                                                        --| 
INSERT INTO article(reference, nom, description, prix, quantite, date_creation, categorie_id) VALUES                    --| 
('ART001', 'Wireless Mouse', 'Ergonomic wireless computer mouse', 120, 25, '2026-01-10', 1),                            --| 
('ART002', 'Mechanical Keyboard', 'RGB mechanical gaming keyboard', 450, 12, '2026-01-12', 1),                          --|  
('ART003', 'USB-C Hub', 'Multiport USB-C adapter', 180, 30, '2026-01-15', 5),                                           --|  
('ART004', 'Bluetooth Headphones', 'Wireless noise-isolating headphones', 350, 18, '2026-01-18', 3),                    --|  
('ART005', 'Laptop Stand', 'Adjustable aluminum laptop stand', 220, 15, '2026-01-20', 1),                               --| 
('ART006', 'Cotton T-Shirt', 'Comfortable casual cotton T-shirt', 90, 40, '2026-01-22', 3),                             --| 
('ART007', 'Denim Jeans', 'Classic slim-fit denim jeans', 250, 20, '2026-01-25', 3),                                    --| 
('ART008', 'Running Shoes', 'Lightweight shoes for daily running', 550, 10, '2026-01-28', 4),                           --|  
('ART009', 'Sports Backpack', 'Durable backpack for sports activities', 280, 14, '2026-02-01', 4),                      --|  
('ART010', 'Smart Watch', 'Smartwatch with fitness tracking', 650, 8, '2026-02-03', 1),                                 --|  
('ART011', 'Desk Lamp', 'LED adjustable desk lamp', 160, 22, '2026-02-05', 3),                                          --|  
('ART012', 'Water Bottle', 'Reusable stainless steel water bottle', 75, 50, '2026-02-08', 4),                           --|  
('ART013', 'Phone Case', 'Shockproof smartphone protective case', 60, 35, '2026-02-10', 5),                             --| 
('ART014', 'Power Bank', '20000mAh portable power bank', 300, 16, '2026-02-12', 5),                                     --| 
('ART015', 'Office Chair', 'Ergonomic adjustable office chair', 1200, 6, '2026-02-15', 3),                              --|  
('ART016', 'Yoga Mat', 'Non-slip exercise and yoga mat', 140, 28, '2026-02-18', 4),                                     --|
('ART017', 'Monitor 24 Inch', 'Full HD computer monitor', 1450, 7, '2026-02-20', 1),                                    --|
('ART018', 'Winter Jacket', 'Warm waterproof winter jacket', 480, 11, '2026-02-22', 4),                                 --|
('ART019', 'Wall Clock', 'Modern minimalist decorative wall clock', 130, 19, '2026-02-25', 3),                          --|
('ART020', 'Laptop Sleeve', 'Protective padded laptop carrying sleeve', 110, 24, '2026-02-28', 5);                      --|
--________________________________________________________________________________________________________________________


-- _____________Gestion des catégories____________________________________________________________________
insert into categorie(nom,description) VALUES                                                           
('Home Appliances','A collection of modern household appliances designed to make everyday tasks easier, faster, and more convenient.');

SELECT * from categorie where id = 3;
UPDATE categorie set nom = 'Sports && Fitness', 
description = 'Discover sports equipment and fitness accessories designed to support an active lifestyle,improve performance, and maintain physical fitness.' where id = 1;

DELETE c FROM categorie AS c WHERE NOT EXISTS (SELECT 1 FROM article AS a WHERE a.categorie_id = c.id);
--________________________________________________________________________________________________________


-- _________________Gestion des articles_______________________________________________________
INSERT INTO article(reference, nom, description, prix, quantite, date_creation, categorie_id) VALUES
('ART00238', 'Wireless Mouse', 'Ergonomic wireless computer mouse', 120, 25, '2026-01-10', 1)
SELECT * from article where id = 7;
update article set prix = 10, quantite = 12, categorie_id = 1 where id = 10;
DELETE from article where id = 11;
-- ____________________________________________________________________________________________

--1 => Afficher tous les articles avec le nom de leur catégorie.
SELECT article.*, c.nom as categorie from article a 
join categorie c on c.id = a.categorie_id;
--_______________________________________________


--2 => Afficher les articles appartenant à une catégorie donnée.
DELIMITER //
CREATE PROCEDURE afficher_article( in categorie_id int)
BEGIN
SELECT * from article where id = categorie_id;
END
call afficher_article(1)
--________________________________________________


--3 => Afficher les articles dont le prix est compris entre 100 et 500 DH.
DELIMITER //
CREATE procedure afficher_article_prix()
BEGIN
SELECT * from article where prix BETWEEN 100 and 500;
END
call afficher_article_prix();
--__________________________________________________


--4 => Afficher les articles en rupture de stock.
DELIMITER //
create PROCEDURE afficher_article_rupture()
BEGIN
SELECT * from article where quantite = 0;
END
call afficher_article_rupture()

--________________________________________________

--5 => Afficher les articles dont le nom contient un mot-clé donné.
DELIMITER //
create procedure afficher_article_motCle()
BEGIN
SELECT * FROM article WHERE nom LIKE '%Wireless%';
end
call afficher_article_motCle
--___________________________________________________

--6 => Afficher les 5 articles les plus chers par ordre décroissant.
DELIMITER //
CREATE PROCEDURE article_prix_desc()
BEGIN
SELECT * from article order by prix DESC LIMIT 5;
end
call article_prix_desc()
--_____________________________________________________


--4 => Afficher le nombre total d'articles pour chaque catégorie, y compris les catégories vides.
DELIMITER //
create PROCEDURE nombre_article_categorie()
BEGIN
SELECT categorie.nom as categorie,COUNT(article.nom) as nombre_article FROM categorie 
left join article on categorie.id = article.categorie_id
GROUP BY categorie.nom
END
call nombre_article_categorie()
--___________________________________________________


--8 => Afficher le prix moyen des articles pour chaque catégorie.
DELIMITER //
CREATE PROCEDURE afficher_moyen_categorie()
BEGIN SELECT c.nom,AVG(a.prix) from categorie c left join article a on c.id = a.categorie_id 
GROUP by c.nom;
end
call  afficher_moyen_categorie()
--____________________________________________________


--9 => Afficher la valeur totale du stock pour chaque catégorie (prix unitaire multiplié par la quantité).
DELIMITER //
create PROCEDURE afficher_totale()
BEGIN
SELECT c.nom,sum(a.prix * a.quantite) as totale from categorie c left join article a on c.id = a.categorie_id 
GROUP by c.nom;
END
call afficher_totale()
--____________________________________________________________


--10 => Afficher les catégories contenant plus de 3 articles.
DELIMITER //
create procedure afficher_nbr_article()
BEGIN
SELECT c.nom,COUNT(a.id) as nombre_article from categorie c join article a on c.id = a.categorie_id 
GROUP by c.nom HAVING COUNT(a.id) > 3
end
call afficher_nbr_article()
--___________________________________________________