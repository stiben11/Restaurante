<?php
// Automatización: Generación de reporte de auditoría en CSV
include("includes/db.php");

$sql = "SELECT id, nombre, usuario, rol, estado FROM usuarios";
$result = $conn->query($sql);

// Nombre del archivo
$filename = __DIR__ . "/reporte_auditoria_" . date("Y-m-d") . ".csv";
$file = fopen($filename, "w");

// Encabezados
fputcsv($file, ["ID", "Nombre", "Usuario", "Rol", "Estado"]);

// Datos
while ($row = $result->fetch_assoc()) {
    fputcsv($file, $row);
}

fclose($file);

echo "Reporte generado: $filename";
