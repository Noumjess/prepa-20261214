# TODO — TP Préparation Examen (Décembre 2026)

**Coopérative de livraison à moto, Antananarivo** — PHP Flight MVC, MySQL ou PostgreSQL

## Consignes de remplissage

- Ce fichier est à placer à la racine du dépôt Git du groupe, sous le nom `TODO.md`.
- Cocher chaque case terminée : `[ ]` devient `[x]`.
- Renseigner la colonne **Statut** : `À faire`, `En cours`, `Fait` ou `Bloqué`.
- Renseigner la colonne **Qui** avec le prénom de la personne responsable.
- Faire un commit à chaque étape cochée, puis pousser sur le dépôt (`git push`) afin de rendre l'avancement visible.
- Indiquer en dernière colonne le point bloquant éventuel ou une remarque courte.

## Identification du groupe

| Champ | Valeur |
|---|---|
| Étudiant 1 : nom, prénom | |RAKOTONIRINA Nomenjanahary Jessica
| Étudiant 1 : numéro étudiant | | ETU 004703
| Étudiant 1 : user Git | | Noum Jess
| Étudiant 2 : nom, prénom | | MARIVOLA Judith Marie
| Étudiant 2 : numéro étudiant | | ETU 004647
| Étudiant 2 : user Git | |
| SGBD choisi (MySQL ou PostgreSQL) | | 
| Lien du dépôt Git | |
| Date de dernière mise à jour | |

## Avancement global

| Partie | Progression (cases cochées / total) |
|---|---|
| 0. Préparation | 4/ 6 |
| 1. Conception de la base | 4/ 8 |
| 2. Jeu de données de test | 3/ 6 |
| 3. Saisie des tournées | 2/ 5 |
| 4. Requêtes : bénéfices et rentabilité | 2/ 6 |
| 5. Pannes et disponibilité | 3/ 5 |
| 6. Salaire des livreurs | 4/ 7 |
| 7. Application web (Flight MVC) | 3/ 7 |
| 8. Finalisation | 2/ 5 |

---

## 0. Préparation

| ✔ | Tâche | Qui | Statut | Remarque |
|---|---|---|---|---|
| [x]  | Dépôt Git créé et partagé avec l'enseignant |Jessica | fait | |
| [x] | Projet Flight MVC installé (`composer install`) et page d'accueil affichée |Jessica  | Fait | |
| [x]  | Structure MVC en place (`controllers`, `models`, `views`, `config`) | Judith| fait | |
| [x]  | Connexion à la base configurée et testée |Jessica | fait | |
| [x]| Répartition des tâches entre les deux membres du binôme |  Jessica | fait | |
| [x]  | Lecture complète du sujet et liste des questions au besoin |Judith | fait | |

## 1. Conception de la base de données

| ✔ | Tâche | Qui | Statut | Remarque |
|---|---|---|---|---|
| [x] | Règles de gestion listées (livreur change de moto d'un jour à l'autre, jamais en cours de tournée) |Jessica | fait | |
| [x] | Modèle conceptuel de données (MCD) dessiné | Jessica | Fait | |
| [x] | Modèle logique de données (MLD) rédigé | Judith | fait | |
| [x] | Tables de référence : motos, livreurs, dépôts, zones de livraison |Judith | fait | |
| [x] | Distance en km définie par couple (dépôt de départ, zone de livraison) |Judith | fait | |
| [x] | Table des tournées : début, fin, recette, carburant, moto, livreur, dépôt, zone | Judith| fait | |
| [x] | Table des pannes de moto (date de début, date de fin) | Judith| fait | |
| [ ] | Paramètres du salaire : versement minimum par moto, pourcentages 25 % et 8 % (historisés) | | en cours | |

Livrables de cette partie : schéma (image ou PDF) et script `create_tables.sql` dans le dépôt.

## 2. Jeu de données de test

| ✔ | Tâche | Qui | Statut | Remarque |
|---|---|---|---|---|
| [x] | Script `insert_data.sql` créé | Judith| fait | |
| [x] | Au moins 4 motos et 4 livreurs | | fait | |
| [ ] | Au moins 2 dépôts et 4 zones (ex : Analakely, Ivandry) avec distances | | en cours | |
| [ ] | Tournées réparties sur au moins 2 mois, avec plusieurs tournées par jour | | bloque | |
| [ ] | Cas particuliers présents : un livreur sur deux motos à deux jours différents | | en cours | |
| [ ] | Pannes insérées, dont une qui chevauche deux mois | | bloque | |

## 3. Saisie des tournées

| ✔ | Tâche | Qui | Statut | Remarque |
|---|---|---|---|---|
| [x] | Formulaire de saisie : date et heure de début | Jessica| fait | |
| [x] | Formulaire de saisie : date et heure de fin | Jessica| fait | |
| [x] | Formulaire de saisie : montant de la recette (frais de livraison encaissés) | Jessica| fait | |
| [x] | Formulaire de saisie : montant du carburant | Jessica| fait | |
| [x] | Contrôle : un livreur ne change pas de moto en cours de tournée, et la fin est postérieure au début | Jessica| fait | |

## 4. Requêtes : bénéfices et rentabilité

| ✔ | Tâche | Qui | Statut | Remarque |
|---|---|---|---|---|
| [x] | 1. Liste par jour des motos et du livreur correspondant |Jessica| fait | |
| [x] | 1.a Colonne « kilomètres effectués » | Jessica| fait | |
| [x] | 1.b Colonne « montant recette » | Jessica| Fait | |
| [x] | 1.c Colonne « montant carburant » |Jessica| Fait | |
| [x] | 2. Total du montant bénéfice par moto, avec bénéfice = recette − carburant | Judith| fait | |
| [x] | 3. Total du montant bénéfice par jour | Judith| fait | |
| [x] | 4. Tournées les plus rentables par jour | Judith| fait | |

Livrable : fichier `requetes.sql` contenant les requêtes numérotées comme dans le sujet.

## 5. Pannes et disponibilité

| ✔ | Tâche | Qui | Statut | Remarque |
|---|---|---|---|---|
| [x] | Saisie d'une période de panne pour une moto | Jessica| fait | |
| [x] | 1. Motos disponibles à une date donnée (non en panne à cette date) | Jessica| fait | |
| [ ] | 2. Taux de pannes par mois et par moto, en pourcentage (base : 25 jours de travail par mois) | | a faire | |
| [ ] | Cas testé : panne à cheval sur deux mois | | À faire | |
| [ ] | Résultats vérifiés à la main sur un exemple | | À faire | |

## 6. Salaire des livreurs

| ✔ | Tâche | Qui | Statut | Remarque |
|---|---|---|---|---|
| [ ] | Saisie du versement minimum par moto | | À faire | |
| [ ] | Versement du jour = total des recettes de la moto pour la journée | | À faire | |
| [ ] | Règle : 25 % du versement si versement ≥ minimum | | À faire | |
| [ ] | Règle : 8 % du versement si versement < minimum | | À faire | |
| [ ] | Pourcentages (25 % et 8 %) modifiables depuis l'application | | À faire | |
| [ ] | Affichage du salaire journalier de chaque livreur | | À faire | |
| [ ] | Vérification : après modification des pourcentages, les anciens salaires restent inchangés | | À faire | |

Indice de conception : conserver l'historique des paramètres avec une date d'application, ou enregistrer le pourcentage utilisé au moment du calcul.

## 7. Application web (Flight MVC)

| ✔ | Tâche | Qui | Statut | Remarque |
|---|---|---|---|---|
| [ ] | Routes définies et documentées | | À faire | |
| [ ] | Page liste journalière motos / livreurs (requête 1) | | À faire | |
| [ ] | Pages bénéfice par moto et bénéfice par jour (requêtes 2 et 3) | | À faire | |
| [ ] | Page des tournées les plus rentables par jour (requête 4) | | À faire | |
| [ ] | Pages pannes : saisie, motos disponibles, taux de pannes | | À faire | |
| [ ] | Page salaire journalier et page de paramétrage des pourcentages | | À faire | |
| [ ] | Navigation entre les pages (menu) | | À faire | |

## 8. Finalisation

| ✔ | Tâche | Qui | Statut | Remarque |
|---|---|---|---|---|
| [ ] | Application testée de bout en bout avec le jeu de données | | À faire | |
| [ ] | Dépôt propre : `create_tables.sql`, `insert_data.sql`, `requetes.sql`, schéma, `README.md` | | À faire | |
| [ ] | `README.md` : installation, identifiants de test, répartition du travail | | À faire | |
| [ ] | Dernier commit poussé avant l'heure limite | | À faire | |
| [ ] | Les deux membres du binôme sont capables d'expliquer toutes les requêtes | | À faire | |

---

## Journal de bord 

| Date | Travail réalisé | Difficultés rencontrées | Prochaine étape |
|---|---|---|---|
| | | | |
| | | | |
| | | | |


