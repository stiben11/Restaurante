<?php
// Automatización: Limpieza de logs antiguos
include("includes/db.php");

// Eliminar logs de más de 30 días
$sql = "DELETE FROM logs WHERE fecha < DATE_SUB(NOW(), INTERVAL 30 DAY)";
if ($conn->query($sql)) {
    echo "Logs antiguos eliminados correctamente.";
} else {
    echo "Error: " . $conn->error;
}
