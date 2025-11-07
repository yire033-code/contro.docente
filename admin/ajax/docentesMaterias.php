<?php
require_once '../modelos/DocentesMaterias.php';

$Docentes = new DocentesMaterias();

switch ($_GET['op']) {
    case 'lista':
        $rspta = $Docentes->getDocentes($_GET['pe'], $_GET['sede']);
        
        // declaramos un array
        $data = array();

        while ($reg = $rspta->fetch_object()) {
            // $acciones = '<button class="btn btn-warning btn-xs" onclick="mostrar(' . $reg->idMateria . ')"><i class="fa fa-pencil"></i></button>';
            $data[] = array(
                "0" => $reg -> periodo,
                "1" => $reg->nombre,
                "2" => $reg->ultimoGrado,
                "3" => $reg->especialidad,
                "5" => $reg->email,
                "4" => $reg->rfc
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
