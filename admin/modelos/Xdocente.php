<?php
//incluir la conexion de base de datos
require "../config/Conexion.php";
class Xdocente
{


    //implementamos nuestro constructor
    public function __construct()
    {

    }
    public function listarInicial()
    {
        //WHERE mat.idusuario = '2' and p.estado = '1'; 
        $sql = "SELECT p.nombre as periodo, p.estado, mat.idlicen, 
        CONCAT(U.nombre, ' ', u.apellidos) as docente, 
        u.idusuario, mat.grupo, mat.horario 
        FROM materias mat 
        INNER JOIN periodo p ON p.idperiodo = mat.periodo 
        INNER JOIN usuarios u ON u.idusuario = mat.idusuario";
        return ejecutarConsulta($sql);
    }
    public function selectDoc()
    {
        $sql = "SELECT idusuario, CONCAT(nombre, ' ', apellidos) as nombre
        FROM usuarios";
        return ejecutarConsulta($sql);
    }

    public function listaDocente($id)
    {
        $sql = "SELECT p.nombre as periodo, p.estado, mat.idlicen, 
        CONCAT(U.nombre, ' ', u.apellidos) as docente, 
        u.idusuario, mat.grupo, mat.horario 
        FROM materias mat 
        INNER JOIN periodo p ON p.idperiodo = mat.periodo 
        INNER JOIN usuarios u ON u.idusuario = mat.idusuario
        WHERE mat.idusuario = '$id' and p.estado = '1'; 
        ";
        return ejecutarConsulta($sql);
    }
    public function listaDocenteTodo($id)
    {
        $sql = "SELECT p.nombre as periodo, p.estado, mat.idlicen, 
        CONCAT(U.nombre, ' ', u.apellidos) as docente, 
        u.idusuario, mat.grupo, mat.horario 
        FROM materias mat 
        INNER JOIN periodo p ON p.idperiodo = mat.periodo 
        INNER JOIN usuarios u ON u.idusuario = mat.idusuario
        WHERE mat.idusuario = '$id'; 
        ";
        return ejecutarConsulta($sql);
    }

}