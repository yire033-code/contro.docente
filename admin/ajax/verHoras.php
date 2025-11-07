<?php
switch ($_GET['op']) {


    case 'verHoras':
        $idDoc = $_GET['idDocente'];
        $idP = $_GET['idP'];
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
                    WHERE m.idMateria = :idDoc AND m.periodo = :idp"; 
    
            $stmt = $conn->prepare($sql);
            $stmt->bindParam(':idDoc', $idDoc, PDO::PARAM_STR);
            $stmt->bindParam(':idp', $idP, PDO::PARAM_STR);
            $stmt->execute();
            $materias = $stmt->fetchAll(PDO::FETCH_ASSOC);
    
            if (empty($materias)) {
                echo "<tr><td colspan='7'>No hay horarios asignados.</td></tr>";
                break;
            }
    
            $colores = ['bg-color-1', 'bg-color-2', 'bg-color-3', 'bg-color-4', 'bg-color-5', 'bg-color-6', 'bg-color-7'];
            $materia_colores = [];
            $colorIndex = 0;
    
            $horario = [];
            $minHora = 24;
            $maxHora = 0;
    
            foreach ($materias as $m) {
                $nombre = $m['nombre_materia'];
                if (!isset($materia_colores[$nombre])) {
                    $materia_colores[$nombre] = $colores[$colorIndex % count($colores)];
                    $colorIndex++;
                }
    
                $inicio = intval(substr($m['h_i'], 0, 2));
                $fin = intval(substr($m['h_f'], 0, 2)); // hora final sin incluir
    
                $dias = ['L','M','X','J','V','S'];
                foreach ($dias as $dia) {
                    if ($m[$dia] == '1') {
                        for ($h = $inicio; $h <= $fin; $h++) {
                            $horario[$h][$dia][] = [
                                'nombre' => $nombre,
                                'grupo' => $m['grupo'],
                                'color' => $materia_colores[$nombre]
                            ];
                        }
                    }
                }
    
                $minHora = min($minHora, $inicio);
                $maxHora = max($maxHora, $fin);
            }
    
            for ($h = $minHora; $h <= $maxHora; $h++) { 
                $horaStr = sprintf('%02d:00', $h);
                echo "<tr><td><strong>$horaStr</strong></td>";
                foreach (['L', 'M', 'X', 'J', 'V', 'S'] as $dia) {
                    echo "<td>";
                    if (!empty($horario[$h][$dia])) {
                        foreach ($horario[$h][$dia] as $clase) {
                            echo "<div class='materia {$clase['color']}'>{$clase['nombre']}<br><small>Grupo {$clase['grupo']}</small></div>";
                        }
                    } else {
                        echo "&nbsp;";
                    }
                    echo "</td>";
                }
                echo "</tr>";
            }
    
        } catch (PDOException $e) {
            echo "<tr><td colspan='7'>Error de conexión: " . $e->getMessage() . "</td></tr>";
        }
        break;
    


    case 'verHorasDocentes':
        $idDoc = $_GET['idDocente'];
        $idP = $_GET['idP'];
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
                    WHERE m.idusuario = :idDoc AND m.periodo = :idp"; 
    
            $stmt = $conn->prepare($sql);
            $stmt->bindParam(':idDoc', $idDoc, PDO::PARAM_STR);
            $stmt->bindParam(':idp', $idP, PDO::PARAM_STR);
            $stmt->execute();
            $materias = $stmt->fetchAll(PDO::FETCH_ASSOC);
    
            if (empty($materias)) {
                echo "<tr><td colspan='7'>No hay horarios asignados.</td></tr>";
                break;
            }
    
            $colores = ['bg-color-1', 'bg-color-2', 'bg-color-3', 'bg-color-4', 'bg-color-5', 'bg-color-6', 'bg-color-7'];
            $materia_colores = [];
            $colorIndex = 0;
    
            $horario = [];
            $minHora = 24;
            $maxHora = 0;
    
            foreach ($materias as $m) {
                $nombre = $m['nombre_materia'];
                if (!isset($materia_colores[$nombre])) {
                    $materia_colores[$nombre] = $colores[$colorIndex % count($colores)];
                    $colorIndex++;
                }
    
                $inicio = intval(substr($m['h_i'], 0, 2));
                $fin = intval(substr($m['h_f'], 0, 2)); // hora final sin incluir
    
                $dias = ['L','M','X','J','V','S'];
                foreach ($dias as $dia) {
                    if ($m[$dia] == '1') {
                        for ($h = $inicio; $h <= $fin; $h++) {
                            $horario[$h][$dia][] = [
                                'nombre' => $nombre,
                                'grupo' => $m['grupo'],
                                'color' => $materia_colores[$nombre]
                            ];
                        }
                    }
                }
    
                $minHora = min($minHora, $inicio);
                $maxHora = max($maxHora, $fin);
            }
    
            for ($h = $minHora; $h <= $maxHora; $h++) { 
                $horaStr = sprintf('%02d:00', $h);
                echo "<tr><td><strong>$horaStr</strong></td>";
                foreach (['L', 'M', 'X', 'J', 'V', 'S'] as $dia) {
                    echo "<td>";
                    if (!empty($horario[$h][$dia])) {
                        foreach ($horario[$h][$dia] as $clase) {
                            echo "<div class='materia {$clase['color']}'>{$clase['nombre']}<br><small>Grupo {$clase['grupo']}</small></div>";
                        }
                    } else {
                        echo "&nbsp;";
                    }
                    echo "</td>";
                }
                echo "</tr>";
            }
    
        } catch (PDOException $e) {
            echo "<tr><td colspan='7'>Error de conexión: " . $e->getMessage() . "</td></tr>";
        }
        break;

}