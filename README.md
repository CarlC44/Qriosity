# Qriosity · L’Art du son

Application de gestion d’une exposition de rap et de R&B, réalisée en L3 Informatique à l’Université de Bretagne Occidentale par **Carl Chrys Nininahazwe**.

Les visiteurs découvrent les œuvres puis laissent un avis à l’aide d’un ticket. Les organisateurs délivrent les tickets. Les administrateurs gèrent les comptes et l’accès au site.

**PHP 8.2+ · CodeIgniter 4 · MariaDB · Bootstrap · JavaScript**

![Accueil de l’exposition](docs/accueil.png)

[Galerie des œuvres](docs/oeuvres.png) · [Livre d’or](docs/livre.png) · [Schéma relationnel](docs/modele.png) · [Parcours de vérification](docs/verification.md)

## Parcours de démonstration

1. Ouvrir la galerie et sélectionner un album pour consulter sa fiche.
2. Se connecter comme organisateur et générer un ticket. Copier son matricule et son code.
3. Dans le livre d’or, saisir ces deux informations, une adresse fictive et un commentaire. Le prénom est facultatif. L’adresse reste privée dans la partie publique.
4. Essayer de publier à nouveau avec le même ticket. L’application refuse le deuxième commentaire.
5. Avec le compte administrateur, désactiver le profil organisateur puis vérifier que l’accès à la billetterie est refusé. Réactiver le profil après le test.

![Galerie de la version de démonstration](docs/oeuvres.png)

## Installation locale

Prévoir PHP 8.2 ou plus récent avec les extensions intl, mbstring et mysqli, ainsi que MariaDB 10.6 ou plus récent. Cette version a été vérifiée avec PHP 8.4 et MariaDB 11.8. Le dossier `system/` contient CodeIgniter 4.7.4. Composer est facultatif pour lancer la démo. Quelques composants de l’administration sont chargés depuis un CDN.

### 1. Créer une base vide

Dans MariaDB ou phpMyAdmin, créer une base dédiée à la démo. Ne rien importer dans une base existante du projet universitaire.

```sql
CREATE DATABASE qriosity CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
```

Sélectionner cette base dans phpMyAdmin et importer, dans cet ordre, [schema.sql](database/schema.sql) puis [demo_data.sql](database/demo_data.sql). Le compte qui importe doit pouvoir créer les tables, les routines, la vue, la séquence et le déclencheur. Avec le client MariaDB, on peut aussi exécuter ces commandes depuis la racine du dépôt.

```sh
mariadb -u root -p qriosity
```

Exécuter ensuite les deux imports dans le client MariaDB.

```sql
SOURCE database/schema.sql;
SOURCE database/demo_data.sql;
```

### 2. Configurer la connexion

Copier `.env.example` sous le nom `.env` à la racine du projet. Sous PowerShell, utiliser `Copy-Item .env.example .env`. Sous Linux, utiliser `cp .env.example .env`.

Renseigner les valeurs locales de `database.default.username` et `database.default.password`. Adapter le port, l’hôte et le nom de la base si nécessaire. Le fichier `.env` est ignoré par Git. Le dossier `writable/` doit être accessible en écriture à PHP.

### 3. Lancer le serveur

```sh
php spark serve
```

Ouvrir [http://localhost:8080/](http://localhost:8080/). Avec Apache, définir la racine du site sur `public/` et adapter `app.baseURL` dans `.env`.

### Comptes locaux

| Rôle | Identifiant | Mot de passe de démo |
|---|---|---|
| Administrateur | `admin@example.test` | `ExpoAdmin!27` |
| Organisateur | `orga@example.test` | `ExpoOrga!27` |
| Profil désactivé | `pause@example.test` | `ExpoPause!27` |

Ces accès sont publics et réservés à une démo locale. Ne jamais les utiliser sur un serveur exposé. À l’installation, la billetterie est vide pour permettre de tester la création du premier ticket.

## Choix techniques

- **MVC.** Les contrôleurs traitent les demandes, [Db_model.php](app/Models/Db_model.php) regroupe les requêtes et les vues affichent les résultats.
- **Droits.** Le [filtre d’accès](app/Filters/Acces.php) relit le profil à chaque requête protégée. Les changements d’état passent par POST avec contrôle CSRF.
- **Authentification.** PHP hache les mots de passe des comptes avec `password_hash` et les vérifie avec `password_verify`. Les anciens comptes du rendu universitaire sont incompatibles avec cette version.
- **Billetterie.** Une séquence MariaDB et un trigger produisent les matricules de `V00001` à `V99999`. Le code temporaire est généré par PHP et reste lisible par les organisateurs pour être remis au visiteur.
- **Livre d’or.** La procédure `form_commentaire` contrôle le ticket, sa validité de trois heures et l’absence de commentaire antérieur. La clé primaire de la table des commentaires garantit un avis au maximum par ticket.
- **Suppression.** La procédure `del_ticket` retire aussi le commentaire associé et la fiche visiteur si elle ne sert plus à aucun ticket.

![Relations entre les tables. Chaque flèche va vers la table référencée.](docs/modele.png)

## Périmètre et crédits

Cette version reprend les 30 œuvres, les 9 artistes et les visuels de l’exposition universitaire. Les comptes et les coordonnées de démonstration sont fictifs. La création d’un compte et celle de son profil sont distinctes. L’interface crée le compte seul. Pour lui ouvrir un accès, ajouter un profil actif en base selon [la procédure de vérification](docs/verification.md).

Les vues reprennent One Music de Colorlib et AdminLTE. Les crédits et licences des composants tiers restent applicables. Le fichier LICENSE fourni avec le framework concerne CodeIgniter. Certaines parties de la présentation et les adaptations de cette version portfolio ont bénéficié d’une assistance par IA.
