<?php

namespace App\Controllers;

use App\Models\Db_model;

class Actualite extends BaseController
{
    public function afficher($numero = 0)
    {
        if ($numero == 0) {
            return redirect()->to(base_url());
        }

        

        $model = model(Db_model::class);

       
        $data['actu'] = $model->get_actualite($numero);
        if (!$data['actu']) {
            throw \CodeIgniter\Exceptions\PageNotFoundException::forPageNotFound();
        }
        $data['config'] = $model->get_config();
       

        return view('menu_visiteur', $data)
            . view('affichage_actualite', $data)
            . view('templates/bas');
    }

    public function valeurInvalide()
{
    return redirect()->to(base_url());
}
}
