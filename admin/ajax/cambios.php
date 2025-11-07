<?php
require_once "../config/Conexion.php";

switch ($_GET["op"]) {

  case 'listar':
    $query = "SELECT c.idRegistro, u.nombre AS usuario, c.fecha, c.motivoCambio
              FROM cambios c
              LEFT JOIN usuarios u ON c.idUsuario = u.idusuario
              ORDER BY c.fecha DESC
              LIMIT 30";

    $result = mysqli_query($conexion, $query);

    $data = array();

    while ($row = mysqli_fetch_assoc($result)) {
      $data[] = [
        'idRegistro' => $row['idRegistro'],
        'usuario' => $row['usuario'],
        'fecha' => $row['fecha'],
        'motivoCambio' => $row['motivoCambio']
      ];
    }

    echo json_encode($data);
    break;

  case 'verHistorial':
    $idRegistro = intval($_GET['id']);
    $query = "SELECT c.idRegistro, u.nombre AS usuario, c.fecha, c.motivoCambio
                FROM cambios c
                LEFT JOIN usuarios u ON c.idUsuario = u.idusuario
                WHERE c.idRegistro = $idRegistro
                ";

    $result = mysqli_query($conexion, $query);

    $data = array();
    while ($row = mysqli_fetch_assoc($result)) {
      $data[] = [
        'idRegistro' => $row['idRegistro'],
        'usuario' => $row['usuario'],
        'fecha' => $row['fecha'],
        'motivoCambio' => $row['motivoCambio']
      ];
    }

    echo json_encode($data);
    break;
  case 'verDetalle':
    $id = $_GET['id'];
    $sql = "SELECT
    CONCAT(u.nombre, ' ', u.apellidos) as idusuario,
    m.grupo,
    m.sede,
    m.ht,
    m.hp,
    m.hora_semana,
    p.nombre as periodo
    FROM
    materias m 
INNER JOIN usuarios u ON
    u.idusuario = m.idusuario
INNER JOIN periodo p ON
    p.idperiodo = m.periodo
WHERE m.idMateria = '$id' LIMIT 1";
    $result = mysqli_query($conexion, $sql);
    $row = mysqli_fetch_assoc($result);
    echo json_encode($row);
    break;
  case 'verCambiosDetalle':
    $id = $_GET['id'];

    // Datos antes del cambio
    $sqlAntes = "SELECT 
          CONCAT(u.nombre, ' ', u.apellidos) as idusuario,
          m.grupo,
          m.horario,
          m.sede,
          m.ht,
          m.hp,
          m.hora_semana,
          m.idlicen,
          p.nombre as periodo
          FROM antesdeeditar m
          INNER JOIN usuarios u ON u.idusuario = m.idusuario
          INNER JOIN periodo p ON p.idperiodo = m.periodo
          WHERE m.idmateria = '$id' LIMIT 1";

    $resAntes = mysqli_query($conexion, $sqlAntes);
    $antes = mysqli_fetch_assoc($resAntes);

  
    $sqlAhora = "SELECT 
          CONCAT(u.nombre, ' ', u.apellidos) as usuario_actual,
          m.grupo as grupo_actual,
          m.horario as horario_actual,
          m.sede as sede_actual,
          m.ht as ht_actual,
          m.hp as hp_actual,
          m.hora_semana as hora_semana_actual,
          m.idlicen as idlicenActual,
          p.nombre as periodo_actual
          FROM materias m
          INNER JOIN usuarios u ON u.idusuario = m.idusuario
          INNER JOIN periodo p ON p.idperiodo = m.periodo
          WHERE m.idmateria = '$id' LIMIT 1";

    $resAhora = mysqli_query($conexion, $sqlAhora);
    $actual = mysqli_fetch_assoc($resAhora);

    if ($antes && $actual) {
      echo json_encode(array_merge($antes, $actual));
    } else {
      echo json_encode([]);
    }
    break;



}
?>