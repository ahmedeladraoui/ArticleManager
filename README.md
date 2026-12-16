# ArticleManager

## Description

ArticleManager est un projet de gestion d’articles et de catégories utilisant une base de données MySQL.

Il permet de créer, consulter, modifier et supprimer des catégories et des articles, ainsi que d’effectuer différentes analyses sur les prix et les stocks.

## Modèles de données

### Modèle Conceptuel de Données

![Modèle conceptuel](mcd.drawio.png)

Une catégorie peut contenir plusieurs articles. Un article appartient à une seule catégorie.

### Modèle Logique de Données

![Modèle logique](mld.drawio.png)

### Entity-Relationship Diagram

![Modèle logique](erd.drawio.png)


## Structure de la base de données

### Table `categorie`

| Colonne | Type | Description |
|---|---|---|
| id | INT | Identifiant unique généré automatiquement |
| nom | VARCHAR(100) | Nom de la catégorie |
| description | VARCHAR(500) | Description de la catégorie |

### Table `article`

| Colonne | Type | Description |
|---|---|---|
| id | INT | Identifiant unique généré automatiquement |
| reference | VARCHAR(100) | Référence unique de l’article |
| nom | VARCHAR(100) | Nom de l’article |
| description | VARCHAR(500) | Description de l’article |
| prix | DECIMAL(10,2) | Prix de l’article |
| quantite | INT | Quantité disponible |
| date_creation | DATE | Date d’ajout de l’article |
| categorie_id | INT | Identifiant de la catégorie associée |

## Fonctionnalités

### Gestion des catégories

- Ajouter une catégorie
- Consulter une catégorie
- Modifier une catégorie
- Supprimer une catégorie inutilisée

### Gestion des articles

- Ajouter un article
- Consulter un article
- Modifier un article
- Supprimer un article
- Associer un article à une catégorie

### Analyses disponibles

- Afficher tous les articles avec leur catégorie
- Filtrer les articles par catégorie
- Filtrer les articles par intervalle de prix
- Afficher les articles en rupture de stock
- Rechercher les articles par mot-clé
- Afficher les articles les plus chers
- Calculer le nombre d’articles par catégorie
- Calculer le prix moyen par catégorie
- Calculer la valeur totale du stock par catégorie
- Afficher les catégories contenant plus de trois articles

## Technologies utilisées

- MySQL
- SQL
- Modélisation MCD et MLD
- Draw.io

## Installation

1. Installer MySQL ou MySQL Workbench.
2. Ouvrir un terminal ou MySQL Workbench.
3. Exécuter le fichier `database.sql`.

```bash
mysql -u root -p < database.sql
```

La base de données `articleManager`, les tables, les données initiales et les procédures SQL seront créées automatiquement.

## Exécution des procédures

Exemples :

```sql
CALL afficher_article(1);
CALL afficher_article_prix();
CALL afficher_article_rupture();
CALL afficher_article_motCle();
CALL article_prix_desc();
CALL nombre_article_categorie();
CALL afficher_moyen_categorie();
CALL afficher_totale();
CALL afficher_nbr_article();
```

## Structure du projet

```text
ArticleManager/
├── database.sql
├── mcd.drawio.png
├── mld.drawio.png
└── README.md
```

## Auteur

Projet réalisé dans le cadre d’un exercice de gestion de base de données.