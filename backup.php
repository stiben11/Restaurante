<?php
// Automatización: Respaldo de la base de datos
$host = "localhost";
$user = "root";  
$pass = "";      
$dbname = "restaurante";

// Carpeta de respaldos
$backupDir = __DIR__ . "/respaldos";
if (!file_exists($backupDir)) {
    mkdir($backupDir, 0777, true);
}

// Nombre del archivo
$fecha = date("Y-m-d_H-i-s");
$backupFile = $backupDir . "/restaurante_$fecha.sql";

// Ejecutar mysqldump
$command = "C:/xampp/mysql/bin/mysqldump.exe -u $user $dbname > \"$backupFile\"";
system($command, $output);

echo "✅ Respaldo generado en: $backupFile";
