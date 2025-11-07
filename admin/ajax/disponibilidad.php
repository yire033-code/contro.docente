<?php
session_start();
require_once "../modelos/Disponibilidad.php";

$dis = new Disponibilidad();

switch ($_GET["op"]) {

    case "guardar":
        if (isset($_POST['disponibilidad'])) {
            $id = $_GET["id"];
            foreach ($_POST['disponibilidad'] as $fila) {
                $idHora = $fila['idHora'] ?? '';
                $rspta = $idHora == ''
                    ? $dis->guardar($id, $fila['hora_inicio'], $fila['hora_fin'], $fila['lunes'], $fila['martes'], $fila['miercoles'], $fila['jueves'], $fila['viernes'])
                    : $dis->editar($idHora, $fila['lunes'], $fila['martes'], $fila['miercoles'], $fila['jueves'], $fila['viernes']);
            }
            echo $rspta ? "1" : "Error al guardar: " . $rspta;
        } else {
            echo "No se recibieron datos.";
        }
        break;

    case "rfc":
        $rspta = $dis->rfc($_GET["rfc"]);
        echo $rspta ? json_encode($rspta) : "0";
        break;

    case "listar":
        $rspta = $dis->listarDis($_GET["id"]);
        $data = [];
        $rfc = $idH = "";
        while ($reg = $rspta->fetch_object()) {
            $data[] = [
                "0" => 'De <input type="time" value="'.$reg->hora_inicio.'" name="hora_inicio[]"> a <input type="time" value="'.$reg->hora_fin.'" name="hora_fin[]">',
                "1" => '<input type="checkbox" '.($reg->lunes ? 'checked' : '').' name="lunes[]"> <input type="hidden" name="id[]" value="'.$reg->id.'">',
                "2" => '<input type="checkbox" '.($reg->martes ? 'checked' : '').' name="martes[]">',
                "3" => '<input type="checkbox" '.($reg->miercoles ? 'checked' : '').' name="miercoles[]">',
                "4" => '<input type="checkbox" '.($reg->jueves ? 'checked' : '').' name="jueves[]">',
                "5" => '<input type="checkbox" '.($reg->viernes ? 'checked' : '').' name="viernes[]">'
            ];
            $rfc = $reg->rfc;
            $idH = $reg->id;
        }
        echo json_encode([
            "sEcho" => 1,
            "iTotalRecords" => count($data),
            "iTotalDisplayRecords" => count($data),
            "aaData" => $data,
            "rfc" => $rfc,
            "idH" => $idH
        ]);
        break;

    case 'verCu':
        $rspta = $dis->verCu($_POST['id'])->fetch_assoc();
        echo ($rspta['estadoCat'] === 'ok') ? "ok" : $rspta['estadoCat'];
        break;

    case 'verEstado':
        $rspta = $dis->estado()->fetch_assoc();
        echo $rspta['estado'];
        break;

    case 'eliminaT':
        echo $dis->eliminaT() ? "Eliminado con éxito" : "Error al eliminar";
        break;

    case 'Oficializar':
        $id = $_POST['idDoc'];
        $cant = $dis->Coficializar($id)->num_rows;
        $rspta = ($cant != 0) ? $dis->oficializarE($id) : $dis->oficializarNE($id);
        echo $rspta ? "1" : "Error al enviar solicitud";
        break;

    case 'Protegido':
        $rspta = $dis->Coficializar($_POST['idDoc']);
        echo $rspta->num_rows ? $rspta->fetch_assoc()['estado'] : '0';
        break;

    case 'listarDisponibles':
        $rspta = $dis->disponibles();
        $data = [];
        while ($reg = $rspta->fetch_object()) {
            $data[] = [
                "0" => '<button class="btn btn-danger btn-xs" onclick="eliminaD(`'.$reg->idd.'`)"><i class="fa-solid fa-trash"></i></button>
                        <button class="btn btn-info btn-xs" onclick="listarDis(`'.$reg->idd.'`)"><i class="fa-regular fa-eye"></i></button>',
                "1" => $reg->nombre,
                "2" => $reg->login,
                "3" => $reg->email,
                "4" => $reg->licenciatura,
                "5" => "<img src='../files/usuarios/".$reg->imagen."' height='50' width='50'>",
                "6" => '<span class="badge bg-green">Activo</span>'
            ];
        }
        echo json_encode([
            "sEcho" => 1,
            "iTotalRecords" => count($data),
            "iTotalDisplayRecords" => count($data),
            "aaData" => $data
        ]);
        break;

    case 'borraDoc':
        $id = $_REQUEST['iddoc1'];
        $rspta1 = $dis->eliminaXdoc($id);
        $rspta2 = $dis->eliminaX($id);
        echo $rspta2 ? null : $rspta1;
        break;
}
