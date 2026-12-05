<h2>Espace d'administration</h2>

<?php if (! empty($profil)): ?>
    <?php
        // Traduction des codes en libellés lisibles
        $roles   = ['A' => 'Administrateur', 'O' => 'Organisateur'];
        $statuts = ['A' => 'Actif', 'D' => 'Désactivé'];

        $role   = $roles[$profil['pfl_role']]     ?? $profil['pfl_role'];
        $statut = $statuts[$profil['pfl_valide']] ?? $profil['pfl_valide'];
        $date   = date('d/m/Y', strtotime($profil['pfl_date']));
        $badge  = $profil['pfl_valide'] === 'A' ? 'bg-success' : 'bg-danger';
    ?>

    <div class="card shadow-sm" style="max-width: 600px;">
        <div class="card-header d-flex align-items-center">
            <i class="bi bi-person-circle fs-2 me-3"></i>
            <div>
                <h5 class="mb-0"><?= esc($profil['pfl_prenom']) ?> <?= esc($profil['pfl_nom']) ?></h5>
                <small class="text-muted"><?= esc($profil['cpt_pseudo']) ?></small>
            </div>
        </div>
        <div class="card-body">
            <dl class="row mb-0">
                <dt class="col-sm-4">Nom</dt>
                <dd class="col-sm-8"><?= esc($profil['pfl_nom']) ?></dd>

                <dt class="col-sm-4">Prénom</dt>
                <dd class="col-sm-8"><?= esc($profil['pfl_prenom']) ?></dd>

                <dt class="col-sm-4">Pseudo / e-mail</dt>
                <dd class="col-sm-8"><?= esc($profil['cpt_pseudo']) ?></dd>

                <dt class="col-sm-4">Rôle</dt>
                <dd class="col-sm-8"><span class="badge bg-primary"><?= esc($role) ?></span></dd>

                <dt class="col-sm-4">Statut</dt>
                <dd class="col-sm-8"><span class="badge <?= $badge ?>"><?= esc($statut) ?></span></dd>

                <dt class="col-sm-4">Inscrit le</dt>
                <dd class="col-sm-8"><?= esc($date) ?></dd>
            </dl>
        </div>
    </div>
<?php else: ?>
    <div class="alert alert-warning">Aucune donnée de profil trouvée.</div>
<?php endif; ?>