<?php

if (ob_get_length())
    ob_end_clean();

require 'vendor/autoload.php';
use Dompdf\Dompdf;

require_once 'admin/modelos/Disponibilidad.php';


$idDocente = $_GET['id'] ?? '';
$nombre = $_GET['nombre'] ?? '';
if (!$idDocente) {
    http_response_code(400);
    exit('Falta el parámetro id');
}

$dis = new Disponibilidad();
$rspta = $dis->listarDis($idDocente);

$html = '<!DOCTYPE html><html><head><meta charset="utf-8"><style>
    /* Usa DejaVu Sans que viene con Dompdf y soporta ✓✖ */
    body { font-family: "DejaVu Sans", sans-serif; }
    table { border-collapse: collapse; width: 100%; }
    th, td { border: 1px solid #333; padding: 6px; text-align: center; }
    h2 { text-align: center; margin-bottom: 20px; font-family: Arial, sans-serif; }
</style></head><body>';


$html .= '<h2>Horario de Disponibilidad – '
    . htmlspecialchars($nombre, ENT_QUOTES, 'UTF-8')
    . '</h2>';
$html .= '<table><thead><tr>
    <th>Hora</th>
    <th>Lunes</th>
    <th>Martes</th>
    <th>Miércoles</th>
    <th>Jueves</th>
    <th>Viernes</th>
</tr></thead><tbody>';

while ($reg = $rspta->fetch_object()) {
    $html .= '<tr>';
    
    $html .= '<td>De '
        . $reg->hora_inicio
        . ' a '
        . $reg->hora_fin
        . '</td>';
    
    $html .= '<td>' . ($reg->lunes ? '&#x2714;' : '&#x2716;') . '</td>';
    $html .= '<td>' . ($reg->martes ? '&#x2714;' : '&#x2716;') . '</td>';
    $html .= '<td>' . ($reg->miercoles ? '&#x2714;' : '&#x2716;') . '</td>';
    $html .= '<td>' . ($reg->jueves ? '&#x2714;' : '&#x2716;') . '</td>';
    $html .= '<td>' . ($reg->viernes ? '&#x2714;' : '&#x2716;') . '</td>';

    $html .= '</tr>';
}

$html .= '</tbody></table>';
$html .= '</body></html>';

$dompdf = new Dompdf();
$dompdf->loadHtml($html);
$dompdf->setPaper('A4', 'landscape');
$dompdf->render();


header('Content-Type: application/pdf');
header('Content-Disposition: inline; filename="disponibilidad_' . $idDocente . '.pdf"');
echo $dompdf->output();
exit;
