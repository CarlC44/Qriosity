<?php  //CSS généré par IA Claude ?>
<style>
        /* =====================================================================
      7. Page de connexion — bandeau violet comme le livre d'or générer par IA
      ===================================================================== */

    /* --- Bandeau : dégradé violet → noir + boîte blanche posée en bas --- */
    .cnx-bandeau {
      position: relative;
      height: 320px;
      background: linear-gradient(120deg, #6d21b3 0%, #3a1760 45%, #14121a 100%);
    }
    .cnx-titre {                      /* même principe que .bradcumbContent du template */
      position: absolute;
      bottom: 0;
      left: 50%;
      transform: translateX(-50%);
      width: 460px;
      max-width: calc(100% - 40px);
      background: #fff;
      border-top: 3px solid #e0a526;
      text-align: center;
      padding: 35px 20px 10px;
    }
    .cnx-titre p { color: #b07a00; font-size: 15px; margin-bottom: 8px; }
    .cnx-titre h1 {
      color: #000;
      font-size: 26px;
      text-transform: uppercase;
      letter-spacing: 8px;
      margin: 0;
    }

    /* --- Zone du formulaire : même fond beige que le livre d'or --- */
    .cnx-area { background: #f5f3ee; padding: 50px 0 90px; }

    .cnx-box {
      max-width: 460px;
      margin: 0 auto;
      background: #fff;
      border: 1px solid #e4e0d8;
      border-top: 3px solid #e0a526;
      border-radius: 4px;
      box-shadow: 0 10px 30px rgba(0, 0, 0, .06);
      padding: 40px 40px 30px;
      text-align: center;
    }
    .cnx-icone {
      width: 56px;
      height: 56px;
      margin: 0 auto 15px;
      border-radius: 50%;
      background: linear-gradient(135deg, #6d21b3, #2a1145);   /* comme les avatars du livre d'or */
      color: #fff;
      font-size: 22px;
      line-height: 56px;
    }
    .cnx-intro { color: #5f5f5f; font-size: 15px; margin-bottom: 25px; }

    .cnx-box .form-group { text-align: left; margin-bottom: 20px; }
    .cnx-box label {
      color: #000;
      font-size: 13px;
      font-weight: 700;
      text-transform: uppercase;
      letter-spacing: 2px;
      margin-bottom: 8px;
    }
    .cnx-box .form-control {
      height: 48px;
      background: #fff;
      border: 1px solid #d8d8d8;
      border-radius: 4px;
      color: #000;
      font-size: 15px;
      padding: 0 15px;
      transition: border-color .2s, box-shadow .2s;
    }
    .cnx-box .form-control:focus {
      border-color: #6d21b3;
      box-shadow: 0 0 0 3px rgba(109, 33, 179, .18);   /* halo violet au focus */
    }

    /* Bouton noir du template, pleine largeur, violet au survol */
    .cnx-box .cnx-btn {
      width: 100%;
      min-width: 0;
      margin-top: 10px;
      background: #000;
      border-color: #000;
      color: #fff;
    }
    .cnx-box .cnx-btn:hover,
    .cnx-box .cnx-btn:focus { background: #6d21b3; border-color: #6d21b3; color: #fff; }

    .cnx-alert {
      text-align: left;
      background: #fdecec;
      border-left: 4px solid #c62828;
      border-radius: 4px;
      color: #8a1c1c;
      padding: 12px 15px;
      margin-bottom: 20px;
      font-size: 15px;
    }
    .cnx-alert i { margin-right: 6px; }

    .cnx-retour { margin: 25px 0 0; }
    .cnx-retour a { color: #5f5f5f; font-size: 14px; font-weight: 400; }
    .cnx-retour a:hover, .cnx-retour a:focus { color: #6d21b3; text-decoration: underline; }

    @media (max-width: 767px) {
      .cnx-bandeau { height: 220px; }
      .cnx-titre { padding: 25px 15px 8px; }
      .cnx-titre h1 { font-size: 20px; letter-spacing: 5px; }
      .cnx-area { padding: 40px 0 60px; }
      .cnx-box { padding: 30px 20px 25px; }
    }
</style>    

<!-- ##### Bandeau (même style que le livre d'or) ##### -->
<section class="cnx-bandeau">
    <div class="cnx-titre">
        <p>Espace organisateurs</p>
        <h1><?= esc($titre) ?></h1>
    </div>
</section>

<!-- ##### Formulaire ##### -->
<section class="cnx-area">
    <div class="container">
        <div class="cnx-box">

            <div class="cnx-icone" aria-hidden="true"><i class="fa fa-lock"></i></div>
            <p class="cnx-intro">Accès réservé aux administrateurs et organisateurs de l'exposition.</p>

            <?php if (session()->getFlashdata('error')) : ?>
                <div class="cnx-alert" role="alert">
                    <i class="fa fa-exclamation-circle" aria-hidden="true"></i>
                    <?= esc(session()->getFlashdata('error')) ?>
                </div>
            <?php endif; ?>

            <?= form_open('/compte/connecter') ?>
                

                <div class="form-group">
                    <label for="pseudo">Pseudo</label>
                    <input type="text" class="form-control" id="pseudo" name="pseudo"
                           value="<?= esc(old('pseudo')) ?>" autocomplete="username" required autofocus>
                </div>

                <div class="form-group">
                    <label for="mdp">Mot de passe</label>
                    <input type="password" class="form-control" id="mdp" name="mdp"
                           autocomplete="current-password" required>
                </div>

                <button type="submit" class="btn oneMusic-btn cnx-btn" name="submit">
                    Se connecter <i class="fa fa-angle-double-right"></i>
                </button>
            </form>

            <p class="cnx-retour">
                <a href="<?= base_url() ?>"><i class="fa fa-angle-double-left"></i> Retour à l'accueil</a>
            </p>
        </div>
    </div>
</section>
