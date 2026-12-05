<?php
namespace App\Controllers;

use App\Models\Db_model;

class Ticket extends BaseController
{
    public function lister()
    {
        $model = model(Db_model::class);
        $data = ['titre' => 'Liste des tickets', 'ticket' => $model->get_all_ticket(),
                 'total_tickets' => $model->get_count_ticket()];
        return view('templates/haut_admin', $data) . view('affichage_ticket', $data) . view('templates/bas_admin');
    }

    public function supprimer()
    {
        $id = filter_var($this->request->getPost('tic_id'), FILTER_VALIDATE_INT);
        if ($id < 1) {
            return $this->response->setStatusCode(400)->setBody('Ticket invalide.');
        }
        model(Db_model::class)->del_ticket($id);
        return redirect()->to(site_url('ticket/lister'));
    }

    public function generer()
    {
        $nb = filter_var($this->request->getPost('nb_tickets'), FILTER_VALIDATE_INT);
        if ($nb < 1 || $nb > 10) {
            return $this->response->setStatusCode(400)->setBody('Choisissez entre 1 et 10 tickets.');
        }
        $model = model(Db_model::class);
        $profil = $model->get_profil(session('user'));
        for ($i = 0; $i < $nb; $i++) {
            $model->generate_tic($profil['cpt_id']);
        }
        return redirect()->to(site_url('ticket/lister'));
    }
}
