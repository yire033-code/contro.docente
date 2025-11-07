<?php
session_start();
require_once "../modelos/Materias.php";

$Materias = new Materias();

$idUsuarioSesion = $_SESSION["idusuario"];
$fechaActual = date("Y-m-d H:i:s");

$planId = isset($_POST['planId']) ? $_POST['planId'] : '';
$idusuario = isset($_POST["idMat"]) ? limpiarCadena($_POST["idMat"]) : "";
$licenciatura = isset($_POST['licenciatura']) ? limpiarCadena($_POST['licenciatura']) : "";
$idMateria = isset($_POST["idMateria"]) ? limpiarCadena($_POST["idMateria"]) : "";
$materia = isset($_POST["idmateria"]) ? limpiarCadena($_POST["idmateria"]) : "";
$iddocente = isset($_POST["iddocente"]) ? limpiarCadena($_POST["iddocente"]) : "";
$grupo = isset($_POST["grupo"]) ? limpiarCadena($_POST["grupo"]) : "";
$horario = isset($_POST["horario"]) ? limpiarCadena($_POST["horario"]) : "";
$sede = isset($_POST["sede"]) ? limpiarCadena($_POST["sede"]) : "";
$periodo = isset($_POST["periodo"]) ? limpiarCadena($_POST["periodo"]) : "";
$htm = isset($_POST["htMat"]) ? limpiarCadena($_POST["htMat"]) : "";
$hpm = isset($_POST["hpMat"]) ? limpiarCadena($_POST["hpMat"]) : "";
$horaSemana = isset($_POST["hSemana"]) ? limpiarCadena($_POST["hSemana"]) : "";

switch ($_GET["op"]) {
    case 'listar':
        $filtro = $_GET['filtro'];
        if ($filtro != "all") {
            $f = " AND m.periodo = " . $filtro;
        } else {
            $f = "";
        }
        $rspta = $Materias->listarMaterias($f);
        // declaramos un array
        $data = array();

        while ($reg = $rspta->fetch_object()) {
            // $acciones = '<button class="btn btn-warning btn-xs" onclick="mostrar(' . $reg->idMateria . ')"><i class="fa fa-pencil"></i></button>';
            $acciones = '<button class="btn btn-info btn-xs" onclick="mostrar(`' . $reg->idMateria . '`)"><i class="fa fa-pencil"></i></button>' . ' '
                . '<button class="btn btn-danger btn-xs" onclick="eliminar(`' . $reg->idMateria . '`)"><i class="fa fa-trash"></i></button>';


            $data[] = array(
                "0" => $acciones,
                "1" => $reg->lic,
                "2" => $reg->Materia,
                "3" => $reg->nombre,
                "4" => $reg->grupo,
                "5" => '<button class="btn btn-info btn-md" onclick="verHorario(`' . $reg->idMateria . '`, `' . $reg->IDP . '`)"><i class="fa fa-eye" aria-hidden="true"></i></button>',
                "6" => $reg->sede,
                "7" => $reg->ht,
                "8" => $reg->hp,
                "9" => $reg->hora_semana,
                "10" => $reg->periodo,
                "11" => $reg->observaciones,
                "12" => ($reg->ofi == 0) ? '' : "Materia oficializada"

            );
        }

        $results = array(
            "sEcho" => 1, //info para datatables
            "iTotalRecords" => count($data), //enviamos el total de registros al datatable
            "iTotalDisplayRecords" => count($data), //enviamos el total de registros a visualizar
            "aaData" => $data
        );
        echo json_encode($results);
        // echo $rspta;

        break;
    case 'listari':
        $rspta = $Materias->listarMateriasi();
        // declaramos un array
        $data = array();

        while ($reg = $rspta->fetch_object()) {
            // $acciones = '<button class="btn btn-warning btn-xs" onclick="mostrar(' . $reg->idMateria . ')"><i class="fa fa-pencil"></i></button>';


            $data[] = array(
                "0" => $reg->lic,
                "1" => $reg->Materia,
                "2" => $reg->nombre,
                "3" => $reg->grupo,
                "4" => $reg->horario,
                "5" => $reg->sede,
                "6" => $reg->ht,
                "7" => $reg->hp,
                "8" => $reg->hora_semana,
                "9" => $reg->periodo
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
    case 'getDataIm':
        $id = $_GET['idMateria'];
        $rspta = $Materias->obtenerDetalleMateria($id);
        echo json_encode($rspta);

        break;
    case 'selectDoc':
        $rspta = $Materias->select();
        echo '<option value="0">seleccione...</option>';
        while ($reg = $rspta->fetch_object()) {
            echo '<option value=' . $reg->idusuario . '>' . $reg->nombre . ' ' . $reg->apellidos . '</option>';
        }
        break;
    case 'selectP':
        $rspta = $Materias->selectP();
        echo '<option value="0">seleccione...</option>';
        while ($reg = $rspta->fetch_object()) {
            echo '<option value=' . $reg->id . '>' . $reg->nombrep . '</option>';
        }
        break;

    case 'selectP12':
        $rspta = $Materias->selectP();
        echo '<option value="0" selected>seleccione...</option>';
        echo '<option value="all">Ver todo</option>';
        while ($reg = $rspta->fetch_object()) {
            echo '<option value=' . $reg->id . '>' . $reg->nombrep . '</option>';
        }
        break;

    case 'selectP1':
        $rspta = $Materias->selectP1();
        echo '<option value="0">seleccione...</option>';
        while ($reg = $rspta->fetch_object()) {
            echo '<option value=' . $reg->idperiodo . '>' . $reg->nombre . '</option>';
        }
        break;
    case 'guardaryeditar':
        if (empty($idusuario)) {

            $idusuario = $_SESSION["idusuario"];
            $rspta = $Materias->insertar($materia, $licenciatura, $iddocente, $grupo, $horario, $sede, $periodo, $htm, $hpm, $horaSemana, $idMateria);
            echo $rspta ? $conexion->insert_id : "err";
        } else {

            $motivo = isset($_GET['motivo']) ? limpiarCadena($_GET['motivo']) : '';

            $verOfi = $Materias->checkOficial($idusuario)->fetch_assoc();
            if ($verOfi['oficializada'] == 0) {
                $rspta = $Materias->editar($idusuario, $iddocente, $grupo, $horario, $sede, $periodo, $htm, $hpm, $horaSemana);
                echo $rspta ? "Actualizado con exito" : "Error al actualizar: " + $rspta;
            } else {
//$idusuario = $_SESSION["idusuario"];
                $rspta4 = $Materias->aDe($idusuario, $materia, $licenciatura, $iddocente, $grupo, $horario, $sede, $periodo, $htm, $hpm, $horaSemana, $idMateria);
               
                $rspta = $Materias->editar($idusuario, $iddocente, $grupo, $horario, $sede, $periodo, $htm, $hpm, $horaSemana);
                if ($rspta4 && $rspta) {
                    $rspta2 = $Materias->guardarHistorial($idusuario, $idUsuarioSesion, $fechaActual, $motivo);
                    if ($rspta2) {
                        echo "Registro actualizado y guardado en el historial";
                        $data = [
                            'idRegistro' => $idusuario,
                            'idUsuario' => $idUsuarioSesion,
                            'fecha' => $fechaActual,
                            'motivoCambio' => $motivo
                        ];

                        $options = [
                            'http' => [
                                'method' => 'POST',
                                'header' => "Content-Type: application/json",
                                'content' => json_encode($data)
                            ]
                        ];

                        
                        $context = stream_context_create($options);
                        $result = file_get_contents('http://localhost:8081', false, $context);
                    } else {
                        echo "Error creando el historial: " + $rspta2;
                    }

                } else {
                    echo "Error editando los datos: " + $rspta;
                }
            }




        }
        break;

    case 'eliminar':
        //Hash SHA256 para la contraseña
        $rspta = $Materias->eliminar($idMateria);
        echo $rspta ? "Datos eliminados correctamente" : "No se pudieron eliminar los datos";

        break;


    case 'obtenerDetalleMateria':
        $rspta = $Materias->obtenerDetalleMateria($idMateria);
        echo json_encode($rspta);
        break;
    case 'listarLic':
        $rspta = $Materias->selectLic($_GET['id']);
        echo '<option value="0">seleccione...</option>';
        while ($reg = $rspta->fetch_object()) {
            echo '<option selected value="' . $reg->lic . '">' . $reg->lic . '</option>';
        }
        break;
    case 'listarMateriaPlan':
        $rspta = $Materias->selectMatP($_GET['plan']);
        echo '<option value="0">seleccione...</option>';
        while ($reg = $rspta->fetch_object()) {
            echo '<option value=' . $reg->No . '>' . $reg->CLAVE . ' - ' . $reg->ASIGNATURA . '</option>';
        }
        break;
    case 'listarMateriaPlan2':
        $rspta = $Materias->selectMatP2($_GET['plan']);
        $data = array();
        while ($reg = $rspta->fetch_object()) {
            // $acciones = '<button class="btn btn-warning btn-xs" onclick="mostrar(' . $reg->idMateria . ')"><i class="fa fa-pencil"></i></button>';
            $data[] = array(
                "PLAN" => $reg->PLAN ? $reg->PLAN : 'Sin data'
            );
        }
        $results = array(
            "total" => count($data), //enviamos el total de registros al datatable
        );
        echo json_encode($data);
        break;
    case 'listarIDPlan':
        $rspta = $Materias->consultarPlanes();
        echo '<option value = "0">Seleccione...</option>';
        while ($reg = $rspta->fetch_object()) {
            echo '<option  value = "' . $reg->nombre . '">' . $reg->nombre . '</option>';
        }

        break;
    case 'listarIDPlan2':
        $rspta = $Materias->consultarPlanes2();
        echo '<option value = "0">Seleccione...</option>';
        while ($reg = $rspta->fetch_object()) {
            echo '<option  value = "' . $reg->No . '">' . $reg->nombre . '</option>';
        }

        break;
    case 'verMatDoc':
        $rspta = $Materias->verMateriasDocente($_GET['idDocSelect']);
        // declaramos un array
        $data = array();

        while ($reg = $rspta->fetch_object()) {
            // $acciones = '<button class="btn btn-warning btn-xs" onclick="mostrar(' . $reg->idMateria . ')"><i class="fa fa-pencil"></i></button>';


            $data[] = array(
                "0" => $reg->idlicen,
                "1" => $reg->periodo,
                "2" => $reg->ASIGNATURA,
                "3" => $reg->horario,
                "4" => $reg->grupo,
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
    case 'selectNameD':
        $rspta = $Materias->named($_GET['iddocName']);
        echo json_encode($rspta);
        break;
    case 'oficializar':
        $idMat = $_GET['idMateria'];
        $rspta = $Materias->oficializar($idMat);
        echo $rspta ? "ok" : "Ocurrio un error: " . $rspta;
        break;

    case 'oficializarP':
        $id = $_GET['idMateria'];
        $rspta = $Materias->oficializarPeriodo($id);
        echo $rspta ? "ok" : "Ocurrio un error: " . $rspta;
        break;




}
