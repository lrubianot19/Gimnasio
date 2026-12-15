<?php
require_once __DIR__ . '/config/conexion.php';
require_once __DIR__ . '/includes/auth.php';
$_SESSION = [];
session_destroy();
header('Location: login.php');
exit;
