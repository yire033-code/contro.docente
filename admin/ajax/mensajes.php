<?php
session_start();
require_once "../modelos/Mensajes.php";

$Mensajes = new Mensajes();

$idperiodo = isset($_POST['idperiodo']) ? limpiarCadena($_POST['idperiodo']) : '';
$docente = isset($_POST['docente']) ? limpiarCadena($_POST['docente']) : '';
$mensaje = isset($_POST['mensaje']) ? limpiarCadena($_POST['mensaje']) : '';
$importancia = isset($_POST['importancia']) ? limpiarCadena($_POST['importancia']) : '';
$idagrega = $_SESSION['idusuario'];
$fecha = date("Y-m-d H:i:s");
switch ($_GET['op']) {
    case 'listar':
        $rspta = $Mensajes->listar();

        $data = array();

        while ($reg = $rspta->fetch_object()) {
            // echo $reg->leido;
            // $acciones = '<button class="btn btn-warning btn-xs" onclick="mostrar(' . $reg->idMateria . ')"><i class="fa fa-pencil"></i></button>';
            $acciones =
                '<button class="btn btn-danger btn-xs" onclick="eliminar(' . $reg->idmensaje . ')"><i class="fa fa-trash"></i></button>';
            $data[] = array(
                "0" => $acciones,
                "1" => $reg->textomensaje,
                "2" => $reg->nombreU,
                "3" => ($reg->importancia == 1) ? '<center><button class = "btn btn-warning btn-xs"><i class="fa fa-check-circle" aria-hidden="true"> Importante</i></button></center>'
                    : '<center><button class = "btn btn-primary btn-xs"><i class="fa fa-times-circle" aria-hidden="true"> Mensaje</i></button></center>',
                "4" => ((int) $reg->leido === 1) ?
                    '<center><button class = "btn btn-info btn-xs"><i class="fa fa-times-circle" aria-hidden="true"> Leido</i></button></center>'
                    : '<center><button class = "btn btn-danger btn-xs"><i class="fa fa-check-circle" aria-hidden="true"> No leido</i></button></center>'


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

    case 'guardaryeditar':

        $rspta = $Mensajes->agregar($docente, $mensaje, $importancia, $idagrega, $fecha);

        echo $rspta ? "Datos registrados correctamente" : "Error al registrar los datos";
        ?>
        
        <?php
        break;
    case 'activar':
        $rspta = $Periodos->activar($id);
        echo $rspta ? "Periodo activado con exito" : "Error al activar";
        break;
    case 'desactivar':
        $rspta = $Periodos->desactivar($id);
        echo $rspta ? "Periodo desactivado con exito" : "Error al desactivar";
        break;
    case 'getSede':
        $rspta = $Periodos->Sede();
        echo '<option value = "0">Seleccione</option>';
        while ($reg = $rspta->fetch_object()) {
            echo '<option value = "' . $reg->id . '">' . $reg->Nombre . '</option>';
        }

        break;

}