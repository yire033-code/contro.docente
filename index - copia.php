<?php 
//redireccionar a la vista de login

//header('location: vistas/asistencia.php');  

function obtenerDireccionIP()
{
    if (!empty($_SERVER ['HTTP_CLIENT_IP'] ))
      $ip=$_SERVER ['HTTP_CLIENT_IP'];
    elseif (!empty($_SERVER ['HTTP_X_FORWARDED_FOR'] ))
      $ip=$_SERVER ['HTTP_X_FORWARDED_FOR'];
    else
      $ip=$_SERVER ['REMOTE_ADDR'];

    return $ip;
}


function restringirIp($ip)
{
    $ipCliente = obtenerDireccionIP();

    if($ipCliente == $ip)
    {
        
		return true;
		header('location: vistas/asistencia.php');
		
    }
    else
    {
        header('location: vistas/asistencia.php');
        exit;
    }
}


 ?>