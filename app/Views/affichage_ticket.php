<div class="row">  <!--affichage des tickets-->
                    <div class="card-body p-0">
                        <button class="btn btn-primary mb-3" type="button" data-bs-toggle="collapse" data-bs-target="#formGenerer">
                            Générer des tickets
                        </button>

                        <div class="collapse mb-3" id="formGenerer">
                            <form action="<?= base_url('index.php/ticket/generer') ?>" method="post">
                                <?= csrf_field() ?>
                                <label for="nb_tickets">Nombre de tickets :</label>
                                <select name="nb_tickets" id="nb_tickets" class="form-select w-auto d-inline-block">
                                    <?php
                                    for ($i = 1; $i <= 10; $i++) {
                                        echo "<option value='" . $i . "'>" . $i . "</option>";
                                    }
                                    ?>
                                </select>
                                <button type="submit" class="btn btn-success">Générer</button>
                            </form>
                        </div>
                        </div>
                        <table class="table table-striped table-hover mb-0">
                            <thead>
                                <tr> </tr>
                                <tr>
                                    <th>Matricule</th>
                                    <th>Code du ticket</th>
                                    <th>Date</th>
                                    <th>Commentaire</th>
                                    <th>Nom</th>
                                    <th>Prénom</th>
                                    <th>E-mail</th>
                                    <th>Action</th>
                                </tr>
                            </thead>

                            <tbody>
                            <?php
                                    if (!empty($ticket)){

                                        foreach ($ticket as $tickets){
                                            echo "<tr>";
                                            echo " <td> ";
                                            echo esc($tickets["tic_vis_matr"] ?? '');
                                            echo " </td> ";
                                            echo " <td> ";
                                            echo esc($tickets["tic_mdp"] ?? '');
                                            echo " </td> ";
                                            echo " <td> ";
                                            echo esc($tickets["tic_date"] ?? '');
                                            echo " </td> ";
                                            echo " <td> ";
                                            echo esc($tickets["com_texte"] ?? '');
                                            echo " </td> ";
                                            echo " <td> ";
                                            echo esc($tickets["vis_nom"] ?? '');
                                            echo " </td> ";
                                            echo " <td> ";
                                            echo esc($tickets["vis_prenom"] ?? '');
                                            echo " </td> ";
                                            echo " <td> ";
                                            echo esc($tickets["vis_email"] ?? '');
                                            echo " </td> ";
                                            echo " <td> ";
                                            echo "<form action='" . base_url('index.php/ticket/supprimer') . "' method='post'>";
                                            echo csrf_field();
                                            echo "<input type='hidden' name='tic_id' value='" . $tickets["tic_id"] . "'>";
                                            echo "<button type='submit' class='btn btn-sm btn-outline-danger' title='supprimer'>Supprimer</button>";

                                            echo "</form>";
                                            
                                            echo " </td> ";
                                            echo "</tr>";
                                        }
                                    }
                                    else {
                                    echo("<tr><td colspan='8'>Aucun ticket pour le moment</td></tr>");
                                    }
                                ?>
                            </tbody>
                        </table>
                    </div>

            
            </div>
