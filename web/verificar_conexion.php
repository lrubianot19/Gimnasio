<?php
// =====================================================================
// Punto: "Conectar la base de datos con el programa" · evidencia visual
// Prueba la conexión PDO con app_web contra gimnasio y muestra tablas,
// conteos y permisos de la cuenta técnica. No requiere login.
// =====================================================================
require_once __DIR__ . '/config/conexion.php';
$pdo = db();

$version   = $pdo->query('SELECT VERSION()')->fetchColumn();
$usuarioDb = $pdo->query('SELECT CURRENT_USER()')->fetchColumn();
$dbName    = $pdo->query('SELECT DATABASE()')->fetchColumn();

$tablas = ['persona','cliente','entrenador','plan_gimnasio','membresia','pago',
           'ejercicio','rutina','detalle_rutina','clase_grupal','horario_clase','inscripcion_clase'];
$conteos = [];
foreach ($tablas as $t) {
    try { $conteos[$t] = (int)$pdo->query("SELECT COUNT(*) FROM `$t`")->fetchColumn(); }
    catch (PDOException $e) { $conteos[$t] = 'sin acceso'; }
}
$grants = $pdo->query('SHOW GRANTS FOR CURRENT_USER')->fetchAll(PDO::FETCH_COLUMN);
?>
<!doctype html>
<html lang="es">
<head>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Verificar conexión · Gimnasio</title>
    <link rel="stylesheet" href="css/estilos.css">
</head>
<body>
<header class="barra"><div class="barra-contenido"><a class="marca" href="index.php">🏋️ Gimnasio · Prueba de conexión</a></div></header>
<main class="contenedor">
    <h1 class="titulo">Conexión de la página con la base de datos</h1>
    <div class="alerta ok">✅ Conexión exitosa con MySQL usando el usuario técnico <code>app_web</code>.</div>

    <div class="tarjetas">
        <div class="tarjeta"><h3>Usuario BD</h3><div class="numero" style="font-size:16px;"><?= e($usuarioDb) ?></div></div>
        <div class="tarjeta"><h3>Schema</h3><div class="numero" style="font-size:16px;"><?= e($dbName) ?></div></div>
        <div class="tarjeta"><h3>Versión motor</h3><div class="numero" style="font-size:16px;"><?= e($version) ?></div></div>
        <div class="tarjeta"><h3>Tablas</h3><div class="numero"><?= count($tablas) ?></div></div>
    </div>

    <div class="tabla-wrap">
        <h3 class="tabla-titulo">Tablas del modelo y filas registradas</h3>
        <table>
            <thead><tr><th>Tabla</th><th>Filas</th></tr></thead>
            <tbody>
            <?php foreach ($conteos as $t => $n): ?>
                <tr><td><code><?= e($t) ?></code></td><td><?= e($n) ?></td></tr>
            <?php endforeach; ?>
            </tbody>
        </table>
    </div>

    <div class="tabla-wrap">
        <h3 class="tabla-titulo">Permisos devueltos por MySQL para <code>app_web</code></h3>
        <table><tbody>
        <?php foreach ($grants as $g): ?><tr><td><code><?= e($g) ?></code></td></tr><?php endforeach; ?>
        </tbody></table>
    </div>

    <p><a class="btn" href="login.php">Ir al inicio de sesión</a></p>
</main>
</body>
</html>
