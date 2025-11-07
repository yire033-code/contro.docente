<?php
//incluir la conexion de base de datos
require "../config/Conexion.php";
class Curso
{
    //implementamos nuestro constructor
    public function __construct()
    {

    }
    //Función para listar los cursos
    public function listar($idusuario)
    {
        $sql = "SELECT cu.idcurso, cu.curso, cu.nombrepdf, cu.ruta, cu.idusuario, cu.horassemana, cu.observaciones, ti.nombre as tipocurso
        FROM cursos cu
        INNER JOIN tipocurso ti ON cu.tipocurso = ti.idtipo
        WHERE cu.idusuario = '$idusuario'";

        return ejecutarConsulta($sql);
    }
    //Función para cargar los tipos de cursos disponibles
    public function select()
    {
        $sql = "SELECT * FROM tipocurso";
        return ejecutarConsulta($sql);
    }
    //Obtener cursos
    public function selectpdf()
    {
        $sql = "SELECT * FROM cursos WHERE idusuario = '".$_SESSION['idusuario']."' ";
        return ejecutarConsulta($sql);
    }
    //Funcion para guardar los cursos
    public function insertar($idTipo, $idusuario, $curso, $horaSemana, $observaciones, $name, $carpeta, $ruta)
    {
        $sql = "INSERT INTO `cursos`(`tipocurso`, `idusuario`,`curso`, `horassemana`, `observaciones`, `nombrepdf`, `carpeta`, `ruta`) 
        VALUES ('$idTipo','$idusuario','$curso','$horaSemana','$observaciones','$name', '$carpeta', '$ruta')";
        // echo $name;
        // echo $ruta;
        //echo $sql;
        return ejecutarConsulta($sql);
    }
    //Guardar el pdf
    public function pdf($nombrep, $contenidoPDF)
    {
        $sql = "INSERT INTO `files`(`id`, `nombre`, `url`) VALUES (null,'$nombrep','$contenidoPDF')";
        // echo $sql;
        return ejecutarConsulta($sql);
        
    }
    //Obtener la ruta del archivo
    public function ruta($idcurso1)
    {
        $sql = "SELECT cu.carpeta, cu.nombrepdf FROM cursos cu WHERE cu.idcurso = '$idcurso1';";
        // echo $sql;
        return ejecutarConsultaSimpleFila($sql);
    }
    //obtener detalles del curso
    public function detalle($idcurso1)
    {
        $sql = "SELECT * FROM cursos cu WHERE cu.idcurso = '$idcurso1';";
        // echo $sql;
        return ejecutarConsultaSimpleFila($sql);
    }
    //Actualizar datos de los cursos
    public function editar($idcurso, $idTipo, $idusuario, $curso, $horaSemana, $observaciones, $name, $carpeta, $ruta)
    {
        $sql = "UPDATE `cursos` SET `tipocurso`='$idTipo',`idusuario`='$idusuario',`curso`='$curso',`horassemana`='$horaSemana',`observaciones`='observaciones',`nombrepdf`='$name',`carpeta`='$carpeta',`ruta`='$ruta' WHERE idcurso = '$idcurso';";
        return ejecutarConsulta($sql);
    }
    public function editar2($idcurso, $idTipo, $idusuario, $curso, $horaSemana, $observaciones)
    {
        $sql = "UPDATE `cursos` SET `tipocurso`='$idTipo',`idusuario`='$idusuario',`curso`='$curso',`horassemana`='$horaSemana',`observaciones`='observaciones' WHERE idcurso = '$idcurso';";
        return ejecutarConsulta($sql);
    }
    public function eliminar($idcurso1)
    {
        $sql = "DELETE FROM `cursos` WHERE `idcurso`= '$idcurso1'";
        return ejecutarConsulta($sql);
    }


}