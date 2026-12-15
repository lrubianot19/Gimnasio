<?php
// Capa de interfaz
require_once __DIR__ . '/includes/auth.php';
require_once __DIR__ . '/modelo/modelo.php';
requerir_login();

$menu = ['inicio'=>'Inicio','clientes'=>'Clientes','entrenadores'=>'Entrenadores','planes'=>'Planes','membresias'=>'Membresías','pagos'=>'Pagos','clases'=>'Clases','inscripciones'=>'Inscripciones','rutinas'=>'Rutinas','ejercicios'=>'Ejercicios','reportes'=>'Reportes'];
$sec = $_GET['seccion'] ?? 'inicio';
if (!isset($menu[$sec])) $sec = 'inicio';
if ($sec !== 'inicio') exigir($sec, 'ver');
$msg = null;

if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    $a = $_POST['accion'] ?? '';
    try {
        if (isset(FORMULARIOS[$a]) && puede(FORMULARIOS[$a][0], 'crear')) {
            guardar($a, array_map('trim', array_values($_POST['v'] ?? [])));
            $msg = ['ok', 'Registro guardado.'];
        } elseif ($a === 'vencidas' && puede('membresias', 'crear')) {
            $msg = ['ok', actualizar_vencidas()];
        } elseif ($a === 'borrar' && puede('inscripciones', 'borrar')) {
            ejecutar("DELETE FROM inscripcion_clase WHERE ID_Inscripcion = ?", [(int)$_POST['id']]);
            $msg = ['ok', 'Inscripción eliminada; el cupo fue devuelto.'];
        } else {
            $msg = ['error', 'No tienes permiso para esa acción.'];
        }
    } catch (PDOException $ex) {
        if (db()->inTransaction()) db()->rollBack();
        // 45000 = mensaje enviado por un trigger
        $msg = ['error', ($ex->errorInfo[0] ?? '') === '45000' ? $ex->errorInfo[2] : 'No se guardó. Revisa que los datos no estén repetidos y que los números y fechas sean válidos.'];
    }
}

function tabla($filas, $borrar = false)
{
    if (!$filas) { echo '<p>No hay registros todavía.</p>'; return; }
    echo '<div class="tabla-wrap"><table><thead><tr>';
    foreach (array_keys($filas[0]) as $c) echo '<th>' . e($c) . '</th>';
    if ($borrar) echo '<th></th>';
    echo '</tr></thead><tbody>';
    foreach ($filas as $f) {
        echo '<tr>';
        foreach ($f as $x) echo '<td>' . e($x) . '</td>';
        if ($borrar) echo '<td><form method="post"><input type="hidden" name="accion" value="borrar"><input type="hidden" name="id" value="' . e($f['ID']) . '"><button class="btn mini">Eliminar</button></form></td>';
        echo '</tr>';
    }
    echo '</tbody></table></div>';
}
?>
<!doctype html>
<html lang="es">
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>Gimnasio</title>
<link rel="stylesheet" href="css/estilos.css">
</head>
<body>
<header class="barra"><div class="barra-contenido">
    <a class="marca" href="index.php">🏋️ Gimnasio</a>
    <nav class="menu">
    <?php foreach ($menu as $k => $t): if ($k !== 'inicio' && !puede($k, 'ver')) continue; ?>
        <a href="index.php?seccion=<?= $k ?>" class="<?= $sec === $k ? 'activo' : '' ?>"><?= $t ?></a>
    <?php endforeach; ?>
    </nav>
    <div class="usuario"><span><?= e($_SESSION['nombre']) ?></span> <a href="logout.php">Salir</a></div>
</div></header>
<main class="contenedor">
<?php if ($msg): ?><div class="alerta <?= $msg[0] ?>"><?= nl2br(e($msg[1])) ?></div><?php endif; ?>
<h1 class="titulo"><?= $menu[$sec] ?></h1>

<?php if ($sec === 'inicio'):
    $n = filas("SELECT (SELECT COUNT(*) FROM cliente) AS Clientes, (SELECT COUNT(*) FROM entrenador) AS Entrenadores, (SELECT COUNT(*) FROM membresia WHERE Estado_Membresia='ACTIVA' AND Fecha_Fin>=CURDATE()) AS `Membresías vigentes`, (SELECT COUNT(*) FROM inscripcion_clase) AS Inscripciones")[0]; ?>
    <div class="tarjetas">
    <?php foreach ($n as $t => $v): ?><div class="tarjeta"><h3><?= e($t) ?></h3><div class="numero"><?= (int)$v ?></div></div><?php endforeach; ?>
    </div>
<?php endif; ?>

<?php foreach (FORMULARIOS as $a => [$s, $titulo, , $campos]): if ($s !== $sec || !puede($s, 'crear')) continue; ?>
    <div class="panel"><h2 class="subtitulo"><?= e($titulo) ?></h2>
    <form method="post">
        <input type="hidden" name="accion" value="<?= $a ?>">
        <div class="form-grid">
        <?php foreach ($campos as $i => [$label, $tipo]): ?>
            <div class="campo"><label><?= e($label) ?></label>
            <?php if (is_array($tipo)): ?>
                <select name="v[<?= $i ?>]"><?php foreach ($tipo as $o): ?><option><?= e($o) ?></option><?php endforeach; ?></select>
            <?php elseif (str_starts_with($tipo, 'SELECT')): ?>
                <select name="v[<?= $i ?>]" required><?php foreach (db()->query($tipo)->fetchAll(PDO::FETCH_NUM) as [$id, $nom]): ?><option value="<?= e($id) ?>"><?= e($nom) ?></option><?php endforeach; ?></select>
            <?php else: ?>
                <input name="v[<?= $i ?>]" type="<?= $tipo ?>" <?= $tipo === 'number' ? 'min="0" step="any"' : '' ?> required>
            <?php endif; ?>
            </div>
        <?php endforeach; ?>
        </div>
        <div class="botones"><button class="btn">Guardar</button></div>
    </form></div>
<?php endforeach; ?>

<?php if ($sec === 'membresias' && puede('membresias', 'crear')): ?>
    <form method="post" class="botones"><input type="hidden" name="accion" value="vencidas"><button class="btn sec">Actualizar membresías vencidas</button></form>
<?php endif; ?>

<?php
if (isset(LISTAS[$sec])) tabla(filas(LISTAS[$sec]), $sec === 'inscripciones' && puede($sec, 'borrar'));
if ($sec === 'reportes') foreach (reportes() as $t => $f) { echo '<h2 class="subtitulo">' . e($t) . '</h2>'; tabla($f); }
?>
</main>
</body>
</html>
