<?php
session_start();
require_once "../modelos/Xdocente.php";

$Xdocente = new XDocente();

switch ($_GET["op"]) {

    // ... (código anterior)

    case 'listarInicial':
        $rspta = $Xdocente->listarInicial();
        //declaramos un array
        $data = array();

        while ($reg = $rspta->fetch_object()) {
            $data[] = array(
                "0" => $reg->periodo,
                "1" => $reg->idlicen,
                "2" => $reg->docente,
                "3" => $reg->grupo,
                "4" => $reg->horario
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
    case 'cargarDocente':
        $rspta = $Xdocente->selectDoc();
        echo '<option value = "0" selected>Seleccione...</option>';
        while ($reg = $rspta->fetch_object()) {
            echo '
            <option value = "' . $reg->idusuario . '">' . $reg->nombre . '</option>
            ';
        }
        break;
    case 'listarDocente':
        //declaramos un array
        if ($_GET['estado'] === '0') {
            $rspta = $Xdocente->listaDocenteTodo($_GET['id']);
            $data = array();

            while ($reg = $rspta->fetch_object()) {
                $data[] = array(
                    "0" => $reg->periodo,
                    "1" => $reg->idlicen,
                    "2" => $reg->docente,
                    "3" => $reg->grupo,
                    "4" => $reg->horario
                );
            }



            $results = array(
                "sEcho" => 1, //info para datatables
                "iTotalRecords" => count($data), //enviamos el total de registros al datatable
                "iTotalDisplayRecords" => count($data), //enviamos el total de registros a visualizar
                "aaData" => $data
            );
            echo json_encode($results);


        } else if ($_GET['estado'] === '1') {
            $rspta = $Xdocente->listaDocente($_GET['id']);
            $data = array();

            while ($reg = $rspta->fetch_object()) {
                $data[] = array(
                    "0" => $reg->periodo,
                    "1" => $reg->idlicen,
                    "2" => $reg->docente,
                    "3" => $reg->grupo,
                    "4" => $reg->horario
                );
            }



            $results = array(
                "sEcho" => 1, //info para datatables
                "iTotalRecords" => count($data), //enviamos el total de registros al datatable
                "iTotalDisplayRecords" => count($data), //enviamos el total de registros a visualizar
                "aaData" => $data
            );
            echo json_encode($results);
        }


        break;
}