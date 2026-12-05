<h2>Bienvenue, <?= esc(session('user')) ?></h2>
<p><?= session('role') === 'A' ? 'Gérez les comptes de l’exposition.' : 'Générez les tickets de visite et consultez les commentaires.' ?></p>
<a class="btn btn-primary" href="<?= site_url(session('role') === 'A' ? 'compte/lister' : 'ticket/lister') ?>">
    <?= session('role') === 'A' ? 'Gérer les comptes' : 'Gérer les tickets' ?>
</a>
