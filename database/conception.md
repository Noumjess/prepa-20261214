# Modele logique (dans init.php)

MOTO (id, immatriculation)
LIVREUR (id, nom)
DEPOT (id, nom)
ZONE (id, nom)
TRAJET (id, #depot_id, #zone_id, distance_km)
TOURNEE (id, #moto_id, #livreur_id, #trajet_id,
         date_heure_debut, date_heure_fin, recette, carburant)
PANNE (id, #moto_id, date_debut, date_fin)
VERSEMENT_MINIMUM (id, #moto_id, date_effet, montant)
TAUX_SALAIRE (id, date_effet, taux_haut, taux_bas)

Légende : id = clé primaire ,  # = clé étrangère

# TABLE DE REFERENCE (init.php)
MOTO (id, immatriculation)
LIVREUR (id, nom)
DEPOT (id, nom)
ZONE (id, nom)

# Distance(init.php)
Table de trajet : TRAJET (id, #depot_id, #zone_id, distance_km)

# Table tournee(init.php)
$pdo->exec'CREATE TABLE tournee 
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    moto_id INTEGER NOT NULL REFERENCES moto(id),
    livreur_id INTEGER NOT NULL REFERENCES livreur(id),
    trajet_id INTEGER NOT NULL REFERENCES trajet(id),
    date_heure_debut TEXT NOT NULL,
    date_heure_fin TEXT NOT NULL,
    recette INTEGER NOT NULL,
    carburant INTEGER NOT NULL,
    CHECK date_heure_fin > date_heure_debut

# Table panne(init.php)
$pdo->exec('CREATE TABLE panne (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    moto_id INTEGER NOT NULL REFERENCES moto(id),
    date_debut TEXT NOT NULL,
    date_fin TEXT
)');




