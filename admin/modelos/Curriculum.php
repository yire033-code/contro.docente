<?php
//incluir la conexion de base de datos
require "../config/Conexion.php";
class Curriculum
{


    //implementamos nuestro constructor
    public function __construct()
    {

    }

    //listar los registros con el num de categoria y id docente deceados
    function listarCat($numCat, $iddoc)
    {
        $sql = "SELECT C.inC, CAT.nombreCat, U.apellidos, U.nombre, U.ultimoGrado, C.cedula, C.edad, C.nacionalidad, C.curp, C.calle,
        CASE 
        WHEN C.num = '0' THEN 'S/N'
        ELSE C.num
        END AS num, C.colonia, C.delegacion, C.entidad, C.cp, C.tel1 AS FIJO, C.tel2 AS MOVIL, C.`email` AS correo FROM `cat1` C
        INNER JOIN categorias CAT ON C.idCat = CAT.idcategoria
        INNER JOIN usuarios U ON C.iddoc = U.idusuario
        WHERE C.`idCat` = '$numCat' AND `iddoc` = '$iddoc';";
        return ejecutarConsulta($sql);
    }
    function listarCat2($numCat, $iddoc)
    {
        $sql = "SELECT CA.idcat2, CAT.nombreCat, CA.iddoc, CA.nivelEducativo, CA.institucion, CONCAT('Desde ',CA.inicio, ' hasta ', CA.fin) AS periodo, CA.estatus, CA.ruta_probatorio AS ruta FROM `cat2` CA
                INNER JOIN categorias CAT ON CA.idcat = CAT.idcategoria
                WHERE `idcat` = '$numCat' AND `iddoc` = '$iddoc'";

        return ejecutarConsulta($sql);
    }
    function listarCat3($numcat, $iddoc)
    {
        $sql = "SELECT CA.idc, CA.iddoc,CAT.nombreCat AS categoria,CA.certificacion, CA.institucion, CONCAT('Desde ',CA.inicio, ' hasta ', CA.fin) AS periodo, CA.ruta FROM `cat3` CA
        INNER JOIN categorias CAT ON CA.idcat = CAT.idcategoria
        WHERE CA.idcat = '$numcat' AND CA.iddoc = '$iddoc';";
        return ejecutarConsulta($sql);
    }
    function listarCat4($numcat, $iddoc)
    {
        $sql =
            "SELECT C4.idc, CAT.nombreCat, C4.organismo, C4.cargo, CONCAT('desde ', C4.inicio, ' hasta ', C4.fin) AS periodo, C4.ruta from cat4 C4
        INNER JOIN categorias CAT ON C4.idCat = CAT.idcategoria
        WHERE C4.iddoc = '$iddoc';";
        return ejecutarConsulta($sql);
        // echo $sql;
    }
    function listarCat5($iddocente)
    {
        $sql = "SELECT C5.idc, CAT.nombreCat, C5.iddoc, C5.nombre, C5.institucion, C5.fecha, C5.`valor curricular` AS valor, C5.ruta FROM cat5 C5
        INNER JOIN categorias CAT on C5.idcat = CAT.idcategoria 
        WHERE C5.iddoc = '$iddocente';";
        return ejecutarConsulta($sql);
    }
    function listarCat6($iddocente)
    {
        $sql = "SELECT C6.idc, CAT.nombreCat, C6.nestudios as nombre, C6.institucion, C6.fecha, CONCAT(C6.valor,' hora (s)') AS valor FROM cat6 C6
        INNER JOIN categorias CAT ON CAT.idcategoria = C6.idcat WHERE `iddoc` = '$iddocente';";
        return ejecutarConsulta($sql);
    }
    function listarCat7($iddocente)
    {
        $sql = "SELECT C7.idc, CAT.nombreCat, C7.iddoc, C7.puesto, C7.funciones, C7.institucion, CONCAT('DESDE ', C7.inicio, ' HASTA ', C7.fin) AS periodo, C7.ruta FROM cat7 C7
        INNER JOIN categorias CAT on CAT.idcategoria = C7.idcat WHERE C7.iddoc = '$iddocente';";
        return ejecutarConsulta($sql);
    }
    function listarCat8($iddocente)
    {
        $sql = "SELECT C8.idc, CAT.nombreCat, C8.iddoc, C8.nAsignatura, C8.institucion, C8.lic, CONCAT('DESDE ', C8.inicio, ' HASTA ', C8.fin) AS periodo, C8.ruta FROM cat8 C8
        INNER JOIN categorias CAT ON CAT.idcategoria = C8.idcat WHERE C8.iddoc = '$iddocente';";
        return ejecutarConsulta($sql);
    }
    function listarCat9($iddocente)
    {
        $sql = "SELECT C9.idc, CAT.nombreCat AS cat, C9.iddoc, C9.evento, C9.modalidad, C9.lugar, C9.fecha, C9.ruta FROM cat9 C9
        INNER JOIN categorias CAT on CAT.idcategoria = C9.idcat WHERE C9.iddoc = '$iddocente';";
        return ejecutarConsulta($sql);
    }
    function listarCat10($iddocente)
    {
        $sql = "SELECT C10.idc, cat.nombreCat as cat, C10.iddoc, C10.nombre, C10.institucion, CONCAT('Desde: ',C10.inicio, ' hasta: ', C10.fin,', ',C10.horas, ' horas ') AS Fecha 
        FROM cat10 C10
        INNER JOIN categorias cat ON cat.idcategoria = C10.idcat
        INNER JOIN usuarios u ON u.idusuario = C10.iddoc
        WHERE C10.iddoc = '$iddocente';";
        // echo $sql;
        return ejecutarConsulta($sql);
    }
    function listarCat11($id)
    {
        $sql = "SELECT C11.idc, CA.nombreCat AS cat, C11.iddoc, C11.nombre, C11.evento, C11.modalidad, C11.fecha, C11.ruta FROM cat11 C11
                INNER JOIN categorias CA ON CA.idcategoria = C11.idcat
                INNER JOIN usuarios u ON u.idusuario = C11.iddoc
                WHERE C11.iddoc = '$id';";
        return ejecutarConsulta($sql);
    }
    function listarCat12($id)
    {
        $sql = "SELECT C12.idc, CA.nombreCat as cat, C12.nombre, C12.publicadoen as publicado, 
                DATE_FORMAT(C12.fecha, '%Y') AS fecha, C12.ruta FROM cat12 C12
                INNER JOIN categorias CA ON CA.idcategoria = C12.idCurso
                INNER JOIN usuarios U ON U.idusuario = C12.iddoc
                WHERE C12.iddoc = '$id';";
        // echo $sql;
        return ejecutarConsulta($sql);

    }
    function listarCat13($id)
    {
        $sql = "SELECT C13.idc, CAT.nombreCat as cat, C13.iddoc, C13.nAlumno, C13.nTrabajo, 
                UPPER(DATE_FORMAT(C13.fecha, '%M %Y')) AS mesA, C13.ruta FROM cat13 C13
                INNER JOIN categorias CAT on CAT.idcategoria = C13.idCat WHERE C13.iddoc = '$id';";
        return ejecutarConsulta($sql);
        // echo $sql;
    }
    function listarCat14($id)
    {
        $sql = "SELECT C14.idc, CAT.nombreCat as cat, C14.iddoc, C14.nAlumno, C14.nTrabajo, 
                UPPER(DATE_FORMAT(C14.fecha, '%M %Y')) AS mesA, C14.ruta FROM cat14 C14
                INNER JOIN categorias CAT on CAT.idcategoria = C14.idCat WHERE C14.iddoc = '$id';";
        return ejecutarConsulta($sql);
    }
    function listarCat15($id)
    {
        $sql = "SELECT C15.idc, CAT.nombreCat as cat, C15.institucion, DATE_FORMAT(C15.AÑO, '%Y') AS año, 
        C15.funcion, C15.ruta FROM cat15 C15 
        INNER JOIN categorias CAT ON C15.idcat = CAT.idcategoria 
        WHERE iddoc = '$id';
";
        return ejecutarConsulta($sql);
    }

    function listarCat17($id)
    {
        $sql = "SELECT c16.idc, c16.idcat,c16.iddoc, CONCAT(u.nombre, ' ', u.apellidos) AS nDoc, cat.numCat, cat.nombreCat as cat, c16.Nombre_Del_Documento, c16.ruta FROM `cat16` c16
                INNER JOIN usuarios u ON u.idusuario = c16.iddoc
                INNER JOIN categorias cat ON cat.idcategoria = c16.idcat 
                WHERE iddoc = '$id';";
        return ejecutarConsulta($sql);
    }
    //Funcion para obtener nombres de los docentes
    function obtenerDetalleDocente($idDocenteC1)
    {
        $sql = "SELECT * FROM usuarios WHERE idusuario = '$idDocenteC1';";
        return ejecutarConsulta($sql);
        // echo $sql;
    }
    //Funcion Para obtener detalles de la categoria
    function MostrarCat1($idCat1)
    {
        $sql = "SELECT `inC`, `idCat`, `iddoc`, `titulo`, `cedula`, `edad`, `nacionalidad`, `curp`, `calle`, `num`, `colonia`, `delegacion`, `entidad`, `cp`, `tel1`, `tel2`, `email` as mail FROM `cat1` WHERE inC = '$idCat1';";
        return ejecutarConsulta($sql);
        // echo $sql;
    }
    function MostrarCat3($idCat3)
    {
        $sql = "SELECT * FROM cat3 WHERE idc = '$idCat3';";
        return ejecutarConsultaSimpleFila($sql);
        // echo $sql;
    }
    function MostrarCat4($idCat4)
    {
        $sql = "SELECT * FROM cat4 WHERE idc = '$idCat4';";
        return ejecutarConsultaSimpleFila($sql);
        // echo $sql;
    }
    function MostrarCat5($idCat5)
    {
        $sql = "SELECT `idc`, `idcat`, `iddoc`, `nombre`, `institucion`, `fecha`, `valor curricular` AS valor, `ruta` FROM `cat5` WHERE idc = '$idCat5';";
        return ejecutarConsultaSimpleFila($sql);
        // echo $sql;
    }
    function MostrarCat6($idCat6)
    {
        $sql = "SELECT `idc`, `idcat`, `iddoc`, `nestudios`, `institucion`, `fecha`, `valor`, `ruta` FROM `cat6`  WHERE idc = '$idCat6';";
        return ejecutarConsultaSimpleFila($sql);
        // echo $sql;
    }
    function MostrarCat7($idCat7)
    {
        $sql = "SELECT `idc`, `idcat`, `iddoc`, `puesto`, `funciones`, `institucion`, `inicio`, `fin`, `ruta` FROM `cat7`  WHERE idc = '$idCat7';";
        return ejecutarConsultaSimpleFila($sql);
        // echo $sql;
    }
    function MostrarCat8($idCat8)
    {
        $sql = "SELECT `idc`, `idcat`, `iddoc`, `nAsignatura` as na, `institucion`, `lic`, `inicio`, `fin`, `ruta`
        FROM `cat8` WHERE idc = '$idCat8';";
        return ejecutarConsultaSimpleFila($sql);
        // echo $sql;
    }
    function MostrarCat9($idCat9)
    {
        $sql = "SELECT `idc`, `idcat`, `iddoc`, `evento`, `modalidad`, `lugar`, `fecha`, `ruta` FROM `cat9` WHERE `idc` = '$idCat9';";
        return ejecutarConsultaSimpleFila($sql);
        // echo $sql;
    }
    function MostrarCat10($idCat10)
    {
        $sql = "SELECT `idc`, `idcat`, `iddoc`, `nombre`, `institucion`, `inicio`, `fin`, `horas`, `ruta` FROM `cat10` WHERE `idc` = '$idCat10';";
        return ejecutarConsultaSimpleFila($sql);
        // echo $sql;
    }
    function MostrarCat11($idCat11)
    {
        $sql = "SELECT `idc`, `idcat`, `iddoc`, `nombre`, `evento`, `modalidad`, `fecha`, `ruta` FROM `cat11` WHERE `idc` = '$idCat11';";
        return ejecutarConsultaSimpleFila($sql);
        // echo $sql;
    }
    function MostrarCat12($idCat12)
    {
        $sql = "SELECT `idc`, `idCurso`, `iddoc`, `nombre`, `publicadoen`, `fecha`, `ruta` FROM `cat12` WHERE `idc` = '$idCat12';";
        return ejecutarConsultaSimpleFila($sql);
        // echo $sql;
    }
    function MostrarCat13($idCat13)
    {
        $sql = "SELECT `idc`, `idCat`, `iddoc`, `nAlumno`, `nTrabajo`, `fecha`, `ruta` FROM `cat13` WHERE `idc` = '$idCat13';";
        return ejecutarConsultaSimpleFila($sql);
        // echo $sql;
    }
    function MostrarCat14($idCat14)
    {
        $sql = "SELECT `idc`, `idCat`, `iddoc`, `nAlumno`, `nTrabajo`, `fecha`, `ruta` FROM `cat14` WHERE `idc` = '$idCat14';";
        return ejecutarConsultaSimpleFila($sql);
        // echo $sql;
    }
    function MostrarCat15($idCat15)
    {
        $sql = "SELECT `idc`, `idcat`, `iddoc`, `institucion`, `año`, `funcion`, `ruta` FROM `cat15` WHERE `idc` = '$idCat15';";
        return ejecutarConsultaSimpleFila($sql);
        // echo $sql;
    }

    function MostrarCat17($idCat17)
    {
        $sql = "SELECT `idc`, `idcat`, `iddoc`, `Nombre_Del_Documento`, `ruta` FROM `cat16` WHERE `idc` = '$idCat17';";
        return ejecutarConsultaSimpleFila($sql);
        // echo $sql;
    }
    //Funcion para insertar datos en la categoria 1
    function insertaC1($iddocente, $titulo, $cedula, $edad, $nacionalidad, $curp, $calle, $num, $colonia, $delegacion, $entidad, $cp, $tel1, $tel2, $correo)
    {
        $sql = "INSERT INTO `cat1`(`idCat`, `iddoc`, `titulo`, `cedula`, `edad`, `nacionalidad`, 
        `curp`, `calle`, `num`, `colonia`, `delegacion`, `entidad`, `cp`, `tel1`, `tel2`, `email`) 
        VALUES ('1','$iddocente','$titulo','$cedula','$edad','$nacionalidad','$curp',
        '$calle','$num','$colonia','$delegacion','$entidad','$cp','$tel1','$tel2','$correo')";
        return ejecutarConsulta($sql);
        // echo $sql;
    }
    function editarC1($idc1, $titulo, $cedula, $edad, $nacionalidad, $curp, $calle, $num, $colonia, $delegacion, $entidad, $cp, $tel1, $tel2, $correo)
    {
        $sql = "UPDATE `cat1`
        SET `titulo`='$titulo',`cedula`='$cedula',`edad`='$edad',`nacionalidad`='$nacionalidad',
        `curp`='$curp',`calle`='$calle',`num`='$num',`colonia`='$colonia',`delegacion`='$delegacion',
        `entidad`='$entidad',`cp`='$cp',`tel1`='$tel1',`tel2`='$tel2',`email`='$correo' WHERE `inC` = '$idc1'";
        // echo $sql;
        return ejecutarConsulta($sql);
    }
    function EliminarC1($idc1)
    {
        $sql = "DELETE FROM cat1 WHERE inC = '$idc1'; ";
        // echo $sql;
        return ejecutarConsulta($sql);
    }
    function EliminarC2($idc2)
    {
        $sql = "DELETE FROM cat2 WHERE idcat2 = '$idc2'; ";
        // echo $sql;
        return ejecutarConsulta($sql);
    }
    function EliminarC3($idc3)
    {
        $sql = "DELETE FROM cat3 WHERE idc = '$idc3'; ";
        // echo $sql;
        return ejecutarConsulta($sql);
    }
    function EliminarC4($idc4)
    {
        $sql = "DELETE FROM cat4 WHERE idc = '$idc4'; ";
        echo $sql;
        return ejecutarConsulta($sql);
    }
    function EliminarC5($idc4)
    {
        $sql = "DELETE FROM cat5 WHERE idc = '$idc4'; ";
        // echo $sql;
        return ejecutarConsulta($sql);
    }
    function EliminarC6($idc4)
    {
        $sql = "DELETE FROM cat6 WHERE idc = '$idc4'; ";
        // echo $sql;
        return ejecutarConsulta($sql);
    }
    function EliminarC7($idc4)
    {
        $sql = "DELETE FROM cat7 WHERE idc = '$idc4'; ";
        // echo $sql;
        return ejecutarConsulta($sql);
    }
    function EliminarC8($idc4)
    {
        $sql = "DELETE FROM cat8 WHERE idc = '$idc4'; ";
        // echo $sql;
        return ejecutarConsulta($sql);
    }
    function EliminarC9($idc4)
    {
        $sql = "DELETE FROM cat9 WHERE idc = '$idc4'; ";
        // echo $sql;
        return ejecutarConsulta($sql);
    }
    function EliminarC10($idc4)
    {
        $sql = "DELETE FROM cat10 WHERE idc = '$idc4'; ";
        // echo $sql;
        return ejecutarConsulta($sql);
    }
    function EliminarC11($idc4)
    {
        $sql = "DELETE FROM cat11 WHERE idc = '$idc4'; ";
        // echo $sql;
        return ejecutarConsulta($sql);
    }
    function EliminarC12($idc4)
    {
        $sql = "DELETE FROM cat12 WHERE idc = '$idc4'; ";
        // echo $sql;
        return ejecutarConsulta($sql);
    }
    function EliminarC13($idc4)
    {
        $sql = "DELETE FROM cat13 WHERE idc = '$idc4'; ";
        // echo $sql;
        return ejecutarConsulta($sql);
    }
    function EliminarC14($idc4)
    {
        $sql = "DELETE FROM cat14 WHERE idc = '$idc4'; ";
        // echo $sql;
        return ejecutarConsulta($sql);
    }
    function EliminarC15($idc4)
    {
        $sql = "DELETE FROM cat15 WHERE idc = '$idc4'; ";
        // echo $sql;
        return ejecutarConsulta($sql);
    }
    function EliminarC17($idc4)
    {
        $sql = "DELETE FROM cat16 WHERE idc = '$idc4'; ";
        // echo $sql;
        return ejecutarConsulta($sql);
    }
    //Funcion para insertar datos en la categoria uno
    function insertarC2($iddocente, $nivelE, $institucionE, $finicio, $ffin, $estatus, $ruta)
    {
        $sql = "INSERT INTO `cat2`(`idcat`, `iddoc`, `nivelEducativo`, `institucion`, `inicio`, `fin`, `estatus`, `ruta_probatorio`) 
                VALUES ('2','$iddocente','$nivelE','$institucionE','$finicio','$ffin','$estatus','$ruta')";
        return ejecutarConsulta($sql);
        // echo $sql;
    }
    function obtenerruta2($idcat)
    {
        $sql = "SELECT ruta_probatorio FROM `cat2` WHERE idcat2 = '$idcat' ";
        return ejecutarConsulta($sql);
        // echo $sql;
    }
    function obtenerruta3($idcat)
    {
        $sql = "SELECT ruta FROM `cat3` WHERE idc = '$idcat' ";
        return ejecutarConsultaSimpleFila($sql);
        // echo $sql;
    }
    function obtenerruta4($idcat)
    {
        $sql = "SELECT ruta FROM `cat4` WHERE idc = '$idcat' ";
        return ejecutarConsultaSimpleFila($sql);
        // echo $sql;
    }
    function obtenerruta5($idcat)
    {
        $sql = "SELECT ruta FROM `cat5` WHERE idc = '$idcat' ";
        return ejecutarConsultaSimpleFila($sql);
        // echo $sql;
    }
    function obtenerruta6($idcat)
    {
        $sql = "SELECT ruta FROM `cat6` WHERE idc = '$idcat' ";
        return ejecutarConsultaSimpleFila($sql);
        // echo $sql;
    }
    function obtenerruta7($idcat)
    {
        $sql = "SELECT ruta FROM `cat7` WHERE idc = '$idcat' ";
        return ejecutarConsultaSimpleFila($sql);
        // echo $sql;
    }
    function obtenerruta8($idcat)
    {
        $sql = "SELECT ruta FROM `cat8` WHERE idc = '$idcat' ";
        return ejecutarConsultaSimpleFila($sql);
        // echo $sql;
    }
    function obtenerruta9($idcat)
    {
        $sql = "SELECT ruta FROM `cat9` WHERE idc = '$idcat' ";
        return ejecutarConsultaSimpleFila($sql);
        // echo $sql;
    }
    function obtenerruta10($idcat)
    {
        $sql = "SELECT ruta FROM `cat10` WHERE idc = '$idcat' ";
        return ejecutarConsultaSimpleFila($sql);
        // echo $sql;
    }
    function obtenerruta11($idcat)
    {
        $sql = "SELECT ruta FROM `cat11` WHERE idc = '$idcat' ";
        return ejecutarConsultaSimpleFila($sql);
        // echo $sql;
    }
    function obtenerruta12($idcat)
    {
        $sql = "SELECT ruta FROM `cat12` WHERE idc = '$idcat' ";
        return ejecutarConsultaSimpleFila($sql);
        // echo $sql;
    }
    function obtenerruta13($idcat)
    {
        $sql = "SELECT ruta FROM `cat13` WHERE idc = '$idcat' ";
        return ejecutarConsultaSimpleFila($sql);
        // echo $sql;
    }
    function obtenerruta14($idcat)
    {
        $sql = "SELECT ruta FROM `cat14` WHERE idc = '$idcat' ";
        return ejecutarConsultaSimpleFila($sql);
        // echo $sql;
    }
    function obtenerruta15($idcat)
    {
        $sql = "SELECT ruta FROM `cat15` WHERE idc = '$idcat' ";
        // echo $sql;

        return ejecutarConsultaSimpleFila($sql);
    }

    function obtenerruta17($idcat)
    {
        $sql = "SELECT ruta FROM `cat16` WHERE idc = '$idcat' ";
        // echo $sql;

        return ejecutarConsultaSimpleFila($sql);
    }
    function MostrarCAT2($idcat)
    {
        $sql = "SELECT * FROM `cat2` WHERE idcat2 = '$idcat' ";
        return ejecutarConsultaSimpleFila($sql);
        // echo $sql;
    }
    function editarCAT2SINPDF($NivelE, $institucionEducativa, $inicio, $fin, $estatus, $idcat2)
    {
        $sql = "UPDATE `cat2` SET `nivelEducativo`='$NivelE',`institucion`='$institucionEducativa',`inicio`='$inicio',`fin`='$fin',`estatus`='$estatus' WHERE `idcat2` = '$idcat2';";
        return ejecutarConsulta($sql);
    }
    function editarCAT2SINPDFConPDF($NivelE, $institucionEducativa, $inicio, $fin, $estatus, $ruta, $idcat2)
    {
        $sql = "UPDATE `cat2` SET `nivelEducativo`='$NivelE',`institucion`='$institucionEducativa',`inicio`='$inicio',`fin`='$fin',`estatus`='$estatus', `ruta_probatorio` = '$ruta' WHERE `idcat2` = '$idcat2';";
        return ejecutarConsulta($sql);
    }
    //Categoria 3
    function insertarCat3($iddoc, $certificacion, $institucion, $finicio, $fFin, $ruta)
    {
        $sql = "INSERT INTO `cat3`(`idcat`, `iddoc`, `certificacion`, `institucion`, `inicio`, `fin`, `ruta`) VALUES 
                                 ('3','$iddoc','$certificacion','$institucion','$finicio','$fFin','$ruta')";
        return ejecutarConsulta($sql);
    }
    function editarC3SinPdf($certificacion, $institucion, $finicio, $fFin, $idc3)
    {
        $sql = "UPDATE `cat3` SET `certificacion`='$certificacion',`institucion`='$institucion',`inicio`='$finicio',`fin`='$fFin' WHERE `idc` = '$idc3';";
        // echo $sql;
        return ejecutarConsulta($sql);
    }
    function editarC3ConPdf($certificacion, $institucion, $finicio, $fFin, $ruta, $idc3)
    {
        $sql = "UPDATE `cat3` SET `certificacion`='$certificacion',`institucion`='$institucion',`inicio`='$finicio',`fin`='$fFin', `ruta` = '$ruta' WHERE `idc` = '$idc3';";
        // echo $sql;
        return ejecutarConsulta($sql);
    }

    function insertarc4($iddoc, $organismo, $cargo, $inicio, $fin, $ruta)
    {
        $sql = "INSERT INTO `cat4`(`idCat`, `iddoc`, `organismo`, `cargo`, `inicio`, `fin`, `ruta`) 
        VALUES ('4','$iddoc','$organismo','$cargo','$inicio','$fin','$ruta')";
        // echo $sql;
        return ejecutarConsulta(($sql));
    }
    function editarC4SinPdf($organismo, $cargo, $finicio, $fFin, $idc4)
    {
        $sql = "UPDATE `cat4` SET `organismo`='$organismo',`cargo`='$cargo',`inicio`='$finicio',`fin`='$fFin' WHERE `idc` = '$idc4';";
        // echo $sql;
        return ejecutarConsulta($sql);
    }
    function editarC4ConPdf($organismo, $cargo, $finicio, $fFin, $ruta, $idc4)
    {
        $sql = "UPDATE `cat4` SET `organismo`='$organismo',`cargo`='$cargo',`inicio`='$finicio',`fin`='$fFin',`ruta`='$ruta' WHERE `idc` = '$idc4';";
        // echo $sql;
        return ejecutarConsulta($sql);
    }
    function insertarc5($iddoc, $nombree, $institucion, $fecha5, $valor, $ruta)
    {
        $sql = "INSERT INTO `cat5`(`idcat`,`iddoc`, `nombre`, `institucion`, `fecha`, `valor curricular`, `ruta`) 
        VALUES ('5','$iddoc','$nombree', '$institucion', '$fecha5', '$valor', '$ruta')";
        // echo $sql;
        return ejecutarConsulta($sql);
    }
    function insertarc6($iddoc, $nombree, $institucion, $fecha5, $valor, $ruta)
    {
        $sql = "INSERT INTO `cat6`(`idcat`, `iddoc`, `nestudios`, `institucion`, `fecha`, `valor`, `ruta`) 
        VALUES ('5','$iddoc','$nombree', '$institucion', '$fecha5', '$valor', '$ruta')";
        // echo $sql;
        return ejecutarConsulta($sql);

    }
    function editarc5sinpdf($nombree, $institucion, $fecha5, $valor, $idc5)
    {
        $sql = "UPDATE `cat5` SET `nombre`='$nombree',`institucion`='$institucion',`fecha`='$fecha5',`valor curricular`='$valor'
        WHERE `idc` = '$idc5';";
        return ejecutarConsulta($sql);
    }
    function editarc6sinpdf($nombree, $institucion, $fecha5, $valor, $idc5)
    {
        $sql = "UPDATE `cat6` SET `nestudios`='$nombree',`institucion`='$institucion',`fecha`='$fecha5',`valor`='$valor'
        WHERE `idc` = '$idc5';";
        return ejecutarConsulta($sql);
    }
    function editarc6conpdf($nombree, $institucion, $fecha5, $valor, $ruta, $idc5)
    {
        $sql = "UPDATE `cat6` SET `nestudios`='$nombree',`institucion`='$institucion',`fecha`='$fecha5',`valor`='$valor', `ruta`='$ruta'
        WHERE `idc` = '$idc5';";
        return ejecutarConsulta($sql);
    }
    function editarc5conpdf($nombree, $institucion, $fecha5, $valor, $ruta, $idc5)
    {
        $sql = "UPDATE `cat5` SET `nombre`='$nombree',`institucion`='$institucion',`fecha`='$fecha5',`valor curricular`='$valor', `ruta`='$ruta'
        WHERE `idc` = '$idc5';";
        return ejecutarConsulta($sql);
    }
    function insertarc7($iddoc, $puesto7, $funciones7, $institucion7, $inicio7, $fin7, $ruta)
    {
        $sql = "INSERT INTO `cat7`(`idcat`, `iddoc`, `puesto`, `funciones`, `institucion`, `inicio`, `fin`, `ruta`) 
        VALUES ('7','$iddoc','$puesto7','$funciones7','$institucion7','$inicio7','$fin7','$ruta')";
        return ejecutarConsulta(($sql));
        // echo $sql;
    }
    function insertarc8($iddoc, $nombredeasignatura8, $institucion8, $lic8, $inicio8, $fin8, $ruta)
    {
        $sql = "INSERT INTO `cat8`(`idcat`, `iddoc`, `nAsignatura`, `institucion`, `lic`, `inicio`, `fin`, `ruta`)
        VALUES ('8','$iddoc','$nombredeasignatura8','$institucion8','$lic8','$inicio8','$fin8','$ruta')";
        // echo $sql;
        return ejecutarConsulta($sql);
    }
    function insertarc9($iddoc, $evento9, $modalidad9, $lugar9, $fecha9, $ruta)
    {
        $sql = "INSERT INTO `cat9`(`idcat`, `iddoc`, `evento`, `modalidad`, `lugar`, `fecha`, `ruta`) 
        VALUES ('9','$iddoc','$evento9','$modalidad9','$lugar9','$fecha9','$ruta')";
        // echo $sql;
        return ejecutarConsulta($sql);
    }
    function insertarc10($iddoc, $nombre10, $institucion10, $inicio10, $fin10, $horas10, $ruta)
    {
        $sql = "INSERT INTO `cat10`(`idcat`, `iddoc`, `nombre`, `institucion`, `inicio`, `fin`, `horas`, `ruta`) 
                VALUES ('10','$iddoc','$nombre10','$institucion10','$inicio10','$fin10','$horas10','$ruta')";
        // echo $sql;
        return ejecutarConsulta($sql);
    }
    function insertarc11($iddoc, $nombre11, $evento11, $modalidad11, $fecha11, $ruta)
    {
        $sql = "INSERT INTO `cat11`(`idcat`, `iddoc`, `nombre`, `evento`, `modalidad`, `fecha`, `ruta`) 
        VALUES ('11','$iddoc','$nombre11','$evento11','$modalidad11','$fecha11','$ruta')";
        // echo $sql;
        return ejecutarConsulta($sql);
    }
    function insertarc12($iddoc, $nombre12, $publicado12, $fecha12, $ruta)
    {
        $sql = "INSERT INTO `cat12`(`idCurso`, `iddoc`, `nombre`, `publicadoen`, `fecha`, `ruta`) 
                    VALUES ('12','$iddoc','$nombre12','$publicado12','$fecha12','$ruta')";
        // echo $sql;
        return ejecutarConsulta($sql);
    }
    function insertarc13($iddoc, $nombre13, $nombreT13, $fecha13, $ruta)
    {
        $sql = "INSERT INTO `cat13`(`idCat`, `iddoc`, `nAlumno`, `nTrabajo`, `fecha`, `ruta`) 
                        VALUES ('13','$iddoc','$nombre13','$nombreT13','$fecha13','$ruta')";
        // echo $sql;
        return ejecutarConsulta($sql);
    }
    function insertarc14($iddoc, $nombre14, $nombreT14, $fecha14, $ruta)
    {
        $sql = "INSERT INTO `cat14`(`idCat`, `iddoc`, `nAlumno`, `nTrabajo`, `fecha`, `ruta`) 
                        VALUES ('14','$iddoc','$nombre14','$nombreT14','$fecha14','$ruta')";
        // echo $sql;
        return ejecutarConsulta($sql);
    }
    function insertarc15($iddoc, $institucion15, $año15, $funcion15, $ruta)
    {
        $sql = "INSERT INTO `cat15`(`idcat`,`iddoc`, `institucion`, `año`, `funcion`, `ruta`) 
        VALUES ('15','$iddoc','$institucion15','$año15','$funcion15','$ruta')";
        // echo $sql;
        return ejecutarConsulta($sql);
    }
    function insertarc17($iddoc, $nombreDoc, $ruta)
    {
        $sql = "INSERT INTO `cat16`(`idcat`, `iddoc`, `Nombre_Del_Documento`, `ruta`) VALUES ('16','$iddoc','$nombreDoc','$ruta')";
        // echo $sql;
        return ejecutarConsulta($sql);
    }
    function updateNopdf($puesto7, $funciones7, $institucion7, $inicio7, $fin7, $idc7)
    {
        $sql = "UPDATE `cat7` SET `puesto`='$puesto7',`funciones`='$funciones7',`institucion`='$institucion7',`inicio`='$inicio7',`fin`='$fin7' WHERE idc = '$idc7';";
        // echo $sql;
        return ejecutarConsulta($sql);
    }
    function updatepdf($puesto7, $funciones7, $institucion7, $inicio7, $fin7, $ruta, $idc7)
    {
        $sql = "UPDATE `cat7` SET `puesto`='$puesto7',`funciones`='$funciones7',`institucion`='$institucion7',`inicio`='$inicio7',`fin`='$fin7', `ruta`='$ruta' WHERE idc = '$idc7';";
        // echo $sql;
        return ejecutarConsulta($sql);
    }
    function update8Nopdf($nombredeasignatura8, $institucion8, $lic8, $inicio8, $fin8, $idc8)
    {
        $sql = "UPDATE `cat8` SET `nAsignatura`='$nombredeasignatura8',`institucion`='$institucion8',`lic`='$lic8',`inicio`='$inicio8',`fin`='$fin8'
        WHERE `idc` = '$idc8';";
        // echo $sql;
        return ejecutarConsulta($sql);
    }
    function update8pdf($nombredeasignatura8, $institucion8, $lic8, $inicio8, $fin8, $ruta, $idc8)
    {
        $sql = "UPDATE `cat8` SET `nAsignatura`='$nombredeasignatura8',`institucion`='$institucion8',`lic`='$lic8',`inicio`='$inicio8',`fin`='$fin8', `ruta` = '$ruta'
        WHERE `idc` = '$idc8';";
        // echo $sql;
        return ejecutarConsulta($sql);
    }
    function update9Nopdf($evento9, $modalidad9, $lugar9, $fecha9, $idc9)
    {
        $sql = "UPDATE `cat9` SET `evento`='$evento9',`modalidad`='$modalidad9',`lugar`='$lugar9',`fecha`='$fecha9' WHERE `idc`='$idc9';";
        // echo $sql;
        return ejecutarConsulta($sql);
    }
    function update9pdf($evento9, $modalidad9, $lugar9, $fecha9, $ruta, $idc9)
    {
        $sql = "UPDATE `cat9` SET `evento`='$evento9',`modalidad`='$modalidad9',`lugar`='$lugar9',`fecha`='$fecha9', `ruta` = '$ruta' WHERE `idc`='$idc9';";
        // echo $sql;
        return ejecutarConsulta($sql);
    }
    function update10Nopdf($nombre10, $institucion10, $inicio10, $fin10, $horas10, $idc10)
    {
        $sql = "UPDATE `cat10` SET `nombre`='$nombre10',`institucion`='$institucion10',
        `inicio`='$inicio10',`fin`='$fin10',`horas`='$horas10' WHERE `idc` = '$idc10';";
        // echo $sql;
        return ejecutarConsulta($sql);
    }
    function update10pdf($nombre10, $institucion10, $inicio10, $fin10, $horas10, $ruta, $idc10)
    {
        $sql = "UPDATE `cat10` SET `nombre`='$nombre10',`institucion`='$institucion10',
        `inicio`='$inicio10',`fin`='$fin10',`horas`='$horas10', `ruta`='$ruta' WHERE `idc` = '$idc10';";
        // echo $sql;
        return ejecutarConsulta($sql);
    }
    function update11Nopdf($nombre11, $evento11, $modalidad11, $fecha11, $idc11)
    {
        $sql = "UPDATE `cat11` SET `nombre`='$nombre11',`evento`='$evento11',`modalidad`='$modalidad11',`fecha`='$fecha11' WHERE `idc` = '$idc11';";
        // echo $sql;
        return ejecutarConsulta($sql);
    }
    function update11pdf($nombre11, $evento11, $modalidad11, $fecha11, $ruta, $idc11)
    {
        $sql = "UPDATE `cat11` SET `nombre`='$nombre11',`evento`='$evento11',`modalidad`='$modalidad11',`fecha`='$fecha11', `ruta` = '$ruta' WHERE `idc` = '$idc11';";
        // echo $sql;
        return ejecutarConsulta($sql);
    }

    function update12Nopdf($nombre12, $publicado12, $fecha12, $idc12)
    {
        $sql = "UPDATE `cat12` SET `nombre`='$nombre12',`publicadoen`='$publicado12',`fecha`='$fecha12' WHERE `idc` = '$idc12';";
        // echo $sql;
        return ejecutarConsulta($sql);
    }
    function update12pdf($nombre12, $publicado12, $fecha12, $ruta, $idc12)
    {
        $sql = "UPDATE `cat12` SET `nombre`='$nombre12',`publicadoen`='$publicado12',`fecha`='$fecha12', `ruta` = '$ruta' WHERE `idc` = '$idc12';";
        // echo $sql;
        return ejecutarConsulta($sql);
    }

    function update13Nopdf($nombre13, $nombreT13, $fecha13, $idc13)
    {
        $sql = "UPDATE `cat13` SET `nAlumno`='$nombre13',`nTrabajo`='$nombreT13',`fecha`='$fecha13' WHERE `idc` = '$idc13'";
        // echo $sql;
        return ejecutarConsulta($sql);
    }
    function update13pdf($nombre13, $nombreT13, $fecha13, $ruta, $idc13)
    {
        $sql = "UPDATE `cat13` SET `nAlumno`='$nombre13',`nTrabajo`='$nombreT13',`fecha`='$fecha13', `ruta` = '$ruta' WHERE `idc` = '$idc13';";
        // echo $sql;
        return ejecutarConsulta($sql);
    }
    
    function update14Nopdf($nombre14, $nombreT14, $fecha14, $idc14)
    {
        $sql = "UPDATE `cat14` SET `nAlumno`='$nombre14',`nTrabajo`='$nombreT14',`fecha`='$fecha14' WHERE `idc` = '$idc14'";
        // echo $sql;
        return ejecutarConsulta($sql);
    }
    function update14pdf($nombre14, $nombreT14, $fecha14, $ruta, $idc14)
    {
        $sql = "UPDATE `cat14` SET `nAlumno`='$nombre14',`nTrabajo`='$nombreT14',`fecha`='$fecha14', `ruta` = '$ruta' WHERE `idc` = '$idc14';";
        // echo $sql;
        return ejecutarConsulta($sql);
    }
    function update15Nopdf($institucion15, $año15, $funcion15, $idc15)
    {
        $sql = "UPDATE `cat15` 
        SET `institucion`='$institucion15',`año`='$año15',`funcion`='$funcion15'
        WHERE `idc` = '$idc15';";
        // echo $sql;
        return ejecutarConsulta($sql);
    }
    function update15pdf($institucion15, $año15, $funcion15, $ruta, $idc15)
    {
        $sql = "UPDATE `cat15` 
        SET `institucion`='$institucion15',`año`='$año15',`funcion`='$funcion15', `ruta` = '$ruta'
        WHERE `idc` = '$idc15';";
        // echo $sql;
        return ejecutarConsulta($sql);
    }
    function update17NPDF($id, $nombreArch)
    {
        $sql = "UPDATE `cat16` SET `Nombre_Del_Documento`='$nombreArch' WHERE idc = '$id'";
        return ejecutarConsulta($sql);
    }

    function update17PDF($id, $nombreArch, $ruta)
    {
        $sql = "UPDATE `cat16` SET `Nombre_Del_Documento`='$nombreArch', `ruta` = '$ruta' WHERE idc = '$id'";
        return ejecutarConsulta($sql);
    }
    function foto($id,$ruta)
    {
        $sql = "UPDATE usuarios SET imagen = '$ruta' WHERE idusuario = '$id' ";
        // echo $sql;
        return ejecutarConsulta($sql);
    }
    
    function consultaCurr($id, $categoria)
    {
        $sql = "SELECT * FROM `$categoria` WHERE `iddoc`='$id'";
        return(ejecutarConsulta($sql));
    }
    function InfoDoc($id)
    {
        $sql = "SELECT `nombre`, `apellidos`, `imagen` FROM usuarios WHERE `idusuario` = '$id';";
        return ejecutarConsulta($sql);
    }

    function getRutas($tablaName, $columnName, $id)
    {
        $sql = "SELECT `$columnName` FROM `$tablaName` WHERE iddoc = '$id'";
        return ejecutarConsulta($sql);
    }
}