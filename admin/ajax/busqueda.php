<?php
session_start();
require_once "../modelos/Busca.php";

$BG = new Busca();
$valor = $_GET['query'];
switch ($_GET["op"]) {
    case 'listar':
        $rspta = $BG->listar($valor);
        $data = array();

        while ($reg = $rspta->fetch_object()) {
            $data[] = array(
                "0" => $reg->nombre_docente,
                "1" => $reg->grado,
                "2" => $reg->table_name,
                "3" => generar_badges($reg->valores_encontrados, ',', 'badge-success'), // Verde para hallazgos
                "4" => generar_badges($reg->experiencia_laboral, ';', 'badge-primary'), // Azul para exp. laboral
                "5" => generar_badges($reg->experiencia_academica, ';', 'badge-info'), // Celeste para exp. académica
                
                "6" => '<img src="../files/usuarios/' . $reg->foto . '" height="50px" width="50px" style="border-radius: 50%;">' // Opcional: Imagen redondeada
            );
        }



        $results = array(
            "sEcho" => 1, 
            "iTotalRecords" => count($data),
            "iTotalDisplayRecords" => count($data), 
            "aaData" => $data
        );
        echo json_encode($results);

        break;

}
/**
 * Convierte una cadena de texto separada por un delimitador en badges de Bootstrap.
 *
 * @param string $string_datos La cadena de texto a procesar (ej. "PHP; Java; Python").
 * @param string $delimitador El caracter que separa los elementos (ej. ';').
 * @param string $clase_css La clase de Bootstrap para el color del badge (ej. 'badge-primary').
 * @return string El HTML final con todos los badges.
 */
function generar_badges($string_datos, $delimitador = ',', $clase_css = 'badge-primary') {
    if (empty($string_datos)) {
        return '';
    }

    $elementos = explode($delimitador, $string_datos);
    $html_badges = '';

    foreach ($elementos as $elemento) {
        $elemento_limpio = trim($elemento);
        if (!empty($elemento_limpio)) {
            // 👇 AÑADIMOS LA NUEVA CLASE AQUÍ 👇
            $html_badges .= '<span class="badge ' . $clase_css . ' badge-con-limite" style="margin: 2px; font-size: 13px; padding: 5px 8px;">' . htmlspecialchars($elemento_limpio) . '</span>';
        }
    }

    return $html_badges;
}
