<?php 
//incluir la conexion de base de datos
require "../admin/config/Conexion.php";
class Asistencia{


	//implementamos nuestro constructor
public function __construct(){

}



public function lastID($codigo_persona)
{
	$sql = "SELECT MAX(`idasistencia`) FROM asistencia WHERE (`codigo_persona`) = '$codigo_persona';";
	return ejecutarConsulta($sql);
}

public function loadInfo($id)
{
	$sql = "SELECT * FROM asistencia WHERE `idasistencia` = '$id';";
	return ejecutarConsulta($sql);
}

public function verificarcodigo_persona($codigo_persona){
 	$sql = "SELECT * FROM usuarios WHERE codigo_persona='$codigo_persona'";
	return ejecutarConsultaSimpleFila($sql);
}

public function seleccionarcodigo_persona($codigo_persona){
    $sql = "SELECT * FROM asistencia WHERE codigo_persona = '$codigo_persona'";
	return ejecutarConsulta($sql);
}
public function seleccionarcodigo_persona1($codigo_persona){
    $sql = "SELECT * FROM usuarios a WHERE a.codigo_persona = '$codigo_persona'";
	return ejecutarConsulta($sql);
}

public function registrar_entrada($codigo_persona,$tipo,$clase,$grupo){
	date_default_timezone_set('America/Mexico_City');
	$fecha = date("Y-m-d");
	$hora = date("H:i:s");
    $sql = "INSERT INTO asistencia (codigo_persona,  tipo, fecha, `Tema`, Grupo) VALUES ('$codigo_persona', '$tipo', '$fecha', '$clase', '$grupo')";
	return ejecutarConsulta($sql);
}

public function registrar_salida($codigo_persona,$tipo,$clase,$grupo){
	date_default_timezone_set('America/Mexico_City');
	$fecha = date("Y-m-d");
	$hora = date("H:i:s");
    $sql = "INSERT INTO asistencia (codigo_persona,  tipo, fecha, `Tema`, Grupo) VALUES ('$codigo_persona', '$tipo', '$fecha', '$clase', '$grupo')";
	return ejecutarConsulta($sql);
}



//listar registros
public function listar(){
	$sql="SELECT * FROM asistencia";
	return ejecutarConsulta($sql);
}


}

