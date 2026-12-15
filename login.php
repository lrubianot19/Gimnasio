<?php
require_once __DIR__ . '/config/conexion.php';
require_once __DIR__ . '/includes/auth.php';

if (esta_logueado()) { header('Location: index.php'); exit; }

$error = '';
if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    global $CUENTAS;
    $usuario = trim($_POST['usuario'] ?? '');
    $clave   = $_POST['clave'] ?? '';
    if (isset($CUENTAS[$usuario]) && $CUENTAS[$usuario]['clave'] === $clave) {
        $_SESSION['usuario'] = $usuario;
        $_SESSION['perfil']  = $CUENTAS[$usuario]['perfil'];
        $_SESSION['nombre']  = $CUENTAS[$usuario]['nombre'];
        header('Location: index.php');
        exit;
    }
    $error = 'Usuario o contraseña incorrectos.';
}
?>
<!doctype html>
<html lang="es">
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>Iniciar sesión · Gimnasio</title>
<link rel="stylesheet" href="css/estilos.css">
</head>
<body>
<div class="login-wrap">
    <div class="login-panel">
        <h1 class="titulo" style="text-align:center;">🏋️ Gimnasio</h1>
        <p style="color:#60736d;margin-top:-8px;">Ingresa para ver y registrar la información del gimnasio.</p>
        <?php if ($error): ?><div class="alerta error"><?= e($error) ?></div><?php endif; ?>
        <form method="post">
            <div class="campo"><label>Usuario</label>
                <input name="usuario" required autofocus value="<?= e($_POST['usuario'] ?? '') ?>">
            </div>
            <div class="campo"><label>Contraseña</label>
                <input type="password" name="clave" required>
            </div>
            <div class="botones">
                <button class="btn" type="submit" style="width:100%;">Entrar</button>
            </div>
        </form>
        <div class="botones" style="justify-content:center;">
            <a class="btn sec" href="verificar_conexion.php">🔌 Probar conexión con la base de datos</a>
        </div>
        <div class="ayuda">
            <strong>Cuentas de ejemplo:</strong><br>
            <code>admin_gym</code> / <code>Admin#2026</code> — Administrador<br>
            <code>recepcion1</code> / <code>Recep#2026</code> — Recepción<br>
            <code>entrenador1</code> / <code>Entren#2026</code> — Entrenador<br>
            <code>consulta1</code> / <code>Consul#2026</code> — Solo reportes
        </div>
    </div>
</div>
</body>
</html>
