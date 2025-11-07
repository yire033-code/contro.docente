<?php

require "../config/Conexion.php";
class Materias
{
    
    public function __construct()
    {

    }
    //Función para listar las materias
    function listarMaterias($f)
    {
        $sql = "SELECT m.idMateria, pl.Asignatura AS Materia, m.grupo, m.horario, m.sede, m.periodo as IDP, m.ht, m.hp, m.hora_semana, m.observaciones,
        p.nombre AS periodo, CONCAT(u.nombre, ' ', u.apellidos) as nombre, m.idlicen as lic, m.oficializada as ofi 
        FROM materias m 
        INNER JOIN usuarios u ON u.idusuario = m.idusuario 
        INNER JOIN periodo p ON p.idperiodo = m.periodo
        INNER JOIN planes pl ON pl.No = m.Materia
        WHERE p.estado = '1'
        $f
        ";
        return ejecutarConsulta($sql);
        // echo $sql;
    }
    function listarMateriasi()
    {
        $sql = "SELECT m.idMateria, pl.Asignatura AS Materia, m.grupo, m.horario, m.sede, m.ht, m.hp, m.hora_semana, 
        p.nombre AS periodo, CONCAT(u.nombre, ' ', u.apellidos) as nombre, m.idlicen as lic 
        FROM materias m 
        INNER JOIN usuarios u ON u.idusuario = m.idusuario 
        INNER JOIN periodo p ON p.idperiodo = m.periodo
        INNER JOIN planes pl ON pl.No = m.Materia
        WHERE p.estado = '0'
        
        ;
        ";
        return ejecutarConsulta($sql);

        // echo $sql;
    }
    public function select()
    {
        $sql = "SELECT * FROM usuarios WHERE estado = '1'";
        return ejecutarConsulta($sql);
    }
    public function selectP1()
    {
        $sql = "SELECT * FROM periodo";
        return ejecutarConsulta($sql);
    }
    public function selectP()
    {
        $sql = "SELECT p.idperiodo as id, 
                CONCAT(p.nombre, ' - (', se.Nombre,')') as nombrep, 
                p.descripcion as dsc, p.estado as e FROM periodo p
                INNER JOIN sede se ON se.id = p.escuela
                WHERE p.estado = '1';";
        return ejecutarConsulta($sql);
    }

    public function insertar($materia, $licenciatura, $iddocente, $grupo, $horario, $sede, $periodo, $htm, $hpm, $horaSemana, $idplan)
    {
        $sql = "INSERT INTO `materias`(`idMateria`, `idlicen`, `Materia`, `idusuario`, `grupo`, `horario`, `sede`, `ht`, `hp`, `hora_semana`, `periodo`, `idplan`)
            VALUES (null, '$licenciatura', '$materia', '$iddocente', '$grupo', '$horario', '$sede', '$htm', '$hpm', '$horaSemana', '$periodo', '$materia')";
        // echo $sql;
        
        return ejecutarConsulta($sql);
    }

    public function aDe($idMateria,$materia, $licenciatura, $iddocente, $grupo, $horario, $sede, $periodo, $htm, $hpm, $horaSemana, $idplan)
    {
        $sql = "INSERT INTO `antesdeeditar`(`idOriginal`, `idlicen`, `Materia`, `idusuario`, `grupo`, `horario`, `sede`, `ht`, `hp`, `hora_semana`, `periodo`, `idplan`)
            VALUES ('$idMateria', '$licenciatura', '$materia', '$iddocente', '$grupo', '$horario', '$sede', '$htm', '$hpm', '$horaSemana', '$periodo', '$materia')";
        
        
        return ejecutarConsulta($sql);
    }
    public function selectMatP2($nPlan)
    {
        $sql = "SELECT m.Materia, p.PLAN, m.idplan FROM materias m
                INNER JOIN planes p ON p.No = m.idplan
                WHERE p.PLAN = '$nPlan';";
                // echo $sql;
        return ejecutarConsulta($sql);
    }
    public function selectMatP($nPlan)
    {
        $sql = "SELECT No, CLAVE, ASIGNATURA FROM planes WHERE Estado = '1' AND PLAN = '$nPlan'";
        return ejecutarConsulta($sql);
    }
    public function obtenerDetalleMateria($idMateria)
    {
        $sql = "SELECT mat.idMateria, mat.idlicen, mat.Materia, mat.idusuario, p.nombre as periodo123, CONCAT(user.nombre, ' ', user.apellidos) as docenteFN, mat.grupo, mat.horario, mat.sede, mat.ht, mat.hp, mat.hora_semana, mat.periodo, mat.idplan, pl.PLAN, pl.ASIGNATURA FROM materias mat 
        INNER JOIN planes pl ON pl.No = mat.idplan 
        INNER JOIN usuarios user ON user.idusuario =  mat.idusuario
        INNER JOIN periodo p ON p.idperiodo = mat.periodo
        WHERE idMateria = '$idMateria'; ";
        return ejecutarConsultaSimpleFila($sql);
        // echo $sql;
    }

    public function editar($idMateria, $iddocente, $grupo, $horario, $sede, $periodo, $htm, $hpm, $horaSemana)
    {
        $sql = "UPDATE `materias` SET `idusuario`='$iddocente',`grupo`='$grupo',`horario`='$horario',`sede`='$sede', `ht`='$htm', `hp`='$hpm', `hora_semana` = '$horaSemana', `periodo`='$periodo' WHERE `idMateria` = '$idMateria';";
        // echo $sql;
        return ejecutarConsulta($sql);
    }

    public function eliminar($idMateria)
    {
        $sql = "DELETE FROM `materias` WHERE `idMateria` = '$idMateria'; ";
        return ejecutarConsulta($sql);
    }

    public function selectLic($plan)
    {
        $sql = "SELECT LICENCIATURA AS lic, No FROM planes WHERE `No` = '$plan'";
        echo $sql;
        return ejecutarConsulta($sql);
    }

    public function consultarPlanes2()
    {
        $sql = "SELECT DISTINCT `PLAN` AS nombre, No FROM `planes`";
        return ejecutarConsulta($sql);
    }
    public function consultarPlanes()
    {
        $sql = "SELECT DISTINCT `PLAN` AS nombre FROM `planes` WHERE `Estado` = '1'";
        return ejecutarConsulta($sql);
    }
    //Ejecutar consulta sql y retornar resultados
    public function verMateriasDocente($iddoc123)
    {
        $sql = "SELECT  mat.idusuario, mat.idlicen, pr.nombre AS periodo, mat.horario, pr.estado, pl.ASIGNATURA, mat.grupo FROM materias mat
                INNER JOIN planes pl ON pl.No = mat.Materia
                INNER JOIN periodo pr ON pr.idperiodo = mat.periodo
                WHERE mat.idusuario = '$iddoc123' AND pr.estado = '1';";
        // echo $sql;
        return ejecutarConsulta($sql);
    }
    public function named($idConcluidos)
    {
        $sql = "SELECT CONCAT(u.nombre, ' ', u.apellidos) AS nombre FROM usuarios u WHERE u.idusuario = '$idConcluidos';";
        // echo $sql;
        return ejecutarConsultaSimpleFila($sql);
    }

    public function oficializar($idMat)
    {
        $sql = "UPDATE `materias` SET `oficializada`= '1' WHERE `periodo` = '$idMat';";
        return ejecutarConsulta($sql);
    }
    public function oficializarPeriodo($id)
    {
        $sql = "UPDATE `periodo` SET `oficializada`= '1' WHERE `idperiodo` = '$id';";
        return ejecutarConsulta($sql);
    }

    public function guardarHistorial($idMateria, $usuario, $fecha, $motivo)
    {
        $sql = "INSERT INTO `cambios`(
                    `idRegistro`, 
                    `idUsuario`, 
                    `fecha`, 
                    `motivoCambio`) 
                VALUES (
                    '$idMateria',
                    '$usuario',
                    '$fecha',
                    '$motivo')";
        return ejecutarConsulta($sql);
    }

    public function checkOficial($idMat)
    {
        $sql = "SELECT `oficializada` FROM `materias` WHERE `idMateria` = $idMat";
        return ejecutarConsulta($sql);
    }
}