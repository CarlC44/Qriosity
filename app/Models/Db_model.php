<?php
namespace App\Models;

use CodeIgniter\Model;

class Db_model extends Model
{
    public const COMPTE_PROTEGE = 'admin@example.test';

    public function get_all_compte()
    {
        return $this->db->query('SELECT cpt_id, cpt_pseudo, pfl_nom, pfl_prenom, pfl_role, pfl_valide, pfl_date
            FROM t_compte_cpt LEFT JOIN t_profil_pfl USING (cpt_id) ORDER BY cpt_id')->getResultArray();
    }

    public function get_count_compte()
    {
        return $this->db->table('t_compte_cpt')->countAllResults();
    }

    public function get_profil($login)
    {
        return $this->db->query('SELECT cpt_id, cpt_pseudo, pfl_nom, pfl_prenom, pfl_role, pfl_valide, pfl_date
            FROM t_compte_cpt JOIN t_profil_pfl USING (cpt_id) WHERE cpt_pseudo = ?', [$login])->getRowArray();
    }
// Vérifie les identifiants de connexion (mot de passe haché en SHA-256).
public function connect_compte($u, $p)
{
    $sql = "SELECT cpt_pseudo
            FROM t_compte_cpt LEFT JOIN t_profil_pfl USING(cpt_id)
            WHERE cpt_pseudo = ?
            AND cpt_mdp = SHA2(CONCAT(?, '2026'), 256) AND pfl_valide='A';";

    $resultat = $this->db->query($sql, [$u, $p]); // requête préparée

    return $resultat->getNumRows() > 0; // au moins une ligne trouvée = identifiants valides
}

   // Ajoute un nouveau compte si le pseudo n'existe pas déjà
public function set_compte($saisie)
{
    // Récupération des données du formulaire
    $login = $saisie['pseudo'];
    $mot_de_passe = $saisie['mdp'];

    // Vérifier si le pseudo existe déjà
    $sql = "SELECT cpt_id
            FROM t_compte_cpt
            WHERE cpt_pseudo = ?";

    $resultat = $this->db->query($sql, [$login]);

    if ($resultat->getNumRows() > 0) {
        // Le pseudo existe déjà
        return false;
    }

    // Le pseudo n'existe pas : on crée le compte
    $sql = "INSERT INTO t_compte_cpt
            VALUES (NULL, ?, ?)";

    return $this->db->query($sql, [$login, $mot_de_passe]);
}

    public function update_profil($id, $etat, $user)
    {
        return $this->db->query('UPDATE t_profil_pfl JOIN t_compte_cpt USING (cpt_id)
            SET pfl_valide = ? WHERE cpt_id = ? AND cpt_pseudo NOT IN (?, ?)',
            [$etat, $id, self::COMPTE_PROTEGE, $user]);
    }

    public function get_actualite($numero)
    {
        return $this->db->query("SELECT cpt_pseudo, act_titre, act_texte, DATE(act_date) AS act_date, act_id
            FROM t_actualite_act LEFT JOIN t_compte_cpt USING (cpt_id)
            WHERE act_id = ? AND act_etat = 'A'", [$numero])->getRow();
    }

    public function get_count_actu()
    {
        return $this->db->table('t_actualite_act')->where('act_etat', 'A')->countAllResults();
    }

    public function get_all_actualite()
    {
        return $this->db->query("SELECT cpt_pseudo, act_titre, act_texte, DATE(act_date) AS act_date, act_id
            FROM t_actualite_act LEFT JOIN t_compte_cpt USING (cpt_id)
            WHERE act_etat = 'A' ORDER BY act_date DESC LIMIT 8")->getResultArray();
    }

    public function get_config()
    {
        return $this->db->query('SELECT pres_date, pres_ouvert, pres_email, pres_tel, pres_info, pres_adresse,
            DATEDIFF(pres_date, CURDATE()) AS jours FROM t_presentation_pres')->getRow();
    }

    public function get_photo_exposant($id)
    {
        return $this->db->query('SELECT exp_photo FROM t_exposant_exp WHERE exp_id = ?', [$id])->getRow();
    }

    public function get_oeuvres()
    {
        // Afficher une seule carte par œuvre, même pour une collaboration.
        return $this->db->query("SELECT o.oeuv_id, o.oeuv_code, o.oeuv_titre, o.oeuv_img,
                GROUP_CONCAT(e.exp_nom ORDER BY e.exp_id SEPARATOR ', ') AS exp_nom
            FROM t_oeuvre_oeuv o
            JOIN t_association a ON a.oeuv_id = o.oeuv_id
            JOIN t_exposant_exp e ON e.exp_id = a.exp_id
            GROUP BY o.oeuv_id, o.oeuv_code, o.oeuv_titre, o.oeuv_img
            ORDER BY o.oeuv_id")->getResultArray();
    }

    public function get_Oeuvre($numero)
    {
        return $this->db->query('SELECT * FROM t_oeuvre_oeuv LEFT JOIN t_association USING (oeuv_id)
            LEFT JOIN t_exposant_exp USING (exp_id) WHERE oeuv_code = ?', [$numero])->getRowArray();
    }

    public function get_Oeuvre_Art($numero)
    {
        return $this->db->query("SELECT GROUP_CONCAT(exp_nom SEPARATOR ', ') AS exp FROM t_oeuvre_oeuv
            JOIN t_association USING (oeuv_id) JOIN t_exposant_exp USING (exp_id)
            WHERE oeuv_code = ?", [$numero])->getRowArray();
    }

    public function get_all_coms()
    {
        return $this->db->query("SELECT com_texte, com_date, vis_prenom FROM t_commentaire_com
            LEFT JOIN t_ticket_tic USING (tic_id) LEFT JOIN t_visiteur_vis USING (vis_id)
            WHERE com_etat = 'A' ORDER BY com_date DESC")->getResultArray();
    }

    public function set_commentaire($saisie)
    {
        $this->db->transStart();
        $this->db->query('CALL form_commentaire(?, ?, ?, ?, ?, ?, ?, ?, @res)', [
            $saisie['numero'], $saisie['mdp'], $saisie['message'], $saisie['email'],
            $saisie['prenom'] ?? '', $saisie['nom'] ?? '', $saisie['departement'] ?? '', $saisie['pays'] ?? '',
        ]);
        $res = (int) $this->db->query('SELECT @res AS res')->getRow()->res;
        return $this->db->transComplete() ? $res : 0;
    }

    public function get_all_ticket()
    {
        return $this->db->query('SELECT * FROM vue_tickets ORDER BY tic_date DESC, tic_id DESC')->getResultArray();
    }

    public function get_count_ticket()
    {
        return $this->db->table('t_ticket_tic')->countAllResults();
    }

    public function del_ticket($id)
    {
        $this->db->transStart();
        $this->db->query('CALL del_ticket(?)', [$id]);
        return $this->db->transComplete();
    }

    public function generate_tic($id)
    {
        // Le trigger attribue le matricule. Le code doit pouvoir être remis au visiteur.
        return $this->db->query("INSERT INTO t_ticket_tic (cpt_id, tic_mdp, tic_vis_matr, tic_date)
            VALUES (?, ?, '', NOW())", [$id, substr(bin2hex(random_bytes(8)), 0, 15)]);
    }
}
