<?php
session_start();
require_once "../modelos/AjusteD.php";

$ajuste = new AjusteD();
$id = isset($_POST['idP']) ? limpiarCadena($_POST['idP']) : '';


switch ($_GET['op']) {
    case 'listar':
        $rspta = $ajuste->listar();

        $data = array();

        while ($reg = $rspta->fetch_object()) {
            // $acciones = '<button class="btn btn-warning btn-xs" onclick="mostrar(' . $reg->idMateria . ')"><i class="fa fa-pencil"></i></button>';
            $acciones =
                '<button class="btn btn-danger btn-xs" onclick="eliminar(' . $reg->id . ')"><i class="fa fa-trash"></i></button>';
            $data[] = array(
                "0" => $reg->nombre,
                "1" => $reg->estado ? '<center><button class = "btn btn-success btn-xs" onclick = "desactivar(' . $reg->id . ')"><i class="fa fa-check-circle" aria-hidden="true"> Activado</i></button></center>'
                    : '<center><button class = "btn btn-danger btn-xs" onclick = "activar(' . $reg->id . ')"><i class="fa fa-times-circle" aria-hidden="true"> Desactivado</i></button></center>'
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
        
        $rspta = $Periodos->agregar($nombrep, $dsc, $sede);

        echo $rspta ? "Datos registrados correctamente" : "Error al registrar los datos";
        break;
    case 'activar':
        $rspta = $ajuste->activar($id);
        echo $rspta ? "Activado con exito" : "Error al activar";
        break;
    case 'desactivar':
        $rspta = $ajuste->desactivar($id);
        echo $rspta ? "Desactivado con exito" : "Error al desactivar";
        break;
    case 'getSede':
        $rspta = $Periodos->Sede();
        echo'<option value = "0">Seleccione</option>';
        while($reg = $rspta->fetch_object())
        {
            echo'<option value = "'.$reg->id.'">'.$reg->Nombre.'</option>';
        }
        
        break;

}