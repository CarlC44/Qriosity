<?php
/*
 * Vue : livre d'or (formulaire déroulant + liste des commentaires)
 * Attend : $com (tableau de commentaires, getResultArray())
 * Lit en session (flashdata) : 'succes', 'erreurs', 'ouvrir'
 */
$nb_com  = count($com);
$erreurs = session('erreurs') ?? [];
$ouvrir  = session('ouvrir') === true;   // true => le formulaire s'affiche déjà ouvert (erreur de saisie / -1)
?>
<style>
        /* ===== Variables de couleurs (palette QRiosity) ===== */
        :root {
        --qr-noir: #111117;
        --qr-fond: #f7f5f0;
        --qr-blanc: #ffffff;
        --qr-or: #e0a526;
        --qr-or-fonce: #a8780f;
        --qr-violet: #6a1fb0;
        --qr-gris: #6b6b78;
        --qr-bordure: #e8e4da;
        }

        /* ===== Bandeau (même que la page Œuvres) ===== */
        .breadcumb-area.qr-hero {
        background-image: linear-gradient(135deg, var(--qr-violet) 0%, var(--qr-noir) 80%);
        }
        .qr-hero .bradcumbContent {
        background-color: var(--qr-blanc);
        border-top: 3px solid var(--qr-or);
        }
        .qr-hero .bradcumbContent p  { color: var(--qr-or-fonce); }
        .qr-hero .bradcumbContent h2 { color: var(--qr-noir); }

        /* ===== Bouton doré ===== */
        .oneMusic-btn.qr-btn {
        border-color: var(--qr-or);
        background-color: transparent;
        color: var(--qr-noir);
        }
        .oneMusic-btn.qr-btn:hover,
        .oneMusic-btn.qr-btn:focus {
        background-color: var(--qr-or);
        border-color: var(--qr-or);
        color: var(--qr-noir);
        }

        /* --- Zone principale --- */
        .guestbook-area { background: var(--qr-fond); padding: 60px 0 40px; }

        /* --- Colonne gauche : reste visible quand on fait défiler (ordinateur) --- */
        .gb-sticky { position: sticky; top: 100px; }

        /* --- Bouton qui ouvre / ferme le formulaire --- */
        .gb-toggle {
        display: flex; align-items: center; justify-content: space-between;
        width: 100%;
        background: var(--qr-blanc);
        border: 1px solid var(--qr-bordure);
        border-top: 3px solid var(--qr-or);
        border-radius: 8px;
        padding: 20px 30px;
        color: var(--qr-noir);
        font-size: 18px; font-weight: 700;
        text-transform: uppercase; letter-spacing: 5px;
        box-shadow: 0 10px 30px rgba(17, 17, 23, .06);
        cursor: pointer;
        transition: background-color .2s;
        }
        .gb-toggle:hover, .gb-toggle:focus { background: #fffaf0; outline: none; }
        .gb-toggle .fa { font-size: 22px; color: var(--qr-or); transition: transform .25s ease; }
        .gb-toggle:not(.collapsed) .fa { transform: rotate(180deg); }
        .gb-toggle:not(.collapsed) { border-radius: 8px 8px 0 0; border-bottom-color: transparent; }

        /* --- Formulaire (dans le bloc déroulant) --- */
        .gb-form {
        background: var(--qr-blanc);
        border: 1px solid var(--qr-bordure);
        border-top: none;
        border-radius: 0 0 8px 8px;
        padding: 10px 30px 35px;
        box-shadow: 0 10px 30px rgba(17, 17, 23, .06);
        }
        .gb-form label { color: var(--qr-noir); font-size: 14px; font-weight: 700; }
        .gb-form .form-control {
        background: var(--qr-blanc);
        border: 1px solid #cfc9bb;
        border-radius: 4px;
        color: var(--qr-noir);
        height: auto;
        padding: 10px 14px;
        font-size: 15px;
        transition: border-color .2s, box-shadow .2s;
        }
        .gb-form .form-control:focus {
        border-color: var(--qr-violet);
        box-shadow: 0 0 0 3px rgba(224, 165, 38, .35);
        }
        .gb-form .form-control::placeholder { color: #9a9a9a; font-style: italic; }
        .gb-help { display: block; color: var(--qr-gris); font-size: 13px; margin-top: 4px; }

        .gb-alert { padding: 12px 15px; margin-bottom: 20px; font-size: 15px; border-left: 4px solid; border-radius: 4px; }
        .gb-alert ul { margin: 0; padding-left: 18px; }
        .gb-alert li { list-style: disc; }
        .gb-alert-ok  { background: #eaf7ef; border-color: #2e9d5b; color: #1d5e37; }
        .gb-alert-err { background: #fdecec; border-color: #c62828; color: #8a1c1c; }

        /* --- Colonne droite --- */
        .gb-titre {
        color: var(--qr-noir); font-size: 18px; font-weight: 700;
        text-transform: uppercase; letter-spacing: 5px;
        margin-bottom: 25px;
        }
        .gb-titre small { font-size: 14px; letter-spacing: 1px; color: var(--qr-gris); }

        /* --- Cartes de commentaires --- */
        .gb-card {
        position: relative;
        padding: 2rem 1.75rem 1.25rem;
        margin-bottom: 1.5rem;
        background: var(--qr-blanc);
        border: 1px solid var(--qr-bordure);
        border-left: 4px solid var(--qr-violet);
        border-radius: 8px;
        transition: box-shadow .3s, border-color .3s, transform .3s;
        }
        .gb-card::before {
        content: "\201C";
        position: absolute; top: 0; right: 1rem;
        font: 6rem/1 Georgia, serif;
        color: var(--qr-or); opacity: .5;
        }
        .gb-card:hover {
        border-left-color: var(--qr-or);
        transform: translateY(-3px);
        box-shadow: 0 12px 28px rgba(106, 31, 176, .12);
        }
        .gb-text { color: #232323; font-size: 17px; line-height: 1.7; margin-bottom: 1.25rem; padding-right: 3rem; white-space: pre-line; }
        .gb-meta {
        display: flex; align-items: center; gap: .75rem;
        padding-top: 1rem; border-top: 1px solid var(--qr-bordure);
        }
        .gb-avatar {
        display: grid; place-items: center; flex: 0 0 36px;
        width: 36px; height: 36px; border-radius: 50%;
        background: linear-gradient(135deg, var(--qr-violet), var(--qr-noir));
        color: var(--qr-blanc); font-weight: 700;
        }
        .gb-author {
        display: block; color: var(--qr-noir); font-weight: 700; font-size: 14px;
        text-transform: uppercase; letter-spacing: .1em;
        }
        .gb-date { margin-left: auto; color: var(--qr-gris); font-size: 13px; }
        .gb-vide { color: var(--qr-gris); font-size: 18px; }

        @media (max-width: 991px) {
        .gb-sticky { position: static; }
        }
        @media (max-width: 767px) {
        .gb-form   { padding: 10px 20px 25px; }
        .gb-toggle { padding: 18px 20px; letter-spacing: 3px; font-size: 16px; }
        }
        @media (prefers-reduced-motion: reduce) {
        .gb-card, .gb-toggle .fa { transition: none; }
        .gb-card:hover { transform: none; }
        }
</style>


<!-- ##### En-tête du livre d'or ##### -->
<section class="breadcumb-area bg-img qr-hero">
    <div class="bradcumbContent">
        <p>Vos impressions sur l'exposition</p>
        <h2>Livre d'or</h2>
    </div>
</section>

<section class="guestbook-area" id="livre-or">
    <div class="container">
        <div class="row">

            <!-- ===== Colonne gauche : messages + formulaire déroulant ===== -->
            <div class="col-12 col-lg-5 mb-5">
                <div class="gb-sticky">

                    <?php if (session('succes')) : ?>
                        <div class="gb-alert gb-alert-ok" role="status"><?= esc(session('succes')) ?></div>
                    <?php endif; ?>

                    <?php if (! empty($erreurs)) : ?>
                        <div class="gb-alert gb-alert-err" role="alert">
                            <ul>
                                <?php foreach ($erreurs as $e) : ?>
                                    <li><?= esc($e) ?></li>
                                <?php endforeach; ?>
                            </ul>
                        </div>
                    <?php endif; ?>

                    <!-- Bouton d'ajout -->
                    <button class="gb-toggle <?= $ouvrir ? '' : 'collapsed' ?>" type="button"
                            data-toggle="collapse" data-target="#ecrire"
                            aria-expanded="<?= $ouvrir ? 'true' : 'false' ?>" aria-controls="ecrire">
                        Laisser un message <i class="fa fa-angle-down" aria-hidden="true"></i>
                    </button>

                    <div class="collapse <?= $ouvrir ? 'show' : '' ?>" id="ecrire">
                        <div class="gb-form">
                            <form method="post" action="<?= base_url('index.php/livre/ajouter') ?>">
                                <?= csrf_field() ?>

                                <div class="form-row">
                                    <div class="form-group col-sm-6">
                                        <label for="numero">N° du ticket *</label>
                                        <input class="form-control" id="numero" name="numero" autocomplete="numero">
                                    </div>
                                    <div class="form-group col-sm-6">
                                        <label for="mdp">Mot de passe du ticket *</label>
                                        <input class="form-control" id="mdp" name="mdp" type="password" autocomplete="off">
                                    </div>
                                </div>

                                <div class="form-group">
                                    <label for="email">E-mail *</label>
                                    <input class="form-control" id="email" name="email" type="email" autocomplete="email">
                                   
                                </div>

                                <div class="form-row">
                                    <div class="form-group col-sm-6">
                                        <label for="prenom">Prénom (visible dans le livre d’or)</label>
                                        <input class="form-control" id="prenom" name="prenom"
                                               autocomplete="given-name">
                                    </div>
                                    <div class="form-group col-sm-6">
                                        <label for="nom">Nom</label>
                                        <input class="form-control" id="nom" name="nom" maxlength="80"
                                               autocomplete="family-name">
                                    </div>
                                </div>

                                <div class="form-row">
                                    <div class="form-group col-4">
                                        <label for="departement">Département</label>
                                        <input class="form-control" id="departement" name="departement" maxlength="3"
                                               placeholder="ex. 29" >
                                    </div>
                                    <div class="form-group col-8">
                                        <label for="pays">Pays</label>
                                        <input class="form-control" id="pays" name="pays" maxlength="100"
                                               placeholder="ex. France, Belgique…">
                                    </div>
                                </div>

                                <div class="form-group">
                                    <label for="message">Votre commentaire ou question *</label>
                                    <textarea class="form-control" id="message" name="message" rows="5"></textarea>
                                </div>

                                <p class="gb-help">* champs obligatoires</p>
                                <button class="btn oneMusic-btn qr-btn" type="submit">
                                    Publier <i class="fa fa-angle-double-right"></i>
                                </button>
                            </form>
                        </div>
                    </div>

                </div>
            </div>

            <!-- ===== Colonne droite : commentaires ===== -->
            <div class="col-12 col-lg-7">
                <h2 class="gb-titre">Vos avis</small></h2>

                <?php if ($nb_com === 0) : ?>
                    <p class="gb-vide">Aucun message pour l'instant. Soyez le premier à écrire !</p>
                <?php else : ?>
                    <?php foreach ($com as $c) :
                        
                        $auteur = trim($c['vis_prenom'] ?? '') ?: 'Visiteur';
                        
                        // mb_substr : 1er caractère (compatible accents) ; mb_strtoupper : en majuscule
                        $initiale = mb_strtoupper(mb_substr($auteur, 0, 1));
                    ?>
                        <article class="gb-card">
                            <p class="gb-text"><?= esc($c['com_texte']) ?></p>
                            <footer class="gb-meta">
                                <span class="gb-avatar" aria-hidden="true"><?php echo esc($initiale); ?></span>
                                <span class="gb-author"><?php echo esc($auteur); ?></span>
                                <time class="gb-date" datetime="<?= esc($c['com_date']) ?>">
                                    <?php echo($c['com_date']); ?>
                                </time>
                            </footer>
                        </article>
                    <?php endforeach; ?>
                <?php endif; ?>
            </div>

        </div>
    </div>
</section>
