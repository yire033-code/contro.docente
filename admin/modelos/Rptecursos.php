<?php
require_once '../config/Conexion.php';

class Rptecursos
{
    function __construct()
    {

    }

    public function listar()
    {
        $sql = "SELECT cu.idcurso, cu.curso, cu.nombrepdf, cu.ruta, cu.idusuario, cu.horassemana, cu.observaciones, ti.nombre as tipocurso, doc.nombre, doc.apellidos, doc.licenciatura as lic, doc.ultimoGrado, doc.especialidad as espe
        FROM cursos cu
        INNER JOIN tipocurso ti ON cu.tipocurso = ti.idtipo
        INNER JOIN usuarios doc ON cu.idusuario = doc.idusuario";

        return ejecutarConsulta($sql);

    }
}