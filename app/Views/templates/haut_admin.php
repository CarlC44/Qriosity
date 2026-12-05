<?php
/*
 * Vue : templates/haut_admin.php — début de toutes les pages du back office
 * Variables attendues : $titre (titre de la page)
 * Session attendue    : user, role ('A' = administrateur, 'O' = organisateur)
 * ⚠ Les fichiers AdminLTE (dossier dist) doivent être dans public/boostrap2/
 */
helper('url');

$pseudo = session()->get('user');

$role  = session()->get('role');

/* Petit utilitaire : ajoute "active" au lien du menu de la page en cours */
// $actif = static fn (string $motif): string => url_is($motif) ? ' active' : '';
?>
<!doctype html>
<html lang="fr" data-bs-theme="light" data-lte-color-mode="off">
<head>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title><?= esc($titre ?? 'Back office') ?> | L'Art du son — Administration</title>

    <!-- Icônes Bootstrap + barre de défilement du menu + AdminLTE -->
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.13.1/font/bootstrap-icons.min.css">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/overlayscrollbars@2.16.0/styles/overlayscrollbars.min.css">
    <link rel="stylesheet" href="<?= base_url('boostrap2/css/adminlte.css') ?>">
    <!-- Petits compléments (logo, avatar) -->
    <!-- CSS généré par IA -->
    <style> 
  

        /* Logo rond à côté du nom, dans le menu latéral */
        .admin-logo {
        display: inline-grid;
        place-items: center;
        width: 34px;
        height: 34px;
        margin-right: 10px;
        border-radius: 50%;
        background: var(--bs-primary);
        color: #fff;
        font-size: 18px;
        }

        /* Avatar (initiale du pseudo) dans la barre du haut */
        .admin-avatar {
        display: inline-grid;
        place-items: center;
        width: 30px;
        height: 30px;
        border-radius: 50%;
        background: var(--bs-primary);
        color: #fff;
        font-weight: 700;
        font-size: .85rem;
        }

    </style>
</head>

<body class="layout-fixed sidebar-expand-lg bg-body-tertiary">
<div class="app-wrapper">

    <!-- ##### Barre du haut ##### -->
    <nav class="app-header navbar navbar-expand bg-body">
        <div class="container-fluid">
            <ul class="navbar-nav">
                <li class="nav-item">
                    <a class="nav-link" data-lte-toggle="sidebar" href="#" role="button" aria-label="Afficher / masquer le menu">
                        <i class="bi bi-list"></i>
                    </a>
                </li>
               
            </ul>

            <ul class="navbar-nav ms-auto">
                <!-- Menu utilisateur -->
                <li class="nav-item dropdown user-menu">
                    <a href="#" class="nav-link dropdown-toggle" data-bs-toggle="dropdown">
                        <span class="admin-avatar"><?= esc(mb_strtoupper(mb_substr($pseudo, 0, 1))) ?></span>
                        <span class="d-none d-md-inline ms-1"><?= esc($pseudo) ?></span>
                    </a>
                   
                </li>
            </ul>
        </div>
    </nav>

    <!-- ##### Menu latéral ##### -->
    <aside class="app-sidebar bg-body-secondary shadow" data-bs-theme="dark">
        <div class="sidebar-brand">
            <a href="<?= base_url('index.php/compte/connecter') ?>" class="brand-link">
                <span class="admin-logo"><i class="bi bi-vinyl-fill"></i></span>
                <span class="brand-text fw-bold">L'Art du son</span>
            </a>
        </div>

        <div class="sidebar-wrapper">
            <nav class="mt-2" aria-label="Menu du back office">
                <ul class="nav sidebar-menu flex-column" data-lte-toggle="treeview" data-accordion="false">
                    <li class="nav-header">COMPTES</li>
                    
                    <li class="nav-item">
                        <a href="<?= base_url('index.php/compte/connecter') ?>" class="nav-link">
                            <i class="nav-icon bi bi-person-circle"></i><p>Accueil</p>
                        </a>
                    </li>
                     <?php if ($role === 'A') : ?>  <!--visible seulement pour les administrateurs -->
                    <li class="nav-item">
                        <a href="<?= base_url('index.php/compte/lister') ?>" class="nav-link">
                            <i class="nav-icon bi bi-people"></i><p>Comptes</p>
                        </a>
                    </li>
                   <?php endif; ?> 
                    <?php if ($role === 'O') : ?>  <!--visible seulement pour les administrateurs -->
                    <li class="nav-item">
                        <a href="<?= base_url('index.php/ticket/lister') ?>" class="nav-link">
                            <i class="nav-icon bi bi-people"></i><p>Tickets</p>
                        </a>
                    </li>
                   <?php endif; ?> 
                    <li class="nav-item">
                        <a href="<?= base_url('index.php/compte/afficher_profil') ?>" class="nav-link">
                            <i class="nav-icon bi bi-person-circle"></i><p>Mon profil</p>
                        </a>
                    </li>
                    <li class="nav-item">
                        <form action="<?= site_url('compte/deconnecter') ?>" method="post">
                            <?= csrf_field() ?>
                            <button class="nav-link border-0 bg-transparent" type="submit"><i class="nav-icon bi bi-box-arrow-right"></i> Déconnexion</button>
                        </form>
                    </li>
                </ul>
            </nav>
        </div>
    </aside>

    <!-- ##### Contenu de la page ##### -->
    <main class="app-main">
        <div class="app-content-header">
            <div class="container-fluid">
                <div class="row">
                   
                    <div class="col-sm-6">
                        
                    </div>
                </div>
            </div>
        </div>

        <div class="app-content">
            <div class="container-fluid">
            <!-- ===== le contenu de chaque page commence ici ===== -->
