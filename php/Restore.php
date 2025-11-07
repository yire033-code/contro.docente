<?php
include './Connet.php';

header('Content-Type: application/json');

$restorePoint = $_POST['restorePoint'];
$sql = explode(";", file_get_contents($restorePoint));
$totalErrors = 0;
set_time_limit(1000);
$con = mysqli_connect(SERVER, USER, PASS, BD);
$con->query("SET FOREIGN_KEY_CHECKS=0");

for ($i = 0; $i < (count($sql) - 1); $i++) {
    if ($con->query($sql[$i] . ";")) {
        // Query success
    } else {
        $totalErrors++;
    }
}
$con->query("SET FOREIGN_KEY_CHECKS=1");
$con->close();

if ($totalErrors <= 0) {
    echo json_encode(['message' => 'Restauración completada con éxito']);
} else {
    echo json_encode(['message' => 'Ocurrió un error inesperado, no se pudo hacer la restauración completamente']);
}
