<div class="container py-4">
    <div class="card border-0 shadow-sm rounded-3 mx-auto"
         style="max-width: 460px;">
        <div class="card-body p-4">
            <h2 class="h4 fw-bold mb-4"><?= $titre ?></h2>

            <?php if ($erreur = session()->getFlashdata('error')) : ?>
                <div class="alert alert-danger" role="alert">
                    <?= $erreur ?>
                </div>
            <?php endif; ?>
            <?php if (session()->getFlashdata('erreur')) : ?>
                <div class="alert alert-danger">
                    <?= esc(session()->getFlashdata('erreur')) ?>
                </div>
            <?php endif; ?>

            <?= form_open('/compte/creer') ?>
                

                <div class="mb-3">
                    <label for="pseudo" class="form-label fw-semibold">
                        Pseudo
                    </label>
                    <input type="text" id="pseudo" name="pseudo"
                           class="form-control">
                    <div class="text-danger small">
                        <?= validation_show_error('pseudo') ?>
                    </div>
                </div>

                <div class="mb-4">
                    <label for="mdp" class="form-label fw-semibold">
                        Mot de passe (8 caractères minimum)
                    </label>
                    <input type="password" id="mdp" name="mdp"
                           class="form-control">
                    <div class="text-danger small">
                        <?= validation_show_error('mdp') ?>
                    </div>
                </div>

                <input type="submit" name="submit"
                       value="Créer un nouveau compte"
                       class="btn btn-primary w-100 py-2">
            </form>
        </div>
    </div>
</div>
