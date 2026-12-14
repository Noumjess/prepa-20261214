-- 1. Liste par jour des motos et du livreur correspondant
--    1.a kilomètres effectués (aller + retour)
--    1.b montant recette
--    1.c montant carburant
SELECT date(t.date_heure_debut) AS jour, m.immatriculation, l.nom AS livreur,
       SUM(2 * tr.distance_km) AS km,
       SUM(t.recette) AS recette,
       SUM(t.carburant) AS carburant
FROM tournee t
JOIN moto m ON m.id = t.moto_id
JOIN livreur l ON l.id = t.livreur_id
JOIN trajet tr ON tr.id = t.trajet_id
GROUP BY date(t.date_heure_debut), m.id, l.id
ORDER BY jour, m.immatriculation;

-- 2. Total du montant bénéfice par moto (recette - carburant)
SELECT m.immatriculation, SUM(t.recette - t.carburant) AS benefice
FROM tournee t
JOIN moto m ON m.id = t.moto_id
GROUP BY m.id
ORDER BY benefice DESC;

-- 3. Total du montant bénéfice par jour
SELECT date(date_heure_debut) AS jour, SUM(recette - carburant) AS benefice
FROM tournee
GROUP BY date(date_heure_debut)
ORDER BY jour;

-- 4. Tournées les plus rentables par jour (les ex æquo sont tous affichés)
SELECT jour, tournee_id, immatriculation, livreur, benefice
FROM (
    SELECT date(t.date_heure_debut) AS jour, t.id AS tournee_id,
           m.immatriculation, l.nom AS livreur,
           t.recette - t.carburant AS benefice,
           RANK() OVER (PARTITION BY date(t.date_heure_debut)
                        ORDER BY t.recette - t.carburant DESC) AS rang
    FROM tournee t
    JOIN moto m ON m.id = t.moto_id
    JOIN livreur l ON l.id = t.livreur_id
)
WHERE rang = 1
ORDER BY jour;