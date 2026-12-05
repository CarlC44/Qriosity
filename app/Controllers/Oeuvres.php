<?php
namespace App\Controllers;
use App\Models\Db_model;
use CodeIgniter\Exceptions\PageNotFoundException;
class Oeuvres extends BaseController
{
 
 public function afficher() {
 $model = model(Db_model::class);
 $data['oeuvre'] = $model->get_oeuvres();
//  $data['total_com'] = $model->get_count_com();
   $data['config'] = $model->get_config();

 return view('menu_visiteur',$data)
 . view('affichage_oeuvres')
 . view('templates/bas');

 
 }
}
?>