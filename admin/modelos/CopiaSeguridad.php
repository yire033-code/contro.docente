<?php
//incluir la conexion de base de datos
require "../config/Conexion.php";
class CopiaSeguridad
{
    //implementamos nuestro constructor
    public function __construct()
    {

    }

    public function select()
    {
        $sql = "SELECT * FROM usuarios WHERE iddepartamento = '1' AND estado = '1'; ";
        return ejecutarConsulta($sql);
    }
    function listarMaterias($iddocente)
    {
        $sql = "SELECT m.idMateria, m.Materia, m.grupo, m.idusuario, m.horario, m.sede, m.hora_semana, m.periodo, u.nombre as nombre
        FROM materias m
        INNER JOIN usuarios u ON u.idusuario = m.idusuario WHERE m.idusuario = '".$iddocente."'";

        
        return ejecutarConsulta($sql);
    }
    public function listarMaterias2()
    {
        $sql = "SELECT m.idMateria, m.Materia, m.grupo, m.horario, m.sede, m.hora_semana, m.periodo, u.nombre as nombre
        FROM materias m
        INNER JOIN usuarios u ON u.idusuario = m.idusuario;
        ";
        return ejecutarConsulta($sql);
    }
}