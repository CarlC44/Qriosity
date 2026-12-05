<style>
    /* =====================================================================
    CSS généré par IA
    ===================================================================== */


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
</style>    

<?php
use CodeIgniter\I18n\Time; // fonction code Igniter 4 pour avoir 
?>

<?php if (empty($actu)) : ?>

    <section class="actu-detail section-padding-100">
        <div class="container">
            <div class="actu-vide">
                <h2>Actualité introuvable</h2>
                <p>Cette actualité n'existe pas ou n'est plus en ligne.</p>
                <a href="<?php echo base_url(); ?>" class="btn oneMusic-btn mt-30">
                    <i class="fa fa-angle-double-left"></i> Toutes les actualités
                </a>
            </div>
        </div>
    </section>

<?php else : ?>
    

    <!-- Bandeau titre -->
    <section class="actu-bandeau">
        <div class="container">
            <p class="actu-kicker">Actualité</p>
            <h1><?php echo esc($actu->act_titre); ?></h1>
            <ul class="actu-meta">
                <li>
                    <span class="actu-meta-label">Publiée le</span>
                    <time>
                        <?php echo $actu->act_date ?>
                    </time>
                </li>
                <li>
                    <span class="actu-meta-label">Par</span>
                    <?php echo esc($actu->cpt_pseudo); ?>
                </li>
            </ul>
        </div>
    </section>

    <!-- Texte de l'actualité -->
    <section class="actu-detail">
        <div class="container">
            <article class="actu-corps">
                <?php echo nl2br(esc($actu->act_texte)); ?>
            </article>

            <div class="actu-retour">
                <a href="<?php echo base_url();?>" class="btn oneMusic-btn">
                    <i class="fa fa-angle-double-left"></i> Toutes les actualités
                </a>
            </div>
        </div>
    </section>

<?php endif; ?>