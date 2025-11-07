<?php
require_once "../config/Conexion.php";

class Mensajes
{
    public function __construct()
    {

    }

    public function listar()
    {
        $sql = "SELECT
    *,
    CONCAT(u.nombre, ' ', u.apellidos) AS nombreU,
    me.estado AS leido
FROM
    `mensajes` me
INNER JOIN usuarios u ON
    u.idusuario = me.idusuario;";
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
    public function agregar($docente, $mensaje, $importancia, $idagrega, $fecha)
    {
        $sql = "INSERT INTO `mensajes`
                    (
                        `idusuariomensaje`, 
                        `textomensaje`, 
                        `estado`, 
                        `fechamensaje`, 
                        `fechacreada`, 
                        `idusuario`, 
                        `importancia`) 
                VALUES 
                    (
                        '$idagrega',
                        '$mensaje',
                        '0',
                        '$fecha',
                        '$fecha',
                        '$docente',
                        '$importancia')";
        return ejecutarConsulta($sql);

    }
    public function sede()
    {
        $sql = "SELECT id, Nombre FROM SEDE";
        return ejecutarConsulta($sql);
    }
}