<?php
//incluir la conexion de base de datos
require "../config/Conexion.php";
class Vaciar
{
	//implementamos nuestro constructor
	public function __construct()
	{

	}

    //Funcion Para Truncar o vaciar la taba `Materias`
    public function limpiarTabla()
    {
        $sql = "TRUNCATE materias";
        return ejecutarConsulta($sql);
    }
    public function limpiarTabla2U()
    {
        $sql = "DELETE FROM usuarios WHERE idtipousuario != '1'";
        return ejecutarConsulta($sql);
    }
    function limpiarDisp()
    {
        $sql = "TRUNCATE disponibilidad;";
        return ejecutarConsulta($sql);
    }
    
}