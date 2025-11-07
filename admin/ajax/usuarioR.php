<?php
session_start();
require_once "../modelos/UsuarioR.php";

$usuario = new UsuarioR();

$idusuarioc = isset($_POST["idusuarioc"]) ? limpiarCadena($_POST["idusuarioc"]) : "";
$clavec = isset($_POST["clavec"]) ? limpiarCadena($_POST["clavec"]) : "";
$idusuario = isset($_POST["idusuario"]) ? limpiarCadena($_POST["idusuario"]) : "";
$nombre = isset($_POST["nombre"]) ? limpiarCadena($_POST["nombre"]) : "";
$apellidos = isset($_POST["apellidos"]) ? limpiarCadena($_POST["apellidos"]) : "";
$licenciatura = isset($_POST['licenciatura']) ? limpiarCadena($_POST['licenciatura']) : "";
$ultimoGrado = isset($_POST["gradoMax"]) ? limpiarCadena($_POST["gradoMax"]) : "";
$especialidad = isset($_POST["especialidad"]) ? limpiarCadena($_POST["especialidad"]) : "";
$telefono = isset($_POST["telefono"]) ? limpiarCadena($_POST["telefono"]) : "";
$rfc = isset($_POST["rfc"]) ? limpiarCadena($_POST["rfc"]) : "";
$login = isset($_POST["login"]) ? limpiarCadena($_POST["login"]) : "";
$iddepartamento = isset($_POST["iddepartamento"]) ? limpiarCadena($_POST["iddepartamento"]) : "";
$idtipousuario = isset($_POST["idtipousuario"]) ? limpiarCadena($_POST["idtipousuario"]) : "";
$email = isset($_POST["email"]) ? limpiarCadena($_POST["email"]) : "";
$codigo_persona = isset($_POST["codigo_persona"]) ? limpiarCadena($_POST["codigo_persona"]) : "";
$password = isset($_POST["clave"]) ? limpiarCadena($_POST["clave"]) : "";
$imagen = isset($_POST["imagen"]) ? limpiarCadena($_POST["imagen"]) : "";
$usuariocreado = isset($_POST["nombre"]) ? limpiarCadena($_POST["nombre"]) : "";
$idmensaje = isset($_POST["idmensaje"]) ? limpiarCadena($_POST["idmensaje"]) : "";


switch ($_GET["op"]) {
	case 'guardaryeditar':

		if (!file_exists($_FILES['imagen']['tmp_name']) || !is_uploaded_file($_FILES['imagen']['tmp_name'])) {
			$imagen = $_POST["imagenactual"];
		} else {

			$ext = explode(".", $_FILES["imagen"]["name"]);
			if ($_FILES['imagen']['type'] == "image/jpg" || $_FILES['imagen']['type'] == "image/jpeg" || $_FILES['imagen']['type'] == "image/png") {

				$imagen = round(microtime(true)) . '.' . end($ext);
				move_uploaded_file($_FILES["imagen"]["tmp_name"], "../files/usuarios/" . $imagen);
			}
		}

		//Hash SHA256 para la contraseña
		$clavehash = hash("SHA256", $password);
		// Dividir el nombre en palabras
		$palabrasNombre = explode(' ', $nombre);
		// Obtener la primera letra de cada nombre
		$inicialesNombre = "";
		foreach ($palabrasNombre as $palabra) {
			$inicialesNombre .= substr($palabra, 0, 1);
		}
		// Dividir los apellidos en palabras
		$palabrasApellidos = explode(' ', $apellidos);
		// Obtener las primeras dos letras de cada apellido en mayúsculas
		$inicialesApellidos = "";
		foreach ($palabrasApellidos as $apellido) {
			$inicialesApellidos .= strtoupper(substr($apellido, 0, 2));
		}
		$Clave = $inicialesNombre . $inicialesApellidos . $rfc;
		$clave = md5($Clave);

		if (empty($idusuario)) {
			$idusuario = $_SESSION["idusuario"];
			$rspta = $usuario->insertar($nombre, $apellidos, $licenciatura, $ultimoGrado, $especialidad, $telefono, $rfc, $login, $clave, $iddepartamento, $idtipousuario, $email, $clavehash, $imagen, $usuariocreado, $codigo_persona);
			echo $rspta ? "Datos registrados correctamente" : "No se pudo registrar todos los datos del usuario";
		} else {
			$rspta = $usuario->editar($idusuario, $nombre, $apellidos, $licenciatura, $ultimoGrado, $especialidad, $telefono, $rfc, $login, $clave, $iddepartamento, $idtipousuario, $email, $imagen, $usuariocreado, $codigo_persona);
			echo $rspta ? "Datos actualizados correctamente" : "No se pudo actualizar los datos";
		}
		break;
	case 'desactivar':
		$rspta = $usuario->desactivar($idusuario);
		echo $rspta ? "Datos desactivados correctamente" : "No se pudo desactivar los datos";
		break;

	case 'activar':
		$rspta = $usuario->activar($idusuario);
		echo $rspta ? "Datos activados correctamente" : "No se pudo activar los datos";
		break;

	case 'mostrar':
		$rspta = $usuario->mostrar($idusuario);
		echo json_encode($rspta);
		break;

	case 'editar_clave':
		$clavehash = hash("SHA256", $clavec);

		$rspta = $usuario->editar_clave($idusuarioc, $clavehash);
		echo $rspta ? "Password actualizado correctamente" : "No se pudo actualizar el password";
		break;

	case 'mostrar_clave':
		$rspta = $usuario->mostrar_clave($idusuario);
		echo json_encode($rspta);
		break;

	case 'listar':
		$rspta = $usuario->listar();
		//declaramos un array
		$data = array();


		while ($reg = $rspta->fetch_object()) {
			$data[] = array(
				// "0" => ($reg->estado) ?
				// 	'<button class="btn btn-warning btn-xs" onclick="mostrar1(' . $reg->idusuario . ')"><i class="fa fa-pencil"></i></button>' .
				// 	' ' .
				// 	'<button class="btn btn-info btn-xs" onclick="mostrar_clave(' . $reg->idusuario . ')"><i class="fa fa-key"></i></button>' .
				// 	' ' .
				// 	'<button class="btn btn-danger btn-xs" onclick="desactivar(' . $reg->idusuario . ')"><i class="fa fa-close"></i></button>' .
				// 	'  ' .
				// 	'<button onclick = "documents(' . $reg->idusuario . ')"  class = "btn btn-info btn-xs"><i class="bi bi-file-earmark-pdf-fill"></i></button>'.
				// 	'  '.
				// 	'<button class = "btn btn-success btn-xs" onclick="activarCard('. $reg->idusuario .')" data-toggle="tooltip" data-placement="right" title="Activar Card"><i class="fa fa-check-circle" aria-hidden="true"></i></button>'
				// 	:
				// 	'<button class="btn btn-warning btn-xs" onclick="mostrar1(' . $reg->idusuario . ')"><i class="fa fa-pencil"></i></button>' .
				// 	' ' .
				// 	'<button class="btn btn-info btn-xs" onclick="mostrar_clave(' . $reg->idusuario . ')"><i class="fa fa-key"></i></button>' .
				// 	' ' .
				// 	'<a class="btn btn-success btn-xs" onclick="activar(' . $reg->idusuario . ')"><i class="bi bi-cloud-check-fill"></i></i></a>' .
				// 	'  ' .
				// 	'<button onclick = "documents(' . $reg->idusuario . ')"  class = "btn btn-info btn-xs"><i class="bi bi-file-earmark-pdf-fill"></i></button>'. 
				// 	'  '.
				// 	'<button class = "btn btn-success btn-xs" onclick="activarCard('. $reg->idusuario .')" data-toggle="tooltip" data-placement="right" title="Activar Card"><i class="fa fa-check-circle" aria-hidden="true"></i></button>',
				"0" => $reg->nombre,
				"1" => $reg->apellidos,
				"2" => $reg->login,
				"3" => $reg->email,
				"4" => "<img src='../files/usuarios/" . $reg->imagen . "' height='50px' width='50px'>",
				"5" => $reg->fechacreado,
				"6" => $reg->licenciatura,
				"7" => $reg->ultimoGrado,
				"8" => $reg->especialidad,
				"9" => $reg->pago,
				"10" => ($reg->estado) ? '<span class="label bg-green">Activado</span>' : '<span class="label bg-red">Desactivado</span>',
				"11" => ($reg->estado) ? '<button class="btn bg-yellow btn-xs" btn-xs" onclick="card(' . $reg->idusuario . ')"><i class="fa fa-id-badge"></i></button>'
					: '<button class="btn bg-red btn-xs" btn-xs" onclick="card(' . $reg->idusuario . ')"><i class="fa fa-id-badge"></i></button>'
			);
		}

		$results = array(
			"sEcho" => 1, //info para datatables
			"iTotalRecords" => count($data), //enviamos el total de registros al datatable
			"iTotalDisplayRecords" => count($data), //enviamos el total de registros a visualizar
			"aaData" => $data
		);
		echo json_encode($results);

		break;


	case 'verificar':
		//validar si el usuario tiene acceso al sistema
		$logina = $_POST['logina'];
		$clavea = $_POST['clavea'];

		//Hash SHA256 en la contraseña
		$clavehash = hash("SHA256", $clavea);

		$rspta = $usuario->verificar($logina, $clavehash);

		$fetch = $rspta->fetch_object();

		if (isset($fetch)) {
			# Declaramos la variables de sesion
			$_SESSION['idusuario'] = $fetch->idusuario;
			$id = $fetch->idusuario;
			$_SESSION['nombre'] = $fetch->nombre;
			$_SESSION['codigo_persona'] = $fetch->codigo_persona;
			$_SESSION['imagen'] = $fetch->imagen;
			$_SESSION['login'] = $fetch->login;
			$_SESSION['tipousuario'] = $fetch->tipousuario;
			$_SESSION['departamento'] = $fetch->iddepartamento;

			require "../config/Conexion.php";

			$sql = "UPDATE usuarios SET iteracion='1' WHERE idusuario='$id'";
			echo $sql;
			ejecutarConsulta($sql);

		}

		echo json_encode($fetch);

		break;

	case 'card':

		break;

	case 'salir':

		// $id=$_SESSION['idusuario'];
		// $sql="UPDATE usuarios SET interacion='0' WHERE idusuario='$id'";
		// echo $sql; 
		// ejecutarConsulta($sql);	 		


		//Limpiamos las variables de sesión   
		session_unset();
		//Destruìmos la sesión
		session_destroy();
		//Redireccionamos al login
		header("Location: ../index.php");

		break;
	case 'listID':
		$rspta = $usuario->cursoId($idusuario);
		// declaramos un array
		$data = array();

		while ($reg = $rspta->fetch_object()) {
			// $acciones = '<button class="btn btn-warning btn-xs" onclick="mostrar(' . $reg->idMateria . ')"><i class="fa fa-pencil"></i></button>';
			$acciones = '<button class="btn btn-info btn-xs" onclick="mostrar(' . $reg->idcurso . ')"><i class="fa fa-pencil"></i></button>' . ' '
				. '<button class="btn btn-danger btn-xs" onclick="eliminar(' . $reg->idcurso . ')"><i class="fa fa-trash"></i></button>';
			$pdfStatus = isset($reg->probatorio) ?
				'<button class = "btn btn-info btn-xs" onclick=abrirpdf(' . $reg->idcurso . ');><i class="fa-solid fa-magnifying-glass"></i></button>' . ' '
				. '<button class = "btn btn-primary btn-xs" onclick=abrirpdfModal(' . $reg->idcurso . ')><i class="fa-regular fa-window-restore"></i></button>'
				:
				'<button class = "btn btn-info btn-xs" onclick=abrirpdf(' . $reg->idcurso . ');><i class="fa-solid fa-magnifying-glass"></i></button>' . ' '
				. '<button class = "btn btn-primary btn-xs" onclick=abrirpdfModal(' . $reg->idcurso . ')><i class="fa-regular fa-window-restore"></i></button>';

			$data[] = array(
				"0" => $acciones,
				"1" => $reg->curso,
				"2" => $reg->tipocurso,
				"3" => $reg->horassemana,
				"4" => $reg->observaciones,
				"5" => $pdfStatus
			);
		}

		$results = array(
			"sEcho" => 1, //info para datatables
			"iTotalRecords" => count($data), //enviamos el total de registros al datatable
			"iTotalDisplayRecords" => count($data), //enviamos el total de registros a visualizar
			"aaData" => $data
		);
		echo json_encode($results);
		break;
	case 'activarCard':
		$datos = $usuario -> obtenerrfc($idusuario)->fetch_assoc();
		$rfc1 = $datos['rfc'];
		$nombre1 = $datos['nombre'];
		$apellidos1 = $datos['apellidos'];

		// Dividir el nombre en palabras
		$palabrasNombre = explode(' ', $nombre1);
		// Obtener la primera letra de cada nombre
		$inicialesNombre = "";
		foreach ($palabrasNombre as $palabra) {
			$inicialesNombre .= substr($palabra, 0, 1);
		}
		// Dividir los apellidos en palabras
		$palabrasApellidos = explode(' ', $apellidos1);
		// Obtener las primeras dos letras de cada apellido en mayúsculas
		$inicialesApellidos = "";
		foreach ($palabrasApellidos as $apellido) {
			$inicialesApellidos .= strtoupper(substr($apellido, 0, 2));
		}
		$Clave = $inicialesNombre . $inicialesApellidos . $rfc1;
		$clave = md5($Clave);

		$rspta = $usuario -> activaCard($idusuario, $clave);
		echo $rspta? 'Se activo correctamente' : 'Ocurrio un error';

	break;

}
