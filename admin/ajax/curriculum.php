<?php
session_start();
require_once "../modelos/Curriculum.php";
error_reporting(E_ALL);


$Curriculum = new Curriculum();

$idDocenteC1 = isset($_POST['idDocenteC1']) ? limpiarCadena($_POST['idDocenteC1']) : ''; //Para info de docentes
$idCat1 = isset($_POST['idCat1']) ? limpiarCadena($_POST['idCat1']) : ''; //Para info Cat 1
$idcurso42 = isset($_POST['idcurso42']) ? limpiarCadena($_POST['idcurso42']) : '';
$idcurso11 = isset($_POST['idcurso2']) ? limpiarCadena($_POST['idcurso2']) : '';
$idcurso12 = isset($_POST['idcurso3']) ? limpiarCadena($_POST['idcurso3']) : '';
$idcurso42 = isset($_POST['idcurso42']) ? limpiarCadena($_POST['idcurso42']) : '';
//Variables para Categoria 1
$idc1 = isset($_POST['idc1']) ? limpiarCadena($_POST['idc1']) : '';
$iddoc = isset($_POST['iddoc']) ? limpiarCadena($_POST['iddoc']) : '';
$titulo = isset($_POST['titulo']) ? limpiarCadena($_POST['titulo']) : '';
$cedula = isset($_POST['cedula']) ? limpiarCadena($_POST['cedula']) : '';
$edad = isset($_POST['edad']) ? limpiarCadena($_POST['edad']) : '';
$nacionalidad = isset($_POST['nacionalidad']) ? limpiarCadena($_POST['nacionalidad']) : '';
$curp = isset($_POST['curp']) ? limpiarCadena($_POST['curp']) : '';
$calle = isset($_POST['calle']) ? limpiarCadena($_POST['calle']) : '';
$numero = isset($_POST['numero']) ? limpiarCadena($_POST['numero']) : '';
$colonia = isset($_POST['colonia']) ? limpiarCadena($_POST['colonia']) : '';
$delegacion = isset($_POST['delegacion']) ? limpiarCadena($_POST['delegacion']) : '';
$entidad = isset($_POST['entidad']) ? limpiarCadena($_POST['entidad']) : '';
$cp = isset($_POST['cp']) ? limpiarCadena($_POST['cp']) : '';
$tel1 = isset($_POST['tel1']) ? limpiarCadena($_POST['tel1']) : '';
$tel2 = isset($_POST['tel2']) ? limpiarCadena($_POST['tel2']) : '';
$correo = isset($_POST['correo']) ? limpiarCadena($_POST['correo']) : '';
$pdf = isset($_FILES["pdfc1"]["tmp_name"]) ? limpiarCadena($_FILES["pdfc1"]["tmp_name"]) : "";

//Variables Para Categoria 2
$idCATEGORIA2 = isset($_POST['idCATEGORIA2']) ? limpiarCadena($_POST['idCATEGORIA2']) : '';
$ruta123 = isset($_POST['ruta123']) ? limpiarCadena($_POST['ruta123']) : '';
$idc2 = isset($_POST['idc2']) ? limpiarCadena($_POST['idc2']) : '';

$NivelE = isset($_POST['nivelEducativo']) ? limpiarCadena(($_POST['nivelEducativo'])) : '';
$institucionEducativa = isset($_POST['institucionEducativa']) ? limpiarCadena(($_POST['institucionEducativa'])) : '';
$inicio = isset($_POST['inicio']) ? limpiarCadena(($_POST['inicio'])) : '';
$fin = isset($_POST['fin']) ? limpiarCadena(($_POST['fin'])) : '';
$estatus = isset($_POST['estatus']) ? limpiarCadena($_POST['estatus']) : '';

//Variables para cat 3
$idc3 = isset($_POST['idc3']) ? limpiarCadena($_POST['idc3']) : '';
$iddoc = isset($_POST['iddoc']) ? limpiarCadena($_POST['iddoc']) : '';

//1: Insertar o editar
$idCATEGORIA3 = isset($_POST['idCATEGORIA3']) ? limpiarCadena($_POST['idCATEGORIA3']) : '';
$certificacion = isset($_POST['certificacion']) ? limpiarCadena($_POST['certificacion']) : '';
$institucion3 = isset($_POST['institucion']) ? limpiarCadena($_POST['institucion']) : '';
$periodoInicio = isset($_POST['inicio']) ? limpiarCadena($_POST['inicio']) : '';
$periodoFin = isset($_POST['fin']) ? limpiarCadena($_POST['fin']) : '';

//Variables para Cat 4 
$idCATEGORIA4 = isset($_POST['idCATEGORIA4']) ? limpiarCadena($_POST['idCATEGORIA4']) : '';
$idc4 = isset($_POST['idc4']) ? limpiarCadena($_POST['idc4']) : '';
$iddoc = isset($_POST['iddoc']) ? limpiarCadena($_POST['iddoc']) : '';
$organismo = isset($_POST['organismo']) ? limpiarCadena(($_POST['organismo'])) : '';
$cargo = isset($_POST['cargo']) ? limpiarCadena(($_POST['cargo'])) : '';
$in4 = isset($_POST['in4']) ? limpiarCadena(($_POST['in4'])) : '';
$fin4 = isset($_POST['fin4']) ? limpiarCadena(($_POST['fin4'])) : '';

//cat 5
$idCATEGORIA5 = isset($_POST['idCATEGORIA5']) ? limpiarCadena($_POST['idCATEGORIA5']) : '';
$iddoc = isset($_POST['iddoc']) ? limpiarCadena($_POST['iddoc']) : '';
$idc5 = isset($_POST['idc5']) ? limpiarCadena($_POST['idc5']) : '';
$nombree = isset($_POST['nombree']) ? limpiarCadena($_POST['nombree']) : '';
$institucion = isset($_POST['institucion5']) ? limpiarCadena($_POST['institucion5']) : '';
$fecha5 = isset($_POST['fecha5']) ? limpiarCadena($_POST['fecha5']) : '';
$valor = isset($_POST['valor']) ? limpiarCadena($_POST['valor']) : '';

//cat 6
$idCATEGORIA6 = isset($_POST['idCATEGORIA6']) ? limpiarCadena($_POST['idCATEGORIA6']) : '';
$iddoc = isset($_POST['iddoc']) ? limpiarCadena($_POST['iddoc']) : '';
$idc6 = isset($_POST['idc6']) ? limpiarCadena($_POST['idc6']) : '';
$nombree6 = isset($_POST['nombree6']) ? limpiarCadena($_POST['nombree6']) : '';
$institucion6 = isset($_POST['institucion6']) ? limpiarCadena($_POST['institucion6']) : '';
$fecha6 = isset($_POST['fecha6']) ? limpiarCadena($_POST['fecha6']) : '';
$valor6 = isset($_POST['valor6']) ? limpiarCadena($_POST['valor6']) : '';

//cat 7
$idCATEGORIA7 = isset($_POST['idCATEGORIA7']) ? limpiarCadena($_POST['idCATEGORIA7']) : '';
$iddoc = isset($_POST['iddoc']) ? limpiarCadena($_POST['iddoc']) : '';
$idc7 = isset($_POST['idc7']) ? limpiarCadena($_POST['idc7']) : '';
$puesto7 = isset($_POST['puesto7']) ? limpiarCadena($_POST['puesto7']) : '';
$funciones7 = isset($_POST['funciones7']) ? limpiarCadena($_POST['funciones7']) : '';
$institucion7 = isset($_POST['institucion7']) ? limpiarCadena($_POST['institucion7']) : '';
$inico7 = isset($_POST['inico7']) ? limpiarCadena($_POST['inico7']) : '';
$fin7 = isset($_POST['fin7']) ? limpiarCadena($_POST['fin7']) : '';

//cat 8
$idCATEGORIA8 = isset($_POST['idCATEGORIA8']) ? limpiarCadena($_POST['idCATEGORIA8']) : '';
$iddoc = isset($_POST['iddoc']) ? limpiarCadena($_POST['iddoc']) : '';
$idc8 = isset($_POST['idc8']) ? limpiarCadena($_POST['idc8']) : '';
$nombredeasignatura8 = isset($_POST['nombredeasignatura8']) ? limpiarCadena($_POST['nombredeasignatura8']) : '';
$institucion8 = isset($_POST['institucion8']) ? limpiarCadena($_POST['institucion8']) : '';
$lic8 = isset($_POST['Lic8']) ? limpiarCadena($_POST['Lic8']) : '';
$inicio8 = isset($_POST['inicio8']) ? limpiarCadena($_POST['inicio8']) : '';
$fin8 = isset($_POST['fin8']) ? limpiarCadena($_POST['fin8']) : '';
//cat9
$idCATEGORIA9 = isset($_POST['idCATEGORIA9']) ? limpiarCadena($_POST['idCATEGORIA9']) : '';
$iddoc = isset($_POST['iddoc']) ? limpiarCadena($_POST['iddoc']) : '';
$idc9 = isset($_POST['idc9']) ? limpiarCadena($_POST['idc9']) : '';
$evento9 = isset($_POST['evento9']) ? limpiarCadena($_POST['evento9']) : '';
$modalidad9 = isset($_POST['modalidad9']) ? limpiarCadena($_POST['modalidad9']) : '';
$lugar9 = isset($_POST['lugar9']) ? limpiarCadena($_POST['lugar9']) : '';
$fecha9 = isset($_POST['fecha9']) ? limpiarCadena($_POST['fecha9']) : '';
//cat10
$idCATEGORIA10 = isset($_POST['idCATEGORIA10']) ? limpiarCadena($_POST['idCATEGORIA10']) : '';
$iddoc = isset($_POST['iddoc']) ? limpiarCadena($_POST['iddoc']) : '';
$idc10 = isset($_POST['idc10']) ? limpiarCadena($_POST['idc10']) : '';
$nombre10 = isset($_POST['nombre10']) ? limpiarCadena($_POST['nombre10']) : '';
$institucion10 = isset($_POST['institucion10']) ? limpiarCadena($_POST['institucion10']) : '';
$inicio10 = isset($_POST['inicio10']) ? limpiarCadena($_POST['inicio10']) : '';
$fin10 = isset($_POST['fin10']) ? limpiarCadena($_POST['fin10']) : '';
$horas10 = isset($_POST['horas10']) ? limpiarCadena($_POST['horas10']) : '';
//cat11
$idCATEGORIA11 = isset($_POST['idCATEGORIA11']) ? limpiarCadena($_POST['idCATEGORIA11']) : '';
$iddoc = isset($_POST['iddoc']) ? limpiarCadena($_POST['iddoc']) : '';
$idc11 = isset($_POST['idc11']) ? limpiarCadena($_POST['idc11']) : '';
$nombre11 = isset($_POST['nombre11']) ? limpiarCadena($_POST['nombre11']) : '';
$evento11 = isset($_POST['evento11']) ? limpiarCadena($_POST['evento11']) : '';
$modalidad11 = isset($_POST['modalidad11']) ? limpiarCadena($_POST['modalidad11']) : '';
$fecha11 = isset($_POST['fecha11']) ? limpiarCadena($_POST['fecha11']) : '';
//cat12
$idCATEGORIA12 = isset($_POST['idCATEGORIA12']) ? limpiarCadena($_POST['idCATEGORIA12']) : '';
$iddoc = isset($_POST['iddoc']) ? limpiarCadena($_POST['iddoc']) : '';
$idc12 = isset($_POST['idc12']) ? limpiarCadena($_POST['idc12']) : '';
$nombre12 = isset($_POST['nombre12']) ? limpiarCadena($_POST['nombre12']) : '';
$publicado12 = isset($_POST['publicado12']) ? limpiarCadena($_POST['publicado12']) : '';
$fecha12 = isset($_POST['fecha12']) ? limpiarCadena($_POST['fecha12']) : '';
//cat13
$idCATEGORIA13 = isset($_POST['idCATEGORIA13']) ? limpiarCadena($_POST['idCATEGORIA13']) : '';
$iddoc = isset($_POST['iddoc']) ? limpiarCadena($_POST['iddoc']) : '';
$idc13 = isset($_POST['idc13']) ? limpiarCadena($_POST['idc13']) : '';
$nombre13 = isset($_POST['nombre13']) ? limpiarCadena($_POST['nombre13']) : '';
$nombreT13 = isset($_POST['nombreT13']) ? limpiarCadena($_POST['nombreT13']) : '';
$fecha13 = isset($_POST['fecha13']) ? limpiarCadena($_POST['fecha13']) : '';
//cat14
$idCATEGORIA14 = isset($_POST['idCATEGORIA14']) ? limpiarCadena($_POST['idCATEGORIA14']) : '';
$iddoc = isset($_POST['iddoc']) ? limpiarCadena($_POST['iddoc']) : '';
$idc14 = isset($_POST['idc14']) ? limpiarCadena($_POST['idc14']) : '';
$nombre14 = isset($_POST['nombre14']) ? limpiarCadena($_POST['nombre14']) : '';
$nombreT14 = isset($_POST['nombreT14']) ? limpiarCadena($_POST['nombreT14']) : '';
$fecha14 = isset($_POST['fecha14']) ? limpiarCadena($_POST['fecha14']) : '';
//cat14
$idCATEGORIA15 = isset($_POST['idCATEGORIA15']) ? limpiarCadena($_POST['idCATEGORIA15']) : '';
// $iddoc = isset($_POST['iddoc']) ? limpiarCadena($_POST['iddoc']) : '';
$idc15 = isset($_POST['idc15']) ? limpiarCadena($_POST['idc15']) : '';
$institucion15 = isset($_POST['institucion15']) ? limpiarCadena($_POST['institucion15']) : '';
$año15 = isset($_POST['fecha15']) ? limpiarCadena($_POST['fecha15']) : '';
$funcion15 = isset($_POST['funcion15']) ? limpiarCadena($_POST['funcion15']) : '';
//cat 17 

$idCATEGORIA17 = isset($_POST['idCATEGORIA17']) ? limpiarCadena($_POST['idCATEGORIA17']) : '';
$idc17 = isset($_POST['idc17']) ? limpiarCadena($_POST['idc17']) : '';
$nDocumento17 = isset($_POST['nDocumento']) ? limpiarCadena($_POST['nDocumento']) : "";
//Fin

switch ($_GET["op"]) {
    case 'listar':
        $estado1 = $_GET['est123'];
        $numcat = $_GET['cat'];
        $iddoccat115 = $_GET['iddoc'];
        switch ($_GET['cat']) {
            case '1':

                $rspta = $Curriculum->listarCat($numcat, $iddoccat115);
                // declaramos un array
                $data = array();

                while ($reg = $rspta->fetch_object()) {
                    // $acciones = '<button class="btn btn-warning btn-xs" onclick="mostrar(' . $reg->idMateria . ')"><i class="fa fa-pencil"></i></button>';
                    $acciones = '<button class="btn btn-info btn-xs" ' . $estado1 . ' onclick="mostrarC1(' . $reg->inC . ')"><i class="fa fa-pencil"></i></button>' . ' '
                        . '<button class="btn btn-danger btn-xs" ' . $estado1 . '  onclick="eliminarrrC1(' . $reg->inC . ')"><i class="fa fa-trash"></i></button>';


                    $data[] = array(
                        "0" => $acciones,
                        "1" => $reg->nombreCat,
                        "2" => $reg->apellidos . ' ' . $reg->nombre,
                        "3" => $reg->ultimoGrado,
                        "4" => $reg->cedula,
                        "5" => $reg->edad . ' años',
                        "6" => $reg->nacionalidad,
                        "7" => $reg->curp,
                        "8" => $reg->calle . ' ' . $reg->num . ', ' . $reg->colonia . ', ' . $reg->delegacion . ', ' . $reg->entidad . ', ' . 'C.P ' . $reg->cp,
                        "9" => $reg->FIJO,
                        "10" => $reg->MOVIL,
                        "11" => $reg->correo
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
            case '2':
                $rspta = $Curriculum->listarCat2($numcat, $iddoccat115);
                // declaramos un array
                $data = array();

                while ($reg = $rspta->fetch_object()) {
                    // $acciones = '<button class="btn btn-warning btn-xs" onclick="mostrar(' . $reg->idMateria . ')"><i class="fa fa-pencil"></i></button>';
                    $acciones = '<button class="btn btn-info btn-xs" ' . $estado1 . ' onclick="mostrarCAT2(' . $reg->idcat2 . ')"><i class="fa fa-pencil"></i></button>' . ' '
                        . '<button class="btn btn-danger btn-xs" ' . $estado1 . ' onclick="eliminarC2(' . $reg->idcat2 . ')"><i class="fa fa-trash"></i></button>';


                    $data[] = array(
                        "0" => $acciones,
                        "1" => $reg->nombreCat,
                        "2" => $reg->nivelEducativo,
                        "3" => $reg->institucion,
                        "4" => $reg->periodo,
                        "5" => $reg->estatus,
                        "6" => '<center>
                        <button class = "btn btn-dark" onclick = "abrirpdfCAT2(' . $reg->idcat2 . ')"><i class="fa fa-file-pdf-o fa-2x" aria-hidden="true"></i></button>' .
                            ' ' .
                            '<button class = "btn btn-dark" onclick = "abrirpdfCAT2MODAL(' . $reg->idcat2 . ')"><i class="fa-regular fa-window-maximize fa-2x"></i></button>
                        </center>'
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
            case '3':
                $rspta = $Curriculum->listarCat3($numcat, $iddoccat115);
                // declaramos un array
                $data = array();

                while ($reg = $rspta->fetch_object()) {
                    // $acciones = '<button class="btn btn-warning btn-xs" onclick="mostrar(' . $reg->idMateria . ')"><i class="fa fa-pencil"></i></button>';
                    $acciones = '<button class="btn btn-info btn-xs" ' . $estado1 . ' onclick="mostrarCAT3(' . $reg->idc . ')"><i class="fa fa-pencil"></i></button>' . ' '
                        . '<button class="btn btn-danger btn-xs" ' . $estado1 . ' onclick="eliminarC3(' . $reg->idc . ')"><i class="fa fa-trash"></i></button>';


                    $data[] = array(
                        "0" => $acciones,
                        "1" => $reg->categoria,
                        "2" => $reg->certificacion,
                        "3" => $reg->institucion,
                        "4" => $reg->periodo,
                        "5" => '<center>
                        <button class = "btn btn-dark" onclick = "abrirpdfCAT3(' . $reg->idc . ')"><i class="fa fa-file-pdf-o fa-2x" aria-hidden="true"></i></button>' .
                            ' ' .
                            '<button class = "btn btn-dark" onclick = "abrirpdfCAT3MODAL(' . $reg->idc . ')"><i class="fa-regular fa-window-maximize fa-2x"></i></button>
                        </center>'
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
            case '4':
                $rspta = $Curriculum->listarCat4($numcat, $iddoccat115);
                // declaramos un array
                $data = array();

                while ($reg = $rspta->fetch_object()) {
                    // $acciones = '<button class="btn btn-warning btn-xs" onclick="mostrar(' . $reg->idMateria . ')"><i class="fa fa-pencil"></i></button>';
                    $acciones = '<button class="btn btn-info btn-xs" ' . $estado1 . ' onclick="mostrarCAT4(' . $reg->idc . ')"><i class="fa fa-pencil"></i></button>' . ' '
                        . '<button class="btn btn-danger btn-xs" ' . $estado1 . ' onclick="eliminarC4(' . $reg->idc . ')"><i class="fa fa-trash"></i></button>';


                    $data[] = array(
                        "0" => $acciones,
                        "1" => $reg->nombreCat,
                        "2" => $reg->organismo,
                        "3" => $reg->cargo,
                        "4" => $reg->periodo,
                        "5" => '<center>
                            <button class = "btn btn-dark" onclick = "abrirpdfCAT4(' . $reg->idc . ')"><i class="fa fa-file-pdf-o fa-2x" aria-hidden="true"></i></button>' .
                            ' ' .
                            '<button class = "btn btn-dark" onclick = "abrirpdfCAT4MODAL(' . $reg->idc . ')"><i class="fa-regular fa-window-maximize fa-2x"></i></button>
                            </center>'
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
            case '5':
                $rspta = $Curriculum->listarCat5($iddoccat115);
                // declaramos un array
                $data = array();

                while ($reg = $rspta->fetch_object()) {
                    // $acciones = '<button class="btn btn-warning btn-xs" onclick="mostrar(' . $reg->idMateria . ')"><i class="fa fa-pencil"></i></button>';
                    $acciones = '<button class="btn btn-info btn-xs" ' . $estado1 . ' onclick="mostrarCAT5(' . $reg->idc . ')"><i class="fa fa-pencil"></i></button>' . ' '
                        . '<button class="btn btn-danger btn-xs" ' . $estado1 . ' onclick="eliminarC5(' . $reg->idc . ')"><i class="fa fa-trash"></i></button>';


                    $data[] = array(
                        "0" => $acciones,
                        "1" => $reg->nombreCat,
                        "2" => $reg->nombre,
                        "3" => $reg->institucion,
                        "4" => $reg->fecha,
                        "5" => $reg->valor,
                        "6" => '<center>
                                <button class = "btn btn-dark" onclick = "abrirpdfCAT5(' . $reg->idc . ')"><i class="fa fa-file-pdf-o fa-2x" aria-hidden="true"></i></button>' .
                            ' ' .
                            '<button class = "btn btn-dark" onclick = "abrirpdfCAT5MODAL(' . $reg->idc . ')"><i class="fa-regular fa-window-maximize fa-2x"></i></button>
                                </center>'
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
            case '6':
                $rspta = $Curriculum->listarCat6($iddoccat115);
                // declaramos un array
                $data = array();

                while ($reg = $rspta->fetch_object()) {
                    // $acciones = '<button class="btn btn-warning btn-xs" onclick="mostrar(' . $reg->idMateria . ')"><i class="fa fa-pencil"></i></button>';
                    $acciones = '<button class="btn btn-info btn-xs" ' . $estado1 . ' onclick="mostrarCAT6(' . $reg->idc . ')"><i class="fa fa-pencil"></i></button>' . ' '
                        . '<button class="btn btn-danger btn-xs" ' . $estado1 . ' onclick="eliminarC6(' . $reg->idc . ')"><i class="fa fa-trash"></i></button>';


                    $data[] = array(
                        "0" => $acciones,
                        "1" => $reg->nombreCat,
                        "2" => $reg->nombre,
                        "3" => $reg->institucion,
                        "4" => $reg->fecha,
                        "5" => $reg->valor,
                        "6" => '<center>
                                <button class = "btn btn-dark" onclick = "abrirpdfCAT6(' . $reg->idc . ')"><i class="fa fa-file-pdf-o fa-2x" aria-hidden="true"></i></button>' .
                            ' ' .
                            '<button class = "btn btn-dark" onclick = "abrirpdfCAT6MODAL(' . $reg->idc . ')"><i class="fa-regular fa-window-maximize fa-2x"></i></button>
                                </center>'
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
            case '7':
                $rspta = $Curriculum->listarCat7($iddoccat115);
                // declaramos un array
                $data = array();

                while ($reg = $rspta->fetch_object()) {
                    // $acciones = '<button class="btn btn-warning btn-xs" onclick="mostrar(' . $reg->idMateria . ')"><i class="fa fa-pencil"></i></button>';
                    $acciones = '<button class="btn btn-info btn-xs" ' . $estado1 . ' onclick="mostrarCAT7(' . $reg->idc . ')"><i class="fa fa-pencil"></i></button>' . ' '
                        . '<button class="btn btn-danger btn-xs" ' . $estado1 . ' onclick="eliminarC7(' . $reg->idc . ')"><i class="fa fa-trash"></i></button>';


                    $data[] = array(
                        "0" => $acciones,
                        "1" => $reg->nombreCat,
                        "2" => $reg->puesto,
                        "3" => $reg->funciones,
                        "4" => $reg->institucion,
                        "5" => $reg->periodo,
                        "6" => '<center>
                                <button class = "btn btn-dark" ' . $estado1 . ' onclick = "abrirpdfCAT7(' . $reg->idc . ')"><i class="fa fa-file-pdf-o fa-2x" aria-hidden="true"></i></button>' .
                            ' ' .
                            '<button class = "btn btn-dark" ' . $estado1 . ' onclick = "abrirpdfCAT7MODAL(' . $reg->idc . ')"><i class="fa-regular fa-window-maximize fa-2x"></i></button>
                                </center>'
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
            case '8':
                $rspta = $Curriculum->listarCat8($iddoccat115);
                // declaramos un array
                $data = array();

                while ($reg = $rspta->fetch_object()) {
                    // $acciones = '<button class="btn btn-warning btn-xs" onclick="mostrar(' . $reg->idMateria . ')"><i class="fa fa-pencil"></i></button>';
                    $acciones = '<button class="btn btn-info btn-xs" ' . $estado1 . ' onclick="mostrarCAT8(' . $reg->idc . ')"><i class="fa fa-pencil"></i></button>' . ' '
                        . '<button class="btn btn-danger btn-xs" ' . $estado1 . ' onclick="eliminarC8(' . $reg->idc . ')"><i class="fa fa-trash"></i></button>';


                    $data[] = array(
                        "0" => $acciones,
                        "1" => $reg->nombreCat,
                        "2" => $reg->nAsignatura,
                        "3" => $reg->institucion,
                        "4" => $reg->lic,
                        "5" => $reg->periodo,
                        "6" => '<center>
                                <button class = "btn btn-dark" onclick = "abrirpdfCAT8(' . $reg->idc . ')"><i class="fa fa-file-pdf-o fa-2x" aria-hidden="true"></i></button>' .
                            ' ' .
                            '<button class = "btn btn-dark" onclick = "abrirpdfCAT8MODAL(' . $reg->idc . ')"><i class="fa-regular fa-window-maximize fa-2x"></i></button>
                                </center>'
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
            case '9':
                $rspta = $Curriculum->listarCat9($iddoccat115);
                // declaramos un array
                $data = array();

                while ($reg = $rspta->fetch_object()) {
                    // $acciones = '<button class="btn btn-warning btn-xs" onclick="mostrar(' . $reg->idMateria . ')"><i class="fa fa-pencil"></i></button>';
                    $acciones = '<button class="btn btn-info btn-xs" ' . $estado1 . ' onclick="mostrarCAT9(' . $reg->idc . ')"><i class="fa fa-pencil"></i></button>' . ' '
                        . '<button class="btn btn-danger btn-xs" ' . $estado1 . ' onclick="eliminarC9(' . $reg->idc . ')"><i class="fa fa-trash"></i></button>';


                    $data[] = array(
                        "0" => $acciones,
                        "1" => $reg->cat,
                        "2" => $reg->evento,
                        "3" => $reg->modalidad,
                        "4" => $reg->lugar,
                        "5" => $reg->fecha,
                        "6" => '<center>
                                <button class = "btn btn-dark" onclick = "abrirpdfCAT9(' . $reg->idc . ')"><i class="fa fa-file-pdf-o fa-2x" aria-hidden="true"></i></button>' .
                            ' ' .
                            '<button class = "btn btn-dark" onclick = "abrirpdfCAT9MODAL(' . $reg->idc . ')"><i class="fa-regular fa-window-maximize fa-2x"></i></button>
                                </center>'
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
            case '10':
                $rspta = $Curriculum->listarCat10($iddoccat115);
                // declaramos un array
                $data = array();

                while ($reg = $rspta->fetch_object()) {
                    // $acciones = '<button class="btn btn-warning btn-xs" onclick="mostrar(' . $reg->idMateria . ')"><i class="fa fa-pencil"></i></button>';
                    $acciones = '<button class="btn btn-info btn-xs" ' . $estado1 . ' onclick="mostrarCAT10(' . $reg->idc . ')"><i class="fa fa-pencil"></i></button>' . ' '
                        . '<button class="btn btn-danger btn-xs" ' . $estado1 . ' onclick="eliminarC10(' . $reg->idc . ')"><i class="fa fa-trash"></i></button>';


                    $data[] = array(
                        "0" => $acciones,
                        "1" => $reg->cat,
                        "2" => $reg->nombre,
                        "3" => $reg->institucion,
                        "4" => $reg->Fecha,
                        "5" => '<center>
                                    <button class = "btn btn-dark" onclick = "abrirpdfCAT10(' . $reg->idc . ')"><i class="fa fa-file-pdf-o fa-2x" aria-hidden="true"></i></button>' .
                            ' ' .
                            '<button class = "btn btn-dark" onclick = "abrirpdfCAT10MODAL(' . $reg->idc . ')"><i class="fa-regular fa-window-maximize fa-2x"></i></button>
                                    </center>'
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
            case '11':
                $rspta = $Curriculum->listarCat11($iddoccat115);
                // declaramos un array 
                $data = array();

                while ($reg = $rspta->fetch_object()) {
                    // $acciones = '<button class="btn btn-warning btn-xs" onclick="mostrar(' . $reg->idMateria . ')"><i class="fa fa-pencil"></i></button>';
                    $acciones = '<button class="btn btn-info btn-xs" ' . $estado1 . ' onclick="mostrarCAT11(' . $reg->idc . ')"><i class="fa fa-pencil"></i></button>' . ' '
                        . '<button class="btn btn-danger btn-xs" ' . $estado1 . ' onclick="eliminarC11(' . $reg->idc . ')"><i class="fa fa-trash"></i></button>';


                    $data[] = array(
                        "0" => $acciones,
                        "1" => $reg->cat,
                        "2" => $reg->nombre,
                        "3" => $reg->evento,
                        "4" => $reg->modalidad,
                        "5" => $reg->fecha,
                        "6" => '<center>
                                        <button class = "btn btn-dark" onclick = "abrirpdfCAT11(' . $reg->idc . ')"><i class="fa fa-file-pdf-o fa-2x" aria-hidden="true"></i></button>' .
                            ' ' .
                            '<button class = "btn btn-dark" onclick = "abrirpdfCAT11MODAL(' . $reg->idc . ')"><i class="fa-regular fa-window-maximize fa-2x"></i></button>
                                        </center>'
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
            case '12':
                $rspta = $Curriculum->listarCat12($iddoccat115);
                // declaramos un array 
                $data = array();

                while ($reg = $rspta->fetch_object()) {
                    // $acciones = '<button class="btn btn-warning btn-xs" onclick="mostrar(' . $reg->idMateria . ')"><i class="fa fa-pencil"></i></button>';
                    $acciones = '<button class="btn btn-info btn-xs" ' . $estado1 . ' onclick="mostrarCAT12(' . $reg->idc . ')"><i class="fa fa-pencil"></i></button>' . ' '
                        . '<button class="btn btn-danger btn-xs" ' . $estado1 . ' onclick="eliminarC12(' . $reg->idc . ')"><i class="fa fa-trash"></i></button>';
                    $data[] = array(
                        "0" => $acciones,
                        "1" => $reg->cat,
                        "2" => $reg->nombre,
                        "3" => $reg->publicado,
                        "4" => $reg->fecha,
                        "5" => '<center>
                                        <button class = "btn btn-dark" onclick = "abrirpdfCAT12(' . $reg->idc . ')"><i class="fa fa-file-pdf-o fa-2x" aria-hidden="true"></i></button>' .
                            ' ' .
                            '<button class = "btn btn-dark" onclick = "abrirpdfCAT12MODAL(' . $reg->idc . ')"><i class="fa-regular fa-window-maximize fa-2x"></i></button>
                                        </center>'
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
            case '13':
                $rspta = $Curriculum->listarCat13($iddoccat115);
                // declaramos un array 
                $data = array();

                while ($reg = $rspta->fetch_object()) {
                    // $acciones = '<button class="btn btn-warning btn-xs" onclick="mostrar(' . $reg->idMateria . ')"><i class="fa fa-pencil"></i></button>';
                    $acciones = '<button class="btn btn-info btn-xs" ' . $estado1 . ' onclick="mostrarCAT13(' . $reg->idc . ')"><i class="fa fa-pencil"></i></button>' . ' '
                        . '<button class="btn btn-danger btn-xs" ' . $estado1 . ' onclick="eliminarC13(' . $reg->idc . ')"><i class="fa fa-trash"></i></button>';


                    $data[] = array(
                        "0" => $acciones,
                        "1" => $reg->cat,
                        "2" => $reg->nAlumno,
                        "3" => $reg->nTrabajo,
                        "4" => $reg->mesA,
                        "5" => '<center>
                                            <button class = "btn btn-dark" onclick = "abrirpdfCAT13(' . $reg->idc . ')"><i class="fa fa-file-pdf-o fa-2x" aria-hidden="true"></i></button>' .
                            ' ' .
                            '<button class = "btn btn-dark" onclick = "abrirpdfCAT13MODAL(' . $reg->idc . ')"><i class="fa-regular fa-window-maximize fa-2x"></i></button>
                                            </center>'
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
            case '14':
                $rspta = $Curriculum->listarCat14($iddoccat115);
                // declaramos un array 
                $data = array();

                while ($reg = $rspta->fetch_object()) {
                    // $acciones = '<button class="btn btn-warning btn-xs" onclick="mostrar(' . $reg->idMateria . ')"><i class="fa fa-pencil"></i></button>';
                    $acciones = '<button class="btn btn-info btn-xs" ' . $estado1 . ' onclick="mostrarCAT14(' . $reg->idc . ')"><i class="fa fa-pencil"></i></button>' . ' '
                        . '<button class="btn btn-danger btn-xs" ' . $estado1 . ' onclick="eliminarC14(' . $reg->idc . ')"><i class="fa fa-trash"></i></button>';


                    $data[] = array(
                        "0" => $acciones,
                        "1" => $reg->cat,
                        "2" => $reg->nAlumno,
                        "3" => $reg->nTrabajo,
                        "4" => $reg->mesA,
                        "5" => '<center>
                                                <button class = "btn btn-dark" onclick = "abrirpdfCAT14(' . $reg->idc . ')"><i class="fa fa-file-pdf-o fa-2x" aria-hidden="true"></i></button>' .
                            ' ' .
                            '<button class = "btn btn-dark" onclick = "abrirpdfCAT14MODAL(' . $reg->idc . ')"><i class="fa-regular fa-window-maximize fa-2x"></i></button>
                                                </center>'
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
            case '15':
                $rspta = $Curriculum->listarCat15($iddoccat115);
                // declaramos un array 
                $data = array();

                while ($reg = $rspta->fetch_object()) {
                    // $acciones = '<button class="btn btn-warning btn-xs" onclick="mostrar(' . $reg->idMateria . ')"><i class="fa fa-pencil"></i></button>';
                    $acciones = '<button class="btn btn-info btn-xs" ' . $estado1 . ' onclick="mostrarCAT15(' . $reg->idc . ')"><i class="fa fa-pencil"></i></button>' . ' '
                        . '<button class="btn btn-danger btn-xs" ' . $estado1 . ' onclick="eliminarC15(' . $reg->idc . ')"><i class="fa fa-trash"></i></button>';


                    $data[] = array(
                        "0" => $acciones,
                        "1" => $reg->cat,
                        "2" => $reg->institucion,
                        "3" => $reg->año,
                        "4" => $reg->funcion,
                        "5" => '<center>
                                                    <button class = "btn btn-dark" onclick = "abrirpdfCAT15(' . $reg->idc . ')"><i class="fa fa-file-pdf-o fa-2x" aria-hidden="true"></i></button>' .
                            ' ' .
                            '<button class = "btn btn-dark" onclick = "abrirpdfCAT15MODAL(' . $reg->idc . ')"><i class="fa-regular fa-window-maximize fa-2x"></i></button>
                                                    </center>'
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
            case '17':
                $rspta = $Curriculum->listarCat17($iddoccat115);
                // declaramos un array 
                $data = array();

                while ($reg = $rspta->fetch_object()) {
                    // $acciones = '<button class="btn btn-warning btn-xs" onclick="mostrar(' . $reg->idMateria . ')"><i class="fa fa-pencil"></i></button>';
                    $acciones = '<button class="btn btn-info btn-xs" ' . $estado1 . ' onclick="mostrarCAT17(' . $reg->idc . ')"><i class="fa fa-pencil"></i></button>' . ' '
                        . '<button class="btn btn-danger btn-xs" ' . $estado1 . ' onclick="eliminarC17(' . $reg->idc . ')"><i class="fa fa-trash"></i></button>';


                    $data[] = array(
                        "0" => $acciones,
                        "1" => $reg->cat,
                        "2" => $reg->Nombre_Del_Documento,
                        "3" => '<center>
                                                        <button class = "btn btn-dark" onclick = "window.open(`' . $reg->ruta . '`)"><i class="fa fa-file-pdf-o fa-2x" aria-hidden="true"></i></button>' .
                            ' ' .
                            '<button class = "btn btn-dark" onclick = "abrirpdfCAT17MODAL(' . $reg->idc . ')"><i class="fa-regular fa-window-maximize fa-2x"></i></button>
                                                        </center>'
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
        break;
    case 'obtenerDetalleDocente':
        $rspta = $Curriculum->obtenerDetalleDocente($idDocenteC1)->fetch_assoc();
        echo json_encode($rspta);
        break;
    case 'MostrarCat1':
        $rspta = $Curriculum->MostrarCat1($idCat1)->fetch_assoc();
        echo json_encode($rspta);
        // echo $rspta;
        break;
    case 'MostrarCAT2':
        $rspta = $Curriculum->MostrarCAT2($idCATEGORIA2);
        echo json_encode($rspta);
        break;
    case 'MostrarCat3':
        $rspta = $Curriculum->MostrarCat3($idCATEGORIA3);
        echo json_encode($rspta);
        // echo $rspta;
        break;
    case 'MostrarCat4':
        $rspta = $Curriculum->MostrarCat4($idCATEGORIA4);
        echo json_encode($rspta);
        // echo $rspta;
        break;
    case 'MostrarCat5':
        $rspta = $Curriculum->MostrarCat5($idCATEGORIA5);
        echo json_encode($rspta);
        // echo $rspta;
        break;
    case 'MostrarCat6':
        $rspta = $Curriculum->MostrarCat6($idCATEGORIA6);
        echo json_encode($rspta);
        // echo $rspta;
        break;
    case 'MostrarCat7':
        $rspta = $Curriculum->MostrarCat7($idCATEGORIA7);
        echo json_encode($rspta);
        // echo $rspta;
        break;
    case 'MostrarCat8':
        $rspta = $Curriculum->MostrarCat8($idCATEGORIA8);
        echo json_encode($rspta);
        // echo $rspta;
        break;
    case 'MostrarCat9':
        $rspta = $Curriculum->MostrarCat9($idCATEGORIA9);
        echo json_encode($rspta);
        // echo $rspta;
        break;
    case 'MostrarCat10':
        $rspta = $Curriculum->MostrarCat10($idCATEGORIA10);
        echo json_encode($rspta);
        // echo $rspta;
        break;
    case 'MostrarCat11':
        $rspta = $Curriculum->MostrarCat11($idCATEGORIA11);
        echo json_encode($rspta);
        // echo $rspta;
        break;
    case 'MostrarCat12':
        $rspta = $Curriculum->MostrarCat12($idCATEGORIA12);
        echo json_encode($rspta);
        // echo $rspta;
        break;
    case 'MostrarCat13':
        $rspta = $Curriculum->MostrarCat13($idCATEGORIA13);
        echo json_encode($rspta);
        // echo $rspta;
        break;
    case 'MostrarCat14':
        $rspta = $Curriculum->MostrarCat14($idCATEGORIA14);
        echo json_encode($rspta);
        // echo $rspta;
        break;
    case 'MostrarCat15':
        $rspta = $Curriculum->MostrarCat15($idCATEGORIA15);
        echo json_encode($rspta);
        // echo $rspta;
        break;

    case 'MostrarCat17':
        $rspta = $Curriculum->MostrarCat17($idCATEGORIA17);
        echo json_encode($rspta);
        // echo $rspta;
        break;


    //Insertar datos en cat 1
    case 'guardaryeditarC1':
        if (empty($idc1)) {
            // $dir1 = "../files/curriculum/PDF/" . $_SESSION['nombre'] . '/';
            // echo $dir = strtr($dir1, " ", "_");
            // if (!file_exists($dir)) {
            //     mkdir($dir,077,true); //si la carpeta no existe, se crea
            // }
            // $name1 = isset($_FILES["pdfc1"]["name"]) ? limpiarCadena($_FILES["pdfc1"]["name"]) : "";
            // $name0 = strtr($name1, " ", "_");
            // $name = strtr($name0, "-", "_"); 
            // $ruta1 = $dir . $name;
            // $ruta0 = strtr($ruta1, " ", "_");
            // $ruta = strtr($ruta0, "-", "_");
            // $archivo = $dir . basename($name);
            // $namearch = isset($_POST["pdfc1"]) ? limpiarCadena($_POST["pdfc1"]) : "";
            // if (move_uploaded_file($_FILES["pdfc1"]["tmp_name"],sanitizarNombreArchivo($ruta))) {
            //$iddocente,$titulo, $cedula, $edad, $nacionalidad, $curp, $calle, $num, $colonia, $delegacion, $entidad, $cp, $tel1, $tel2, $correo
            $rspta = $Curriculum->insertaC1($iddoc, $titulo, $cedula, $edad, $nacionalidad, $curp, $calle, $numero, $colonia, $delegacion, $entidad, $cp, $tel1, $tel2, $correo);
            echo $rspta ? "Datos registrados correctamente" : "Error al registrar los datos del curso: ";
            // } else { 

            // }
        } else {
            // if (isset($_POST["checkbox1"])) {
            $rspta = $Curriculum->editarC1($idc1, $titulo, $cedula, $edad, $nacionalidad, $curp, $calle, $numero, $colonia, $delegacion, $entidad, $cp, $tel1, $tel2, $correo);
            echo $rspta ? "Datos actualizados correctamente" : "Error al actualizar los datos: ";
            // } else {
            //     if (move_uploaded_file($_FILES["pdf"]["tmp_name"],sanitizarNombreArchivo($ruta))) {
            //         $carpeta1 = $_SESSION['nombre'];
            //         $carpeta = strtr($carpeta1, " ", "_");
            //         $rspta = $Curso->editar($idcurso, $idTipo, $idusuario, $curso, $horaSemana, $observaciones, $name, $carpeta,sanitizarNombreArchivo($ruta));
            //         echo $rspta ? "Datos actualizados correctamente" : "Error al actualizar los datos: ";
            //     } else {
            //         echo "Error al cargar el archivo";
            //     }
            // }


        }
        break;
    case 'eliminarC1':
        $rspta = $Curriculum->EliminarC1($idcurso42);
        echo $rspta ? 'Datos eliminados con exito' : 'No se eliminaron los datos';
        break;
    case 'eliminarC2':
        $rspta = $Curriculum->EliminarC2($idcurso11);
        echo $rspta ? 'Datos eliminados con exito' : 'No se eliminaron los datos';
        break;
    case 'eliminarC3':
        $rspta = $Curriculum->EliminarC3($idcurso12);
        echo $rspta ? 'Datos eliminados con exito' : 'No se eliminaron los datos';
        break;
    case 'eliminarC4':
        $rspta = $Curriculum->EliminarC4($idcurso42);
        echo $rspta ? 'Datos eliminados con exito' : 'No se eliminaron los datos';
        break;
    case 'eliminarC5':
        $rspta = $Curriculum->EliminarC5($idcurso42);
        echo $rspta ? 'Datos eliminados con exito' : 'No se eliminaron los datos';
        break;
    case 'eliminarC6':
        $rspta = $Curriculum->EliminarC6($idcurso42);
        echo $rspta ? 'Datos eliminados con exito' : 'No se eliminaron los datos';
        break;
    case 'eliminarC7':
        $rspta = $Curriculum->EliminarC7($idcurso42);
        echo $rspta ? 'Datos eliminados con exito' : 'No se eliminaron los datos';
        break;
    case 'eliminarC8':
        $rspta = $Curriculum->EliminarC8($idcurso42);
        echo $rspta ? 'Datos eliminados con exito' : 'No se eliminaron los datos';
        break;
    case 'eliminarC9':
        $rspta = $Curriculum->EliminarC9($idcurso42);
        echo $rspta ? 'Datos eliminados con exito' : 'No se eliminaron los datos';
        break;
    case 'eliminarC10':
        $rspta = $Curriculum->EliminarC10($idcurso42);
        echo $rspta ? 'Datos eliminados con exito' : 'No se eliminaron los datos';
        break;
    case 'eliminarC11':
        $rspta = $Curriculum->EliminarC11($idcurso42);
        echo $rspta ? 'Datos eliminados con exito' : 'No se eliminaron los datos';
        break;
    case 'eliminarC12':
        $rspta = $Curriculum->EliminarC12($idcurso42);
        echo $rspta ? 'Datos eliminados con exito' : 'No se eliminaron los datos';
        break;
    case 'eliminarC13':
        $rspta = $Curriculum->EliminarC13($idcurso42);
        echo $rspta ? 'Datos eliminados con exito' : 'No se eliminaron los datos';
        break;
    case 'eliminarC14':
        $rspta = $Curriculum->EliminarC14($idcurso42);
        echo $rspta ? 'Datos eliminados con exito' : 'No se eliminaron los datos';
        break;
    case 'eliminarC15':
        $rspta = $Curriculum->EliminarC15($idcurso42);
        echo $rspta ? 'Datos eliminados con exito' : 'No se eliminaron los datos';
        break;

    case 'eliminarC17':
        $rspta = $Curriculum->EliminarC17($idcurso42);
        echo $rspta ? 'Datos eliminados con exito' : 'No se eliminaron los datos';
        break;


    case 'guardaryeditarC2':
        // echo '<script>alert('.$idc2.')</script>';
        if (empty($idc2)) {
            $pdf = isset($_FILES["pdfc2"]["tmp_name"]) ? limpiarCadena($_FILES["pdfc2"]["tmp_name"]) : "";
            $dir1 = "../files/curriculum/PDF/" . $_SESSION['nombre'] . '/Categoria_2' . '/';
            $dir = strtr($dir1, " ", "_");
            if (!file_exists($dir)) {
                mkdir(sanitizarNombreArchivo($dir), 077, true);
                // echo 'no existita pero ya'; //si la carpeta no existe, se crea
            }
            $name1 = isset($_FILES["pdfc2"]["name"]) ? limpiarCadena($_FILES["pdfc2"]["name"]) : "";
            $name0 = strtr($name1, " ", "_");
            $name = strtr($name0, "-", "_");
            $ruta1 = $dir . $name;
            $ruta0 = strtr($ruta1, " ", "_");
            $ruta = strtr($ruta0, "-", "_");
            $archivo = $dir . basename($name);
            $namearch = isset($_POST["pdfc2"]) ? limpiarCadena($_POST["pdfc2"]) : "";
            // move_uploaded_file($_FILES["pdfc2"]["tmp_name"],sanitizarNombreArchivo($ruta));
            if (move_uploaded_file($_FILES["pdfc2"]["tmp_name"],sanitizarNombreArchivo($ruta))) {
                $rspta = $Curriculum->insertarC2($iddoc, $NivelE, $institucionEducativa, $inicio, $fin, $estatus,sanitizarNombreArchivo($ruta));
                echo $rspta ? "Datos insertados correctamente" : "Error al insertar";
            } else {
                echo "Error al cargar el archivo";
            }
        } else {
            if (isset($_POST["checkboxC2"])) {
                $rspta = $Curriculum->editarCAT2SINPDF($NivelE, $institucionEducativa, $inicio, $fin, $estatus, $idc2);
                echo $rspta ? "Datos actualizados correctamente" : "Error al actualizar los datos: ";
            } else {
                $pdf = isset($_FILES["pdfc2"]["tmp_name"]) ? limpiarCadena($_FILES["pdfc2"]["tmp_name"]) : "";
                $dir1 = "../files/curriculum/PDF/" . $_SESSION['nombre'] . '/Categoria_2' . '/';
                $dir = strtr($dir1, " ", "_");
                if (!file_exists($dir)) {
                    mkdir(sanitizarNombreArchivo($dir), 077, true);
                    // echo 'no existita pero ya'; //si la carpeta no existe, se crea
                }
                $name1 = isset($_FILES["pdfc2"]["name"]) ? limpiarCadena($_FILES["pdfc2"]["name"]) : "";
                $name0 = strtr($name1, " ", "_");
                $name = strtr($name0, "-", "_");
                $ruta1 = $dir . $name;
                $ruta0 = strtr($ruta1, " ", "_");
                $ruta = strtr($ruta0, "-", "_");
                $archivo = $dir . basename($name);
                $namearch = isset($_POST["pdfc2"]) ? limpiarCadena($_POST["pdfc2"]) : "";
                // move_uploaded_file($_FILES["pdfc2"]["tmp_name"],sanitizarNombreArchivo($ruta));
                if (move_uploaded_file($_FILES["pdfc2"]["tmp_name"],sanitizarNombreArchivo($ruta))) {
                    $rspta = $Curriculum->editarCAT2SINPDFConPDF($NivelE, $institucionEducativa, $inicio, $fin, $estatus,sanitizarNombreArchivo($ruta), $idc2);
                    echo $rspta ? "Datos actualizados correctamente" : "Error al actualizar los datos: ";
                } else {
                    echo "Error al cargar el archivo";
                }
            }
        }
        break;
    case 'MostrarRutaC2':
        $rspta = $Curriculum->obtenerruta2($ruta123)->fetch_assoc();
        echo json_encode($rspta);
        break;
    case 'MostrarRutaC3':
        $rspta = $Curriculum->obtenerruta3($ruta123);
        echo json_encode($rspta);
        break;
    case 'MostrarRutaC4':
        $rspta = $Curriculum->obtenerruta4($ruta123);
        echo json_encode($rspta);
        break;
    case 'MostrarRutaC5':
        $rspta = $Curriculum->obtenerruta5($ruta123);
        echo json_encode($rspta);
        break;
    case 'MostrarRutaC6':
        $rspta = $Curriculum->obtenerruta6($ruta123);
        echo json_encode($rspta);
        break;
    case 'MostrarRutaC7':
        $rspta = $Curriculum->obtenerruta7($ruta123);
        echo json_encode($rspta);
        break;
    case 'MostrarRutaC8':
        $rspta = $Curriculum->obtenerruta8($ruta123);
        echo json_encode($rspta);
        break;
    case 'MostrarRutaC9':
        $rspta = $Curriculum->obtenerruta9($ruta123);
        echo json_encode($rspta);
        break;
    case 'MostrarRutaC10':
        $rspta = $Curriculum->obtenerruta10($ruta123);
        echo json_encode($rspta);
        break;
    case 'MostrarRutaC11':
        $rspta = $Curriculum->obtenerruta11($ruta123);
        echo json_encode($rspta);
        break;
    case 'MostrarRutaC12':
        $rspta = $Curriculum->obtenerruta12($ruta123);
        echo json_encode($rspta);
        break;
    case 'MostrarRutaC13':
        $rspta = $Curriculum->obtenerruta13($ruta123);
        echo json_encode($rspta);
        break;
    case 'MostrarRutaC14':
        $rspta = $Curriculum->obtenerruta14($ruta123);
        echo json_encode($rspta);
        break;
    case 'MostrarRutaC15':
        $rspta = $Curriculum->obtenerruta15($ruta123);
        echo json_encode($rspta);
        break;

    case 'MostrarRutaC17':
        $rspta = $Curriculum->obtenerruta17($ruta123);
        echo json_encode($rspta);
        break;

    case 'guardaryeditarC3':
        if (empty($idc3)) {
            $pdf = isset($_FILES["pdfc3"]["tmp_name"]) ? limpiarCadena($_FILES["pdfc3"]["tmp_name"]) : "";
            $dir1 = "../files/curriculum/PDF/" . $_SESSION['nombre'] . '/Categoria_3' . '/';
            $dir = strtr($dir1, " ", "_");
            if (!file_exists($dir)) {
                mkdir(sanitizarNombreArchivo($dir), 077, true);
                // echo 'no existita pero ya'; //si la carpeta no existe, se crea
            }
            $name1 = isset($_FILES["pdfc3"]["name"]) ? limpiarCadena($_FILES["pdfc3"]["name"]) : "";
            $name0 = strtr($name1, " ", "_");
            $name = strtr($name0, "-", "_");
            $ruta1 = $dir . $name;
            $ruta0 = strtr($ruta1, " ", "_");
            $ruta = strtr($ruta0, "-", "_");
            $archivo = $dir . basename($name);
            $namearch = isset($_POST["pdfc2"]) ? limpiarCadena($_POST["pdfc2"]) : "";
            // move_uploaded_file($_FILES["pdfc2"]["tmp_name"],sanitizarNombreArchivo($ruta));
            if (move_uploaded_file($_FILES["pdfc3"]["tmp_name"],sanitizarNombreArchivo($ruta))) {
                $rspta = $Curriculum->insertarCat3($iddoc, $certificacion, $institucion3, $inicio, $fin,sanitizarNombreArchivo($ruta));
                echo $rspta ? 'Se registro con exito' : 'Ocurrioo un error';
            } else {
                echo "Error al cargar el archivo";
            }
        } else {
            if (isset($_POST["checkboxC3"])) {
                $rspta = $Curriculum->editarC3SinPdf($certificacion, $institucion3, $inicio, $fin, $idc3);
                echo $rspta ? "Datos actualizados correctamente" : "Error al actualizar los datos: ";
            } else {
                $pdf = isset($_FILES["pdfc3"]["tmp_name"]) ? limpiarCadena($_FILES["pdfc3"]["tmp_name"]) : "";
                $dir1 = "../files/curriculum/PDF/" . $_SESSION['nombre'] . '/Categoria_3' . '/';
                $dir = strtr($dir1, " ", "_");
                if (!file_exists($dir)) {
                    mkdir(sanitizarNombreArchivo($dir), 077, true);
                    // echo 'no existita pero ya'; //si la carpeta no existe, se crea
                }
                $name1 = isset($_FILES["pdfc3"]["name"]) ? limpiarCadena($_FILES["pdfc3"]["name"]) : "";
                $name0 = strtr($name1, " ", "_");
                $name = strtr($name0, "-", "_");
                $ruta1 = $dir . $name;
                $ruta0 = strtr($ruta1, " ", "_");
                $ruta = strtr($ruta0, "-", "_");
                $archivo = $dir . basename($name);
                $namearch = isset($_POST["pdfc3"]) ? limpiarCadena($_POST["pdfc3"]) : "";
                // move_uploaded_file($_FILES["pdfc2"]["tmp_name"],sanitizarNombreArchivo($ruta));
                if (move_uploaded_file($_FILES["pdfc3"]["tmp_name"],sanitizarNombreArchivo($ruta))) {
                    $rspta = $Curriculum->editarC3conPdf($certificacion, $institucion3, $inicio, $fin,sanitizarNombreArchivo($ruta), $idc3);
                    echo $rspta ? "Datos actualizados correctamente" : "Error al actualizar los datos: ";
                } else {
                    echo "Error al cargar el archivo";
                }
            }
        }
        break;
    case 'guardaryeditarC4':
        if (empty($idc4)) {
            $pdf = isset($_FILES["pdfc4"]["tmp_name"]) ? limpiarCadena($_FILES["pdfc4"]["tmp_name"]) : "";
            $dir1 = "../files/curriculum/PDF/" . $_SESSION['nombre'] . '/Categoria_4' . '/';
            $dir = strtr($dir1, " ", "_");
            if (!file_exists($dir)) {
                mkdir(sanitizarNombreArchivo($dir), 077, true);
                // echo 'no existita pero ya'; //si la carpeta no existe, se crea
            }
            $name1 = isset($_FILES["pdfc4"]["name"]) ? limpiarCadena($_FILES["pdfc4"]["name"]) : "";
            $name0 = strtr($name1, " ", "_");
            $name = strtr($name0, "-", "_");
            $ruta1 = $dir . $name;
            $ruta0 = strtr($ruta1, " ", "_");
            $ruta = strtr($ruta0, "-", "_");
            $archivo = $dir . basename($name);
            $namearch = isset($_POST["pdfc4"]) ? limpiarCadena($_POST["pdfc4"]) : "";
            // move_uploaded_file($_FILES["pdfc2"]["tmp_name"],sanitizarNombreArchivo($ruta));
            if (move_uploaded_file($_FILES["pdfc4"]["tmp_name"],sanitizarNombreArchivo($ruta))) {
                $rspta = $Curriculum->insertarc4($iddoc, $organismo, $cargo, $in4, $fin4,sanitizarNombreArchivo($ruta));
                echo $rspta ? 'Se registro con exito' : 'Ocurrioo un error';

            } else {
                echo "Error al cargar el archivo";
            }
        } else {
            if (isset($_POST["checkboxC4"])) {
                $rspta = $Curriculum->editarC4SinPdf($organismo, $cargo, $in4, $fin4, $idc4);
                echo $rspta ? "Datos actualizados correctamente" : "Error al actualizar los datos: ";
            } else {
                $pdf = isset($_FILES["pdfc4"]["tmp_name"]) ? limpiarCadena($_FILES["pdfc4"]["tmp_name"]) : "";
                $dir1 = "../files/curriculum/PDF/" . $_SESSION['nombre'] . '/Categoria_4' . '/';
                $dir = strtr($dir1, " ", "_");
                if (!file_exists($dir)) {
                    mkdir(sanitizarNombreArchivo($dir), 077, true);
                    // echo 'no existita pero ya'; //si la carpeta no existe, se crea
                }
                $name1 = isset($_FILES["pdfc4"]["name"]) ? limpiarCadena($_FILES["pdfc4"]["name"]) : "";
                $name0 = strtr($name1, " ", "_");
                $name = strtr($name0, "-", "_");
                $ruta1 = $dir . $name;
                $ruta0 = strtr($ruta1, " ", "_");
                $ruta = strtr($ruta0, "-", "_");
                $archivo = $dir . basename($name);
                $namearch = isset($_POST["pdfc4"]) ? limpiarCadena($_POST["pdfc4"]) : "";
                // move_uploaded_file($_FILES["pdfc2"]["tmp_name"],sanitizarNombreArchivo($ruta));
                if (move_uploaded_file($_FILES["pdfc4"]["tmp_name"],sanitizarNombreArchivo($ruta))) {
                    $rspta = $Curriculum->editarC4conPdf($organismo, $cargo, $in4, $fin4,sanitizarNombreArchivo($ruta), $idc4);
                    echo $rspta ? "Datos actualizados correctamente" : "Error al actualizar los datos: ";
                } else {
                    echo "Error al cargar el archivo";
                }
            }
        }
        break;
    case 'guardaryeditarC5':
        if (empty($idc5)) {
            $pdf = isset($_FILES["pdfc5"]["tmp_name"]) ? limpiarCadena($_FILES["pdfc5"]["tmp_name"]) : "";
            $dir1 = "../files/curriculum/PDF/" . $_SESSION['nombre'] . '/Categoria_5' . '/';
            $dir = strtr($dir1, " ", "_");
            if (!file_exists($dir)) {
                mkdir(sanitizarNombreArchivo($dir), 077, true);
                // echo 'no existita pero ya'; //si la carpeta no existe, se crea
            }
            $name1 = isset($_FILES["pdfc5"]["name"]) ? limpiarCadena($_FILES["pdfc5"]["name"]) : "";
            $name0 = strtr($name1, " ", "_");
            $name = strtr($name0, "-", "_");
            $ruta1 = $dir . $name;
            $ruta0 = strtr($ruta1, " ", "_");
            $ruta = strtr($ruta0, "-", "_");
            $archivo = $dir . basename($name);
            $namearch = isset($_POST["pdfc5"]) ? limpiarCadena($_POST["pdfc5"]) : "";
            // move_uploaded_file($_FILES["pdfc2"]["tmp_name"],sanitizarNombreArchivo($ruta));
            if (move_uploaded_file($_FILES["pdfc5"]["tmp_name"],sanitizarNombreArchivo($ruta))) {
                $rspta = $Curriculum->insertarc5($iddoc, $nombree, $institucion, $fecha5, $valor,sanitizarNombreArchivo($ruta));
                echo $rspta ? 'Se registro con exito' : 'Ocurrioo un error';

            } else {
                echo "Error al cargar el archivo";
            }
        } else {
            if (isset($_POST["checkboxC5"])) {
                $rspta = $Curriculum->editarc5sinpdf($nombree, $institucion, $fecha5, $valor, $idc5);
                echo $rspta ? "Datos actualizados correctamente" : "Error al actualizar los datos: ";
            } else {
                $pdf = isset($_FILES["pdfc5"]["tmp_name"]) ? limpiarCadena($_FILES["pdfc5"]["tmp_name"]) : "";
                $dir1 = "../files/curriculum/PDF/" . $_SESSION['nombre'] . '/Categoria_5' . '/';
                $dir = strtr($dir1, " ", "_");
                if (!file_exists($dir)) {
                    mkdir(sanitizarNombreArchivo($dir), 077, true);
                    // echo 'no existita pero ya'; //si la carpeta no existe, se crea
                }
                $name1 = isset($_FILES["pdfc5"]["name"]) ? limpiarCadena($_FILES["pdfc5"]["name"]) : "";
                $name0 = strtr($name1, " ", "_");
                $name = strtr($name0, "-", "_");
                $ruta1 = $dir . $name;
                $ruta0 = strtr($ruta1, " ", "_");
                $ruta = strtr($ruta0, "-", "_");
                $archivo = $dir . basename($name);
                $namearch = isset($_POST["pdfc5"]) ? limpiarCadena($_POST["pdfc5"]) : "";
                // move_uploaded_file($_FILES["pdfc2"]["tmp_name"],sanitizarNombreArchivo($ruta));
                if (move_uploaded_file($_FILES["pdfc5"]["tmp_name"],sanitizarNombreArchivo($ruta))) {
                    $rspta = $Curriculum->editarc5conpdf($nombree, $institucion, $fecha5, $valor,sanitizarNombreArchivo($ruta), $idc5);
                    echo $rspta ? "Datos actualizados correctamente" : "Error al actualizar los datos: ";
                } else {
                    echo "Error al cargar el archivo";
                }
            }
        }
        break;
    case 'guardaryeditarC6':
        if (empty($idc6)) {
            $pdf = isset($_FILES["pdfc6"]["tmp_name"]) ? limpiarCadena($_FILES["pdfc6"]["tmp_name"]) : "";
            $dir1 = "../files/curriculum/PDF/" . $_SESSION['nombre'] . '/Categoria_6' . '/';
            $dir = strtr($dir1, " ", "_");
            if (!file_exists($dir)) {
                mkdir(sanitizarNombreArchivo($dir), 077, true);
                // echo 'no existita pero ya'; //si la carpeta no existe, se crea
            }
            $name1 = isset($_FILES["pdfc6"]["name"]) ? limpiarCadena($_FILES["pdfc6"]["name"]) : "";
            $name0 = strtr($name1, " ", "_");
            $name = strtr($name0, "-", "_");
            $ruta1 = $dir . $name;
            $ruta0 = strtr($ruta1, " ", "_");
            $ruta = strtr($ruta0, "-", "_");
            $archivo = $dir . basename($name);
            $namearch = isset($_POST["pdfc6"]) ? limpiarCadena($_POST["pdfc6"]) : "";
            // move_uploaded_file($_FILES["pdfc2"]["tmp_name"],sanitizarNombreArchivo($ruta));
            if (move_uploaded_file($_FILES["pdfc6"]["tmp_name"],sanitizarNombreArchivo($ruta))) {
                $rspta = $Curriculum->insertarc6($iddoc, $nombree6, $institucion6, $fecha6, $valor6,sanitizarNombreArchivo($ruta));
                echo $rspta ? 'Se registro con exito' : 'Ocurrioo un error';

            } else {
                echo "Error al cargar el archivo: " . $_FILES["pdfc6"]["error"];
                ;
            }
        } else {
            if (isset($_POST["checkboxC6"])) {
                $rspta = $Curriculum->editarc6sinpdf($nombree6, $institucion6, $fecha6, $valor6, $idc6);
                echo $rspta ? "Datos actualizados correctamente" : "Error al actualizar los datos: ";
            } else {
                $pdf = isset($_FILES["pdfc6"]["tmp_name"]) ? limpiarCadena($_FILES["pdfc6"]["tmp_name"]) : "";
                $dir1 = "../files/curriculum/PDF/" . $_SESSION['nombre'] . '/Categoria_6' . '/';
                $dir = strtr($dir1, " ", "_");
                if (!file_exists($dir)) {
                    mkdir(sanitizarNombreArchivo($dir), 077, true);
                    // echo 'no existita pero ya'; //si la carpeta no existe, se crea
                }
                $name1 = isset($_FILES["pdfc6"]["name"]) ? limpiarCadena($_FILES["pdfc6"]["name"]) : "";
                $name0 = strtr($name1, " ", "_");
                $name = strtr($name0, "-", "_");
                $ruta1 = $dir . $name;
                $ruta0 = strtr($ruta1, " ", "_");
                $ruta = strtr($ruta0, "-", "_");
                $archivo = $dir . basename($name);
                $namearch = isset($_POST["pdfc6"]) ? limpiarCadena($_POST["pdfc6"]) : "";
                // move_uploaded_file($_FILES["pdfc2"]["tmp_name"],sanitizarNombreArchivo($ruta));
                if (move_uploaded_file($_FILES["pdfc6"]["tmp_name"],sanitizarNombreArchivo($ruta))) {
                    $rspta = $Curriculum->editarc6conpdf($nombree6, $institucion6, $fecha6, $valor6,sanitizarNombreArchivo($ruta), $idc6);
                    echo $rspta ? "Datos actualizados correctamente" : "Error al actualizar los datos: ";
                } else {
                    echo "Error al cargar el archivo";
                }
            }
        }
        break;
    case 'guardaryeditarC7':
        if (empty($idc7)) {
            $pdf = isset($_FILES["pdfc7"]["tmp_name"]) ? limpiarCadena($_FILES["pdfc7"]["tmp_name"]) : "";
            $dir1 = "../files/curriculum/PDF/" . $_SESSION['nombre'] . '/Categoria_7' . '/';
            $dir = strtr($dir1, " ", "_");
            if (!file_exists($dir)) {
                mkdir(sanitizarNombreArchivo($dir), 077, true);
                // echo 'no existita pero ya'; //si la carpeta no existe, se crea
            }
            $name1 = isset($_FILES["pdfc7"]["name"]) ? limpiarCadena($_FILES["pdfc7"]["name"]) : "";
            $name0 = strtr($name1, " ", "_");
            $name = strtr($name0, "-", "_");
            $ruta1 = $dir . $name;
            $ruta0 = strtr($ruta1, " ", "_");
            $ruta = strtr($ruta0, "-", "_");
            $archivo = $dir . basename($name);
            $namearch = isset($_POST["pdfc7"]) ? limpiarCadena($_POST["pdfc7"]) : "";
            // move_uploaded_file($_FILES["pdfc2"]["tmp_name"],sanitizarNombreArchivo($ruta));
            if (move_uploaded_file($_FILES["pdfc7"]["tmp_name"],sanitizarNombreArchivo($ruta))) {
                $rspta = $Curriculum->insertarc7($iddoc, $puesto7, $funciones7, $institucion7, $inico7, $fin7,sanitizarNombreArchivo($ruta));
                echo $rspta ? 'Se registro con exito' : 'Ocurrioo un error';

            } else {
                echo "Error al cargar el archivo: " . $_FILES["pdfc7"]["error"];
            }
        } else {
            if (isset($_POST["checkboxC7"])) {
                $rspta = $Curriculum->updateNopdf($puesto7, $funciones7, $institucion7, $inico7, $fin7, $idc7);
                echo $rspta ? "Datos actualizados correctamente" : "Error al actualizar los datos: ";
            } else {
                $pdf = isset($_FILES["pdfc7"]["tmp_name"]) ? limpiarCadena($_FILES["pdfc7"]["tmp_name"]) : "";
                $dir1 = "../files/curriculum/PDF/" . $_SESSION['nombre'] . '/Categoria_7' . '/';
                $dir = strtr($dir1, " ", "_");
                if (!file_exists($dir)) {
                    mkdir(sanitizarNombreArchivo($dir), 077, true);
                    // echo 'no existita pero ya'; //si la carpeta no existe, se crea
                }
                $name1 = isset($_FILES["pdfc7"]["name"]) ? limpiarCadena($_FILES["pdfc7"]["name"]) : "";
                $name0 = strtr($name1, " ", "_");
                $name = strtr($name0, "-", "_");
                $ruta1 = $dir . $name;
                $ruta0 = strtr($ruta1, " ", "_");
                $ruta = strtr($ruta0, "-", "_");
                $archivo = $dir . basename($name);
                $namearch = isset($_POST["pdfc7"]) ? limpiarCadena($_POST["pdfc7"]) : "";
                // move_uploaded_file($_FILES["pdfc2"]["tmp_name"],sanitizarNombreArchivo($ruta));
                if (move_uploaded_file($_FILES["pdfc7"]["tmp_name"],sanitizarNombreArchivo($ruta))) {
                    $rspta = $Curriculum->updatePdf($puesto7, $funciones7, $institucion7, $inico7, $fin7,sanitizarNombreArchivo($ruta), $idc7);
                    echo $rspta ? "Datos actualizados correctamente" : "Error al actualizar los datos: ";
                } else {
                    echo "Error al cargar el archivo";
                }
            }
        }
        break;

    case 'guardaryeditarC8':
        if (empty($idc8)) {
            $pdf = isset($_FILES["pdfc8"]["tmp_name"]) ? limpiarCadena($_FILES["pdfc8"]["tmp_name"]) : "";
            $dir1 = "../files/curriculum/PDF/" . $_SESSION['nombre'] . '/Categoria_8' . '/';
            $dir = strtr($dir1, " ", "_");
            if (!file_exists($dir)) {
                mkdir(sanitizarNombreArchivo($dir), 077, true);
                // echo 'no existita pero ya'; //si la carpeta no existe, se crea
            }
            $name1 = isset($_FILES["pdfc8"]["name"]) ? limpiarCadena($_FILES["pdfc8"]["name"]) : "";
            $name0 = strtr($name1, " ", "_");
            $name = strtr($name0, "-", "_");
            $ruta1 = $dir . $name;
            $ruta0 = strtr($ruta1, " ", "_");
            $ruta = strtr($ruta0, "-", "_");
            $archivo = $dir . basename($name);
            $namearch = isset($_POST["pdfc8"]) ? limpiarCadena($_POST["pdfc8"]) : "";
            // move_uploaded_file($_FILES["pdfc2"]["tmp_name"],sanitizarNombreArchivo($ruta));
            if (move_uploaded_file($_FILES["pdfc8"]["tmp_name"],sanitizarNombreArchivo($ruta))) {
                $rspta = $Curriculum->insertarc8($iddoc, $nombredeasignatura8, $institucion8, $lic8, $inicio8, $fin8,sanitizarNombreArchivo($ruta));
                echo $rspta ? 'Datos insertados' : 'Error al insertar';

            } else {
                echo "Error al cargar el archivo: " . $_FILES["pdfc8"]["error"];
            }
        } else {
            if (isset($_POST["checkboxC8"])) {
                $rspta = $Curriculum->update8Nopdf($nombredeasignatura8, $institucion8, $lic8, $inicio8, $fin8, $idc8);
                echo $rspta ? "Datos actualizados correctamente" : "Error al actualizar los datos: ";
            } else {
                $pdf = isset($_FILES["pdfc8"]["tmp_name"]) ? limpiarCadena($_FILES["pdfc8"]["tmp_name"]) : "";
                $dir1 = "../files/curriculum/PDF/" . $_SESSION['nombre'] . '/Categoria_8' . '/';
                $dir = strtr($dir1, " ", "_");
                if (!file_exists($dir)) {
                    mkdir(sanitizarNombreArchivo($dir), 077, true);
                    // echo 'no existita pero ya'; //si la carpeta no existe, se crea
                }
                $name1 = isset($_FILES["pdfc8"]["name"]) ? limpiarCadena($_FILES["pdfc8"]["name"]) : "";
                $name0 = strtr($name1, " ", "_");
                $name = strtr($name0, "-", "_");
                $ruta1 = $dir . $name;
                $ruta0 = strtr($ruta1, " ", "_");
                $ruta = strtr($ruta0, "-", "_");
                $archivo = $dir . basename($name);
                $namearch = isset($_POST["pdfc8"]) ? limpiarCadena($_POST["pdfc8"]) : "";
                // move_uploaded_file($_FILES["pdfc2"]["tmp_name"],sanitizarNombreArchivo($ruta));
                if (move_uploaded_file($_FILES["pdfc8"]["tmp_name"],sanitizarNombreArchivo($ruta))) {
                    $rspta = $Curriculum->update8Pdf($nombredeasignatura8, $institucion8, $lic8, $inicio8, $fin8,sanitizarNombreArchivo($ruta), $idc8);
                    echo $rspta ? "Datos actualizados correctamente" : "Error al actualizar los datos: ";
                } else {
                    echo "Error al cargar el archivo";
                }
            }
        }
        break;
    case 'guardaryeditarC9':
        if (empty($idc9)) {
            $pdf = isset($_FILES["pdfc9"]["tmp_name"]) ? limpiarCadena($_FILES["pdfc9"]["tmp_name"]) : "";
            $dir1 = "../files/curriculum/PDF/" . $_SESSION['nombre'] . '/Categoria_9' . '/';
            $dir = strtr($dir1, " ", "_");
            if (!file_exists($dir)) {
                mkdir(sanitizarNombreArchivo($dir), 077, true);
                // echo 'no existita pero ya'; //si la carpeta no existe, se crea
            }
            $name1 = isset($_FILES["pdfc9"]["name"]) ? limpiarCadena($_FILES["pdfc9"]["name"]) : "";
            $name0 = strtr($name1, " ", "_");
            $name = strtr($name0, "-", "_");
            $ruta1 = $dir . $name;
            $ruta0 = strtr($ruta1, " ", "_");
            $ruta = strtr($ruta0, "-", "_");
            $archivo = $dir . basename($name);
            $namearch = isset($_POST["pdfc9"]) ? limpiarCadena($_POST["pdfc9"]) : "";
            // move_uploaded_file($_FILES["pdfc2"]["tmp_name"],sanitizarNombreArchivo($ruta));
            if (move_uploaded_file($_FILES["pdfc9"]["tmp_name"],sanitizarNombreArchivo($ruta))) {
                $rspta = $Curriculum->insertarc9($iddoc, $evento9, $modalidad9, $lugar9, $fecha9,sanitizarNombreArchivo($ruta));
                echo $rspta ? 'Datos insertados' : 'Error al insertar';

            } else {
                echo "Error al cargar el archivo: " . $_FILES["pdfc9"]["error"];
            }
        } else {
            if (isset($_POST["checkboxC9"])) {
                $rspta = $Curriculum->update9Nopdf($evento9, $modalidad9, $lugar9, $fecha9, $idc9);
                echo $rspta ? "Datos actualizados correctamente" : "Error al actualizar los datos: ";
            } else {
                $pdf = isset($_FILES["pdfc9"]["tmp_name"]) ? limpiarCadena($_FILES["pdfc9"]["tmp_name"]) : "";
                $dir1 = "../files/curriculum/PDF/" . $_SESSION['nombre'] . '/Categoria_9' . '/';
                $dir = strtr($dir1, " ", "_");
                if (!file_exists($dir)) {
                    mkdir(sanitizarNombreArchivo($dir), 077, true);
                    // echo 'no existita pero ya'; //si la carpeta no existe, se crea
                }
                $name1 = isset($_FILES["pdfc9"]["name"]) ? limpiarCadena($_FILES["pdfc9"]["name"]) : "";
                $name0 = strtr($name1, " ", "_");
                $name = strtr($name0, "-", "_");
                $ruta1 = $dir . $name;
                $ruta0 = strtr($ruta1, " ", "_");
                $ruta = strtr($ruta0, "-", "_");
                $archivo = $dir . basename($name);
                $namearch = isset($_POST["pdfc9"]) ? limpiarCadena($_POST["pdfc9"]) : "";
                // move_uploaded_file($_FILES["pdfc2"]["tmp_name"],sanitizarNombreArchivo($ruta));
                if (move_uploaded_file($_FILES["pdfc9"]["tmp_name"],sanitizarNombreArchivo($ruta))) {
                    $rspta = $Curriculum->update9Pdf($evento9, $modalidad9, $lugar9, $fecha9,sanitizarNombreArchivo($ruta), $idc9);
                    echo $rspta ? "Datos actualizados correctamente" : "Error al actualizar los datos: ";
                } else {
                    echo "Error al cargar el archivo";
                }
            }
        }
        break;
    case 'guardaryeditarC10':
        if (empty($idc10)) {
            $pdf = isset($_FILES["pdfc10"]["tmp_name"]) ? limpiarCadena($_FILES["pdfc10"]["tmp_name"]) : "";
            $dir1 = "../files/curriculum/PDF/" . $_SESSION['nombre'] . '/Categoria_10' . '/';
            $dir = strtr($dir1, " ", "_");
            if (!file_exists($dir)) {
                mkdir(sanitizarNombreArchivo($dir), 077, true);
                // echo 'no existita pero ya'; //si la carpeta no existe, se crea
            }
            $name1 = isset($_FILES["pdfc10"]["name"]) ? limpiarCadena($_FILES["pdfc10"]["name"]) : "";
            $name0 = strtr($name1, " ", "_");
            $name = strtr($name0, "-", "_");
            $ruta1 = $dir . $name;
            $ruta0 = strtr($ruta1, " ", "_");
            $ruta = strtr($ruta0, "-", "_");
            $archivo = $dir . basename($name);
            $namearch = isset($_POST["pdfc10"]) ? limpiarCadena($_POST["pdfc10"]) : "";
            // move_uploaded_file($_FILES["pdfc2"]["tmp_name"],sanitizarNombreArchivo($ruta));
            if (move_uploaded_file($_FILES["pdfc10"]["tmp_name"],sanitizarNombreArchivo($ruta))) {
                $rspta = $Curriculum->insertarc10($iddoc, $nombre10, $institucion10, $inicio10, $fin10, $horas10,sanitizarNombreArchivo($ruta));
                echo $rspta ? 'Datos insertados' : 'Error al insertar';

            } else {
                echo "Error al cargar el archivo: " . $_FILES["pdfc10"]["error"];
            }
        } else {
            if (isset($_POST["checkboxC10"])) {
                $rspta = $Curriculum->update10Nopdf($nombre10, $institucion10, $inicio10, $fin10, $horas10, $idc10);
                echo $rspta ? "Datos actualizados correctamente" : "Error al actualizar los datos: ";
            } else {
                $pdf = isset($_FILES["pdfc10"]["tmp_name"]) ? limpiarCadena($_FILES["pdfc10"]["tmp_name"]) : "";
                $dir1 = "../files/curriculum/PDF/" . $_SESSION['nombre'] . '/Categoria_10' . '/';
                $dir = strtr($dir1, " ", "_");
                if (!file_exists($dir)) {
                    mkdir(sanitizarNombreArchivo($dir), 077, true);
                    // echo 'no existita pero ya'; //si la carpeta no existe, se crea
                }
                $name1 = isset($_FILES["pdfc10"]["name"]) ? limpiarCadena($_FILES["pdfc10"]["name"]) : "";
                $name0 = strtr($name1, " ", "_");
                $name = strtr($name0, "-", "_");
                $ruta1 = $dir . $name;
                $ruta0 = strtr($ruta1, " ", "_");
                $ruta = strtr($ruta0, "-", "_");
                $archivo = $dir . basename($name);
                $namearch = isset($_POST["pdfc10"]) ? limpiarCadena($_POST["pdfc10"]) : "";
                // move_uploaded_file($_FILES["pdfc2"]["tmp_name"],sanitizarNombreArchivo($ruta));
                if (move_uploaded_file($_FILES["pdfc10"]["tmp_name"],sanitizarNombreArchivo($ruta))) {
                    $rspta = $Curriculum->update10Pdf($nombre10, $institucion10, $inicio10, $fin10, $horas10,sanitizarNombreArchivo($ruta), $idc10);
                    echo $rspta ? "Datos actualizados correctamente" : "Error al actualizar los datos: ";
                } else {
                    echo "Error al cargar el archivo";
                }
            }
        }
        break;
    case 'guardaryeditarC11':
        if (empty($idc11)) {
            $pdf = isset($_FILES["pdfc11"]["tmp_name"]) ? limpiarCadena($_FILES["pdfc11"]["tmp_name"]) : "";
            $dir1 = "../files/curriculum/PDF/" . $_SESSION['nombre'] . '/Categoria_11' . '/';
            $dir = strtr($dir1, " ", "_");
            if (!file_exists($dir)) {
                mkdir(sanitizarNombreArchivo($dir), 077, true);
                // echo 'no existita pero ya'; //si la carpeta no existe, se crea
            }
            $name1 = isset($_FILES["pdfc11"]["name"]) ? limpiarCadena($_FILES["pdfc11"]["name"]) : "";
            $name0 = strtr($name1, " ", "_");
            $name = strtr($name0, "-", "_");
            $ruta1 = $dir . $name;
            $ruta0 = strtr($ruta1, " ", "_");
            $ruta = strtr($ruta0, "-", "_");
            $archivo = $dir . basename($name);
            $namearch = isset($_POST["pdfc11"]) ? limpiarCadena($_POST["pdfc11"]) : "";
            // move_uploaded_file($_FILES["pdfc2"]["tmp_name"],sanitizarNombreArchivo($ruta));
            if (move_uploaded_file($_FILES["pdfc11"]["tmp_name"],sanitizarNombreArchivo($ruta))) {
                $rspta = $Curriculum->insertarc11($iddoc, $nombre11, $evento11, $modalidad11, $fecha11,sanitizarNombreArchivo($ruta));
                echo $rspta ? 'Datos insertados' : 'Error al insertar';

            } else {
                echo "Error al cargar el archivo: " . $_FILES["pdfc11"]["error"];
            }
        } else {
            if (isset($_POST["checkboxC11"])) {
                $rspta = $Curriculum->update11Nopdf($nombre11, $evento11, $modalidad11, $fecha11, $idc11);
                echo $rspta ? "Datos actualizados correctamente" : "Error al actualizar los datos: ";
            } else {
                $pdf = isset($_FILES["pdfc11"]["tmp_name"]) ? limpiarCadena($_FILES["pdfc11"]["tmp_name"]) : "";
                $dir1 = "../files/curriculum/PDF/" . $_SESSION['nombre'] . '/Categoria_11' . '/';
                $dir = strtr($dir1, " ", "_");
                if (!file_exists($dir)) {
                    mkdir(sanitizarNombreArchivo($dir), 077, true);
                    // echo 'no existita pero ya'; //si la carpeta no existe, se crea
                }
                $name1 = isset($_FILES["pdfc11"]["name"]) ? limpiarCadena($_FILES["pdfc11"]["name"]) : "";
                $name0 = strtr($name1, " ", "_");
                $name = strtr($name0, "-", "_");
                $ruta1 = $dir . $name;
                $ruta0 = strtr($ruta1, " ", "_");
                $ruta = strtr($ruta0, "-", "_");
                $archivo = $dir . basename($name);
                $namearch = isset($_POST["pdfc11"]) ? limpiarCadena($_POST["pdfc11"]) : "";
                // move_uploaded_file($_FILES["pdfc2"]["tmp_name"],sanitizarNombreArchivo($ruta));
                if (move_uploaded_file($_FILES["pdfc11"]["tmp_name"],sanitizarNombreArchivo($ruta))) {
                    $rspta = $Curriculum->update11Pdf($nombre11, $evento11, $modalidad11, $fecha11,sanitizarNombreArchivo($ruta), $idc11);
                    echo $rspta ? "Datos actualizados correctamente" : "Error al actualizar los datos: ";
                } else {
                    echo "Error al cargar el archivo";
                }
            }
        }
        break;
    case 'guardaryeditarC12':
        if (empty($idc12)) {
            $pdf = isset($_FILES["pdfc12"]["tmp_name"]) ? limpiarCadena($_FILES["pdfc12"]["tmp_name"]) : "";
            $dir1 = "../files/curriculum/PDF/" . $_SESSION['nombre'] . '/Categoria_12' . '/';
            $dir = strtr($dir1, " ", "_");
            if (!file_exists($dir)) {
                mkdir(sanitizarNombreArchivo($dir), 077, true);
                // echo 'no existita pero ya'; //si la carpeta no existe, se crea
            }
            $name1 = isset($_FILES["pdfc12"]["name"]) ? limpiarCadena($_FILES["pdfc12"]["name"]) : "";
            $name0 = strtr($name1, " ", "_");
            $name = strtr($name0, "-", "_");
            $ruta1 = $dir . $name;
            $ruta0 = strtr($ruta1, " ", "_");
            $ruta = strtr($ruta0, "-", "_");
            $archivo = $dir . basename($name);
            $namearch = isset($_POST["pdfc12"]) ? limpiarCadena($_POST["pdfc12"]) : "";
            // move_uploaded_file($_FILES["pdfc2"]["tmp_name"],sanitizarNombreArchivo($ruta));
            if (move_uploaded_file($_FILES["pdfc12"]["tmp_name"],sanitizarNombreArchivo($ruta))) {
                $rspta = $Curriculum->insertarc12($iddoc, $nombre12, $publicado12, $fecha12,sanitizarNombreArchivo($ruta));
                echo $rspta ? 'Datos insertados' : 'Error al insertar';

            } else {
                echo "Error al cargar el archivo: " . $_FILES["pdfc12"]["error"];
            }
        } else {
            if (isset($_POST["checkboxC12"])) {
                $rspta = $Curriculum->update12Nopdf($nombre12, $publicado12, $fecha12, $idc12);
                echo $rspta ? "Datos actualizados correctamente" : "Error al actualizar los datos: ";
            } else {
                $pdf = isset($_FILES["pdfc12"]["tmp_name"]) ? limpiarCadena($_FILES["pdfc12"]["tmp_name"]) : "";
                $dir1 = "../files/curriculum/PDF/" . $_SESSION['nombre'] . '/Categoria_12' . '/';
                $dir = strtr($dir1, " ", "_");
                if (!file_exists($dir)) {
                    mkdir(sanitizarNombreArchivo($dir), 077, true);
                    // echo 'no existita pero ya'; //si la carpeta no existe, se crea
                }
                $name1 = isset($_FILES["pdfc12"]["name"]) ? limpiarCadena($_FILES["pdfc12"]["name"]) : "";
                $name0 = strtr($name1, " ", "_");
                $name = strtr($name0, "-", "_");
                $ruta1 = $dir . $name;
                $ruta0 = strtr($ruta1, " ", "_");
                $ruta = strtr($ruta0, "-", "_");
                $archivo = $dir . basename($name);
                $namearch = isset($_POST["pdfc12"]) ? limpiarCadena($_POST["pdfc12"]) : "";
                // move_uploaded_file($_FILES["pdfc2"]["tmp_name"],sanitizarNombreArchivo($ruta));
                if (move_uploaded_file($_FILES["pdfc12"]["tmp_name"],sanitizarNombreArchivo($ruta))) {
                    $rspta = $Curriculum->update12Pdf($nombre12, $publicado12, $fecha12,sanitizarNombreArchivo($ruta), $idc12);
                    echo $rspta ? "Datos actualizados correctamente" : "Error al actualizar los datos: ";
                } else {
                    echo "Error al cargar el archivo";
                }
            }
        }
        break;
    case 'guardaryeditarC13':
        if (empty($idc13)) {
            $pdf = isset($_FILES["pdfc13"]["tmp_name"]) ? limpiarCadena($_FILES["pdfc13"]["tmp_name"]) : "";
            $dir1 = "../files/curriculum/PDF/" . $_SESSION['nombre'] . '/Categoria_13' . '/';
            $dir = strtr($dir1, " ", "_");
            if (!file_exists($dir)) {
                mkdir(sanitizarNombreArchivo($dir), 077, true);
                // echo 'no existita pero ya'; //si la carpeta no existe, se crea
            }
            $name1 = isset($_FILES["pdfc13"]["name"]) ? limpiarCadena($_FILES["pdfc13"]["name"]) : "";
            $name0 = strtr($name1, " ", "_");
            $name = strtr($name0, "-", "_");
            $ruta1 = $dir . $name;
            $ruta0 = strtr($ruta1, " ", "_");
            $ruta = strtr($ruta0, "-", "_");
            $archivo = $dir . basename($name);
            $namearch = isset($_POST["pdfc13"]) ? limpiarCadena($_POST["pdfc13"]) : "";
            // move_uploaded_file($_FILES["pdfc2"]["tmp_name"],sanitizarNombreArchivo($ruta));
            if (move_uploaded_file($_FILES["pdfc13"]["tmp_name"],sanitizarNombreArchivo($ruta))) {
                $rspta = $Curriculum->insertarc13($iddoc, $nombre13, $nombreT13, $fecha13,sanitizarNombreArchivo($ruta));
                echo $rspta ? 'Datos insertados' : 'Error al insertar';

            } else {
                echo "Error al cargar el archivo: " . $_FILES["pdfc11"]["error"];
            }
        } else {
            if (isset($_POST["checkboxC13"])) {
                $rspta = $Curriculum->update13Nopdf($nombre13, $nombreT13, $fecha13, $idc13);
                echo $rspta ? "Datos actualizados correctamente" : "Error al actualizar los datos: ";
            } else {
                $pdf = isset($_FILES["pdfc13"]["tmp_name"]) ? limpiarCadena($_FILES["pdfc13"]["tmp_name"]) : "";
                $dir1 = "../files/curriculum/PDF/" . $_SESSION['nombre'] . '/Categoria_13' . '/';
                $dir = strtr($dir1, " ", "_");
                if (!file_exists($dir)) {
                    mkdir(sanitizarNombreArchivo($dir), 077, true);
                    // echo 'no existita pero ya'; //si la carpeta no existe, se crea
                }
                $name1 = isset($_FILES["pdfc13"]["name"]) ? limpiarCadena($_FILES["pdfc13"]["name"]) : "";
                $name0 = strtr($name1, " ", "_");
                $name = strtr($name0, "-", "_");
                $ruta1 = $dir . $name;
                $ruta0 = strtr($ruta1, " ", "_");
                $ruta = strtr($ruta0, "-", "_");
                $archivo = $dir . basename($name);
                $namearch = isset($_POST["pdfc13"]) ? limpiarCadena($_POST["pdfc13"]) : "";
                // move_uploaded_file($_FILES["pdfc2"]["tmp_name"],sanitizarNombreArchivo($ruta));
                if (move_uploaded_file($_FILES["pdfc13"]["tmp_name"],sanitizarNombreArchivo($ruta))) {
                    $rspta = $Curriculum->update13Pdf($nombre13, $nombreT13, $fecha13,sanitizarNombreArchivo($ruta), $idc13);
                    echo $rspta ? "Datos actualizados correctamente" : "Error al actualizar los datos: ";
                } else {
                    echo "Error al cargar el archivo";
                }
            }
        }
        break;
    case 'guardaryeditarC14':
        if (empty($idc14)) {
            $pdf = isset($_FILES["pdfc14"]["tmp_name"]) ? limpiarCadena($_FILES["pdfc14"]["tmp_name"]) : "";
            $dir1 = "../files/curriculum/PDF/" . $_SESSION['nombre'] . '/Categoria_14' . '/';
            $dir = strtr($dir1, " ", "_");
            if (!file_exists($dir)) {
                mkdir(sanitizarNombreArchivo($dir), 077, true);
                // echo 'no existita pero ya'; //si la carpeta no existe, se crea
            }
            $name1 = isset($_FILES["pdfc14"]["name"]) ? limpiarCadena($_FILES["pdfc14"]["name"]) : "";
            $name0 = strtr($name1, " ", "_");
            $name = strtr($name0, "-", "_");
            $ruta1 = $dir . $name;
            $ruta0 = strtr($ruta1, " ", "_");
            $ruta = strtr($ruta0, "-", "_");
            $archivo = $dir . basename($name);
            $namearch = isset($_POST["pdfc14"]) ? limpiarCadena($_POST["pdfc14"]) : "";
            // move_uploaded_file($_FILES["pdfc2"]["tmp_name"],sanitizarNombreArchivo($ruta));
            if (move_uploaded_file($_FILES["pdfc14"]["tmp_name"],sanitizarNombreArchivo($ruta))) {
                $rspta = $Curriculum->insertarc14($iddoc, $nombre14, $nombreT14, $fecha14,sanitizarNombreArchivo($ruta));
                echo $rspta ? 'Datos insertados' : 'Error al insertar';

            } else {
                echo "Error al cargar el archivo: " . $_FILES["pdfc11"]["error"];
            }
        } else {
            if (isset($_POST["checkboxC14"])) {
                $rspta = $Curriculum->update14Nopdf($nombre14, $nombreT14, $fecha14, $idc14);
                echo $rspta ? "Datos actualizados correctamente" : "Error al actualizar los datos: ";
            } else {
                $pdf = isset($_FILES["pdfc14"]["tmp_name"]) ? limpiarCadena($_FILES["pdfc14"]["tmp_name"]) : "";
                $dir1 = "../files/curriculum/PDF/" . $_SESSION['nombre'] . '/Categoria_14' . '/';
                $dir = strtr($dir1, " ", "_");
                if (!file_exists($dir)) {
                    mkdir(sanitizarNombreArchivo($dir), 077, true);
                    // echo 'no existita pero ya'; //si la carpeta no existe, se crea
                }
                $name1 = isset($_FILES["pdfc14"]["name"]) ? limpiarCadena($_FILES["pdfc14"]["name"]) : "";
                $name0 = strtr($name1, " ", "_");
                $name = strtr($name0, "-", "_");
                $ruta1 = $dir . $name;
                $ruta0 = strtr($ruta1, " ", "_");
                $ruta = strtr($ruta0, "-", "_");
                $archivo = $dir . basename($name);
                $namearch = isset($_POST["pdfc14"]) ? limpiarCadena($_POST["pdfc14"]) : "";
                // move_uploaded_file($_FILES["pdfc2"]["tmp_name"],sanitizarNombreArchivo($ruta));
                if (move_uploaded_file($_FILES["pdfc14"]["tmp_name"],sanitizarNombreArchivo($ruta))) {
                    $rspta = $Curriculum->update14Pdf($nombre14, $nombreT14, $fecha14,sanitizarNombreArchivo($ruta), $idc14);
                    echo $rspta ? "Datos actualizados correctamente" : "Error al actualizar los datos: ";
                } else {
                    echo "Error al cargar el archivo";
                }
            }
        }
        break;
    case 'guardaryeditarC17':
        if (empty($idc17)) {
            $pdf = isset($_FILES["pdfc17"]["tmp_name"]) ? limpiarCadena($_FILES["pdfc17"]["tmp_name"]) : "";
            $dir1 = "../files/curriculum/PDF/" . $_SESSION['nombre'] . '/Categoria_17' . '/';
            $dir = strtr($dir1, " ", "_");
            if (!file_exists($dir)) {
                mkdir(sanitizarNombreArchivo($dir), 077, true);
                // echo 'no existita pero ya'; //si la carpeta no existe, se crea
            }
            $name1 = isset($_FILES["pdfc17"]["name"]) ? limpiarCadena($_FILES["pdfc17"]["name"]) : "";
            $name0 = strtr($name1, " ", "_");
            $name = strtr($name0, "-", "_");
            $ruta1 = $dir . $name;
            $ruta0 = strtr($ruta1, " ", "_");
            $ruta = strtr($ruta0, "-", "_");
            $archivo = $dir . basename($name);
            $namearch = isset($_POST["pdfc17"]) ? limpiarCadena($_POST["pdfc17"]) : "";
            // move_uploaded_file($_FILES["pdfc2"]["tmp_name"],sanitizarNombreArchivo($ruta));
            if (move_uploaded_file($_FILES["pdfc17"]["tmp_name"],sanitizarNombreArchivo($ruta))) {
                $rspta = $Curriculum->insertarc17($iddoc, $nDocumento17,sanitizarNombreArchivo($ruta));
                echo $rspta ? 'Datos insertados' : 'Error al insertar';

            } else {
                echo "Error al cargar el archivo: " . $_FILES["pdfc17"]["error"];
            }
        } else {
            if (isset($_POST["checkboxC17"])) {
                $rspta = $Curriculum->update17NPDF($idc17, $nDocumento17);
                echo $rspta ? "Datos actualizados correctamente" : "Error al actualizar los datos: ";
            } else {

                $pdf = isset($_FILES["pdfc17"]["tmp_name"]) ? limpiarCadena($_FILES["pdfc17"]["tmp_name"]) : "";
                $dir1 = "../files/curriculum/PDF/" . $_SESSION['nombre'] . '/Categoria_17' . '/';
                $dir = strtr($dir1, " ", "_");
                if (!file_exists($dir)) {
                    mkdir(sanitizarNombreArchivo($dir), 077, true);
                    // echo 'no existita pero ya'; //si la carpeta no existe, se crea
                }
                $name1 = isset($_FILES["pdfc17"]["name"]) ? limpiarCadena($_FILES["pdfc17"]["name"]) : "";
                $name0 = strtr($name1, " ", "_");
                $name = strtr($name0, "-", "_");
                $ruta1 = $dir . $name;
                $ruta0 = strtr($ruta1, " ", "_");
                $ruta = strtr($ruta0, "-", "_");
                $archivo = $dir . basename($name);
                $namearch = isset($_POST["pdfc17"]) ? limpiarCadena($_POST["pdfc17"]) : "";
                // move_uploaded_file($_FILES["pdfc2"]["tmp_name"],sanitizarNombreArchivo($ruta));
                if (move_uploaded_file($_FILES["pdfc17"]["tmp_name"],sanitizarNombreArchivo($ruta))) {
                    $rspta = $Curriculum->update17PDF($idc17, $nDocumento17,sanitizarNombreArchivo($ruta));
                    echo $rspta ? "Datos actualizados correctamente" : "Error al actualizar los datos: ";
                } else {
                    echo "Error al cargar el archivo";
                }
            }
        }
        break;
    case 'guardaryeditarC15':
        if (empty($idc15)) {
            $pdf = isset($_FILES["pdfc15"]["tmp_name"]) ? limpiarCadena($_FILES["pdfc15"]["tmp_name"]) : "";
            $dir1 = "../files/curriculum/PDF/" . $_SESSION['nombre'] . '/Categoria_15' . '/';
            $dir = strtr($dir1, " ", "_");
            if (!file_exists($dir)) {
                mkdir(sanitizarNombreArchivo($dir), 077, true);
                // echo 'no existita pero ya'; //si la carpeta no existe, se crea
            }
            $name1 = isset($_FILES["pdfc15"]["name"]) ? limpiarCadena($_FILES["pdfc15"]["name"]) : "";
            $name0 = strtr($name1, " ", "_");
            $name = strtr($name0, "-", "_");
            $ruta1 = $dir . $name;
            $ruta0 = strtr($ruta1, " ", "_");
            $ruta = strtr($ruta0, "-", "_");
            $archivo = $dir . basename($name);
            $namearch = isset($_POST["pdfc15"]) ? limpiarCadena($_POST["pdfc15"]) : "";
            // move_uploaded_file($_FILES["pdfc2"]["tmp_name"],sanitizarNombreArchivo($ruta));
            if (move_uploaded_file($_FILES["pdfc15"]["tmp_name"],sanitizarNombreArchivo($ruta))) {
                $rspta = $Curriculum->insertarc15($iddoc, $institucion15, $año15, $funcion15,sanitizarNombreArchivo($ruta));
                echo $rspta ? 'Datos insertados' : 'Error al insertar';

            } else {
                echo "Error al cargar el archivo: " . $_FILES["pdfc15"]["error"];
            }
        } else {
            if (isset($_POST["checkboxC15"])) {
                $rspta = $Curriculum->update15Nopdf($institucion15, $año15, $funcion15, $idc15);
                echo $rspta ? "Datos actualizados correctamente" : "Error al actualizar los datos: ";
            } else {
                $pdf = isset($_FILES["pdfc15"]["tmp_name"]) ? limpiarCadena($_FILES["pdfc15"]["tmp_name"]) : "";
                $dir1 = "../files/curriculum/PDF/" . $_SESSION['nombre'] . '/Categoria_15' . '/';
                $dir = strtr($dir1, " ", "_");
                if (!file_exists($dir)) {
                    mkdir(sanitizarNombreArchivo($dir), 077, true);
                    // echo 'no existita pero ya'; //si la carpeta no existe, se crea
                    
                    
                }
                $name1 = isset($_FILES["pdfc15"]["name"]) ? limpiarCadena($_FILES["pdfc15"]["name"]) : "";
                $name0 = strtr($name1, " ", "_");
                $name = strtr($name0, "-", "_");
                $ruta1 = $dir . $name;
                $ruta0 = strtr($ruta1, " ", "_");
                $ruta = strtr($ruta0, "-", "_");
                $archivo = $dir . basename($name);
                $namearch = isset($_POST["pdfc15"]) ? limpiarCadena($_POST["pdfc15"]) : "";
                // move_uploaded_file($_FILES["pdfc2"]["tmp_name"]sanitizarNombreArchivo($ruta));
                if (move_uploaded_file($_FILES["pdfc15"]["tmp_name"],sanitizarNombreArchivo($ruta))) {
                    $rspta = $Curriculum->update15Pdf($institucion15, $año15, $funcion15,sanitizarNombreArchivo($ruta), $idc15);
                    echo $rspta ? "Datos actualizados correctamente" : "Error al actualizar los datos: ";
                } else {
                    echo "Error al cargar el archivo";
                }
            }
        }
        break;

    case 'GuardaFoto':
        $ext = explode(".", $_FILES["imagen"]["name"]);
        if ($_FILES['imagen']['type'] == "image/jpg" || $_FILES['imagen']['type'] == "image/jpeg" || $_FILES['imagen']['type'] == "image/png") {

            $imagen = round(microtime(true)) . '.' . end($ext);
            if (move_uploaded_file($_FILES["imagen"]["tmp_name"], "../files/usuarios/" . $imagen)) {
                $id = $_POST['iddoc'];
                $rspta = $Curriculum->foto($id, $imagen);
                echo $rspta ? 'Se inserto correctamente' : 'Ocurrio un error';
                // echo $rspta;
                $_SESSION['imagen'] = $imagen;
            }
        }

        break;

}
function sanitizarNombreArchivo(string $nombre): string
{
    

    return $nombre;
}