<?php
//redireccionar a la vista de login
//  header("Location: vistas/mantenimiento.php");
session_start();
if (!isset($_SESSION['nombre'])) {
    //    header("Location: vistas/login.html");
    header("Location: vistas/login.php");
} else {
    //    header("Location: vistas/login.html");

    header("Location: vistas/escritorio.php");
}
