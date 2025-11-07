<?php
session_start();
require_once "../modelos/Plantilla.php";

$Plantilla = new Plantilla();

switch ($_GET["op"]) {

    

    case 'listar':
        $periodo = $_POST["comboperiodo"];
        $rspta = $Plantilla->listar($periodo);
        //declaramos un array
        $data = array();

        while ($reg = $rspta->fetch_object()) {
            $data[] = array(
                "0" => $reg->grupo,
                "1" => $reg->lic,
                "2" => $reg->Materia,
                "3" => $reg->apellidos.' '.$reg->nombre,
                "4" => $reg->rfc,
                "5" => $reg->gradomax,
                "6" => $reg->especialidad,
                "7" => $reg->ht,
                "8" => $reg->hp,
                "9" => $reg->hora_semana,
                "10" => $reg->horario,
                "11" => $reg->periodo,
                "12" => $reg->periodo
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
    case 'listaPlantilla':
        $periodo = $_GET['pe'];
        $rspta = $Plantilla->listar1($periodo);
        //declaramos un array
        $data = array();

        while ($reg = $rspta->fetch_object()) {
            $data[] = array(
                "0" => $reg->grupo,
                "1" => $reg->lic,
                "2" => '<a href="#" class="link-dark" onclick="verHorario(`' . $reg->idMateria . '`, `'.$reg->idp.'`)">'.$reg->Materia.'</a>',
                "3" => '<a href="#" class = "link-dark" onclick="verHorarioTodasMateriasDocentes(`'.$reg->iddoc.'`,`'.$reg->idp.'`, `'.$reg->periodo.'`)">'.$reg->apellidos.' '.$reg->nombre.'</a>',
                "4" => $reg->rfc,
                "5" => $reg->gradomax,
                "6" => $reg->especialidad,
                "7" => $reg->hora_semana,
                "8" => $reg->horario,
                "9" => $reg->sede,
                "10" => $reg->periodo,
                "11" => $reg->email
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
}