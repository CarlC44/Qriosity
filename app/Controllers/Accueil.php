<?php
namespace App\Controllers;
use App\Models\Db_model;
use CodeIgniter\Exceptions\PageNotFoundException;
class Accueil extends BaseController {

//public function afficher($donnee){

public function afficher(){
   // $data['parametre_url'] = ($donnee);
   //return view('templates/haut',$data)
    $model = model(Db_model::class);
    $data['img'] = $model->get_photo_exposant(1)->exp_photo ?? 'Kendrick.jpeg';
    $data['actu']=$model->get_all_actualite();
    $data['total_actu'] = $model->get_count_actu();
    $data['config'] = $model->get_config();

    // return view('templates/haut')
    // . view('affichage_accueil',$data)
    // . view('templates/bas');

    return view('menu_visiteur',$data)

    . view('affichage_accueil')
    . view('templates/bas');
}

}
?>
