# DEPOT GIT : 
    - Va dans github et creer un nouveau repository sous le nom de prepa-20261214
    - Status : public 

# Projet flight MVC installe et page d'acceuil afficher 
    - Installer dans le projet par vendor
    - view/TourneeForm 

# Structure MVC en place 
    - controllers : 
        - BeneficeController
        -JournalController
        -MotoController
        -SalaireController
        -TourneeController
    
    -Models:
        - Benefice
        - Journal
        - Livreur
        - Moto
        - Salaire
        - Tournee

    - view:
        - Benefices
        - journal
        - layout
        - motos
        - Salaire
        - TourneeForm

    - config 
        - config
        - routes
    
# connexion a la base 
    - Dans public/index 

# Repartition des taches entre les 2 binomes : 
    - Benefice (view , controller , models) : (4647)
        - Benefice par moto 
        - Benefice par jour 
        - Tournee rentable par jour
    
    - Creation des donnees ainsi que les tables dans database/init.php (4647)

    - Moto (view , model,controller) (4703)
        - moto disponible 
        - taux de pannes par mois 
    - Salaire(view , model , controller) (4703)
        - Salaire journalier 

# Lecture complete : (4647)
    - Page benefice 
    - Page moto 
    - Page salaire 

    