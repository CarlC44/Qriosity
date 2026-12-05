<!DOCTYPE html>
<html lang="fr">

<head>
    <meta charset="UTF-8">
    <meta name="description" content="Exposition Hip-Hop &amp; RnB : exposants, œuvres, actualités et livre d'or.">
    <meta http-equiv="X-UA-Compatible" content="IE=edge">
    <meta name="viewport" content="width=device-width, initial-scale=1, shrink-to-fit=no">

    <!-- Titre de l'onglet -->
    <title><?php echo esc($config->pres_info); ?></title>

    <!-- Favicon -->
    <link rel="icon" href="<?php echo base_url(); ?>bootstrap/img/core-img/favicon.ico">

    <!-- Feuilles de style : celle du template PUIS nos corrections -->
    <link rel="stylesheet" href="<?php echo base_url(); ?>bootstrap/style.css">

    <style> 
        .header-area { position: relative; top: 0; background-color: #000; }
        .header-area .oneMusic-main-menu { background-color: #000; }
        .classy-navbar .nav-brand { max-width: none; color: #fff; font-size: 24px; font-weight: 700; }
    </style>

</head>

<body>
    <!-- Préchargeur -->
    <div class="preloader d-flex align-items-center justify-content-center">
        <div class="lds-ellipsis">
            <div></div>
            <div></div>
            <div></div>
            <div></div>
        </div>
    </div>

    <!-- ##### En-tête / menu (présent sur toutes les pages) ##### -->
    <header class="header-area">
        <div class="oneMusic-main-menu">
            <div class="classy-nav-container breakpoint-off">
                <div class="container">
                    <nav class="classy-navbar justify-content-between" id="oneMusicNav">

                        <!-- Nom du site -->
                        <a href="<?php echo base_url(); ?>" class="nav-brand"><?php echo esc($config->pres_info); ?></a>

                        <!-- Bouton du menu mobile -->
                        <div class="classy-navbar-toggler">
                            <span class="navbarToggler"><span></span><span></span><span></span></span>
                        </div>

                        <div class="classy-menu">
                            <!-- Bouton de fermeture (mobile) -->
                            <div class="classycloseIcon">
                                <div class="cross-wrap"><span class="top"></span><span class="bottom"></span></div>
                            </div>

                            <div class="classynav">
                                <ul>
                                    <li><a href="<?php echo base_url(); ?>">Accueil</a></li>
                                    
                                    <!--<li><a href="<?php //echo base_url(); ?>index.php/exposants">Exposants</a></li>-->
                                    <li><a href="<?php echo base_url(); ?>index.php/oeuvre/afficher">Œuvres</a></li>
                                  
                                    
                                    <!--<li><a href="<?php //echo base_url(); ?>index.php/catalogue">Catalogue</a></li>-->
                                 
                                    <li><a href="<?php echo base_url(); ?>index.php/livre/afficher">Livre d'or</a></li>
                                    <li><a href="<?php echo base_url(); ?>index.php/compte/connecter">Connexion</a></li>

                                </ul>

                                <!-- Connexion (pas de panier, pas d'inscription : les comptes sont créés par un admin) -->
                                
                            </div>
                        </div>
                    </nav>
                </div>
            </div>
        </div>
    </header>
    <!-- ##### Fin En-tête ##### -->
