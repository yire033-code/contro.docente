<?php
//incluir la conexion de base de datos
require "../config/Conexion.php";
class Plantilla
{


    //implementamos nuestro constructor
    public function __construct()
    {

    }
    public function listar($periodo)
    {
        $sql = "SELECT m.idMateria, m.idusuario AS iddoc, plan.ASIGNATURA as Materia, m.grupo, m.horario, m.sede, m.hora_semana, p.nombre AS periodo, u.nombre as nombre, u.apellidos, u.RFC as rfc, u.ultimoGrado as gradomax, u.especialidad, m.idlicen as lic, m.ht, m.hp
        FROM materias m
        INNER JOIN usuarios u ON u.idusuario = m.idusuario
        INNER JOIN periodo p ON p.idperiodo = m.periodo 
        INNER JOIN planes plan on plan.No = m.Materia
        WHERE m.periodo = '$periodo' ORDER BY `grupo` ASC;";
        // echo $sql;
        return ejecutarConsulta($sql);
    }
    public function listar1($periodo)
    {
        $sql = "SELECT
                    m.idMateria,
                    plan.ASIGNATURA AS Materia,
                    m.grupo,
                    m.horario,
                    m.sede,
                    m.periodo as idp,
                    m.hora_semana,
                    p.nombre AS periodo,
                    u.nombre AS nombre,
                    u.apellidos,
                    u.RFC AS rfc,
                    u.ultimoGrado AS gradomax,
                    u.especialidad,
                    m.idlicen AS lic,
                    u.email,
                    m.idusuario AS iddoc
                FROM
                    materias m
                INNER JOIN usuarios u ON
                    u.idusuario = m.idusuario
                INNER JOIN periodo p ON
                    p.idperiodo = m.periodo
                INNER JOIN planes plan ON
                    plan.No = m.Materia
                WHERE
                    p.nombre = '$periodo'
                ORDER BY
                    m.idMateria ASC;";
        // echo $sql;
        return ejecutarConsulta($sql);
    }

}