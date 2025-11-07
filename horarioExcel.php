<?php
require 'vendor/autoload.php';

use PhpOffice\PhpSpreadsheet\Spreadsheet;
use PhpOffice\PhpSpreadsheet\Writer\Xlsx;
use PhpOffice\PhpSpreadsheet\Style\Fill;
use PhpOffice\PhpSpreadsheet\Style\Border;
use PhpOffice\PhpSpreadsheet\Style\Alignment;
use PhpOffice\PhpSpreadsheet\Cell\Coordinate;

try {
    $db_host = "127.0.0.1:33069";
    $db_name = "control_docente";
    $db_user = "root";
    $db_pass = "Retsab21ACA*";

    $conn = new PDO("mysql:host=$db_host;dbname=$db_name", $db_user, $db_pass);
    $conn->setAttribute(PDO::ATTR_ERRMODE, PDO::ERRMODE_EXCEPTION);
    $idMat = $_GET['idMat'];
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
    WHERE m.idMateria = $idMat";

    $stmt = $conn->prepare($sql);
    $stmt->execute();
    $materias = $stmt->fetchAll(PDO::FETCH_ASSOC);

} catch (PDOException $e) {
    die("Error de conexión: " . $e->getMessage());
}

function colorFromString($string) {
    $hash = md5($string);
    return substr($hash, 0, 6);
}

$spreadsheet = new Spreadsheet();
$sheet = $spreadsheet->getActiveSheet();
$sheet->setTitle('Horario');

$dias = ['Hora', 'Lunes', 'Martes', 'Miércoles', 'Jueves', 'Viernes', 'Sábado'];
$sheet->fromArray($dias, NULL, 'A1');

$horas = range(7, 21);
$coloresMateria = [];

foreach ($materias as $m) {
    $nombre = $m['nombre_materia'];
    if (!isset($coloresMateria[$nombre])) {
        $coloresMateria[$nombre] = colorFromString($nombre);
    }
}

$row = 2;
$diasKeys = ['L', 'M', 'X', 'J', 'V', 'S'];
foreach ($horas as $hora) {
    $sheet->setCellValue("A$row", sprintf("%02d:00", $hora));

    for ($col = 0; $col < count($diasKeys); $col++) {
        $dia = $diasKeys[$col];
        $colExcel = $col + 2; // Columna B=2

        $contenido = '';
        foreach ($materias as $m) {
            if ($m[$dia] == '1') {
                $inicio = intval(substr($m['h_i'], 0, 2));
                $fin = intval(substr($m['h_f'], 0, 2));
                if ($hora >= $inicio && $hora < $fin) {
                    $contenido .= $m['nombre_materia'] . " (Grupo {$m['grupo']})\n";
                }
            }
        }

        $cellCoordinate = Coordinate::stringFromColumnIndex($colExcel) . $row;
        $celda = $sheet->getCell($cellCoordinate);
        $celda->setValue(trim($contenido));

        if ($contenido !== '') {
            $primeraLinea = explode("\n", trim($contenido))[0];
            $nombreMat = preg_replace('/\s+\(Grupo.*$/', '', $primeraLinea);
            $colorHex = $coloresMateria[$nombreMat] ?? 'CCCCCC';

            $sheet->getStyle($celda->getCoordinate())->applyFromArray([
                'fill' => [
                    'fillType' => Fill::FILL_SOLID,
                    'startColor' => ['rgb' => $colorHex],
                ],
                'alignment' => [
                    'vertical' => Alignment::VERTICAL_CENTER,
                    'horizontal' => Alignment::HORIZONTAL_CENTER,
                    'wrapText' => true,
                ],
                'borders' => [
                    'allBorders' => [
                        'borderStyle' => Border::BORDER_THIN,
                        'color' => ['rgb' => '000000'],
                    ],
                ],
                'font' => [
                    'bold' => true,
                    'color' => ['rgb' => '000000']
                ]
            ]);
        } else {
            $sheet->getStyle($celda->getCoordinate())->applyFromArray([
                'borders' => [
                    'allBorders' => [
                        'borderStyle' => Border::BORDER_THIN,
                        'color' => ['rgb' => '000000'],
                    ],
                ],
            ]);
        }
    }
    $row++;
}

$sheet->getStyle('A1:G1')->applyFromArray([
    'font' => ['bold' => true, 'color' => ['rgb' => 'FFFFFF']],
    'fill' => ['fillType' => Fill::FILL_SOLID, 'startColor' => ['rgb' => '4CAF50']],
    'alignment' => ['horizontal' => Alignment::HORIZONTAL_CENTER],
    'borders' => [
        'allBorders' => [
            'borderStyle' => Border::BORDER_THIN,
            'color' => ['rgb' => '000000'],
        ],
    ],
]);

$sheet->getColumnDimension('A')->setWidth(8);
foreach (range('B', 'G') as $col) {
    $sheet->getColumnDimension($col)->setWidth(25);
}

foreach (range(2, $row) as $r) {
    $sheet->getRowDimension($r)->setRowHeight(40);
}

header('Content-Type: application/vnd.openxmlformats-officedocument.spreadsheetml.sheet');
header('Content-Disposition: attachment;filename="horario_docente.xlsx"');
header('Cache-Control: max-age=0');

$writer = new Xlsx($spreadsheet);
$writer->save('php://output');
exit;