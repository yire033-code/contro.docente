<?php
//incluir la conexion de base de datos
require "../config/Conexion.php";
class Busca
{
    //implementamos nuestro constructor
    public function __construct()
    {

    }

    public function listar($valor)
    {
        $sql = 'CALL busca("'.$valor.'")';
        return ejecutarConsulta($sql);
    }
    
}