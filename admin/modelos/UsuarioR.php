<?php
//incluir la conexion de base de datos
require "../config/Conexion.php";
class UsuarioR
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
		$sql = "INSERT INTO usuarios (nombre,apellidos,licenciatura,ultimoGrado,especialidad,Telefono,RFC,login,clave,iddepartamento,idtipousuario,email,password,imagen,estado,fechacreado,usuariocreado,codigo_persona) VALUES ('$nombre','$apellidos','$licenciatura','$ultimoGrado','$especialidad','$telefono','$rfc','$login','$clave','$iddepartamento','$idtipousuario','$email','$clavehash','$imagen','1','$fechacreado','$usuariocreado','$codigo_persona')";
		return ejecutarConsulta($sql);
		// echo $sql;
	}

	public function editar($idusuario, $nombre, $apellidos, $licenciatura, $ultimoGrado, $especialidad, $telefono, $rfc, $login, $clave, $iddepartamento, $idtipousuario, $email, $imagen, $usuariocreado, $codigo_persona)
	{
		$sql = "UPDATE usuarios SET nombre='$nombre',apellidos='$apellidos',licenciatura='$licenciatura',ultimoGrado='$ultimoGrado',especialidad='$especialidad',Telefono='$telefono',RFC='$rfc',login='$login',clave='$clave',iddepartamento='$iddepartamento',idtipousuario='$idtipousuario',email='$email',imagen='$imagen' ,usuariocreado='$usuariocreado',codigo_persona='$codigo_persona'    
	WHERE idusuario='$idusuario'";
		return ejecutarConsulta($sql);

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
	public function listar()
	{
		$sql = "SELECT *, tp.nombre as pago FROM usuarios
				INNER JOIN tpago tp ON tp.idPago = `idPag`;";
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
		$sql = "SELECT u.codigo_persona,u.idusuario,u.nombre,u.apellidos,u.login,u.idtipousuario,u.iddepartamento,u.email,u.imagen,u.login, tu.nombre as tipousuario FROM usuarios u INNER JOIN tipousuario tu ON u.idtipousuario=tu.idtipousuario WHERE login='$login' AND password='$clave' AND estado='1'";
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

	public function getRFC($fn)
	{
		$sql = "SELECT * FROM materias WHERE idlicen = '$fn'";
		return ejecutarConsulta($sql);
	}
}
