<?php
namespace App\Controllers;

use App\Models\Db_model;

class Compte extends BaseController
{
    private function page($vue, $data = [])
    {
        return view('templates/haut_admin', $data) . view($vue, $data) . view('templates/bas_admin');
    }

    public function accueil()
    {
        return $this->page('connexion/compte_accueil');
    }

    public function lister()
    {
        $model = model(Db_model::class);
        return $this->page('affichage_compte', [
            'titre' => 'Liste de tous les comptes',
            'logins' => $model->get_all_compte(),
            'total_comptes' => $model->get_count_compte(),
        ]);
    }

    public function creer()
    {
        helper('form');
        if ($this->request->getMethod() === 'POST' && $this->validateData($this->request->getPost(), [
            'pseudo' => 'required|string|min_length[2]|max_length[200]',
            'mdp' => 'required|string|min_length[8]|max_length[72]',
        ])) {
            $model = model(Db_model::class);
            $saisie = $this->validator->getValidated();
            if (!$model->set_compte($saisie)) {
                return redirect()->to(site_url('compte/creer'))->with('erreur', 'Création impossible. Vérifiez le pseudo.');
            }
            return $this->page('compte/compte_succes', ['le_compte' => $saisie['pseudo'], 'le_total' => $model->get_count_compte()]);
        }
        return $this->page('compte/compte_creer', ['titre' => 'Créer un compte']);
    }

     public function connecter()
    {     helper('form');  
        $model = model(Db_model::class);
         $data['config'] = $model->get_config();

        // Déjà connecté ? On va directement à l'espace d'administration
        if (session()->has('user')) {
              return view('templates/haut_admin',$data)
                 . view('connexion/compte_accueil')
                . view('templates/bas_admin');;
        }

        // L'utilisateur a validé le formulaire
        if ($this->request->getMethod() === 'POST') {   // 'post' en minuscules si CI < 4.5
            if (! $this->validate([
                'pseudo' => 'required|max_length[50]',
                'mdp'    => 'required|max_length[255]',
            ])) {
                // Validation échouée : retour au formulaire avec les erreurs
                 return view('menu_visiteur', ['titre' => 'Se connecter'],$data)
             . view('connexion/compte_connecter', ['titre' => 'Se connecter'])
             . view('templates/bas');
            }

            $username = $this->request->getVar('pseudo');
            $password = $this->request->getVar('mdp');

            if ($model->connect_compte($username, $password) === true) { // connexion réussi
                $session = session();
                $profil = $model->get_profil($username);
                $session->regenerate();          // évite la fixation de session
                $session->set('user', $username);
                $session->set('role',$profil['pfl_role']);
               
                

                return view('templates/haut_admin')
                 . view('connexion/compte_accueil')
                . view('templates/bas_admin');;
            }

            // Compte inexistant ou mauvais mot de passe
            session()->setFlashdata('error', 'Compte désactivé ou pseudo/mot de passe incorrect.');
            return redirect()->to('/compte/connecter')->withInput();
        }

        // Affichage simple du formulaire (GET)
         return view('menu_visiteur',$data, ['titre' => 'Se connecter'])
             . view('connexion/compte_connecter', ['titre' => 'Se connecter'])
             . view('templates/bas');
    }

    public function deconnecter()
    {
        session()->destroy();
        return redirect()->to(site_url('compte/connecter'));
    }

    public function afficher_profil()
    {
        return $this->page('connexion/compte_profil', [
            'profil' => model(Db_model::class)->get_profil(session('user')),
        ]);
    }

    public function update_etat($id)
    {
        $etat = $this->request->getPost('etat');
        if (!in_array($etat, ['A', 'D'], true)) {
            return $this->response->setStatusCode(400)->setBody('État invalide.');
        }
        model(Db_model::class)->update_profil($id, $etat, session('user'));
        return redirect()->to(site_url('compte/lister'));
    }
}
