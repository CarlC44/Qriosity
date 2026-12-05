<?php
namespace App\Filters;

use App\Models\Db_model;
use CodeIgniter\Filters\FilterInterface;
use CodeIgniter\HTTP\RequestInterface;
use CodeIgniter\HTTP\ResponseInterface;

class Acces implements FilterInterface
{
    public function before(RequestInterface $request, $arguments = null)
    {
        $user = session()->get('user');
        $profil = $user ? model(Db_model::class)->get_profil($user) : null;
        // Revérifier les droits même si le compte a été désactivé après connexion.
        if (!$profil || $profil['pfl_valide'] !== 'A' || !in_array($profil['pfl_role'], ['A', 'O'], true)) {
            session()->remove(['user', 'role']);
            return redirect()->to(site_url('compte/connecter'));
        }
        session()->set('role', $profil['pfl_role']);
        if ($arguments && !in_array($profil['pfl_role'], $arguments, true)) {
            return service('response')->setStatusCode(403)->setBody('Accès refusé.');
        }
    }

    public function after(RequestInterface $request, ResponseInterface $response, $arguments = null)
    {
        $response->setHeader('Cache-Control', 'no-store');
    }
}
