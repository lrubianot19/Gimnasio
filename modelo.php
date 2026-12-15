<?php
// Capa lógica: consultas, registros y reportes sobre el esquema de prueba5.sql
function filas($sql, $p = [])
{
    $s = db()->prepare($sql);
    $s->execute($p);
    $r = $s->fetchAll();
    $s->closeCursor();
    return $r;
}
function ejecutar($sql, $p = [])
{
    filas($sql, $p);
}

const CLIENTE = "SELECT c.ID_Cliente, CONCAT(p.Nombres,' ',p.Apellidos) FROM cliente c JOIN persona p ON p.ID_Persona=c.Persona_ID_Persona ORDER BY 2";
const ENTRENADOR = "SELECT t.ID_Entrenador, CONCAT(p.Nombres,' ',p.Apellidos) FROM entrenador t JOIN persona p ON p.ID_Persona=t.Persona_ID_Persona ORDER BY 2";

// Listados de cada sección
const LISTAS = [
 'clientes' => "SELECT c.ID_Cliente AS ID, CONCAT(p.Nombres,' ',p.Apellidos) AS Nombre, p.Numero_Documento AS Documento, p.Telefono, p.Correo_Electronico AS Correo, p.Estado FROM cliente c JOIN persona p ON p.ID_Persona=c.Persona_ID_Persona ORDER BY c.ID_Cliente DESC",
 'entrenadores' => "SELECT t.ID_Entrenador AS ID, CONCAT(p.Nombres,' ',p.Apellidos) AS Nombre, t.Especialidad, p.Telefono, t.Salario FROM entrenador t JOIN persona p ON p.ID_Persona=t.Persona_ID_Persona",
 'planes' => "SELECT ID_Plan AS ID, Nombre_Plan AS Plan, Descripcion_Plan AS Descripción, Duracion_Dias AS Días, Precio_Plan AS Precio FROM plan_gimnasio",
 'membresias' => "SELECT m.ID_Membresia AS ID, CONCAT(p.Nombres,' ',p.Apellidos) AS Cliente, g.Nombre_Plan AS Plan, m.Fecha_Inicio AS Inicio, m.Fecha_Fin AS Fin, m.Estado_Membresia AS Estado FROM membresia m JOIN cliente c ON c.ID_Cliente=m.Cliente_ID_Cliente JOIN persona p ON p.ID_Persona=c.Persona_ID_Persona JOIN plan_gimnasio g ON g.ID_Plan=m.Plan_Gimnasio_ID_Plan ORDER BY m.ID_Membresia DESC",
 'pagos' => "SELECT g.ID_Pago AS ID, CONCAT(p.Nombres,' ',p.Apellidos) AS Cliente, g.Membresia_ID_Membresia AS Membresía, g.Monto, g.Fecha_Pago AS Fecha, g.Metodo_Pago AS Método, g.Referencia_Pago AS Referencia FROM pago g JOIN membresia m ON m.ID_Membresia=g.Membresia_ID_Membresia JOIN cliente c ON c.ID_Cliente=m.Cliente_ID_Cliente JOIN persona p ON p.ID_Persona=c.Persona_ID_Persona ORDER BY g.ID_Pago DESC",
 'clases' => "SELECT h.ID_Horario AS Horario, c.Nombre_Clase AS Clase, c.Nivel, ELT(h.Dia_Semana,'Lunes','Martes','Miércoles','Jueves','Viernes','Sábado','Domingo') AS Día, h.Hora_Inicio AS Inicio, h.Hora_Fin AS Fin, h.Cupos_Disponibles AS Cupos, c.Capacidad_Maxima AS Capacidad FROM horario_clase h JOIN clase_grupal c ON c.ID_Clase=h.Clase_Grupal_ID_Clase ORDER BY c.Nombre_Clase, h.Dia_Semana",
 'inscripciones' => "SELECT i.ID_Inscripcion AS ID, CONCAT(p.Nombres,' ',p.Apellidos) AS Cliente, g.Nombre_Clase AS Clase, i.Horario_Clase_ID_Horario AS Horario, i.Fecha_Inscripcion AS Fecha, i.Estado_Inscripcion AS Estado FROM inscripcion_clase i JOIN cliente c ON c.ID_Cliente=i.Cliente_ID_Cliente JOIN persona p ON p.ID_Persona=c.Persona_ID_Persona JOIN horario_clase h ON h.ID_Horario=i.Horario_Clase_ID_Horario JOIN clase_grupal g ON g.ID_Clase=h.Clase_Grupal_ID_Clase ORDER BY i.ID_Inscripcion DESC",
 'rutinas' => "SELECT r.ID_Rutina AS ID, r.Nombre_Rutina AS Rutina, r.Objetivo_Rutina AS Objetivo, CONCAT(p.Nombres,' ',p.Apellidos) AS Cliente, (SELECT GROUP_CONCAT(x.Nombre_Ejercicio ORDER BY d.Orden_Ejecucion SEPARATOR ', ') FROM detalle_rutina d JOIN ejercicio x ON x.ID_Ejercicio=d.Ejercicio_ID_Ejercicio WHERE d.Rutina_ID_Rutina=r.ID_Rutina) AS Ejercicios FROM rutina r JOIN cliente c ON c.ID_Cliente=r.Cliente_ID_Cliente JOIN persona p ON p.ID_Persona=c.Persona_ID_Persona ORDER BY r.ID_Rutina DESC",
 'ejercicios' => "SELECT ID_Ejercicio AS ID, Nombre_Ejercicio AS Ejercicio, Tipo_Ejercicio AS Tipo, Nivel_Dificultad AS Nivel, Musculo_Principal AS Músculo, IF(Uso_Maquina,'Sí','No') AS Máquina FROM ejercicio",
];

// Formularios: sección => [título, sql, campos]. Campo: [etiqueta, tipo u opciones]
const FORMULARIOS = [
 'cliente' => ['clientes','Registrar cliente', null, [
   ['Nombres','text'],['Apellidos','text'],['Tipo de documento',['CC','CE','TI','PP']],['Número de documento','text'],
   ['Fecha de nacimiento','date'],['Teléfono','text'],['Correo','email'],['Género',['F','M','O']]]],
 'plan' => ['planes','Registrar plan',
   "INSERT INTO plan_gimnasio (Nombre_Plan,Descripcion_Plan,Duracion_Dias,Precio_Plan,Acceso_Entrenador,Acceso_Clases) VALUES (?,?,?,?,?,?)",
   [['Nombre','text'],['Descripción','text'],['Duración en días','number'],['Precio','number'],['Incluye entrenador (1 sí, 0 no)',['1','0']],['Incluye clases (1 sí, 0 no)',['1','0']]]],
 'membresia' => ['membresias','Registrar membresía',
   "INSERT INTO membresia (Cliente_ID_Cliente,Plan_Gimnasio_ID_Plan,Fecha_Inicio,Observaciones,Estado_Membresia) VALUES (?,?,?,?,'ACTIVA')",
   [['Cliente',CLIENTE],['Plan',"SELECT ID_Plan, Nombre_Plan FROM plan_gimnasio"],['Fecha de inicio','date'],['Observaciones','text']]],
 'pago' => ['pagos','Registrar pago',
   "INSERT INTO pago (Membresia_ID_Membresia,Monto,Metodo_Pago,Referencia_Pago,Fecha_Pago) VALUES (?,?,?,?,NOW())",
   [['Membresía',"SELECT m.ID_Membresia, CONCAT(m.ID_Membresia,' - ',p.Nombres,' ',p.Apellidos) FROM membresia m JOIN cliente c ON c.ID_Cliente=m.Cliente_ID_Cliente JOIN persona p ON p.ID_Persona=c.Persona_ID_Persona ORDER BY m.ID_Membresia DESC"],['Monto','number'],['Método',['EFECTIVO','TARJETA','TRANSFERENCIA']],['Referencia','text']]],
 'inscripcion' => ['inscripciones','Inscribir a una clase', "CALL SP_inscribir_cliente(?,?)",
   [['Cliente',CLIENTE],['Horario',"SELECT h.ID_Horario, CONCAT(c.Nombre_Clase,' - ',ELT(h.Dia_Semana,'Lunes','Martes','Miércoles','Jueves','Viernes','Sábado','Domingo'),' ',h.Hora_Inicio,' (',h.Cupos_Disponibles,' cupos)') FROM horario_clase h JOIN clase_grupal c ON c.ID_Clase=h.Clase_Grupal_ID_Clase ORDER BY 2"]]],
 'rutina' => ['rutinas','Registrar rutina',
   "INSERT INTO rutina (Nombre_Rutina,Descripcion_Rutina,Duracion_Dias,Objetivo_Rutina,Cliente_ID_Cliente,Entrenador_ID_Entrenador,Fecha_Creacion) VALUES (?,?,?,?,?,?,NOW())",
   [['Nombre','text'],['Descripción','text'],['Duración en días','number'],['Objetivo',['TONIFICACIÓN','VOLUMEN','RESISTENCIA','FUERZA']],['Cliente',CLIENTE],['Entrenador',ENTRENADOR]]],
 'detalle' => ['rutinas','Agregar ejercicio a una rutina',
   "INSERT INTO detalle_rutina (Rutina_ID_Rutina,Ejercicio_ID_Ejercicio,Series,Repeticiones,Peso_Kg,Descanso_Segundos,Orden_Ejecucion) VALUES (?,?,?,?,?,?,?)",
   [['Rutina',"SELECT ID_Rutina, CONCAT(ID_Rutina,' - ',Nombre_Rutina) FROM rutina ORDER BY ID_Rutina DESC"],['Ejercicio',"SELECT ID_Ejercicio, Nombre_Ejercicio FROM ejercicio ORDER BY 2"],['Series','number'],['Repeticiones','number'],['Peso en kg','number'],['Descanso en segundos','number'],['Orden','number']]],
 'ejercicio' => ['ejercicios','Registrar ejercicio',
   "INSERT INTO ejercicio (Nombre_Ejercicio,Tipo_Ejercicio,Nivel_Dificultad,Musculo_Principal,Uso_Maquina) VALUES (?,?,?,?,?)",
   [['Nombre','text'],['Tipo',['FUERZA','CARDIOVASCULAR','FLEXIBILIDAD','FUNCIONAL']],['Nivel',['BAJO','MEDIO','ALTO']],['Músculo principal','text'],['Usa máquina (1 sí, 0 no)',['1','0']]]],
];

function guardar($clave, $v)
{
    if ($clave === 'cliente') {   // persona + cliente en una sola transacción
        db()->beginTransaction();
        ejecutar("INSERT INTO persona (Nombres,Apellidos,Tipo_Documento,Numero_Documento,Fecha_Nacimiento,Telefono,Correo_Electronico,Genero,Estado) VALUES (?,?,?,?,?,?,?,?,'ACTIVO')", $v);
        ejecutar("INSERT INTO cliente (Persona_ID_Persona,Fecha_Registro) VALUES (?,NOW())", [db()->lastInsertId()]);
        db()->commit();
        return;
    }
    ejecutar(FORMULARIOS[$clave][2], $v);
}

function actualizar_vencidas()
{
    ejecutar("CALL SP_actualizar_membresias_vencidas(@r)");
    return filas("SELECT @r AS r")[0]['r'];
}

function reportes()
{
    return [
        'Ocupación de clases (SP_reporte_ocupacion)' => filas("CALL SP_reporte_ocupacion()"),
        'Total pagado por cliente (FN_total_pagado_cliente)' => filas("SELECT CONCAT(p.Nombres,' ',p.Apellidos) AS Cliente, FN_total_pagado_cliente(c.ID_Cliente,'2000-01-01',CURDATE()) AS Total FROM cliente c JOIN persona p ON p.ID_Persona=c.Persona_ID_Persona ORDER BY Total DESC"),
        'Ingresos por mes' => filas("SELECT DATE_FORMAT(Fecha_Pago,'%Y-%m') AS Mes, COUNT(*) AS Pagos, SUM(Monto) AS Total FROM pago GROUP BY Mes ORDER BY Mes"),
    ];
}
