<nav class="navbar navbar-expand-xl navbar-dark navbar-vpi sticky-top">
    <div class="container">

        <!-- Logo -->
        <a class="navbar-brand" href="/gestion-ecole/index.php">
            <span class="logo-vpi">VPI</span> Gestion d'école
        </a>

        <!-- Bouton du menu sur mobile -->
        <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#menu"
                aria-controls="menu" aria-expanded="false" aria-label="Ouvrir le menu">
            <span class="navbar-toggler-icon"></span>
        </button>

        <div class="collapse navbar-collapse" id="menu">

            <!-- Liens du menu -->
            <ul class="navbar-nav me-auto">
                <li class="nav-item">
                    <a class="nav-link" href="/gestion-ecole/admin/filieres/index.php">Filières</a>
                </li>
                <li class="nav-item">
                    <a class="nav-link" href="/gestion-ecole/admin/classes/index.php">Classes</a>
                </li>
                <li class="nav-item">
                    <a class="nav-link" href="/gestion-ecole/admin/professeurs/index.php">Professeurs</a>
                </li>
                <li class="nav-item">
                    <a class="nav-link" href="/gestion-ecole/admin/modules/index.php">Modules</a>
                </li>
                <li class="nav-item">
                    <a class="nav-link" href="/gestion-ecole/secretaire/etudiants/index.php">Étudiants</a>
                </li>
                <li class="nav-item">
                    <a class="nav-link" href="/gestion-ecole/secretaire/absences/index.php">Absences</a>
                </li>
                <li class="nav-item">
                    <a class="nav-link" href="/gestion-ecole/professeur/evaluations/index.php">Évaluations</a>
                </li>
            </ul>

            <!-- Déconnexion -->
            <a class="btn btn-outline-light btn-sm" href="/gestion-ecole/logout.php">
                <i class="bi bi-box-arrow-right"></i> Déconnexion
            </a>

        </div>
    </div>
</nav>
