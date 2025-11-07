<?php
session_start();
require_once "../modelos/Curso.php";
error_reporting(0);
$Curso = new Curso();

$idusuario = $_SESSION['idusuario'];

$idusuario2prueba = isset($_POST['iddocentePpdf']) ? limpiarCadena($_POST['iddocentePpdf']) : "";
$idcurso1 = isset($_POST["idcurso1"]) ? limpiarCadena($_POST["idcurso1"]) : "";
$idcurso = isset($_POST["idCurso"]) ? limpiarCadena($_POST["idCurso"]) : "";
$idTipo = isset($_POST['tipocurso']) ? limpiarCadena($_POST["tipocurso"]) : "";
$curso = isset($_POST['curso']) ? limpiarCadena($_POST["curso"]) : "";
$horaSemana = isset($_POST['horario']) ? limpiarCadena($_POST["horario"]) : "";
$observaciones = isset($_POST['observaciones']) ? limpiarCadena($_POST["observaciones"]) : "";
$pdf = isset($_FILES["pdf"]["tmp_name"]) ? limpiarCadena($_FILES["pdf"]["tmp_name"]) : "";
$dir1 = "../files/pdf/" . $_SESSION['nombre'] . '/';
$dir = strtr($dir1, " ", "_");
if (!file_exists($dir)) {
    mkdir($dir); //si la carpeta no existe, se crea
}
$name1 = isset($_FILES["pdf"]["name"]) ? limpiarCadena($_FILES["pdf"]["name"]) : "";
$name0 = strtr($name1, " ", "_");
$name = strtr($name0, "-", "_");
$ruta1 = $dir . $name;
$ruta0 = strtr($ruta1, " ", "_");
$ruta = strtr($ruta0, "-", "_");
$archivo = $dir . basename($name);
$namearch = isset($_POST["pdf"]) ? limpiarCadena($_POST["pdf"]) : "";


switch ($_GET['op']) {

    case 'cargaurl':
        $rspta = $Curso->ruta($idcurso1);
        echo json_encode($rspta);
        break;
    case 'listar':
        $rspta = $Curso->listar($idusuario);
        // declaramos un array
        $data = array();

        while ($reg = $rspta->fetch_object()) {
            // $acciones = '<button class="btn btn-warning btn-xs" onclick="mostrar(' . $reg->idMateria . ')"><i class="fa fa-pencil"></i></button>';
            $acciones = '<button class="btn btn-info btn-xs" onclick="mostrar(' . $reg->idcurso . ')"><i class="fa fa-pencil"></i></button>' . ' '
                . '<button class="btn btn-danger btn-xs" onclick="eliminar(' . $reg->idcurso . ')"><i class="fa fa-trash"></i></button>';
            $pdfStatus = isset($reg->probatorio) ?
                '<button class = "btn btn-info btn-xs" onclick=abrirpdf(' . $reg->idcurso . ');><i class="fa-solid fa-magnifying-glass"></i></button>' . ' '
                . '<button class = "btn btn-primary btn-xs" onclick=abrirpdfModal(' . $reg->idcurso . ')><i class="fa-regular fa-window-restore"></i></button>'
                :
                '<button class = "btn btn-info btn-xs" onclick=abrirpdf(' . $reg->idcurso . ');><i class="fa-solid fa-magnifying-glass"></i></button>' . ' '
                . '<button class = "btn btn-primary btn-xs" onclick=abrirpdfModal(' . $reg->idcurso . ')><i class="fa-regular fa-window-restore"></i></button>';

            $data[] = array(
                "0" => $acciones,
                "1" => $reg->curso,
                "2" => $reg->tipocurso,
                "3" => $reg->horassemana,
                "4" => $reg->observaciones,
                "5" => $pdfStatus
            );
        }

        $results = array(
            "sEcho" => 1, //info para datatables
            "iTotalRecords" => count($data), //enviamos el total de registros al datatable
            "iTotalDisplayRecords" => count($data), //enviamos el total de registros a visualizar
            "aaData" => $data
        );
        echo json_encode($results);
        break;
    case 'selectCurso':
        $rspta = $Curso->select();
        echo '<option value="0">seleccione...</option>';
        while ($reg = $rspta->fetch_object()) {
            echo '<option value=' . $reg->idtipo . '>' . $reg->nombre . '</option>';
        }
        break;
    case 'guardaryeditar':
        if (empty($idcurso)) {
            if (move_uploaded_file($_FILES["pdf"]["tmp_name"], $ruta)) {
                $carpeta1 = $_SESSION['nombre'];
                $carpeta = strtr($carpeta1, " ", "_");
                $rspta = $Curso->insertar($idTipo, $idusuario, $curso, $horaSemana, $observaciones, $name, $carpeta, $ruta);
                echo $rspta ? "Datos registrados correctamente" : "Error al registrar los datos del curso: ";
            } else {
                echo "Error al cargar el archivo";
            }
        } else {
            if (isset($_POST["checkbox1"])) {
                $rspta = $Curso->editar2($idcurso, $idTipo, $idusuario, $curso, $horaSemana, $observaciones);
                echo $rspta ? "Datos actualizados correctamente" : "Error al actualizar los datos: ";
            } else {
                if (move_uploaded_file($_FILES["pdf"]["tmp_name"], $ruta)) {
                    $carpeta1 = $_SESSION['nombre'];
                    $carpeta = strtr($carpeta1, " ", "_");
                    $rspta = $Curso->editar($idcurso, $idTipo, $idusuario, $curso, $horaSemana, $observaciones, $name, $carpeta, $ruta);
                    echo $rspta ? "Datos actualizados correctamente" : "Error al actualizar los datos: ";
                } else {
                    echo "Error al cargar el archivo";
                }
            }


        }
        break;

    case 'guardaryeditar2prueba':
        if (empty($idcurso)) {
            if (move_uploaded_file($_FILES["pdf"]["tmp_name"], $ruta)) {
                $carpeta1 = $_SESSION['nombre'];
                $carpeta = strtr($carpeta1, " ", "_");
                $rspta = $Curso->insertar($idTipo, $idusuario2prueba, $curso, $horaSemana, $observaciones, $name, $carpeta, $ruta);
                echo $rspta ? "Datos registrados correctamente" : "Error al registrar los datos del curso: ";
            } else {
                echo "Error al cargar el archivo";
            }
        } else {
            if (isset($_POST["checkbox1"])) {
                $rspta = $Curso->editar2($idcurso, $idTipo, $idusuario2prueba, $curso, $horaSemana, $observaciones);
                echo $rspta ? "Datos actualizados correctamente" : "Error al actualizar los datos: ";
            } else {
                if (move_uploaded_file($_FILES["pdf"]["tmp_name"], $ruta)) {
                    $carpeta1 = $_SESSION['nombre'];
                    $carpeta = strtr($carpeta1, " ", "_");
                    $rspta = $Curso->editar($idcurso, $idTipo, $idusuario2prueba, $curso, $horaSemana, $observaciones, $name, $carpeta, $ruta);
                    echo $rspta ? "Datos actualizados correctamente" : "Error al actualizar los datos: ";
                } else {
                    echo "Error al cargar el archivo";
                }
            }


        }
        break;


    case 'guardaryeditar1':
        if (empty($idcurso)) {
            if (move_uploaded_file($_FILES["pdf"]["tmp_name"], $ruta)) {
                $carpeta1 = $_SESSION['nombre'];
                $carpeta = strtr($carpeta1, " ", "_");
                $rspta = $Curso->insertar($idTipo, $idusuario, $curso, $horaSemana, $observaciones, $name, $carpeta, $ruta);
                echo $rspta ? "Datos registrados correctamente" : "Error al registrar los datos del curso: ";
            } else {
                echo "Error al cargar el archivo";
            }
        } else {
            if (isset($_POST["checkbox1"])) {
                $rspta = $Curso->editar2($idcurso, $idTipo, $idusuario, $curso, $horaSemana, $observaciones);
                echo $rspta ? "Datos actualizados correctamente" : "Error al actualizar los datos: ";
            } else {
                if (move_uploaded_file($_FILES["pdf"]["tmp_name"], $ruta)) {
                    $carpeta1 = $_SESSION['nombre'];
                    $carpeta = strtr($carpeta1, " ", "_");
                    $rspta = $Curso->editar($idcurso, $idTipo, $idusuario, $curso, $horaSemana, $observaciones, $name, $carpeta, $ruta);
                    echo $rspta ? "Datos actualizados correctamente" : "Error al actualizar los datos: ";
                } else {
                    echo "Error al cargar el archivo";
                }
            }


        }
        break;
    case 'mostrar':
        $rspta = $Curso->detalle($idcurso1);
        echo json_encode($rspta);
        break;
    case 'eliminar':
        $datos = $Curso->detalle($idcurso1);
        $carpeta = $datos['carpeta'];
        $name = $datos['nombrepdf'];
        $nombre = $carpeta . '/' . $name;
        if (unlink('../files/pdf/' . $nombre)) {
            $rspta = $Curso->eliminar($idcurso1);
            echo $rspta ? "Datos eliminados con exito" : "No se pudieron eliminar los datos";
        } else {
            $rspta = $Curso->eliminar($idcurso1);
            echo $rspta ? "Datos eliminados con exito" : "No se pudieron eliminar los datos";
        }

        break;


}
