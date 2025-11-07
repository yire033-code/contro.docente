<?php
try {
    $db_host = "127.0.0.1:33069";
    $db_name = "control_docente";
    $db_user = "root";
    $db_pass = "Retsab21ACA*";
    
    $conn = new PDO("mysql:host=$db_host;dbname=$db_name", $db_user, $db_pass);
    $conn->setAttribute(PDO::ATTR_ERRMODE, PDO::ERRMODE_EXCEPTION);

    $sql = "SELECT 
        m.idMateria,
        p.ASIGNATURA AS nombre_materia,
        m.grupo,
        m.periodo,
        hm.h_i,
        hm.h_f,
        hm.L,
        hm.M,
        hm.X,
        hm.J,
        hm.V,
        hm.S
    FROM materias m
    JOIN horasmat hm ON hm.idMat = m.idMateria
    JOIN planes p ON p.No = m.Materia
    WHERE m.idusuario = 264";

    $stmt = $conn->prepare($sql);
    $stmt->execute();
    $materias = $stmt->fetchAll(PDO::FETCH_ASSOC);

    $colores = [
        'bg-color-1', 'bg-color-2', 'bg-color-3', 'bg-color-4', 'bg-color-5',
        'bg-color-6', 'bg-color-7', 'bg-color-8', 'bg-color-9', 'bg-color-10'
    ];
    $materia_colores = [];
    $colorIndex = 0;

    foreach ($materias as $m) {
        $nombre = $m['nombre_materia'];
        if (!isset($materia_colores[$nombre])) {
            $materia_colores[$nombre] = $colores[$colorIndex % count($colores)];
            $colorIndex++;
        }
    }

} catch (PDOException $e) {
    echo "Error de conexión: " . $e->getMessage();
}
?>

<!-- Bootstrap 3 -->
<link rel="stylesheet" href="https://maxcdn.bootstrapcdn.com/bootstrap/3.4.1/css/bootstrap.min.css">

<style>
    .materia {
        border-radius: 4px;
        padding: 4px;
        font-weight: bold;
        margin-bottom: 4px;
    }

    .btn-exportar {
        margin: 20px 0;
    }

    .table td {
        vertical-align: top;
        height: 60px;
    }

    .table th {
        background-color: #f5f5f5;
        text-align: center;
    }

    /* Colores diferentes por materia */
    .bg-color-1 { background-color: #d9edf7; }
    .bg-color-2 { background-color: #fcf8e3; }
    .bg-color-3 { background-color: #f2dede; }
    .bg-color-4 { background-color: #d0e9c6; }
    .bg-color-5 { background-color: #f5d5ec; }
    .bg-color-6 { background-color: #e4e4e4; }
    .bg-color-7 { background-color: #fdd9c6; }
    .bg-color-8 { background-color: #ffe4b3; }
    .bg-color-9 { background-color: #e6ccff; }
    .bg-color-10 { background-color: #d5f5e3; }
</style>

<div class="container">
    <h3 class="text-center">Horario del Docente</h3>

    <button onclick="exportarHorario()" class="btn btn-success btn-exportar">Exportar a Excel</button>

    <div class="table-responsive">
        <table class="table table-bordered table-hover table-striped text-center horario" id="tablaHorario">
            <thead>
                <tr>
                    <th>Hora</th>
                    <th>Lunes</th>
                    <th>Martes</th>
                    <th>Miércoles</th>
                    <th>Jueves</th>
                    <th>Viernes</th>
                    <th>Sábado</th>
                </tr>
            </thead>
            <tbody>
                <?php
                $horas = range(7, 21); // 7am - 9pm

                foreach ($horas as $hora) {
                    $horaStr = sprintf("%02d:00", $hora);
                    echo "<tr><td><strong>$horaStr</strong></td>";

                    foreach (['L', 'M', 'X', 'J', 'V', 'S'] as $dia) {
                        echo "<td>";
                        foreach ($materias as $m) {
                            if ($m[$dia] == '1') {
                                $inicio = intval(substr($m['h_i'], 0, 2));
                                $fin = intval(substr($m['h_f'], 0, 2));
                                if ($hora >= $inicio && $hora < $fin) {
                                    $colorClass = $materia_colores[$m['nombre_materia']];
                                    echo "<div class='materia $colorClass'>{$m['nombre_materia']}<br><small>Grupo {$m['grupo']}</small></div>";
                                }
                            }
                        }
                        echo "</td>";
                    }

                    echo "</tr>";
                }
                ?>
            </tbody>
        </table>
    </div>
</div>

<!-- SheetJS -->
<script src="https://cdnjs.cloudflare.com/ajax/libs/xlsx/0.18.5/xlsx.full.min.js"></script>

<script>
function exportarHorario() {
    window.open('horarioExcel.php', '_blank');
}
</script>


