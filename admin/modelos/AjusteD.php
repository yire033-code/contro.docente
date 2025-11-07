<?php
require_once "../config/Conexion.php";

class AjusteD 
{
    public function __construct()
    {

    }

    public function listar(){
        $sql = "SELECT * FROM config";
        return ejecutarConsulta($sql);
    }
    public function activar($id)
    {
        $sql = "UPDATE config SET estado = '1' WHERE id = '1';";
        // echo $sql;
        return ejecutarConsulta($sql);
    }
    public function desactivar($id)
    {
        $sql = "UPDATE config SET estado = '0' WHERE id = '1';";
        // echo $sql;
        return ejecutarConsulta($sql);
    }
    
}