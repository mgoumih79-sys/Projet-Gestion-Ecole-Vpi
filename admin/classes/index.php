<?php require_once '../../includes/header.php'; ?>
<?php require_once '../../includes/navbar.php'; ?>

<main class="container">

    <!-- Titre et bouton Ajouter -->
    <div class="d-flex justify-content-between align-items-center mb-4">
        <h1 class="mb-0">Classes</h1>
        <a href="ajouter.php" class="btn btn-primary">
            <i class="bi bi-plus-lg"></i> Ajouter
        </a>
    </div>

    <!-- Recherche par nom -->
    <form action="index.php" method="get" class="row g-2 mb-4">
        <div class="col-12 col-sm-8 col-md-5">
            <input type="search" name="recherche" class="form-control"
                   placeholder="Nom de la classe" aria-label="Rechercher par nom" value="">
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

    <!-- Liste des classes : une carte par classe -->
    <div class="row g-4">

        <!-- DÉBUT foreach : garder une seule carte -->
        <div class="col-md-6 col-xl-4">
            <div class="card card-classe h-100">
                <div class="card-body">
                    <div class="d-flex justify-content-between align-items-start mb-1">
                        <h2 class="h4 fw-bold mb-0">DD101</h2>
                        <span class="badge-niveau">1ère année</span>
                    </div>
                    <p class="text-secondary mb-4">Développement Digital</p>

                    <div class="d-flex justify-content-between small mb-1">
                        <span>Étudiants inscrits</span>
                        <strong>11 / 25</strong>
                    </div>
                    <div class="progress">
                        <div class="progress-bar" style="width: 44%"></div>
                    </div>
                </div>
                <div class="card-footer d-flex gap-2">
                    <a href="modifier.php?id=1" class="btn btn-sm btn-outline-secondary">
                        <i class="bi bi-pencil"></i> Modifier
                    </a>
                    <form action="supprimer.php" method="post"
                          onsubmit="return confirm('Supprimer cette classe ?');">
                        <input type="hidden" name="id_classe" value="1">
                        <button type="submit" class="btn btn-sm btn-outline-danger">
                            <i class="bi bi-trash"></i> Supprimer
                        </button>
                    </form>
                </div>
            </div>
        </div>

        <div class="col-md-6 col-xl-4">
            <div class="card card-classe h-100">
                <div class="card-body">
                    <div class="d-flex justify-content-between align-items-start mb-1">
                        <h2 class="h4 fw-bold mb-0">DD201</h2>
                        <span class="badge-niveau">2ème année</span>
                    </div>
                    <p class="text-secondary mb-4">Développement Digital</p>

                    <div class="d-flex justify-content-between small mb-1">
                        <span>Étudiants inscrits</span>
                        <strong>8 / 25</strong>
                    </div>
                    <div class="progress">
                        <div class="progress-bar" style="width: 32%"></div>
                    </div>
                </div>
                <div class="card-footer d-flex gap-2">
                    <a href="modifier.php?id=2" class="btn btn-sm btn-outline-secondary">
                        <i class="bi bi-pencil"></i> Modifier
                    </a>
                    <form action="supprimer.php" method="post"
                          onsubmit="return confirm('Supprimer cette classe ?');">
                        <input type="hidden" name="id_classe" value="2">
                        <button type="submit" class="btn btn-sm btn-outline-danger">
                            <i class="bi bi-trash"></i> Supprimer
                        </button>
                    </form>
                </div>
            </div>
        </div>

        <div class="col-md-6 col-xl-4">
            <div class="card card-classe h-100">
                <div class="card-body">
                    <div class="d-flex justify-content-between align-items-start mb-1">
                        <h2 class="h4 fw-bold mb-0">ID101</h2>
                        <span class="badge-niveau">1ère année</span>
                    </div>
                    <p class="text-secondary mb-4">Infrastructure Digitale</p>

                    <div class="d-flex justify-content-between small mb-1">
                        <span>Étudiants inscrits</span>
                        <strong>8 / 20</strong>
                    </div>
                    <div class="progress">
                        <div class="progress-bar" style="width: 40%"></div>
                    </div>
                </div>
                <div class="card-footer d-flex gap-2">
                    <a href="modifier.php?id=3" class="btn btn-sm btn-outline-secondary">
                        <i class="bi bi-pencil"></i> Modifier
                    </a>
                    <form action="supprimer.php" method="post"
                          onsubmit="return confirm('Supprimer cette classe ?');">
                        <input type="hidden" name="id_classe" value="3">
                        <button type="submit" class="btn btn-sm btn-outline-danger">
                            <i class="bi bi-trash"></i> Supprimer
                        </button>
                    </form>
                </div>
            </div>
        </div>

        <div class="col-md-6 col-xl-4">
            <div class="card card-classe h-100">
                <div class="card-body">
                    <div class="d-flex justify-content-between align-items-start mb-1">
                        <h2 class="h4 fw-bold mb-0">GE101</h2>
                        <span class="badge-niveau">1ère année</span>
                    </div>
                    <p class="text-secondary mb-4">Gestion des Entreprises</p>

                    <div class="d-flex justify-content-between small mb-1">
                        <span>Étudiants inscrits</span>
                        <strong>7 / 30</strong>
                    </div>
                    <div class="progress">
                        <div class="progress-bar" style="width: 23%"></div>
                    </div>
                </div>
                <div class="card-footer d-flex gap-2">
                    <a href="modifier.php?id=4" class="btn btn-sm btn-outline-secondary">
                        <i class="bi bi-pencil"></i> Modifier
                    </a>
                    <form action="supprimer.php" method="post"
                          onsubmit="return confirm('Supprimer cette classe ?');">
                        <input type="hidden" name="id_classe" value="4">
                        <button type="submit" class="btn btn-sm btn-outline-danger">
                            <i class="bi bi-trash"></i> Supprimer
                        </button>
                    </form>
                </div>
            </div>
        </div>

        <div class="col-md-6 col-xl-4">
            <div class="card card-classe h-100">
                <div class="card-body">
                    <div class="d-flex justify-content-between align-items-start mb-1">
                        <h2 class="h4 fw-bold mb-0">GE201</h2>
                        <span class="badge-niveau">2ème année</span>
                    </div>
                    <p class="text-secondary mb-4">Gestion des Entreprises</p>

                    <div class="d-flex justify-content-between small mb-1">
                        <span>Étudiants inscrits</span>
                        <strong>6 / 30</strong>
                    </div>
                    <div class="progress">
                        <div class="progress-bar" style="width: 20%"></div>
                    </div>
                </div>
                <div class="card-footer d-flex gap-2">
                    <a href="modifier.php?id=5" class="btn btn-sm btn-outline-secondary">
                        <i class="bi bi-pencil"></i> Modifier
                    </a>
                    <form action="supprimer.php" method="post"
                          onsubmit="return confirm('Supprimer cette classe ?');">
                        <input type="hidden" name="id_classe" value="5">
                        <button type="submit" class="btn btn-sm btn-outline-danger">
                            <i class="bi bi-trash"></i> Supprimer
                        </button>
                    </form>
                </div>
            </div>
        </div>

        <div class="col-md-6 col-xl-4">
            <div class="card card-classe h-100 complete">
                <div class="card-body">
                    <div class="d-flex justify-content-between align-items-start mb-1">
                        <h2 class="h4 fw-bold mb-0">MD101</h2>
                        <span class="badge-niveau">1ère année</span>
                    </div>
                    <p class="text-secondary mb-4">Marketing Digital</p>

                    <div class="d-flex justify-content-between small mb-1">
                        <span>Étudiants inscrits</span>
                        <strong>5 / 5</strong>
                    </div>
                    <div class="progress">
                        <div class="progress-bar" style="width: 100%"></div>
                    </div>
                </div>
                <div class="card-footer d-flex gap-2">
                    <a href="modifier.php?id=6" class="btn btn-sm btn-outline-secondary">
                        <i class="bi bi-pencil"></i> Modifier
                    </a>
                    <form action="supprimer.php" method="post"
                          onsubmit="return confirm('Supprimer cette classe ?');">
                        <input type="hidden" name="id_classe" value="6">
                        <button type="submit" class="btn btn-sm btn-outline-danger">
                            <i class="bi bi-trash"></i> Supprimer
                        </button>
                    </form>
                </div>
            </div>
        </div>

        <div class="col-md-6 col-xl-4">
            <div class="card card-classe h-100">
                <div class="card-body">
                    <div class="d-flex justify-content-between align-items-start mb-1">
                        <h2 class="h4 fw-bold mb-0">DD102</h2>
                        <span class="badge-niveau">1ère année</span>
                    </div>
                    <p class="text-secondary mb-4">Développement Digital</p>

                    <div class="d-flex justify-content-between small mb-1">
                        <span>Étudiants inscrits</span>
                        <strong>0 / 25</strong>
                    </div>
                    <div class="progress">
                        <div class="progress-bar" style="width: 0%"></div>
                    </div>
                </div>
                <div class="card-footer d-flex gap-2">
                    <a href="modifier.php?id=7" class="btn btn-sm btn-outline-secondary">
                        <i class="bi bi-pencil"></i> Modifier
                    </a>
                    <form action="supprimer.php" method="post"
                          onsubmit="return confirm('Supprimer cette classe ?');">
                        <input type="hidden" name="id_classe" value="7">
                        <button type="submit" class="btn btn-sm btn-outline-danger">
                            <i class="bi bi-trash"></i> Supprimer
                        </button>
                    </form>
                </div>
            </div>
        </div>
        <!-- FIN foreach -->

        <!-- À afficher seulement si la liste est vide :
        <div class="col-12 text-center text-secondary py-5">Aucune classe trouvée.</div>
        -->

    </div>
</main>

<?php require_once '../../includes/footer.php'; ?>
