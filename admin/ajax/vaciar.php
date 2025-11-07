<?php
session_start();
require_once "../modelos/Vaciar.php";

$Vacia = new Vaciar();

switch ($_GET["op"]) {
    case 'vaciar':
        $rspta = $Vacia->limpiarTabla();
        echo $rspta ? '<script>alert("Datos de materias eliminados con exito")</script>' 
        : '<script>alert("Error al eliminar los datos")</script>';
    break;
    case 'vaciarUsuarios':
        $rspta = $Vacia->limpiarTabla2U();
        echo $rspta ? 'Datos de docentes eliminados con exito':'Error';
    break;
    case 'vaciarDisp':
        $rspta = $Vacia->limpiarDisp();
        echo $rspta ? 'Datos de disponibilidad eliminados con exito':'Error';
    break;
}