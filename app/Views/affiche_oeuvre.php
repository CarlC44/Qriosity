<style>
/* CSS généré par IA Claude */
    :root {
        --qr-noir: #111117;
        --qr-fond: #f7f5f0;        /* blanc cassé chaud */
        --qr-blanc: #ffffff;
        --qr-or: #e0a526;
        --qr-or-fonce: #a8780f;    /* or lisible sur fond clair */
        --qr-violet: #6a1fb0;
        --qr-gris: #6b6b78;
        --qr-bordure: #e8e4da;
    }

    /* ===== Bandeau (identique sur toutes les pages) ===== */
    .qr-hero {
        background: linear-gradient(135deg, var(--qr-violet) 0%, var(--qr-noir) 80%);
    }
    .qr-hero .bradcumbContent {
        background-color: var(--qr-blanc);
        border-top: 3px solid var(--qr-or);
    }
    .qr-hero .bradcumbContent p  { color: var(--qr-or-fonce); }
    .qr-hero .bradcumbContent h2 { color: var(--qr-noir); }

    /* ===== Fond des sections ===== */
    .qr-oeuvres,
    .qr-detail {
        background-color: var(--qr-fond);
    }

    /* ===== Cartes ===== */
    .qr-oeuvres .single-album {
        background-color: var(--qr-blanc);
        border: 1px solid var(--qr-bordure);
        border-radius: 8px;
        overflow: hidden;
        padding-bottom: 25px;
        transition: transform .3s ease, box-shadow .3s ease, border-color .3s ease;
    }
    .qr-oeuvres .single-album:hover {
        transform: translateY(-6px);
        border-color: var(--qr-or);
        box-shadow: 0 12px 28px rgba(106, 31, 176, .15);
    }
    .qr-oeuvres .album-info h5 { color: var(--qr-noir); transition: color .2s; }
    .qr-oeuvres .album-info a:hover h5 { color: var(--qr-violet); }
    .qr-oeuvres .album-info p { color: var(--qr-gris); }

    /* ===== Boutons (réutilisable partout avec .qr-btn) ===== */
    .qr-oeuvres .oneMusic-btn,
    .qr-detail .oneMusic-btn,
    .oneMusic-btn.qr-btn {
        border-color: var(--qr-or);
        background-color: transparent;
        color: var(--qr-noir);
    }
    .qr-oeuvres .oneMusic-btn:hover,
    .qr-detail .oneMusic-btn:hover,
    .oneMusic-btn.qr-btn:hover {
        background-color: var(--qr-or);
        border-color: var(--qr-or);
        color: var(--qr-noir);
    }

    /* ===== Page détail ===== */
    .qr-detail img {
        border-radius: 8px;
        box-shadow: 0 15px 35px rgba(17, 17, 23, .18);
    }
    .qr-detail .section-heading p  { color: var(--qr-or-fonce); }
    .qr-detail .section-heading h2,
    .qr-detail h5 { color: var(--qr-noir); }
    .qr-detail p  { color: var(--qr-gris); }
</style>    

<!-- ##### En-tête ##### -->
<section class="breadcumb-area bg-img qr-hero" >
    <div class="bradcumbContent">
        <p><?= esc($art['exp']) ?></p>
        <h2><?= esc($oeuvre['oeuv_titre']) ?></h2>
    </div>
</section>

<!-- ##### Détail de l'œuvre ##### -->
<section class="section-padding-100 qr-detail">
    <div class="container">
        <div class="row align-items-center">

            <!-- Image -->
            <div class="col-12 col-lg-5 mb-50">
                <img class="img-fluid w-100"
                     src="<?= base_url('bootstrap/documents/' . esc($oeuvre['oeuv_img'])) ?>"
                     alt="<?= esc($oeuvre['oeuv_titre']) ?>">
            </div>

            <!-- Infos -->
            <div class="col-12 col-lg-7 mb-50">
                <div class="section-heading text-left mb-50">
                    <p>Œuvre</p>
                    <h2><?= esc($oeuvre['oeuv_titre']) ?></h2>
                </div>

                <h5 class="mb-15">Exposant : <?= esc( $art['exp']) ?></h5>
                 <p class="mb-30"><?= esc($oeuvre['oeuv_descript']) ?></p>
               <h5 class="mb-15">Langues de traduction :</h5>
                <ul class="mb-30" style="list-style: none; padding: 0; display: flex; gap: 10px;">
                    <li style="border: 1px solid #c9a227; padding: 4px 14px; font-size: 13px; text-transform: uppercase; letter-spacing: 1px;">Français</li>
                    <li style="border: 1px solid #c9a227; padding: 4px 14px; font-size: 13px; text-transform: uppercase; letter-spacing: 1px;">Anglais</li>
                </ul>

               

                <a href="<?= base_url('index.php/oeuvre/afficher') ?>" class="btn oneMusic-btn">
                    <i class="fa fa-angle-double-left"></i> Retour aux œuvres
                </a>
            </div>

        </div>
    </div>
</section>