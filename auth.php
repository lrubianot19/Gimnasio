<?php
// =====================================================================
// CAPA DE INTERFAZ · Sesión de la aplicación y matriz de permisos por perfil
// Las credenciales de ejemplo coinciden con el punto 6 (usuarios MySQL).
// En producción las cuentas irían en una tabla `usuarios` con hash.
// =====================================================================

require_once __DIR__ . '/../config/conexion.php';

if (session_status() === PHP_SESSION_NONE) {
    session_start();
}

$CUENTAS = [
    'admin_gym'    => ['clave' => 'Admin#2026',    'perfil' => 'admin',      'nombre' => 'Administrador / Gerente'],
    'recepcion1'   => ['clave' => 'Recep#2026',   'perfil' => 'recepcion',  'nombre' => 'Recepcionista'],
    'entrenador1'  => ['clave' => 'Entren#2026',  'perfil' => 'entrenador', 'nombre' => 'Entrenador'],
    'consulta1'    => ['clave' => 'Consul#2026',  'perfil' => 'consulta',   'nombre' => 'Contabilidad / Reportes'],
];

// Mismos permisos que los roles de MySQL definidos en prueba5.sql
$TODAS = ['clientes','entrenadores','planes','membresias','pagos','clases','inscripciones','rutinas','ejercicios','reportes'];
$ver = array_fill_keys($TODAS, ['ver']);
$PERMISOS = [
    'admin'      => array_fill_keys($TODAS, ['ver','crear','borrar']),
    'recepcion'  => array_merge($ver, array_fill_keys(['clientes','membresias','pagos','inscripciones'], ['ver','crear'])),
    'entrenador' => array_merge(array_diff_key($ver, ['pagos'=>1,'reportes'=>1]), ['rutinas'=>['ver','crear']]),
    'consulta'   => $ver,
];

function esta_logueado()
{
    return isset($_SESSION['usuario'], $_SESSION['perfil']);
}

function requerir_login()
{
    if (!esta_logueado()) {
        header('Location: login.php');
        exit;
    }
}

function perfil_actual()
{
    return $_SESSION['perfil'] ?? null;
}

function puede($seccion, $accion)
{
    global $PERMISOS;
    $perfil = perfil_actual();
    return isset($PERMISOS[$perfil][$seccion])
        && in_array($accion, $PERMISOS[$perfil][$seccion], true);
}

function exigir($seccion, $accion)
{
    if (!puede($seccion, $accion)) {
        http_response_code(403);
        echo '<!doctype html><meta charset="utf-8"><title>Acceso denegado</title>';
        echo '<body style="font-family:Arial,sans-serif;padding:40px;text-align:center;">';
        echo '<h2 style="color:#c0392b;">No tienes permiso para realizar esta acción</h2>';
        echo '<p>Tu perfil no tiene habilitada la acción <strong>' . e($accion) . '</strong> en <strong>' . e($seccion) . '</strong>.</p>';
        echo '<p><a href="index.php">Volver al inicio</a></p></body>';
        exit;
    }
}
