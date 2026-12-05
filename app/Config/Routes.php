<?php
/** @var \CodeIgniter\Router\RouteCollection $routes */
$routes->setAutoRoute(false);
$routes->get('/', 'Accueil::afficher');
$routes->get('actualite/afficher', 'Actualite::afficher');
$routes->get('actualite/afficher/(:num)', 'Actualite::afficher/$1');
$routes->get('actualite/afficher/(:segment)', 'Actualite::valeurInvalide');
$routes->get('oeuvre/afficher', 'Oeuvres::afficher');
$routes->get('oeuvre/afficher/(:segment)', 'Oeuvre::afficher/$1');
$routes->get('livre/afficher', 'Livre::afficher');
$routes->post('livre/ajouter', 'Livre::ajouter');
$routes->match(['get', 'post'], 'compte/connecter', 'Compte::connecter');
$routes->post('compte/deconnecter', 'Compte::deconnecter');
$routes->get('admin', 'Compte::accueil', ['filter' => 'acces']);
$routes->get('compte/afficher_profil', 'Compte::afficher_profil', ['filter' => 'acces']);
$routes->get('compte/lister', 'Compte::lister', ['filter' => 'acces:A']);
$routes->match(['get', 'post'], 'compte/creer', 'Compte::creer', ['filter' => 'acces:A']);
$routes->post('compte/update/(:num)', 'Compte::update_etat/$1', ['filter' => 'acces:A']);
$routes->get('ticket/lister', 'Ticket::lister', ['filter' => 'acces:O']);
$routes->post('ticket/generer', 'Ticket::generer', ['filter' => 'acces:O']);
$routes->post('ticket/supprimer', 'Ticket::supprimer', ['filter' => 'acces:O']);
