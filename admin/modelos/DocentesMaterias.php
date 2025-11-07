<?php
// Incluir la conexión de base de datos
require "../config/Conexion.php";

class DocentesMaterias
{
    // Implementamos nuestro constructor
    public function __construct()
    {
    }

    public function getDocentes($periodo, $sede)
    {
        $sql = "SELECT
                    DISTINCT(u.idusuario),
                    CONCAT(u.nombre, ' ', u.apellidos) as nombre,
                    p.nombre as periodo,
                    u.ultimoGrado,
                    u.especialidad,
                    u.email,
                    u.rfc
                FROM
                    usuarios u
                INNER JOIN materias mat ON
                    mat.idusuario = u.idusuario
                INNER JOIN periodo p ON
                    p.idperiodo = mat.periodo
                INNER JOIN sede se ON
                    se.id = p.escuela
                WHERE
                    p.estado = '1' 
                AND 
                    p.nombre = '$periodo' 
                AND 
                    se.Nombre = '$sede'";
        return ejecutarConsulta($sql);
    }
}
