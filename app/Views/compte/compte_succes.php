<h2>Compte créé</h2>
<p><?= esc($le_compte) ?> a été ajouté. Un profil actif est nécessaire pour se connecter.</p>
<p>Nombre de comptes enregistrés — <?= (int) $le_total ?></p>
<a href="<?= site_url('compte/lister') ?>">Retour aux comptes</a>
