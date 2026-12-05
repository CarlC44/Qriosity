<?php
// tableau; carte et badges généré par IA Claude 
$compte_protege = \App\Models\Db_model::COMPTE_PROTEGE;   // cahier des charges : ce compte ne peut pas être supprimé
$session=session();
?>

<div class="card mb-4">
    <div class="card-header d-flex flex-wrap align-items-center gap-2">
        <h3 class="card-title mb-0 me-auto">
            Liste des comptes
            <span class="badge text-bg-secondary ms-1"><?= (int) $total_comptes ?></span>
        </h3>
        <a href="<?= site_url('compte/creer') ?>" class="btn btn-primary btn-sm">
            <i class="bi bi-person-plus me-1"></i> Nouveau compte
        </a>
    </div>

    <div class="card-body p-0">
        <div class="table-responsive">
            <table class="table table-hover align-middle mb-0 table-comptes">
                <thead class="table-light">
                    <tr>
                        <th scope="col">Compte</th>
                        <th scope="col">Nom</th>
                        <th scope="col">Prénom</th>
                        <th scope="col">Rôle</th>
                        <th scope="col">État</th>
                        <th scope="col">Créé le</th>
                        <th scope="col" class="text-end">Actions</th>
                    </tr>
                </thead>

                <tbody>
                <?php if (!empty($logins) && is_array($logins)) : ?>
                    <?php foreach ($logins as $compte) :
                        $pseudo    = $compte['cpt_pseudo'];
                        $est_admin = ($compte['pfl_role'] ?? '') === 'A';
                        $est_actif = ($compte['pfl_valide'] ?? '') === 'A';
                        $protege   = $pseudo === $compte_protege;
                         if($pseudo == $session->get('user') ) { // pour ne pas afficher le compte qui est connecté 
                                        continue;
                         }  
                        
                    ?>   
                        <tr class="<?= ($compte['pfl_valide'] ?? '') === 'D' ? 'compte-desactive' : '' ?>">
                            <!-- Pseudo avec avatar (initiale) -->
                            <td>
                                <div class="d-flex align-items-center gap-2">
                                    <span class="admin-avatar <?= $est_admin ? '' : 'avatar-gris' ?>">
                                        <?= esc(mb_strtoupper(mb_substr($pseudo, 0, 1))) ?>
                                    </span>
                                   
                                    <span class="fw-semibold"><?= esc($pseudo) ?></span>
                                    
                                    <?php if ($protege) : ?>
                                        <i class="bi bi-shield-lock-fill text-primary" title="Compte principal, non supprimable"></i>
                                    <?php endif; ?>
                                </div>
                            </td>

                            <!-- Nom et prénom, ou un tiret si le profil n'est pas rempli -->
                            <td><?= !empty($compte['pfl_nom']) ? esc($compte['pfl_nom']) : '<span class="text-body-secondary">—</span>' ?></td>
                            <td><?= !empty($compte['pfl_prenom']) ? esc($compte['pfl_prenom']) : '<span class="text-body-secondary">—</span>' ?></td>

                            <!-- Rôle : A / O → badge lisible -->
                            <td>
                                <?php if ($est_admin) : ?>
                                    <span class="badge text-bg-primary">Administrateur</span>
                                <?php elseif (($compte['pfl_role'] ?? '') === 'O') : ?>
                                    <span class="badge text-bg-secondary">Organisateur</span>
                                <?php else : ?>
                                    <span class="text-body-secondary">—</span>
                                <?php endif; ?>
                            </td>

                            <!-- État : A / D → pastille verte ou rouge -->
                            <td>
                                
                                <?php if ($est_actif) : ?>
                                    <span class="badge rounded-pill text-bg-success"><i class="bi bi-circle-fill me-1 small"></i>Activé</span>
                                <?php elseif (($compte['pfl_valide'] ?? '') === 'D') : ?>
                                    <span class="badge rounded-pill text-bg-danger"><i class="bi bi-circle-fill me-1 small"></i>Désactivé</span>
                                <?php else : ?>
                                    <span class="text-body-secondary">—</span>
                                <?php endif; ?>
                            </td>

                            <!-- Date au format français -->
                            <td class="text-nowrap">
                                <?= !empty($compte['pfl_date']) ? date('d/m/Y', strtotime($compte['pfl_date'])) : '<span class="text-body-secondary">—</span>' ?>
                            </td>

                            <!-- Actions (affichage seulement pour l'instant) -->
                            <td class="text-end text-nowrap">
                                
                                

                                <?php if (empty($compte['pfl_role'])) : ?>Sans profil<?php else : ?>
                                <form method="post" action="<?= site_url('compte/update/' . $compte['cpt_id']) ?>" class="d-inline">
                                    <?= csrf_field() ?>
                                    <?php if ($est_actif) : ?>
                                        <button type="submit" name="etat" value="D" class="btn btn-sm btn-outline-warning"
                                                title="Désactiver"<?= $protege ? ' disabled' : '' ?>>
                                            <i class="bi bi-pause-circle"></i>
                                        </button>
                                    <?php else : ?>
                                        <button type="submit" name="etat" value="A" class="btn btn-sm btn-outline-success" title="Activer">
                                            <i class="bi bi-play-circle"></i>
                                        </button>
                                    <?php endif; ?>
                                </form>
                                <?php endif; ?>

                                
                            </td>
                        </tr>
                    <?php endforeach; ?>
                <?php else : ?>
                    <tr>
                        <td colspan="7" class="text-center text-body-secondary py-4">
                            <i class="bi bi-people fs-3 d-block mb-2"></i>
                            Aucun compte pour le moment
                        </td>
                    </tr>
                <?php endif; ?>
                </tbody>
            </table>
        </div>
    </div>

   
</div>
