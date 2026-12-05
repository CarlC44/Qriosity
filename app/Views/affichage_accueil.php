<!--CSS généré par IA: Claude pour avoir une meilleure page d'accueil-->       
<style> 




    /* 1. Menu toujours visible (fond noir dès le chargement)
          Avant : position absolute + fond transparent par-dessus le diaporama */
    .header-area {
      position: relative;
      top: 0;
      background-color: #000;
    }
    .header-area .oneMusic-main-menu { background-color: #000; }

    /* 2. Bandeau d'accueil avec les infos de l'exposition
          (remplace le diaporama .hero-area de 950 px de haut) */
    .expo-hero {
      position: relative;
      z-index: 1;
      min-height: 70vh;
      display: flex;
      align-items: center;
      padding: 80px 0;
      color: #fff;
    }
    .expo-hero::after {               /* voile sombre pour la lisibilité */
      content: "";
      position: absolute;
      inset: 0;
      z-index: -1;
      background: linear-gradient(90deg, rgba(0,0,0,.85) 0%, rgba(0,0,0,.55) 60%, rgba(0,0,0,.35) 100%);
    }
    .expo-hero .expo-kicker {
      color: #f2c230;
      font-size: 14px;
      font-weight: 700;
      letter-spacing: 6px;
      text-transform: uppercase;
      margin-bottom: 10px;
    }
    .expo-hero h1 {
      color: #fff;
      font-size: 64px;
      letter-spacing: 8px;
      text-transform: uppercase;
      margin-bottom: 20px;
    }
    .expo-hero .expo-intro {
      color: #e6e6e6;
      font-size: 18px;
      max-width: 620px;
      margin-bottom: 30px;
    }
    .expo-infos {
      display: flex;
      flex-wrap: wrap;
      gap: 15px 40px;
      margin-bottom: 40px;
    }
    .expo-infos dt {
      color: #b5b5b5;
      font-size: 13px;
      font-weight: 400;
      letter-spacing: 2px;
      text-transform: uppercase;
    }
    .expo-infos dd {
      color: #fff;
      font-size: 18px;
      font-weight: 700;
      margin: 0;
    }
    .expo-hero .oneMusic-btn {          /* boutons blancs sur fond sombre */
      background: transparent;
      border-color: #fff;
      color: #fff;
      margin: 0 10px 10px 0;
    }
    .expo-hero .oneMusic-btn:hover,
    .expo-hero .oneMusic-btn:focus { background: #fff; color: #000; }
    .expo-hero .oneMusic-btn.btn-2 { background: #f2c230; border-color: #f2c230; color: #000; }

    @media (max-width: 767px) {
      .expo-hero { min-height: 0; padding: 50px 0; }
      .expo-hero h1 { font-size: 36px; letter-spacing: 4px; }
      .expo-hero .expo-intro { font-size: 16px; }
    }

    /* 3. Nom du site en texte (au lieu du logo image) */
    .classy-navbar .nav-brand {
      max-width: none;
      color: #fff;
      font-size: 24px;
      font-weight: 700;
    }
    .classy-navbar .nav-brand:hover, .classy-navbar .nav-brand:focus { color: #f2c230; }

    /* =====================================================================
      4. Détail d'une actualité — version aux couleurs du template One Music
          (blanc, gris clair #f5f9fa, bordures #d8d8d8, noir, texte #5f5f5f)
          + la même touche de jaune (#f5b301) que le livre d'or.
      À coller à la fin de qriosity.css (remplace l'ancienne section 4).
      ===================================================================== */

    /* --- En-tête : même style que le livre d'or --- */
    .actu-bandeau {
      background: #fff;
      padding: 50px 0 45px;
      text-align: center;
      border-bottom: 1px solid #d8d8d8;
    }
    .actu-ariane { font-size: 14px; color: #9a9a9a; margin-bottom: 35px; }
    .actu-ariane a { font-size: 14px; font-weight: 400; color: #5f5f5f; }
    .actu-ariane a:hover, .actu-ariane a:focus { color: #000; text-decoration: underline; }
    .actu-ariane span { color: #000; }

    .actu-kicker { color: #5f5f5f; font-size: 16px; margin-bottom: 5px; }
    .actu-bandeau h1 {
      color: #000;
      font-size: 30px;
      text-transform: uppercase;
      letter-spacing: 8px;
      max-width: 900px;
      margin: 0 auto 20px;
    }
    .actu-bandeau h1::after {          /* petit trait jaune sous le titre */
      content: "";
      display: block;
      width: 60px;
      height: 3px;
      margin: 18px auto 0;
      background: #f5b301;
    }

    /* Date et auteur, séparés par « | » comme les articles du blog du template */
    .actu-meta {
      display: flex;
      flex-wrap: wrap;
      justify-content: center;
      padding: 0;
      margin: 0;
    }
    .actu-meta li { color: #000; font-size: 15px; font-weight: 700; padding: 0 20px; position: relative; }
    .actu-meta li + li::before {
      content: "|";
      position: absolute;
      left: -3px;
      color: #d8d8d8;
      font-weight: 400;
    }
    .actu-meta-label { color: #5f5f5f; font-weight: 400; margin-right: 4px; }

    /* --- Corps de l'actualité : même encadré que les articles du template --- */
    .actu-detail { background: #fff; padding: 60px 0 80px; }
    .actu-corps {
      max-width: 760px;               /* ~70 caractères par ligne : confortable à lire */
      margin: 0 auto;
      background: #f5f9fa;
      border: 1px solid #d8d8d8;
      border-left: 4px solid #000;
      padding: 40px 45px;
      font-size: 18px;
      line-height: 1.8;
      color: #232323;
    }
    .actu-retour { max-width: 760px; margin: 40px auto 0; text-align: center; }

    /* Bouton noir du template */
    .actu-retour .oneMusic-btn { background: #000; color: #fff; border-color: #000; }
    .actu-retour .oneMusic-btn:hover,
    .actu-retour .oneMusic-btn:focus { background: #fff; color: #000; }

    .actu-vide { text-align: center; }
    .actu-vide h2 { text-transform: uppercase; letter-spacing: 5px; font-size: 22px; }
    .actu-vide p { color: #5f5f5f; }

    @media (max-width: 767px) {
      .actu-bandeau { padding: 30px 0; }
      .actu-ariane { margin-bottom: 25px; }
      .actu-bandeau h1 { font-size: 20px; letter-spacing: 4px; }
      .actu-meta { flex-direction: column; gap: 4px; }
      .actu-meta li { padding: 0; font-size: 14px; }
      .actu-meta li + li::before { display: none; }
      .actu-detail { padding: 40px 0 60px; }
      .actu-corps { font-size: 16px; padding: 25px 20px; }
    }

    /* =====================================================================
      5. Livre d'or — version aux couleurs du template One Music
          (blanc, gris clair #f5f9fa, bordures #d8d8d8, noir, texte #5f5f5f)
          + une touche de jaune (#f5b301) pour rappeler le thème de l'expo.
      À coller à la fin de qriosity.css (remplace l'ancienne section 5).
      ===================================================================== */

    /* --- En-tête : même style que les titres de section du template --- */
    .gb-hero {
      background: #fff;
      padding: 70px 0 50px;
      text-align: center;
      border-bottom: 1px solid #d8d8d8;
    }
    .gb-kicker {
      color: #5f5f5f;
      font-size: 16px;
      margin-bottom: 5px;
    }
    .gb-hero h1 {
      color: #000;
      font-size: 30px;
      text-transform: uppercase;
      letter-spacing: 10px;
      margin-bottom: 20px;
    }
    .gb-hero h1::after {             /* petit trait jaune sous le titre */
      content: "";
      display: block;
      width: 60px;
      height: 3px;
      margin: 18px auto 0;
      background: #f5b301;
    }
    .gb-intro { color: #5f5f5f; font-size: 16px; margin: 0 auto; max-width: 640px; }

    .guestbook-area { background: #fff; padding: 60px 0 40px; }

    /* --- Formulaire : même esprit que la page Login du template --- */
    .gb-form {
      background: #f5f9fa;
      border: 1px solid #d8d8d8;
      padding: 35px 30px;
      box-shadow: 0 2px 40px 0 rgba(0, 0, 0, .08);
      position: sticky;              /* reste visible quand on fait défiler les messages */
      top: 100px;
    }
    .gb-form h2 {
      color: #000;
      font-size: 18px;
      text-transform: uppercase;
      letter-spacing: 5px;
      margin-bottom: 25px;
    }
    .gb-form label { color: #000; font-size: 14px; font-weight: 700; }
    .gb-form .form-control {
      background: #fff;
      border: 1px solid #000;
      border-radius: 0;
      color: #000;
      height: auto;
      padding: 10px 14px;
      font-size: 15px;
    }
    .gb-form .form-control:focus {
      border-color: #000;
      box-shadow: 0 0 0 3px rgba(245, 179, 1, .45);   /* halo jaune au focus */
    }
    .gb-form .form-control::placeholder { color: #9a9a9a; font-style: italic; }
    .gb-help { display: block; color: #5f5f5f; font-size: 13px; margin-top: 4px; }

    /* Bouton : le bouton noir du template (btn-2) */
    .gb-form .oneMusic-btn.btn-2 { background: #000; border-color: #000; color: #fff; }
    .gb-form .oneMusic-btn.btn-2:hover,
    .gb-form .oneMusic-btn.btn-2:focus { background: #fff; color: #000; }

    .gb-alert { padding: 12px 15px; margin-bottom: 20px; font-size: 15px; border-left: 4px solid; }
    .gb-alert ul { margin: 0; padding-left: 18px; }
    .gb-alert li { list-style: disc; }
    .gb-alert-ok  { background: #eaf7ef; border-color: #2e9d5b; color: #1d5e37; }
    .gb-alert-err { background: #fdecec; border-color: #c62828; color: #8a1c1c; }

    /* --- Cartes de commentaires --- */
    .gb-card {
      position: relative;
      padding: 2rem 1.75rem 1.25rem;
      margin-bottom: 1.5rem;
      background: #fff;
      border: 1px solid #d8d8d8;
      border-left: 4px solid #000;
      transition: box-shadow .3s, border-color .3s;
    }
    .gb-card::before {               /* guillemet décoratif */
      content: "\201C";
      position: absolute; top: 0; right: 1rem;
      font: 6rem/1 Georgia, serif;
      color: #f5b301; opacity: .5;
    }
    .gb-card:hover {
      border-left-color: #f5b301;
      box-shadow: 0 5px 40px 0 rgba(0, 0, 0, .12);   /* ombre comme les albums du template */
    }
    .gb-text { color: #232323; font-size: 17px; line-height: 1.7; margin-bottom: 1.25rem; padding-right: 3rem; }
    .gb-meta {
      display: flex; align-items: center; gap: .75rem;
      padding-top: 1rem; border-top: 1px solid #d8d8d8;
    }
    .gb-avatar {
      display: grid; place-items: center; flex: 0 0 36px;
      width: 36px; height: 36px; border-radius: 50%;
      background: #000; color: #fff; font-weight: 700;
    }
    .gb-author {
      display: block; color: #000; font-weight: 700; font-size: 14px;
      text-transform: uppercase; letter-spacing: .1em;
    }
    .gb-lieu { display: block; color: #5f5f5f; font-size: 13px; }
    .gb-date { margin-left: auto; color: #5f5f5f; font-size: 13px; }
    .gb-vide { color: #5f5f5f; font-size: 18px; }

    @media (max-width: 991px) {
      .gb-form { position: static; }
    }
    @media (max-width: 767px) {
      .gb-hero { padding: 40px 0 30px; }
      .gb-hero h1 { font-size: 20px; letter-spacing: 5px; }
      .gb-form { padding: 25px 20px; }
    }
    @media (prefers-reduced-motion: reduce) {
      .gb-card { transition: none; }
    }

    /* =====================================================================
      6. Page d'accueil — compléments
      ===================================================================== */

    /* Compte à rebours dans le bandeau */
    .expo-compte {
      display: table;                 /* sur sa propre ligne, au-dessus des boutons */
      color: #fff;
      font-size: 16px;
      border-left: 3px solid #f2c230;
      padding-left: 12px;
      margin: -10px 0 30px;
    }
    .expo-compte strong { color: #f2c230; }

    /* --- Cartes "Dernières infos" : style des articles du template --- */
    .accueil-actus { background: #fff; }
    .actu-carte {
      position: relative;
      height: 100%;
      background: #f5f9fa;
      border: 1px solid #d8d8d8;
      border-top: 4px solid #000;
      padding: 30px 28px;
      display: flex;
      flex-direction: column;
      transition: border-color .3s, box-shadow .3s;
    }
    .actu-carte:hover, .actu-carte:focus-within {
      border-top-color: #f2c230;
      box-shadow: 0 5px 40px 0 rgba(0, 0, 0, .12);
    }
    .actu-carte-date {                /* pastille date, comme ".post-date" du blog */
      align-self: flex-start;
      border: 1px solid #000;
      background: #fff;
      text-align: center;
      padding: 6px 12px;
      margin-bottom: 20px;
      font-size: 13px;
      font-weight: 700;
      line-height: 1.2;
      color: #000;
    }
    .actu-carte-date span { display: block; font-size: 26px; }
    .actu-carte h3 { font-size: 20px; text-transform: uppercase; letter-spacing: 2px; margin-bottom: 12px; }
    .actu-carte p { margin-bottom: 20px; flex: 1; }
    .actu-carte-lien { font-size: 15px; color: #000; }
    .actu-carte-lien::after { content: ""; position: absolute; inset: 0; }   /* toute la carte est cliquable */
    .actu-carte-lien:hover, .actu-carte-lien:focus { color: #000; text-decoration: underline; }

    /* --- Artiste à la une : photo de fond + dégradé sombre --- */
    .une-artiste {
      position: relative;
      z-index: 1;
      padding: 100px 0;
    }
    .une-artiste::after {             /* dégradé : très sombre à gauche, laisse voir la photo à droite */
      content: "";
      position: absolute;
      inset: 0;
      z-index: -1;
      background: linear-gradient(90deg, rgba(0,0,0,.92) 0%, rgba(0,0,0,.75) 55%, rgba(0,0,0,.45) 100%);
    }
    .une-photo {
      position: relative;
      isolation: isolate;             /* garde le cadre jaune au-dessus du dégradé */
      border: 1px solid rgba(255, 255, 255, .25);
      padding: 10px;
    }
    .une-photo::before {              /* cadre jaune décalé derrière la photo */
      content: "";
      position: absolute;
      top: 20px; left: 20px; right: -20px; bottom: -20px;
      border: 3px solid #f2c230;
      z-index: -1;
    }
    .une-photo img { display: block; width: 100%; aspect-ratio: 4 / 5; object-fit: cover; }
    .une-texte { padding-left: 40px; }
    .une-texte .une-kicker {
      color: #f2c230;
      font-size: 14px;
      font-weight: 700;
      letter-spacing: 6px;
      text-transform: uppercase;
      margin-bottom: 10px;
    }
    .une-texte h2 {
      color: #fff;
      font-size: 48px;
      text-transform: uppercase;
      letter-spacing: 6px;
      margin-bottom: 20px;
    }
    .une-texte p { color: #e6e6e6; font-size: 17px; max-width: 560px; margin-bottom: 30px; }
    .une-texte .oneMusic-btn.btn-2,
    .cta-livre .oneMusic-btn.btn-2 { background: #f2c230; border-color: #f2c230; color: #000; }
    .une-texte .oneMusic-btn.btn-2:hover,
    .une-texte .oneMusic-btn.btn-2:focus { background: #fff; border-color: #fff; color: #000; }

    /* --- Appel livre d'or : bande gris clair du template (plus de 2e photo) --- */
    .cta-livre { background: #f5f9fa; padding: 70px 0; border-top: 1px solid #d8d8d8; }
    .cta-livre-boite {
      display: flex;
      flex-wrap: wrap;
      align-items: center;
      justify-content: space-between;
      gap: 25px;
      background: #fff;
      border: 1px solid #d8d8d8;
      border-left: 4px solid #000;
      padding: 35px 40px;
    }
    .cta-livre-kicker { color: #5f5f5f; font-size: 16px; margin-bottom: 5px; }
    .cta-livre h2 { font-size: 26px; text-transform: uppercase; letter-spacing: 6px; margin: 0; }
    .cta-livre .oneMusic-btn.btn-2:hover,
    .cta-livre .oneMusic-btn.btn-2:focus { background: #000; border-color: #000; color: #fff; }

    @media (max-width: 767px) {
      .une-artiste { padding: 60px 0; }
      .une-photo { margin: 0 20px 50px 0; }
      .une-texte { padding-left: 0; }
      .une-texte h2 { font-size: 32px; letter-spacing: 3px; }
      .cta-livre-boite { padding: 25px 20px; }
      .cta-livre h2 { font-size: 20px; letter-spacing: 3px; }
    }
</style>

<section class="expo-hero bg-img" style="background-image: url(<?= esc(base_url('bootstrap/img/bg-img/bg-1.jpg'), 'attr') ?>);">
    <div class="container">
        <div class="row">
            <div class="col-12 col-lg-9">
                <p class="expo-kicker">Exposition Hip-Hop &amp; RnB</p>
                <h1><?php echo esc($config->pres_info); ?></h1>
                <p class="expo-intro">
                Une exposition d'œuvres d'artistes de la scène Hip-Hop et RnB.
                Venez découvrir des artistes qui ont révolutionné leur genre.
                 </p>

                <dl class="expo-infos">
                    
                    <div>
                        <dt>Vernissage</dt>
                        <dd><?= date('d/m/Y', strtotime($config->pres_date)) ?></dd>
                    </div>
                    <div>
                        <dt>Lieu</dt>
                        <dd><?php echo esc($config->pres_adresse); ?></dd>
                    </div>
                    <div>
                        <dt>Horaires</dt>
                        <dd><?= esc($config->pres_ouvert) ?></dd>
                    </div>
                </dl>

                <a href="<?php echo base_url(); ?>index.php/oeuvre/afficher" class="btn oneMusic-btn btn-2">Nos œuvres <i class="fa fa-angle-double-right"></i></a>
                
            </div>
        </div>
    </div>
</section>
<!-- ##### Fin Bandeau Exposition ##### -->


    

    <!-- ##### Latest Albums Area Start ##### -->
    <section class="latest-albums-area section-padding-100">
        <div class="container">
            <div class="row">
                <div class="col-12">
                    <div class="section-heading style-2">
                        <p>Quoi de neuf ?</p>
                        <h2>Dernières Infos</h2>
                    </div>
                </div>
                <div class="col-12">
                    <div class="section-heading style-2">
                        <p> <?= $config->jours > 0 ? "Vernissage dans " . (int) $config->jours . " jour(s)" : "Le vernissage a eu lieu" ?> </p>
                        
                    </div>
                </div>
            </div>
            <div class="row justify-content-center">
                <div class="col-12 col-lg-9">
                    <div class="ablums-text text-center mb-70">
                       <h2> Nos actus</h2>
                    </div>
                </div>
            </div>

            <div class="row">  <!--affichage des aactualités-->
                    <div class="card-body p-0">
                        <table class="table table-striped table-hover mb-0">
                            <thead>
                                <tr> </tr>
                                <tr>
                                    <th>Titre</th>
                                    <th>Texte</th>
                                    <th>Auteur</th>
                                    <th>Date</th>
                                    <th>lien</th>
                                </tr>
                            </thead>

                            <tbody>
                            <?php
                                    if (!empty($actu)){

                                        foreach ($actu as $actualite){
                                            echo "<tr>";
                                            echo " <td> ";
                                            echo esc($actualite["act_titre"]);
                                            echo " </td> ";
                                            echo " <td> ";
                                            echo esc($actualite["act_texte"]);
                                            echo " </td> ";
                                            echo " <td> ";
                                            echo esc($actualite["cpt_pseudo"]);
                                            echo " </td> ";
                                            echo " <td> ";
                                            echo esc($actualite["act_date"]);
                                            echo " </td> ";
                                            echo " <td> ";
                                            echo "<a href='";
                                            echo base_url()."index.php/actualite/afficher/".$actualite["act_id"];
                                            echo "'>Voir</a>";
                                            echo " </td> ";
                                            echo "</tr>";
                                        }
                                    }
                                    else {
                                    echo("<h3>Aucune actualité pour le moment</h3>");
                                    }
                                ?>
                            </tbody>
                        </table>
                    </div>

            
            </div>
        </div>
    </section>
   






    <!-- </section>  -->
    <!-- ##### Buy Now Area End ##### -->

   <!-- ##### Artiste à la une ##### -->
<section class="une-artiste bg-img" style="background-image: url(<?= esc(base_url('bootstrap/img/bg-img/bg-4.jpg'), 'attr') ?>);">
    <div class="container">
        <div class="row align-items-center">
            <div class="col-12 col-md-5 col-lg-4">
                <div class="une-photo">
                    <img src="<?php echo base_url(); ?>bootstrap/documents/<?php echo esc($img); ?>" alt="Kendrick Lamar">
                </div>
            </div>
            <div class="col-12 col-md-7 col-lg-8">
                <div class="une-texte">
                    <p class="une-kicker">Artiste à la une</p>
                    <h2>Kendrick Lamar</h2>
                    <p>
                        Rappeur de Compton, il raconte sa ville et son époque dans des albums pensés comme des récits.
                        Découvrez ses œuvres présentées dans le parcours de l'exposition.
                    </p>
                     <a href="<?php echo base_url(); ?>index.php/oeuvre/afficher" class="btn oneMusic-btn btn-2">
                        Découvrir les œuvres <i class="fa fa-angle-double-right"></i>
                    </a>
                </div>
            </div>
        </div>
    </div>
</section>
<!-- ##### Fin Artiste à la une ##### -->


    <!-- ##### Contact Area Start ##### -->
    <!-- ##### Appel vers le livre d'or ##### -->
<section class="cta-livre">
    <div class="container">
        <div class="cta-livre-boite">
            <div>
                <p class="cta-livre-kicker">Vous avez visité l'exposition ?</p>
                <h2>Laissez-nous un mot</h2>
            </div>
            <a href="<?php echo base_url(); ?>index.php/livre/afficher" class="btn oneMusic-btn btn-2">
                Écrire dans le livre d'or <i class="fa fa-angle-double-right"></i>
            </a>
        </div>
    </div>
</section>
<!-- ##### Fin Appel livre d'or ##### -->
