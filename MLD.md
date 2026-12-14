MOTO              (id_moto, marque, versement_minimum)
LIVREUR           (id_livreur, nom, prenom)
DEPOT             (id_depot, nom)
ZONE              (id_zone, nom)
DISTANCE          (#id_depot, #id_zone, km)
TOURNEE           (id_tournee, date_heure_debut, date_heure_fin, recette,
                   montant_carburant, #id_moto, #id_livreur,
                   #id_depot, #id_zone)
PANNE             (id_panne, date_debut, date_fin, #id_moto)
SALAIRE           (id_salaire, date, taux_applique, montant, #id_livreur)
PARAMETRE_SALAIRE (id_parametre, date_application,
                   taux_atteint, taux_non_atteint)