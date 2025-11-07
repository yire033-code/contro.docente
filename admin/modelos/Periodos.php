<?php
require_once "../config/Conexion.php";

class Periodos 
{
    public function __construct()
    {

    }

    public function listar(){
        $sql = "SELECT p.idperiodo as id, 
                CONCAT(p.nombre, ' - (', se.Nombre,')') as nombrep, 
                p.descripcion as dsc, p.estado as e, p.oficializada FROM periodo p
                INNER JOIN sede se ON se.id = p.escuela;";
        return ejecutarConsulta($sql);
    }
    public function activar($id)
    {
        $sql = "UPDATE periodo SET estado = '1' WHERE idperiodo = '$id';";
        // echo $sql;
        return ejecutarConsulta($sql);
    }
    public function desactivar($id)
    {
        $sql = "UPDATE periodo SET estado = '0' WHERE idperiodo = '$id';";
        // echo $sql;
        return ejecutarConsulta($sql);
    }
    public function agregar($nombre, $dsc, $sede)
    {
        $sql = "INSERT INTO `periodo`(`nombre`, `descripcion`, `escuela`) 
                       VALUES ('$nombre','$dsc', $sede)";
        return ejecutarConsulta($sql);
        
    }
    public function sede()
    {
        $sql = "SELECT id, Nombre FROM SEDE";
        return ejecutarConsulta($sql);
    }
    public function getP()
    {
        $sql = "SELECT
                    p.idperiodo,
                    CONCAT(p.nombre, ' (', se.Nombre, ')') AS Nescuela,
                    p.descripcion,
                    p.estado,
                    p.escuela,
                    p.oficializada
                FROM
                    `periodo` p
                INNER JOIN sede se ON
                    se.id = p.escuela
                WHERE
                    p.estado = 1";
        return ejecutarConsulta($sql);
    }
}