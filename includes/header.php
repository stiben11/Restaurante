<?php
session_start();
if (!isset($_SESSION['usuario_id'])) {
    header("Location: index.php");
    exit;
}
?>
<!doctype html>
<html lang="es">

<head>
    <meta charset="utf-8">
    <title>GastroGest</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
</head>

<body>
    <nav class="navbar navbar-dark bg-primary mb-4">
        <div class="container-fluid">
            <a class="navbar-brand" href="dashboard.php"><i class="bi bi-shop"></i> GastroGest</a>
            <div>
                <span class="text-white me-3">Rol: <?php echo $_SESSION['rol']; ?></span>
                <a href="logout.php" class="btn btn-sm btn-light">Cerrar sesión</a>
            </div>
        </div>
    </nav>
    <div class="container">