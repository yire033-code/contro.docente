<?php
//incluir la conexion de base de datos
require "../config/Conexion.php";
class Usuario
{


	//implementamos nuestro constructor
	public function __construct()
	{

	}

	//metodo insertar regiustro
	public function insertar($nombre, $apellidos, $licenciatura, $ultimoGrado, $especialidad, $telefono, $rfc, $login, $clave, $iddepartamento, $idtipousuario, $email, $clavehash, $imagen, $usuariocreado, $codigo_persona)
	{
		date_default_timezone_set('America/Mexico_City');
		$fechacreado = date('Y-m-d H:i:s');
		$sql = "INSERT INTO usuarios (nombre,apellidos,licenciatura,ultimoGrado,especialidad, idPag, Telefono,RFC,login,clave,iddepartamento,idtipousuario,email,password,imagen,estado,fechacreado,usuariocreado,codigo_persona) VALUES ('$nombre','$apellidos','$licenciatura','$ultimoGrado','$especialidad','1','$telefono','$rfc','$login','$clave','$iddepartamento','$idtipousuario','$email','$clavehash','$imagen','1','$fechacreado','$usuariocreado','$codigo_persona')";
		return ejecutarConsulta($sql);
		// echo $sql;
	}

	public function editar($idusuario, $nombre, $apellidos, $licenciatura, $ultimoGrado, $especialidad, $telefono, $rfc, $login, $clave, $iddepartamento, $idtipousuario, $email, $imagen, $usuariocreado, $codigo_persona)
	{
		$sql = "UPDATE usuarios SET nombre='$nombre',apellidos='$apellidos',licenciatura='$licenciatura',ultimoGrado='$ultimoGrado',especialidad='$especialidad',Telefono='$telefono',RFC='$rfc',login='$login',clave='$clave',iddepartamento='$iddepartamento',idtipousuario='$idtipousuario',email='$email',imagen='$imagen' ,usuariocreado='$usuariocreado',codigo_persona='$codigo_persona'    
	WHERE idusuario='$idusuario'";
		return ejecutarConsulta($sql);

	}
	public function editarPerfil($idusuario, $nombre, $apellidos, $email, $telefono, $imagen,$pass)
	{
		$sql = "UPDATE usuarios SET 
            nombre='$nombre',
			apellidos='$apellidos',
            email='$email', 
            Telefono='$telefono', 
            imagen='$imagen'$pass
            WHERE idusuario='$idusuario'";
		return ejecutarConsulta($sql);
		// echo$sql;
	}
	public function editar_clave($idusuario, $clavehash)
	{
		$sql = "UPDATE usuarios SET password='$clavehash' WHERE idusuario='$idusuario'";
		return ejecutarConsulta($sql);
	}
	public function mostrar_clave($idusuario)
	{
		$sql = "SELECT idusuario, password FROM usuarios WHERE idusuario='$idusuario'";
		return ejecutarConsultaSimpleFila($sql);
	}
	public function desactivar($idusuario)
	{
		$sql = "UPDATE usuarios SET estado='0' WHERE idusuario='$idusuario'";
		return ejecutarConsulta($sql);
	}
	public function activar($idusuario)
	{
		$sql = "UPDATE usuarios SET estado='1' WHERE idusuario='$idusuario'";
		return ejecutarConsulta($sql);
	}

	//metodo para mostrar registros
	public function mostrar($idusuario)
	{
		$sql = "SELECT * FROM usuarios WHERE idusuario='$idusuario'";
		return ejecutarConsultaSimpleFila($sql);
	}

	//listar registros
	public function listar($activo)
	{
		$sql = "SELECT *,u.nombre as doc, tp.nombre as pago FROM usuarios u
				INNER JOIN tpago tp ON tp.idPago = u.idPag $activo;";
		return ejecutarConsulta($sql);
		// echo $sql;
	}

	public function listarEstadoEva()
	{
		$sql = "SELECT eva.estado, eva.iddocente, CONCAT( u.nombre, ' ', u.apellidos) as docente, u.RFC FROM evaluados eva
		INNER JOIN usuarios u ON u.idusuario = eva.iddocente ORDER BY eva.estado DESC
		";
		return ejecutarConsulta($sql);
		// echo $sql;
	}

	public function Docentes()
	{
		$sql = "SELECT * FROM usuarios WHERE estado = 1; ";
		return ejecutarConsulta($sql);
	}

	public function cantidad_usuario()
	{
		$sql = "SELECT count(*) nombre FROM usuarios";
		return ejecutarConsulta($sql);
	}

	//Función para verificar el acceso al sistema
	public function verificar($login, $clave)
	{
		$sql = "SELECT u.codigo_persona,u.idusuario,u.nombre,u.apellidos,u.login,u.idtipousuario,u.iddepartamento,dpt.nombre AS nombreDPT,u.email,u.imagen,u.login, tu.nombre as tipousuario FROM usuarios u INNER JOIN tipousuario tu ON u.idtipousuario=tu.idtipousuario 
		INNER JOIN departamento dpt ON dpt.iddepartamento = u.iddepartamento
		WHERE login='$login' AND password='$clave' AND estado='1'";
		return ejecutarConsulta($sql);
	}

	public function obtenerUsuarioCard($idusuario)
	{
		$sql = "SELECT u.codigo_persona,u.idusuario,u.nombre,u.apellidos,u.login,u.idtipousuario,u.iddepartamento,u.email,u.imagen,u.login, dp.nombre
		FROM usuarios u
		INNER JOIN departamento dp
		ON u.iddepartamento=dp.iddepartamento WHERE u.idusuario = '$idusuario'";

		return ejecutarConsulta($sql);
	}

	public function cursoId($idusuario)
	{
		$sql = "SELECT cu.idcurso, cu.curso, cu.nombrepdf, cu.ruta, cu.idusuario, cu.horassemana, cu.observaciones, ti.nombre as tipocurso
        FROM cursos cu
        INNER JOIN tipocurso ti ON cu.tipocurso = ti.idtipo
        WHERE cu.idusuario = '$idusuario'";

		return ejecutarConsulta($sql);
	}

	function obtenerrfc($idusuario)
	{
		$sql = "SELECT RFC as rfc, nombre, apellidos FROM usuarios WHERE idusuario = '$idusuario';";
		return ejecutarConsulta($sql);
		// echo $sql;
	}

	public function activaCard($idusuario, $clave)
	{
		$sql = "UPDATE usuarios SET `clave` = '$clave' WHERE `idusuario` = '$idusuario'";
		// echo $sql;
		return ejecutarConsulta($sql);
	}

	public function fotoU($idu, $imagen)
	{
		$sql = "UPDATE usuarios SET `imagen` = '$imagen' WHERE idusuario = '$idu';";
		echo $sql;
	}
	public function getM($id)
	{
		$sql = "SELECT * FROM mensajes WHERE idusuario = '$id';";
		return ejecutarConsulta($sql);
	}

	public function estado($id)
	{
		$sql = "SELECT * FROM `evaluados` WHERE `iddocente` = '$id'";
		return ejecutarConsulta($sql);
	}
	public function insertaEstado($id, $estado)
	{
		$sql = "INSERT INTO `evaluados`(`iddocente`, `estado`) VALUES ('$id','$estado')";
		return ejecutarConsulta($sql);
	}

	public function editaEstado($id, $estado)
	{
		$sql = "UPDATE `evaluados` SET `estado`='$estado' WHERE `iddocente`=$id";
		return ejecutarConsulta($sql);
	}

	public function estadoCount()
	{
		$sql = "SELECT count(*) as total  FROM `evaluados`";
		return ejecutarConsulta($sql);
	}

	public function totalDocentes()
	{
		$sql = "SELECT count(*) as total FROM `usuarios` WHERE `estado`='1' AND `idtipousuario`!='1' AND iddepartamento!= '2'";
		return ejecutarConsulta($sql);

	}
}
