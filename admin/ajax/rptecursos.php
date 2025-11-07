<?php
session_start();
require_once '../modelos/Rptecursos.php';

$RPTE = new Rptecursos();

switch ($_GET['op']) {
    case 'listar':
        $rspta = $RPTE->listar();
        // declaramos un array
        $data = array();

        while ($reg = $rspta->fetch_object()) {
            $data[] = array(
                "0" => $reg -> nombre . ' ' . $reg-> apellidos,
                "1" => $reg -> lic,
                "2" => $reg -> ultimoGrado,
                "3" => $reg -> espe,
                "4" => $reg->curso,
                "5" => $reg->tipocurso,
                "6" => $reg->horassemana,
                "7" => $reg->observaciones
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