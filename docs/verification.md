# Vérifier Qriosity en local

Utiliser une base de démonstration distincte et des données fictives. Les deux rôles peuvent être testés dans deux fenêtres de navigation séparées.

| Vérification | Résultat attendu |
|---|---|
| Ouvrir `/index.php/admin` sans session | Redirection vers la connexion |
| Se connecter avec le profil désactivé | Accès refusé |
| Ouvrir la billetterie avec le compte administrateur | Réponse HTTP 403 |
| Ouvrir les comptes avec le profil organisateur | Réponse HTTP 403 |
| Générer deux tickets sur une base neuve | Matricules V00001 et V00002 |
| Déposer un avis avec un ticket valide | Avis visible, adresse masquée dans la partie publique |
| Réutiliser ce ticket | Deuxième avis refusé |
| Désactiver un organisateur déjà connecté | Accès retiré à sa prochaine requête protégée |
| Supprimer le dernier ticket d’un visiteur | Avis et fiche du visiteur supprimés |

## Tester le délai sans attendre trois heures

Sur la base locale uniquement, vieillir le deuxième ticket encore inutilisé puis essayer de publier un avis avec ce ticket. L’application doit signaler que le délai est dépassé.

```sql
UPDATE t_ticket_tic
SET tic_date = NOW() - INTERVAL 4 HOUR
WHERE tic_vis_matr = 'V00002';
```

## Donner un profil à un nouveau compte de démonstration

Créer le compte `nouveau@example.test` dans l’interface administrateur, puis exécuter cette requête une seule fois dans la base locale pour lui attribuer le rôle organisateur.

```sql
INSERT INTO t_profil_pfl (cpt_id, pfl_nom, pfl_prenom, pfl_valide, pfl_date, pfl_role)
SELECT cpt_id, 'Démo', 'Alex', 'A', CURDATE(), 'O'
FROM t_compte_cpt
WHERE cpt_pseudo = 'nouveau@example.test';
```

Ce compte peut maintenant se connecter avec le mot de passe choisi lors de sa création.
