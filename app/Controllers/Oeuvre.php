<?php
namespace App\Controllers;

use App\Models\Db_model;

class Oeuvre extends BaseController
{
    public function afficher($code = null)
    {
        $model = model(Db_model::class);
        $data['config'] = $model->get_config();

        // 1. Aucun code dans l'URL
        if ($code === null || trim($code) === '') {
            return redirect()->to(base_url('/index.php/oeuvre/afficher'));
        }


        // 5. Format correct mais l'œuvre n'existe pas
        $data['oeuvre'] = $model->get_Oeuvre($code);
        if (empty($data['oeuvre'])) {
            return $this->erreur($data, "Aucune œuvre ne correspond à ce code.");
        }

        // Tout est bon
        $data['art'] = $model->get_Oeuvre_Art($code);

        return view('menu_visiteur', $data)
             . view('affiche_oeuvre')
             . view('templates/bas');
    }

    private function erreur(array $data, string $message) /// fonction pour afficher les erreurs
    {
        
        $this->response->setStatusCode(404);
        $data['message'] = $message;

        return view('menu_visiteur', $data)
             . view('erreur_oeuvre')
             . view('templates/bas');
    }
}
