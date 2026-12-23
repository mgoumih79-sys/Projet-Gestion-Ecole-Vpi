<main class="container">

    <!-- Titre et bouton Ajouter -->
    <div class="d-flex justify-content-between align-items-center mb-4">
        <h1 class="mb-0">Filières</h1>
        <a href="ajouter.php" class="btn btn-primary">
            <i class="bi bi-plus-lg"></i> Ajouter
        </a>
    </div>

    <!-- Recherche par nom -->
    <form action="index.php" method="get" class="row g-2 mb-3">
        <div class="col-12 col-sm-8 col-md-5">
            <input type="search" name="recherche" class="form-control"
                   placeholder="Nom de la filière" aria-label="Rechercher par nom" value="">
        </div>
        <div class="col-auto">
            <button type="submit" class="btn btn-primary">
                <i class="bi bi-search"></i> Rechercher
            </button>
        </div>
        <div class="col-auto">
            <a href="index.php" class="btn btn-outline-secondary">Tout afficher</a>
        </div>
    </form>

    <!-- Liste des filières -->
    <div class="card">
        <div class="table-responsive">
            <table class="table table-hover mb-0">
                <thead>
                    <tr>
                        <th>N°</th>
                        <th>Nom de la filière</th>
                        <th>Durée</th>
                        <th class="text-end">Actions</th>
                    </tr>
                </thead>
                <tbody>

                   <tr>
                            <td> 1</td>
                                    <td class="fw-semibold">test</td>
                                    <td>24 mois</td>
                                    <td class="text-end text-nowrap">
                                        <a href="" class="btn btn-sm btn-outline-secondary">
                                            <i class="bi bi-pencil"></i> Modifier
                                        </a>
                                        <a href="" class="btn btn-sm btn-outline-danger">
                                            <i class="bi bi-pencil"></i> Supprimer
                                        </a>
                                    </td>
                          </tr>
                    
                    

                    

                    
                   

                    <!-- À afficher seulement si la liste est vide :
                    <tr>
                        <td colspan="4" class="text-center text-secondary py-4">Aucune filière trouvée.</td>
                    </tr>
                    -->

                </tbody>
            </table>
        </div>
    </div>

</main>
