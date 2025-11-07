<?php
require_once "../modelos/Asistencia.php";

$asistencia = new Asistencia();

$codigo_persona = isset($_POST["codigo_persona"]) ? limpiarCadena($_POST["codigo_persona"]) : "";
$iddepartamento = isset($_POST["iddepartamento"]) ? limpiarCadena($_POST["iddepartamento"]) : "";
$clase = isset($_POST["Clase"]) ? limpiarCadena($_POST["Clase"]) : "";
$grupo = isset($_POST["Grupo"]) ? limpiarCadena($_POST["Grupo"]) : "";


switch ($_GET["op"]) {
	case 'registrar_asistencia':
		$result = $asistencia->verificarcodigo_persona($codigo_persona);

		if ($result > 0) {
			date_default_timezone_set('America/Mexico_City');
			$fecha = date("Y-m-d");
			$hora = date("H:i:s");

			$result2 = $asistencia->seleccionarcodigo_persona($codigo_persona);
			$count2 = mysqli_num_rows($result2);

			$par = abs($count2 % 2);

			if ($par == 0) {

				$tipo = "Entrada";
				$result3 = $asistencia->seleccionarcodigo_persona1($codigo_persona)->fetch_assoc();
				$img = "<img class='rounded float-left' src='../admin/files/usuarios/" . $result3['imagen'] . "' height='70px' width='70px'>";
				$rspta = $asistencia->registrar_entrada($codigo_persona, $tipo, $clase, $grupo);
				//$movimiento = 0;
				// echo '<center>'.$img.'</center>';
				echo $rspta ? '<h3><strong>'.$img.' Nombres: </strong> ' . $result['nombre'] . ' ' . $result['apellidos'] . '</h3><div class="alert alert-success"><i class="fa fa-check-circle" aria-hidden="true"></i> Ingreso registrado ' . $hora . '</div>' : 'No se pudo registrar el ingreso';
			} else {
				$tipo = "Salida";
				$result3 = $asistencia->seleccionarcodigo_persona1($codigo_persona)->fetch_assoc();
				$img = "<img class='rounded float-left' src='../admin/files/usuarios/" . $result3['imagen'] . "' height='150px' width='150px'>";

				$res = $asistencia->lastID($codigo_persona)->fetch_assoc();
				$id = $res['MAX(`idasistencia`)'];
				// echo 'ID = '.$id;
				$res3 = $asistencia->loadInfo($id)->fetch_assoc();
				$clase = $res3['Tema'];
				$grupo = $res3['Grupo'];
				$rspta = $asistencia->registrar_salida($codigo_persona, $tipo, $clase, $grupo);
				//$movimiento = 1;

				// echo '<script>alert("Se esta registrando la salida,  se registraran los datos que ingresaste en la entrada")</script>';
				echo $rspta ? '<h3><strong> Nombres: </strong> ' . $result['nombre'] . ' ' . $result['apellidos'] . '</h3><div class="alert alert-warning"> <i class="fa fa-check-circle" aria-hidden="true"></i> Salida registrada ' . $hora . '</div>' : 'No se pudo registrar la salida';
			}
		} else {
			echo '<div class="alert alert-danger">
                       <i class="icon fa fa-warning"></i> No hay empleado registrado con esa código...!
                         </div>';
		}

		break;
	case 'verificarIngresoSalida':
		$result = $asistencia->verificarcodigo_persona($codigo_persona);

		if ($result > 0) {
			date_default_timezone_set('America/Mexico_City');
			$fecha = date("Y-m-d");
			$hora = date("H:i:s");

			$result2 = $asistencia->seleccionarcodigo_persona($codigo_persona);
			$count2 = mysqli_num_rows($result2);

			$par = abs($count2 % 2);

			if ($par == 0) {
				$result3 = $asistencia->seleccionarcodigo_persona1($codigo_persona)->fetch_assoc();
				if ($result3['idtipousuario'] != 3) {
					// echo '<script>alert("No es docente")</script>';
					$img = "<img class='rounded float-left' src='../admin/files/usuarios/" . $result3['imagen'] . "' height='70px' width='70px'>";
					$tipo1 = "Entrada";
					$clase1 = "Nada";
					$grupo1 = "0";
					$rspta = $asistencia->registrar_entrada($codigo_persona, $tipo1, $clase1, $grupo1);
					//$movimiento = 0;
					// echo '<center>'.$img.'</center>';
					echo $rspta ? '<h3><strong>'.$img.' Nombres: </strong> ' . $result['nombre'] . ' ' . $result['apellidos'] . '</h3><div class="alert alert-success"><i class="fa fa-check-circle" aria-hidden="true"></i> Ingreso registrado ' . $hora . '</div> <script>setTimeout("document.location.reload()", 4500);</script>' : 'No se pudo registrar el ingreso <script>setTimeout("document.location.reload()", 4500);</script>';

				} else {
					echo '<script>verificarInput();</script>';
				}
				// $tipo = "Entrada";

				// echo '<script>registrar_asistencia()</script>';

			} else {
				$result3 = $asistencia->seleccionarcodigo_persona1($codigo_persona)->fetch_assoc();
				$tipo = "Salida";
				$img = "<img class='rounded float-left' src='../admin/files/usuarios/" . $result3['imagen'] . "' height='70px' width='70'>";
				$res = $asistencia->lastID($codigo_persona)->fetch_assoc();
				$id = $res['MAX(`idasistencia`)'];
				// echo 'ID = '.$id;
				$res3 = $asistencia->loadInfo($id)->fetch_assoc();
				$clase = $res3['Tema'];
				$grupo = $res3['Grupo'];
				$rspta = $asistencia->registrar_salida($codigo_persona, $tipo, $clase, $grupo);
				//$movimiento = 1;
				// echo '<script>alert("Se esta registrando la salida,  se registraran los datos que ingresaste en la entrada")</script>';
				// echo '<center>'.$img.'</center>';
				echo $rspta ? '<h3><strong>'.$img.' Nombres: </strong> ' . $result['nombre'] . ' ' . $result['apellidos'] . '</h3><div class="alert alert-warning"> <i class="fa fa-check-circle" aria-hidden="true"></i> Salida registrada ' . $hora . '</div>' : 'No se pudo registrar la salida';
				echo '<script>limpiar()</script>';
			}
		} else {
			echo '<div class="alert alert-danger">
                       <i class="icon fa fa-warning"></i> No hay empleado registrado con esa código...!
                         </div>';
			echo '<script>limpiar()</script>';
		}
		break;

}
