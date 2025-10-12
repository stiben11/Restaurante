<?php
$servername = "localhost";   // Servidor
$username   = "root";        // Usuario por defecto en XAMPP
$password   = "";            // En XAMPP normalmente está vacío
$dbname     = "restaurante"; // Nombre de tu base de datos

// Crear conexión
$conn = mysqli_connect($servername, $username, $password, $dbname);

// Verificar conexión
if (!$conn) {
    die("Conexión fallida: " . mysqli_connect_error());
}
