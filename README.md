# Qriosity · L’Art du son

Application de gestion d’une exposition de rap et de R&B, réalisée en L3 Informatique à l’Université de Bretagne Occidentale par **Carl Chrys Nininahazwe**.

Les visiteurs découvrent les œuvres puis laissent un avis à l’aide d’un ticket. Les organisateurs délivrent les tickets. Les administrateurs gèrent les comptes et l’accès au site.

**PHP 8.2+ · CodeIgniter 4 · MariaDB · Bootstrap · JavaScript**

![Accueil de l’exposition](docs/accueil.png)

| Galerie des œuvres | Livre d’or |
|---|---|
| ![Galerie des œuvres](docs/oeuvres.png) | ![Livre d’or](docs/livre.png) |

[Schéma relationnel](docs/modele_.png) · [Parcours de vérification](docs/verification.md)

## Parcours de démonstration

1. Ouvrir la galerie et sélectionner un album pour consulter sa fiche.
2. Se connecter comme organisateur et générer un ticket. Copier son matricule et son code.
3. Dans le livre d’or, saisir ces deux informations, une adresse fictive et un commentaire. Le prénom est facultatif. L’adresse reste privée dans la partie publique.
4. Essayer de publier à nouveau avec le même ticket. L’application refuse le deuxième commentaire.
5. Avec le compte administrateur, désactiver un profil organisateur puis vérifier que l’accès à la billetterie est refusé. Réactiver le profil après le test.

## Installation locale

Prévoir PHP 8.2 ou plus récent avec les extensions intl, mbstring et mysqli, ainsi que MariaDB 10.10 ou plus récent (l'export utilise la collation `utf8mb4_uca1400_ai_ci`). Le dossier `system/` contient CodeIgniter 4. Composer est facultatif pour lancer la démo. Quelques composants de l’administration sont chargés depuis un CDN.

### 1. Créer une base vide

Dans MariaDB ou phpMyAdmin, créer une base dédiée à la démo.

```sql
CREATE DATABASE qriosity CHARACTER SET utf8mb4 COLLATE utf8mb4_uca1400_ai_ci;
```

La base doit utiliser la même collation que les tables, sinon les procédures stockées échouent.

Sélectionner cette base et importer [data.sql](database/data.sql), qui contient à la fois la structure et les données de démonstration. Le compte qui importe doit pouvoir créer les tables, les procédures, la vue et les déclencheurs. Avec le client MariaDB, depuis la racine du dépôt :

```sh
mariadb -u root -p qriosity
```

```sql
SOURCE database/data.sql;
```

### 2. Configurer la connexion

Copier `.env.example` sous le nom `.env` à la racine du projet (`Copy-Item .env.example .env` sous PowerShell, `cp .env.example .env` sous Linux).

Renseigner les valeurs locales de `database.default.username` et `database.default.password`. Adapter le port, l’hôte et le nom de la base si nécessaire. Le fichier `.env` est ignoré par Git. Le dossier `writable/` doit être accessible en écriture à PHP.

### 3. Lancer le serveur

```sh
php spark serve
```

Ouvrir [http://localhost:8080/](http://localhost:8080/). Avec Apache, définir la racine du site sur `public/` et adapter `app.baseURL` dans `.env`.

### Comptes de démonstration

| Rôle | Identifiant | Mot de passe |
|---|---|---|
| Administrateur | `gEstionnaire1@qriosity.fr` | `gestionnaire123@` |
| Administrateur | `Shawn.carter@gmail.com` | `shawn@2003@` |
| Organisateur | `k.duckworth@gmail.com` | `Kdot` |

Pour tester un profil désactivé, désactiver `k.duckworth@gmail.com` depuis le compte administrateur, puis essayer de se reconnecter avec lui.

Ces comptes, ainsi que les noms et prénoms, sont fictifs et réservés à une démo locale. Ne jamais les utiliser sur un serveur exposé.

### Contenu de la base de démonstration

| Données | Quantité |
|---|---|
| Œuvres (albums et singles) | 30 |
| Artistes exposés | 9 |
| Actualités | 11 |
| Visiteurs fictifs | 202 |
| Tickets | 1 016 (`V00001` à `V01136`) |
| Commentaires du livre d’or | 44 |
| Langues des fiches | français et anglais |

Les tickets fournis ont plus de trois heures et ont donc expiré. Pour tester le livre d’or, générer un nouveau ticket avec un compte organisateur : il portera le matricule `V01137`.

## Choix techniques

- **MVC.** Les contrôleurs traitent les demandes, [Db_model.php](app/Models/Db_model.php) regroupe les requêtes et les vues affichent les résultats.
- **Requêtes préparées.** Toutes les requêtes SQL passent des paramètres liés, sans concaténation.
- **Droits.** Le [filtre d’accès](app/Filters/Acces.php) relit le profil à chaque requête protégée et vérifie le rôle (`A` administrateur, `O` organisateur). Les changements d’état passent par POST avec contrôle CSRF, et les sorties sont échappées avec `esc()`.
- **Authentification.** Le déclencheur `maj_compte` remplace chaque nouveau mot de passe par son empreinte SHA-256, calculée par MariaDB avec un suffixe commun. Le compte administrateur principal ne peut pas être désactivé.
- **Billetterie.** À chaque nouveau ticket, deux déclencheurs produisent le matricule (`V0` suivi du prochain numéro) et un code temporaire de 15 caractères. Le code reste lisible par les organisateurs pour être remis au visiteur.
- **Livre d’or.** La procédure `form_commentaire` contrôle le ticket, sa validité de trois heures et l’absence de commentaire antérieur. La clé primaire de la table des commentaires garantit un avis au maximum par ticket.
- **Suppression.** La procédure `del_ticket` retire aussi le commentaire associé et la fiche visiteur si elle ne sert plus à aucun ticket.

![Relations entre les tables. Chaque flèche va vers la table référencée.](docs/modele_.png)

## Pistes d’amélioration

- Remplacer l’empreinte SHA-256 à suffixe commun par `password_hash` et `password_verify`, avec un sel propre à chaque compte.
- Créer le profil d’un compte directement depuis l’interface d’administration.

## Périmètre et crédits

La création d’un compte et celle de son profil sont distinctes : l’interface crée le compte seul. Pour lui ouvrir un accès, ajouter un profil actif en base selon [la procédure de vérification](docs/verification.md).


Les données de démonstration ont été générées avec l’aide d’une IA (ChatGPT). Les noms des visiteurs et des comptes sont fictifs. Les noms des artistes et leurs œuvres sont réels : ils sont soumis au droit d’auteur et ne m’appartiennent pas.

Les vues reprennent les modèles One Music de Colorlib et AdminLTE, dont les crédits et licences restent applicables. Le CSS a été généré avec l’aide d’une IA. Le fichier LICENSE fourni avec le framework concerne CodeIgniter.

Les vues reprennent One Music de Colorlib et AdminLTE. Les crédits et licences des composants tiers restent applicables. Le fichier LICENSE fourni avec le framework concerne CodeIgniter. Les œuvres présentées sont soumises au droit d'auteur et ne m'appartiennent pas. Le CSS a été généré avec l'aide d'une IA.
