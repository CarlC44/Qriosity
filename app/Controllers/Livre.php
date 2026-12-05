<?php
namespace App\Controllers;
use App\Models\Db_model;
use CodeIgniter\Exceptions\PageNotFoundException;
class Livre extends BaseController
{
 
 public function afficher() {
 $model = model(Db_model::class);
 $data['com'] = $model->get_all_coms();
//  $data['total_com'] = $model->get_count_com();
  $data['erreurs'] = session('erreurs') ?? [];
   $data['config'] = $model->get_config();

 return view('menu_visiteur',$data)
 . view('affichage_livre')
 . view('templates/bas');

 
 }
 public function ajouter()
{
    helper('form');
    $model  = model(Db_model::class);
    $retour = base_url('index.php/livre/afficher') . '#livre-or';

    if ($this->request->getMethod() !== "POST") {
        return redirect()->to($retour);
    }

    if (! $this->validateData($this->request->getPost(), [
        'numero'      => 'required|alpha_numeric|exact_length[6]',
        'mdp'         => 'required|max_length[15]',
        'email'       => 'required|valid_email|max_length[300]',
        'prenom'      => 'permit_empty|max_length[80]',
        'nom'         => 'permit_empty|max_length[80]',
        'departement' => 'permit_empty|alpha_numeric|max_length[3]',
        'pays'        => 'permit_empty|max_length[100]',
        'message'     => 'required|max_length[500]',
    ],
    [
        'numero'  => ['required'     => 'Veuillez entrer votre numéro de visiteur !',
                      'exact_length' => 'Le numéro de visiteur doit faire 6 caractères !'],
        'mdp'     => ['required'     => 'Veuillez entrer le mot de passe du ticket !'],
        'email'   => ['required'     => 'Veuillez entrer votre e-mail !',
                      'valid_email'  => "L'e-mail saisi n'est pas valide !"],
        'departement' => ['max_length' => 'Le département fait 3 caractères maximum (ex. 29, 2A).'],
        'message' => ['required'     => 'Veuillez écrire un commentaire !',
                      'max_length'   => 'Le commentaire ne doit pas dépasser 500 caractères !'],
        ])) {
        // Message de la user story si un champ obligatoire est vide, sinon le détail (ex. e-mail invalide)
        $erreurs = $this->validator->getErrors();
        foreach (['numero', 'mdp', 'email', 'message'] as $champ) {
            if ($this->request->getPost($champ) === '') { ///si les champs sont vide (Avec getPost de Code Igniter)
                $erreurs = ['Veuillez remplir tous les champs obligatoires !'];
                break;
            }
        }
        return redirect()->to($retour)
                         ->with('erreurs', $erreurs)
                         ->with('ouvrir', true);          // on rouvre le formulaire
    }

    $res = $model->set_commentaire($this->validator->getValidated());

    if ($res === -1) {
        return redirect()->to($retour)
                         ->with('erreurs', ['Matricule/mot de passe erroné(s) ou inexistant(s) !'])
                         ->with('ouvrir', true);          // nouvelle saisie possible
    }
    if ($res === -2) {
        return redirect()->to($retour)                    // formulaire fermé : on réaffiche le livre d'or
                         ->with('erreurs', ['Délai des 3 heures de visite dépassé !']);
    }
    if ($res === -3) {
        return redirect()->to($retour)
                         ->with('erreurs', ['Un commentaire a déjà été déposé avec ce ticket.']);
    }
    if ($res !== 1) {
        return redirect()->to($retour)
                         ->with('erreurs', ['Une erreur est survenue, réessayez.'])
                         ->with('ouvrir', true);
    }

    return redirect()->to($retour)
                     ->with('succes', 'Merci ! Votre commentaire a bien été publié.');
}
}

?>
