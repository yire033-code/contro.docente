<?php
//incluir la conexion de base de datos
require "../admin/config/Conexion.php";
class Card
{
    //implementamos nuestro constructor
    public function __construct()
    {

    }

    // public function datos($idusuario)
    // {
    //     $sql = "SELECT
    //     u.codigo_persona,
    //     u.idusuario,
    //     u.nombre,
    //     u.apellidos,
    //     u.RFC,
    //     u.login,
    //     u.idtipousuario,
    //     u.iddepartamento,
    //     u.email,
    //     u.imagen,
    //     u.login, -- Duplicate entry, you may want to remove one
    //     dp.nombre AS nombreDp -- Alias for the 'nombre' column in the 'departamento' table
    // FROM
    //     usuarios u
    // INNER JOIN
    //     departamento dp ON u.iddepartamento = dp.iddepartamento
    // WHERE
    //     u.idusuario = '$idusuario';";
    //     return ejecutarConsultaSimpleFila($sql);
    // }
    public function datosu($clave)
    {
        $sql = "SELECT
        u.codigo_persona,
        u.idusuario,
        u.nombre,
        u.apellidos,
        u.RFC,
        u.especialidad,
        u.login,
        u.idtipousuario,
        u.iddepartamento,
        u.email,
        u.imagen,
        u.login, -- Duplicate entry, you may want to remove one
        dp.nombre AS nombreDp -- Alias for the 'nombre' column in the 'departamento' table
    FROM
        usuarios u
    INNER JOIN
        departamento dp ON u.iddepartamento = dp.iddepartamento
    WHERE
        u.clave = '$clave';";
        return ejecutarConsultaSimpleFila($sql);
    }
}