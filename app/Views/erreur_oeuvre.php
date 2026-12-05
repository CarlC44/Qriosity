<style>
  .qr-erreur { background: #f7f5f0; padding: 80px 0; }
  .qr-erreur-carte {
    max-width: 620px; margin: 0 auto; text-align: center;
    background: #fff; border: 1px solid #e8e4da; border-top: 3px solid #e0a526;
    border-radius: 8px; padding: 45px 35px;
    box-shadow: 0 10px 30px rgba(17, 17, 23, .06);
  }
  .qr-erreur-carte .fa { font-size: 42px; color: #e0a526; margin-bottom: 15px; }
  .qr-erreur-carte h2 {
    font-size: 20px; text-transform: uppercase; letter-spacing: 4px;
    color: #111117; margin-bottom: 15px;
  }
  .qr-erreur-carte p { color: #6b6b78; font-size: 16px; margin-bottom: 30px; }
</style>

<section class="qr-erreur">
  <div class="container">
    <div class="qr-erreur-carte">
      <i class="fa fa-alert theme-danger" aria-hidden="true"></i>
      <h2>Œuvre introuvable</h2>
      <p><?= esc($message) ?></p>
      <a href="<?= base_url('index.php/oeuvre/afficher') ?>" class="btn oneMusic-btn qr-btn">
       <i class="fa fa-angle-double-left"></i> Retour aux oeuvres 
      </a>
    </div>
  </div>
</section>