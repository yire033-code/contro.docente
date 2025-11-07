<?php
session_start();
require_once "../modelos/CopiaSeguridad.php";

$Copia = new CopiaSeguridad();

switch ($_GET["op"]) {

    // ... (código anterior)

    case 'listar':
        $iddocente = $_REQUEST["iddocente"];
        $rspta = $Copia->listarMaterias($iddocente);
        //declaramos un array
        $data = array();

        while ($reg = $rspta->fetch_object()) {
            $data[] = array(
                "0" => $reg->Materia,
                "1" => $reg->nombre,
                "2" => $reg->grupo,
                "3" => $reg->horario,
                "4" => $reg->sede,
                "5" => $reg->hora_semana,
                "6" => $reg->periodo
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

        case 'listar2':
            $rspta = $Copia->listarMaterias2();
            //declaramos un array
            $data = array();
    
            while ($reg = $rspta->fetch_object()) {
                $data[] = array(
                    "0" => $reg->Materia,
                    "1" => $reg->nombre,
                    "2" => $reg->grupo,
                    "3" => $reg->horario,
                    "4" => $reg->sede,
                    "5" => $reg->hora_semana,
                    "6" => $reg->periodo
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

    // ... (código posterior)

    case 'selectDoc':
        $rspta = $Copia->select();
        echo '<option value="0">seleccione...</option>';
        while ($reg = $rspta->fetch_object()) {
            echo '<option value=' . $reg->idusuario . '>' . $reg->nombre . ' ' . $reg->apellidos . '</option>';
        }
        break;

}
