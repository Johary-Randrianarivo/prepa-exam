Les pricipales objects(entites) neccessaires :
MOTO : id_moto, marque, versement_minimum
LIVREUR : id_livreur, nom, prenom
TOURNEE : id_tournee, date_heure_debut, date_heure_fin, recette, montant_carburant
SALAIRE : id_salaire, date, taux_applique, montant
DEPOT : id_depot, nom
ZONE : id_zone, nom
PANNE : id_panne, date_debut, date_fin
PARAMETRE_SALAIRE : id_parametre, date_application, taux_atteint, taux_non_atteint

Les liaisons : 
MOTO    (0 a n)  effectue  (1) TOURNEE
LIVREUR (0,n)  realise   (1) TOURNEE
DEPOT   (0,n)  depart    (1) TOURNEE
ZONE    (0,n)  livraison (1) TOURNEE
DEPOT   (0,n)  distance  (0 a n) ZONE     [km]
MOTO    (0,n)  subit    (1) PANNE
LIVREUR (0,n)  recoit    (1) SALAIRE
