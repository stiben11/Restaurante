<?php
// middlewares/authMiddleware.php

class AuthMiddleware {
    
    /**
     * Verificar si el usuario está autenticado
     */
    public static function verificarAutenticacion() {
        if (session_status() === PHP_SESSION_NONE) {
            session_start();
        }
        
        if (!isset($_SESSION['idEmpleado'])) {
            header("Location: /restaurante/views/login.php?error=" . urlencode("Debe iniciar sesión"));
            exit();
        }
    }
    
    /**
     * Verificar si el usuario tiene un rol específico
     */
    public static function verificarRol($rolesPermitidos) {
        self::verificarAutenticacion();
        
        if (!in_array($_SESSION['idRol'], (array)$rolesPermitidos)) {
            header("Location: /restaurante/views/login.php?error=" . urlencode("Acceso no autorizado"));
            exit();
        }
    }
    
    /**
     * Verificar rol de administrador (rol 1)
     */
    public static function verificarAdmin() {
        self::verificarRol([1]);
    }
    
    /**
     * Verificar roles de mesero o admin (roles 1, 2)
     */
    public static function verificarMeseroOAdmin() {
        self::verificarRol([1, 2]);
    }
    
    /**
     * Verificar roles de chef o admin (roles 1, 3)
     */
    public static function verificarChefOAdmin() {
        self::verificarRol([1, 3]);
    }
    
    /**
     * Verificar roles de cajero o admin (roles 1, 4)
     */
    public static function verificarCajeroOAdmin() {
        self::verificarRol([1, 4]);
    }
}
?>