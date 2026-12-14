CREATE TABLE moto (id INTEGER PRIMARY KEY AUTOINCREMENT, immatriculation TEXT NOT NULL UNIQUE);
CREATE TABLE livreur (id INTEGER PRIMARY KEY AUTOINCREMENT, nom TEXT NOT NULL);
CREATE TABLE depot (id INTEGER PRIMARY KEY AUTOINCREMENT, nom TEXT NOT NULL);
CREATE TABLE zone (id INTEGER PRIMARY KEY AUTOINCREMENT, nom TEXT NOT NULL);
CREATE TABLE trajet (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    depot_id INTEGER NOT NULL REFERENCES depot(id),
    zone_id INTEGER NOT NULL REFERENCES zone(id),
    distance_km REAL NOT NULL,
    UNIQUE (depot_id, zone_id)
);
CREATE TABLE tournee (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    moto_id INTEGER NOT NULL REFERENCES moto(id),
    livreur_id INTEGER NOT NULL REFERENCES livreur(id),
    trajet_id INTEGER NOT NULL REFERENCES trajet(id),
    date_heure_debut TEXT NOT NULL,
    date_heure_fin TEXT NOT NULL,
    recette INTEGER NOT NULL,
    carburant INTEGER NOT NULL,
    CHECK (date_heure_fin > date_heure_debut)
);
CREATE TABLE panne (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    moto_id INTEGER NOT NULL REFERENCES moto(id),
    date_debut TEXT NOT NULL,
    date_fin TEXT
);
CREATE TABLE taux_salaire (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    date_effet TEXT NOT NULL,
    taux_haut REAL NOT NULL,
    taux_bas REAL NOT NULL
);
CREATE TABLE versement_minimum (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    moto_id INTEGER NOT NULL REFERENCES moto(id),
    date_effet TEXT NOT NULL,
    montant INTEGER NOT NULL
);