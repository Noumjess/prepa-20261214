INSERT INTO moto (id, immatriculation) VALUES (1,'ABC-123'),(2,'DEF-456'),(3,'GHI-789'),(4,'JKL-012');
INSERT INTO livreur (id, nom) VALUES (1,'Dupont'),(2,'Durand'),(3,'Martin') , (4 ,"Jean");
INSERT INTO depot (id, nom) VALUES (1,'Depot A'),(2,'Depot B');
INSERT INTO zone (id, nom) VALUES (1,'Zone 1'),(2,'Zone 2');
INSERT INTO trajet (id, depot_id, zone_id, distance_km) VALUES (1,1,1,100),(2,2,2,150);

INSERT INTO tournee (moto_id, livreur_id, trajet_id, date_heure_debut, date_heure_fin, recette, carburant) VALUES
(1,1,1,'2026-12-10 08:00:00','2026-12-10 09:00:00',18000,3000),
(1,1,2,'2026-12-10 10:00:00','2026-12-10 10:50:00',17000,2500),
(2,2,1,'2026-12-10 08:15:00','2026-12-10 09:20:00',12000,3000),
(2,2,2,'2026-12-10 11:00:00','2026-12-10 11:45:00',10000,2500),
(3,3,1,'2026-12-10 09:00:00','2026-12-10 10:10:00',30000,3000),
(2,1,2,'2026-12-11 08:00:00','2026-12-11 08:45:00',32000,2500),
(3,2,1,'2026-12-11 08:30:00','2026-12-11 09:30:00',15000,3000),
(1,3,1,'2026-12-11 09:00:00','2026-12-11 10:00:00',40000,3000);

INSERT INTO panne (moto_id, date_debut, date_fin) VALUES (2,'2026-12-07','2026-12-08'),(4,'2026-12-09',NULL);
INSERT INTO taux_salaire (date_effet, taux_haut, taux_bas) VALUES ('2026-12-01',25,8);
INSERT INTO versement_minimum (moto_id, date_effet, montant) VALUES
(1,'2026-12-01',30000),(2,'2026-12-01',30000),(3,'2026-12-01',30000),(4,'2026-12-01',30000);