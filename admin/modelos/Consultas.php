<?php
require_once "../config/Conexion.php";

class Consultas 
{
    public function __construct()
    {

    }

    public function cat1($id)
    {
        $sql = "SELECT
                    c1.`inC`,
                    c1.`idCat`,
                    c.numCat AS num,
                    c.nombreCat AS categoria,
                    c1.`iddoc`,
                    u.nombre,
                    u.apellidos,
                    c1.`titulo`,
                    c1.`cedula`,
                    c1.`edad`,
                    c1.`nacionalidad`,
                    c1.`curp`,
                    c1.`calle`,
                    c1.`num`,
                    c1.`colonia`,
                    c1.`delegacion`,
                    c1.`entidad`,
                    c1.`cp`,
                    c1.`tel1`,
                    c1.`tel2`,
                    c1.`email`
                FROM
                    `cat1` c1
                INNER JOIN categorias c ON
                    c.idcategoria = c1.idCat
                INNER JOIN usuarios u ON
                    u.idusuario = c1.iddoc
                WHERE
                    c1.`iddoc` = '$id'";
        return ejecutarConsulta($sql);
    }
}