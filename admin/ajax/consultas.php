<?php
require_once "../modelos/Consultas.php";

$Consultas = new Consultas();

$idDocente = isset($_POST['idDocente']) ? limpiarCadena($_POST['idDocente']) : '';

switch($_GET['op'])
{
    case 'printC':
        
        $r1 = $Consultas ->cat1($idDocente);
        $n_1 = $r1->num_rows;
        if($n_r != 0)
        {

        }
        else
        {
            
        }
    break;
}