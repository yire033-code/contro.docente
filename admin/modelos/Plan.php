<?php
//incluir la conexion de base de datos
require "../config/Conexion.php";
class Plan
{
    //implementamos nuestro constructor
    public function __construct()
    {

    }
    //Función para listar las materias
    function listarPlan()
    {
        $sql = "SELECT `No`, `CLAVE`, `BLOQUE`, `TIPO`, `p_impartidos`, `ASIGNATURA`, `CREDITOS`, `NUCLEO`, `HT`, `HP`, `THORAS`, `SERIACION`, `PLAN`, `LICENCIATURA` FROM `planes`
        WHERE `Estado` = '1';";
        return ejecutarConsulta($sql);
    }
    function listarExtras($idplan)
    {
        $sql = "SELECT dt.idDato, dt.dato, dt.fecha, dt.descripcion, dt.ruta, p.CLAVE, p.ASIGNATURA FROM datosextra dt
                INNER JOIN planes p ON dt.idplan = p.No
                WHERE dt.idplan = '$idplan';";
        return ejecutarConsulta($sql);
    }
    public function select()
    {
        $sql = "SELECT * FROM usuarios WHERE estado = '1'";
        return ejecutarConsulta($sql);
    }
    public function selectP()
    {
        $sql = "SELECT * FROM periodo";
        return ejecutarConsulta($sql);
    }

    function insertar($clave, $bloque, $tipo, $pimpartidos, $asignatura, $creditos, $nucleo, $HT, $HP, $thoras, $seriacion, $Plan, $lic)
    {
        $sql = "INSERT INTO `planes`(`CLAVE`, `BLOQUE`, `TIPO`, `p_impartidos`, `ASIGNATURA`, `CREDITOS`, `NUCLEO`, `HT`, `HP`, `THORAS`, `SERIACION`, 
        `PLAN`, `LICENCIATURA`, `Estado`) 
        VALUES ('$clave','$bloque','$tipo', $pimpartidos,'$asignatura','$creditos','$nucleo','$HT',
        '$HP','$thoras','$seriacion','$Plan','$lic', '1')";
        // echo $sql;
        return ejecutarConsulta($sql);
    }
    function insertarE($dato, $fecha, $descripcionn, $ruta, $idplan)
    {
        $sql = "INSERT INTO `datosextra`(`dato`, `fecha`, `descripcion`, `ruta`, `idplan`) 
        VALUES ('$dato','$fecha','$descripcionn','$ruta','$idplan')";
        // echo $sql;
        return ejecutarConsulta($sql);

    }
    public function obtenerDetallePlan($idPlan)
    {
        $sql = "SELECT * FROM planes WHERE No = '$idPlan'; ";
        return ejecutarConsultaSimpleFila($sql);
    }

    public function editar($clave, $bloque, $tipo, $pimpartidos, $asignatura, $creditos, $nucleo, $HT, $HP, $thoras, $seriacion, $planbd, $lic, $idPlan)
    {
        $sql = "UPDATE `planes` 
                SET `CLAVE`='$clave',`BLOQUE`='$bloque',`TIPO`='$tipo',
                `p_impartidos` = '$pimpartidos', `ASIGNATURA`='$asignatura',`CREDITOS`='$creditos',`NUCLEO`='$nucleo',
                `HT`='$HT',`HP`='$HP',`THORAS`='$thoras',`SERIACION`='$seriacion',
                `PLAN`='$planbd',`LICENCIATURA`='$lic' 
                WHERE `No`='$idPlan';";
        return ejecutarConsulta($sql);
    }
    public function editarExtraSinRuta($dato, $fecha, $descripcionn, $iddato)
    {
        $sql = "UPDATE `datosextra` SET `dato`='$dato',`fecha`='$fecha',`descripcion`='$descripcionn' WHERE `idDato` = '$iddato'";
        return ejecutarConsulta($sql);
    }

    public function editarExtraConPDF($dato, $fecha, $descripcionn, $ruta, $iddato)
    {
        $sql = "UPDATE `datosextra` SET `dato`='$dato',`fecha`='$fecha',`descripcion`='$descripcionn', `ruta` = '$ruta' WHERE `idDato` = '$iddato'";
        return ejecutarConsulta($sql);
    }

    public function eliminar($idPlan)
    {
        $sql = "UPDATE planes SET `Estado` = '0' WHERE No = '$idPlan';";
        return ejecutarConsulta($sql);
    }

    public function eliminarE($idPlan)
    {
        $sql = "DELETE FROM datosextra WHERE idDato = '$idPlan';";
        return ejecutarConsulta($sql);
    }

    public function selectLic()
    {
        $sql = "SELECT * FROM licenciatura";
        return ejecutarConsulta($sql);
    }
    function mostrarE($idE1)
    {
        $sql = "SELECT * FROM `datosextra` WHERE `idDATO` = '$idE1'";
        // echo $sql;
        return ejecutarConsultaSimpleFila($sql);
    }
    function mostrarHoras($id)
    {
        $sql = "SELECT THORAS FROM planes WHERE No = '$id';";
        return ejecutarConsultaSimpleFila($sql);
    }
    function vaciarTabla($plan)
    {
        $sql = "TRUNCATE `control_docente`.`datosextra`;";
        // $sql2 = "ALTER TABLE planes AUTO_INCREMENT = 1;";
        // echo $sql;
        $this->v2($plan);
        return ejecutarConsulta($sql);


    }
    function v1()
    {
        $sql = "TRUNCATE materias;";
        ;
        return ejecutarConsulta($sql);
    }
    function v2($plan)
    {
        $sql = "DELETE FROM planes WHERE plan = '$plan';";
        return ejecutarConsulta($sql);
    }
}
?>