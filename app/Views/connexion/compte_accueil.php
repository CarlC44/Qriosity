<h2>Bienvenue, <?= esc(session('user')) ?></h2>
<p><?= session('role') === 'A' ? 'Gérez les comptes de l’exposition.' : 'Générez les tickets de visite et consultez les commentaires.' ?></p>

