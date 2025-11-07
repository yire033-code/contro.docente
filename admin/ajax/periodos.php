<?php
session_start();
require_once "../modelos/Periodos.php";

$Periodos = new Periodos();
$id = isset($_POST['idP']) ? limpiarCadena($_POST['idP']) : '';
$nombrep = isset($_POST['periodo']) ? limpiarCadena($_POST['periodo']) : "";
$dsc = isset($_POST['descripcion']) ? limpiarCadena($_POST['descripcion']) : "";
$sede = isset($_POST['escuela']) ? limpiarCadena($_POST['escuela']) : "";

switch ($_GET['op']) {
    case 'listar':
        $rspta = $Periodos->listar();

        $data = array();

        while ($reg = $rspta->fetch_object()) {
            // $acciones = '<button class="btn btn-warning btn-xs" onclick="mostrar(' . $reg->idMateria . ')"><i class="fa fa-pencil"></i></button>';
            $acciones =
                '<button class="btn btn-danger btn-xs" onclick="eliminar(' . $reg->id . ')"><i class="fa fa-trash"></i></button>';
            $data[] = array(
                "0" => $acciones,
                "1" => $reg->nombrep,
                "2" => $reg->dsc,
                "3" => $reg->e ? '<center><button class = "btn btn-success btn-xs" onclick = "desactivar(' . $reg->id . ')"><i class="fa fa-check-circle" aria-hidden="true"> Activado</i></button></center>'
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
        case 'listarOficial':
            $rspta = $Periodos->listar();
    
            $data = array();
    
            while ($reg = $rspta->fetch_object()) {
                // $acciones = '<button class="btn btn-warning btn-xs" onclick="mostrar(' . $reg->idMateria . ')"><i class="fa fa-pencil"></i></button>';
                $acciones =
                    '<button class="btn btn-danger btn-xs" onclick="eliminar(' . $reg->id . ')"><i class="fa fa-trash"></i></button>';
                $data[] = array(
                    "0" => $acciones,
                    "1" => $reg->nombrep,
                    "2" => $reg->dsc,
                    "3" => ($reg->oficializada == 0) ? "<center><button class = 'btn btn-info btn-md' onclick='oficializar(`".$reg->id."`,`".$reg->nombrep."`)'><i class='fa fa-check-circle' aria-hidden='true'></i> Oficializar</button></center>" : '<center><h4><span class="badge bg-yellow ">Ya oficializado</span></h4></center>'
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
        $rspta = $Periodos->activar($id);
        echo $rspta ? "Periodo activado con exito" : "Error al activar";
        break;
    case 'desactivar':
        $rspta = $Periodos->desactivar($id);
        echo $rspta ? "Periodo desactivado con exito" : "Error al desactivar";
        break;
    case 'getSede':
        $rspta = $Periodos->Sede();
        echo'<option value = "0">Seleccione</option>';
        while($reg = $rspta->fetch_object())
        {
            echo'<option value = "'.$reg->id.'">'.$reg->Nombre.'</option>';
        }
        
        break;

    case 'getP':
        $rspta = $Periodos -> getP();
        echo "<option value = ''selected>SELECCIONE...</option>";
        while($r = $rspta->fetch_assoc())
        {
            echo '<option value="'.$r["idperiodo"].'">'.$r["Nescuela"].'</option>';
        }
    break;

}