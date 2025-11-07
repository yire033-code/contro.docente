<?php
require_once '../modelos/Curriculum.php';

$curr = new Curriculum();
$zip = new ZipArchive();
$id = isset($_GET['id']) ? limpiarCadena($_GET['id']) : "";

$categorias = [
    'cat2', 'cat3', 'cat4', 'cat5', 'cat6', 'cat7',
    'cat8', 'cat9', 'cat10', 'cat11', 'cat12',
    'cat13', 'cat14', 'cat15'
];

$n = [
    'cat2' => 'II. ANTECEDENTES ACADÉMICOS',
    'cat3' => 'III. CERTIFICACIONES',
    'cat4' => 'IV. PERTENENCIA A ORGANISMOS PROFESIONALIZANTES',
    'cat5' => 'V. ESTUDIOS DISCIPLINARES',
    'cat6' => 'VI. ESTUDIOS DE FORMACIÓN DIDÁCTICA',
    'cat7' => 'VII. TRAYECTORIA LABORAL',
    'cat8' => 'VIII. EXPERIENCIA ACADÉMICA',
    'cat9' => 'IX. PONENTE EN MODALIDAD',
    'cat10' => 'X. CURSOS',
    'cat11' => 'XI. PRESENTACIÓN DE TRABAJOS DE INVESTIGACIÓN',
    'cat12' => 'XII. TRABAJOS PUBLICADOS',
    'cat13' => 'XIII. DIRECCIÓN DE TRABAJOS DE TESIS',
    'cat14' => 'XIV. REVISIÓN DE TESIS',
    'cat15' => 'XV. PROBATORIOS'
];

if ($id !== "") {
    $result = $curr->InfoDoc($id)->fetch_assoc();

    if (!$result) {
        echo json_encode([
            "success" => false,
            "message" => "Docente no encontrado con ID proporcionado"
        ]);
        exit;
    }

    
    $fullName = $result['nombre'] . ' ' . $result['apellidos'];
    $fullNameClean = preg_replace('/[^\w\s-]/u', '', $fullName);
    $fullNameClean = str_replace(' ', '_', $fullNameClean);
    $zipFileName = $fullNameClean . ".zip";
    $zipRootFolder = 'Probatorios_'.$fullNameClean;

    
    $zipDir = "../temp_zips";
    if (!file_exists($zipDir)) {
        if (!mkdir($zipDir, 0777, true)) {
            echo json_encode([
                "success" => false,
                "message" => "No se pudo crear el directorio para el ZIP"
            ]);
            exit;
        }
    }

    $zipPath = $zipDir . DIRECTORY_SEPARATOR . $zipFileName;

    if ($zip->open($zipPath, ZipArchive::CREATE | ZipArchive::OVERWRITE) === TRUE) {
        $filesAdded = 0;

        foreach ($categorias as $categoria) {
            $columName = ($categoria === "cat2") ? "ruta_probatorio" : "ruta";
            $row = $curr->getRutas($categoria, $columName, $id);

            if ($row && $row->num_rows > 0) {
                $folder = $n[$categoria];

                while ($r = $row->fetch_assoc()) {
                    $relativePath = $r[$columName];
                    $realPath = realpath($relativePath);

                    if ($realPath && file_exists($realPath)) {
                        $pathInsideZip = $zipRootFolder . "/" . $folder . "/" . basename($realPath);

                        if ($zip->addFile($realPath, $pathInsideZip)) {
                            $filesAdded++;
                        }
                    }
                }
            }
        }

        $zip->close();

        
        if (!file_exists($zipPath) || filesize($zipPath) === 0 || $filesAdded === 0) {
            echo json_encode([
                "success" => false,
                "message" => "El archivo ZIP no se creó correctamente o está vacío",
                "archivos_agregados" => $filesAdded,
                "ruta_zip" => $zipPath
            ]);
            exit;
        }

        $publicUrl = "/temp_zips/" . rawurlencode($zipFileName);

        echo json_encode([
            "success" => true,
            "zip_path" => $publicUrl,
            "archivos_agregados" => $filesAdded
        ]);
    } else {
        echo json_encode([
            "success" => false,
            "message" => "No se pudo abrir o crear el archivo ZIP",
            "zip_path_intentado" => $zipPath,
            "error_code" => $zip->status,
            "error_string" => $zip->getStatusString()
        ]);
    }
} else {
    echo json_encode([
        "success" => false,
        "message" => "ID no proporcionado"
    ]);
}
