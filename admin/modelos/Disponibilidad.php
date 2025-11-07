<?php
require_once __DIR__ . '/../config/Conexion.php';

class Disponibilidad
{
    public function guardar($id, $horaInicio, $horaFin, $lunes, $martes, $miercoles, $jueves, $viernes)
    {
        $sql = "INSERT INTO disponibilidad (idd, hora_inicio, hora_fin, lunes, martes, miercoles, jueves, viernes)
                VALUES ('$id','$horaInicio', '$horaFin', '$lunes', '$martes', '$miercoles', '$jueves', '$viernes')";
        return ejecutarConsulta($sql);
    }

    public function editar($idh, $lunes, $martes, $miercoles, $jueves, $viernes)
    {
        $sql = "UPDATE disponibilidad SET 
                lunes='$lunes', martes='$martes', miercoles='$miercoles', jueves='$jueves', viernes='$viernes' 
                WHERE id = '$idh'";
        return ejecutarConsulta($sql);
    }

    public function rfc($rfc)
    {
        return ejecutarConsultaSimpleFila("SELECT idusuario FROM usuarios WHERE RFC = '$rfc'");
    }

    public function listarDis($idDoc)
    {
        $sql = "SELECT d.*, u.idusuario, u.rfc
                FROM disponibilidad d
                INNER JOIN usuarios u ON u.idusuario = d.idd
                WHERE idd = '$idDoc'";
        return ejecutarConsulta($sql);
    }

    public function verCu($id)
    {
        $sql = "SELECT
    d.idusuario,
    CASE WHEN c1.iddoc IS NULL AND c2.iddoc IS NULL AND c16.iddoc IS NULL THEN 'Las categorías 1, 2 y el apartado de documentos personales están vacíos en el curriculúm' WHEN c1.iddoc IS NULL THEN 'La categoría 1 está vacía' WHEN c2.iddoc IS NULL THEN 'La categoría 2 está vacía' WHEN c16.iddoc IS NULL THEN 'No has registrado tus documentos personales, por favor hazlo antes de registrar tu disponibilidad' WHEN c7.iddoc IS NULL AND c8.iddoc IS NULL THEN 'Falta llenar al menos una de las categorías 7 u 8' ELSE 'ok'
END AS estadoCat
FROM
    usuarios d
LEFT JOIN cat1 c1 ON
    d.idusuario = c1.iddoc
LEFT JOIN cat2 c2 ON
    d.idusuario = c2.iddoc
LEFT JOIN cat7 c7 ON
    d.idusuario = c7.iddoc
LEFT JOIN cat8 c8 ON
    d.idusuario = c8.iddoc
LEFT JOIN cat16 c16 ON
    d.idusuario = c16.iddoc
                WHERE d.idusuario = '$id'";
        return ejecutarConsulta($sql);
    }

    public function estado()
    {
        return ejecutarConsulta("SELECT estado FROM config WHERE id = 1");
    }

    public function eliminaT()
    {
        return ejecutarConsulta("TRUNCATE disponibilidad");
    }

    public function Coficializar($id)
    {
        return ejecutarConsulta("SELECT * FROM oficializadas WHERE iddocente = '$id'");
    }

    public function oficializarE($id)
    {
        return ejecutarConsulta("UPDATE oficializadas SET estado='1' WHERE iddocente = '$id'");
    }

    public function oficializarNE($id)
    {
        return ejecutarConsulta("INSERT INTO oficializadas(iddocente, estado) VALUES ('$id','1')");
    }

    public function disponibles()
    {
        $sql = "SELECT DISTINCT d.idd, CONCAT(u.nombre, ' ', u.apellidos) AS nombre, u.login, u.email, u.imagen, u.licenciatura, u.estado
                FROM disponibilidad d
                INNER JOIN usuarios u ON d.idd = u.idusuario
                WHERE u.estado = 1";
        return ejecutarConsulta($sql);
    }

    public function eliminaXdoc($id)
    {
        return ejecutarConsulta("DELETE FROM disponibilidad WHERE idd = '$id'");
    }

    public function eliminaX($id)
    {
        return ejecutarConsulta("UPDATE oficializadas SET estado='0' WHERE iddocente = '$id'");
    }
}
