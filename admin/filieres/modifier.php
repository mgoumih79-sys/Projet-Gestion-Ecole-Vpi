<?php require_once '../../includes/header.php'; ?>
<?php require_once '../../includes/navbar.php'; ?>

<main class="container">
    <div class="row justify-content-center">
        <div class="col-md-8 col-lg-6">

            <h1 class="mb-4">Modifier une filière</h1>

            <!-- À afficher seulement s'il y a une erreur :
            <div class="alert alert-danger">Cette filière existe déjà.</div>
            -->

            <div class="card">
                <div class="card-body p-4">
                    <form action="" method="post">
                        <input type="number" name="id_filiere" value="" class="form-control"/>
                        <!-- Nom -->
                        <div class="mb-3">
                            <label for="nom_filiere" class="form-label">Nom de la filière</label>
                            <input type="text" id="nom_filiere" name="nom_filiere" class="form-control"
                                   maxlength="50" value="" required>
                        </div>

                        <!-- Durée -->
                        <div class="mb-4">
                            <label for="duree_formation" class="form-label">Durée de formation</label>
                            <div class="input-group">
                                <input type="number" id="duree_formation" name="duree_formation" class="form-control"
                                       min="1" value="" required>
                                <span class="input-group-text">mois</span>
                            </div>
                        </div>

                        <!-- Boutons -->
                        <button type="submit" class="btn btn-primary">
                            <i class="bi bi-check-lg"></i> Enregistrer
                        </button>
                        <a href="index.php" class="btn btn-outline-secondary">Annuler</a>

                    </form>

                </div>
            </div>

        </div>
    </div>
</main>

<?php require_once '../../includes/footer.php'; ?>
