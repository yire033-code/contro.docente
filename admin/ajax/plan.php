<?php
session_start();
require_once "../modelos/Plan.php";

$Plan = new Plan();

$idM = isset($_POST['idM']) ? limpiarCadena($_POST['idM']) : '';
$idPlan1 = isset($_POST['idPlan1']) ? limpiarCadena($_POST['idPlan1']) : '';
$idPlan = isset($_POST['idPlan']) ? limpiarCadena($_POST['idPlan']) : '';
$clave = isset($_POST['clave']) ? limpiarCadena($_POST['clave']) : '';
$bloque = isset($_POST['bloque']) ? limpiarCadena($_POST['bloque']) : '';
$tipo = isset($_POST['tipo']) ? limpiarCadena($_POST['tipo']) : '';
$pimpartidos = isset($_POST['pimpartidos']) ? limpiarCadena($_POST['pimpartidos']) : '';
$asignatura = isset($_POST['asignatura']) ? limpiarCadena($_POST['asignatura']) : '';
$creditos = isset($_POST['creditos']) ? limpiarCadena($_POST['creditos']) : '';
$nucleo = isset($_POST['nucleo']) ? limpiarCadena($_POST['nucleo']) : '';
$HT = isset($_POST['HT']) ? limpiarCadena($_POST['HT']) : '';
$HP = isset($_POST['HP']) ? limpiarCadena($_POST['HP']) : '';
$thoras = isset($_POST['thoras']) ? limpiarCadena($_POST['thoras']) : '';
$seriacion = isset($_POST['seriacion']) ? limpiarCadena($_POST['seriacion']) : '';
$planbd = isset($_POST['plan']) ? limpiarCadena($_POST['plan']) : '';
$lic = isset($_POST['lic']) ? limpiarCadena($_POST['lic']) : '';

$idE1 = isset($_POST['idE1']) ? limpiarCadena($_POST['idE1']) : '';
$idDocE = isset($_GET['idDoc']) ? limpiarCadena($_GET['idDoc']) : '';
$idPlanEd = isset($_GET['idPlan']) ? limpiarCadena($_GET['idPlan']) : '';
$idExtra = isset($_POST['idExtra']) ? limpiarCadena($_POST['idExtra']) : '';
$dato = isset($_POST['dato']) ? limpiarCadena($_POST['dato']) : '';
$fecha = isset($_POST['fecha']) ? limpiarCadena($_POST['fecha']) : '';
$descripcione = isset($_POST['descripcion']) ? limpiarCadena($_POST['descripcion']) : '';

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

switch ($_GET["op"]) {
    case 'listar':
        $rspta = $Plan->listarPlan();
        // declaramos un array
        $data = array();

        while ($reg = $rspta->fetch_object()) {
            // $acciones = '<button class="btn btn-warning btn-xs" onclick="mostrar(' . $reg->idMateria . ')"><i class="fa fa-pencil"></i></button>';
            $acciones = '<button class="btn btn-info btn-xs" onclick="mostrar(' . $reg->No . ')"><i class="fa fa-pencil"></i></button>' . ' '
                . '<button class="btn btn-danger btn-xs" onclick="eliminar(' . $reg->No . ')"><i class="fa fa-trash"></i></button>' . ' '
                . '<button onclick = "documents(' . $reg->No . ')"  class = "btn btn-info btn-xs"><i class="bi bi-file-earmark-pdf-fill"></i></button>';


            $data[] = array(
                "0" => $acciones,
                "1" => $reg->CLAVE,
                "2" => $reg->BLOQUE,
                "3" => $reg->TIPO,
                "4" => $reg->p_impartidos,
                "5" => $reg->ASIGNATURA,
                "6" => $reg->CREDITOS,
                "7" => $reg->NUCLEO,
                "8" => $reg->HT,
                "9" => $reg->HP,
                "10" => $reg->THORAS,
                "11" => $reg->SERIACION,
                "12" => $reg->PLAN,
                "13" => $reg->LICENCIATURA,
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
    case 'listarExtras':
        $rspta = $Plan->listarExtras($idPlanEd);
        // declaramos un array
        $data = array();

        while ($reg = $rspta->fetch_object()) {
            $ruta = $reg->ruta;
            // $acciones = '<button class="btn btn-warning btn-xs" onclick="mostrar(' . $reg->idMateria . ')"><i class="fa fa-pencil"></i></button>';
            $acciones = '<button class="btn btn-info btn-xs" onclick="mostrarExtra(' . $reg->idDato . ')"><i class="fa fa-pencil"></i></button>' . ' '
                . '<button class="btn btn-danger btn-xs" onclick="eliminarE(' . $reg->idDato . ')"><i class="fa fa-trash"></i></button>';

            $data[] = array(
                "0" => $acciones,
                "1" => $reg->dato,
                "2" => $reg->fecha,
                "3" => $reg->descripcion,
                "4" => '<button class="btn btn-info btn-xs" onclick="window.open(\'' . $ruta . '\', \'_blank\')"><i class="fa-solid fa-window-restore"></i></button>' . ' '
                    . '<button class="btn btn-success btn-xs" onclick="abrirModal(\'' . $ruta . '\')"><i class="fa fa-search" aria-hidden="true"></i></button>'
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

    case "mostrarExtra":
        $rspta = $Plan->mostrarE($idE1);
        echo json_encode($rspta);
        break;

    case 'guardaryeditar':
        // Hash SHA256 para la contraseña
        if (empty($idPlan)) {

            $idusuario = $_SESSION["idusuario"];
            $rspta = $Plan->insertar($clave, $bloque, $tipo, $pimpartidos, $asignatura, $creditos, $nucleo, $HT, $HP, $thoras, $seriacion, $planbd, $lic);
            // echo $rspta ? "Datos registrados correctamente" : "Error al registrar los datos del usuario: ";
            echo $rspta ? 'Datos insertados' : 'Error alinsertar';
        } else {
            $rspta = $Plan->editar($clave, $bloque, $tipo, $pimpartidos, $asignatura, $creditos, $nucleo, $HT, $HP, $thoras, $seriacion, $planbd, $lic, $idPlan);
            echo $rspta ? "Datos actualizados correctamente" : "Error al actualizar los datos: ";
        }
        break;

    case 'guardaryeditarE':
        // Hash SHA256 para la contraseña
        if (empty($idExtra)) {
            if (move_uploaded_file($_FILES["pdf"]["tmp_name"], $ruta)) {
                $PlanId = $_GET["PlanId"];
                $rspta = $Plan->insertarE($dato, $fecha, $descripcione, $ruta, $PlanId);
                // echo $rspta ? "Datos registrados correctamente" : "Error al registrar los datos del usuario: ";
                echo $rspta ? 'Datos insertados' : 'Error al insertar';
            } else {
                echo "error al subir el archivo";
            }

        } else {
            if (isset($_POST['checkbox1'])) {
                $rspta = $Plan->editarExtraSinRuta($dato, $fecha, $descripcione, $idExtra);
                echo $rspta ? 'Datos actualizados correctamente' : "Error al actualizar";
            } else {
                if (move_uploaded_file($_FILES["pdf"]["tmp_name"], $ruta)) {
                    $rspta = $Plan->editarExtraConPDF($dato, $fecha, $descripcione, $ruta, $idExtra);
                    echo $rspta ? 'Datos actualizados correctamente' : "Error al actualizar";
                } else {
                    echo "error al subir el archivo";
                }
            }

        }
        break;



    case 'eliminar':
        //Hash SHA256 para la contraseña
        $rspta = $Plan->eliminar($idPlan1);
        echo $rspta ? "Datos eliminados correctamente" : "No se pudieron eliminar los datos";

        break;
    case 'eliminarE':
        //Hash SHA256 para la contraseña
        $rspta = $Plan->eliminarE($idPlan1);
        echo $rspta ? "Datos eliminados correctamente" : "No se pudieron eliminar los datos";

        break;


    case 'obtenerDetallePlan':
        $rspta = $Plan->obtenerDetallePlan($idPlan1);
        echo json_encode($rspta);
        break;
    case 'Horas':
        $rspta = $Plan->mostrarHoras($idM);
        echo json_encode($rspta);
        break;
    case 'listarLic':
        $rspta = $Materias->selectLic($id);
        echo '<option value="0">seleccione...</option>';
        while ($reg = $rspta->fetch_object()) {
            echo '<option value=' . $reg->idlicen . '>' . $reg->nombrelicenciatura . '</option>';
        }
        break;
    case 'vaciarPl':
        $rspta = $Plan->vaciarTabla($_GET['plan']);
        echo $rspta ? 'Datos eliminados con exito'
            : 'Error al eliminar los datos';
        break;
    

}
