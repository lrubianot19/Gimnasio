<?php
// Capa de datos: conexión PDO con el usuario técnico app_web
define('DB_HOST', getenv('DB_HOST') ?: '127.0.0.1');
define('DB_NAME', 'gimnasio');
define('DB_USER', 'app_web');
define('DB_PASS', 'AppWeb#2026');

function db()
{
    static $pdo = null;
    if ($pdo === null) {
        try {
            $pdo = new PDO('mysql:host=' . DB_HOST . ';dbname=' . DB_NAME . ';charset=utf8mb4', DB_USER, DB_PASS, [
                PDO::ATTR_ERRMODE => PDO::ERRMODE_EXCEPTION,
                PDO::ATTR_DEFAULT_FETCH_MODE => PDO::FETCH_ASSOC,
            ]);
        } catch (PDOException $ex) {
            http_response_code(500);
            exit('<meta charset="utf-8"><h2>No se pudo conectar a la base de datos</h2><p>' . e($ex->getMessage()) . '</p>');
        }
    }
    return $pdo;
}

function e($t)
{
    return htmlspecialchars((string)$t, ENT_QUOTES, 'UTF-8');
}
