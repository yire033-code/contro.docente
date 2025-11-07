<?php
require_once 'libs/tcpdf/vendor/autoload.php';
require_once '../modelos/Curriculum.php';

class MYPDF extends TCPDF {
    protected $categoryHeader = '';

    public function setCategoryHeader($txt) {
        $this->categoryHeader = $txt;
    }

    public function Header() {
        if ($this->page == 1) {
            $this->Ln(15);
            $this->Image('logo.png', 60, 8, 10);
            $this->SetFont('dejavusans','B',14);
            $this->SetTextColor(52,73,94);
            $this->Cell(0,15,'Currículum Docente',0,1,'C',0,'',0,false,'M','M');
        } elseif (!empty($this->categoryHeader)) {
            $this->SetFont('dejavusans','B',12);
            $this->SetTextColor(52,73,94);
            $this->Ln(8);
            $this->Cell(0,10,$this->categoryHeader,0,1,'L',0,'',0,false,'M','M');
            $this->Ln(2);
        }
    }

    public function Footer() {
        $this->SetY(-15);
        $this->SetFont('dejavusans','I',8);
        $this->SetTextColor(100);
        $this->Cell(0,10,'Página '.$this->getAliasNumPage().'/'.$this->getAliasNbPages(),0,0,'C');
    }
}

// Inicialización
$Cur        = new Curriculum();
$docente_id = isset($_GET['iddocC']) ? limpiarCadena($_GET['iddocC']):'';
$info       = $Cur->InfoDoc($docente_id)->fetch_assoc();
$apellidos  = $info['apellidos'];
$nombre     = $info['nombre'];
$imagen     = $info['imagen'];

$categorias = [
    'cat1','cat2','cat3','cat4','cat5','cat6','cat7',
    'cat8','cat9','cat10','cat11','cat12','cat13','cat14','cat15'
];
$n = [
    'cat1'=>'I. DATOS GENERALES','cat2'=>'II. ANTECEDENTES ACADÉMICOS','cat3'=>'III. CERTIFICACIONES',
    'cat4'=>'IV. PERTENENCIA A ORGANISMOS PROFESIONALIZANTES','cat5'=>'V. ESTUDIOS DISCIPLINARES',
    'cat6'=>'VI. ESTUDIOS DE FORMACIÓN DIDÁCTICA','cat7'=>'VII. TRAYECTORIA LABORAL',
    'cat8'=>'VIII. EXPERIENCIA ACADÉMICA','cat9'=>'IX. PONENTE EN MODALIDAD','cat10'=>'X. CURSOS',
    'cat11'=>'XI. PRESENTACIÓN DE TRABAJOS DE INVESTIGACIÓN','cat12'=>'XII. TRABAJOS PUBLICADOS',
    'cat13'=>'XIII. DIRECCIÓN DE TRABAJOS DE TESIS','cat14'=>'XIV. REVISIÓN DE TESIS','cat15'=>'XV. PROBATORIOS'
];

// Configuración PDF
$pdf = new MYPDF();
$pdf->SetCreator(PDF_CREATOR);
$pdf->SetAuthor('Developed by Yire Ramirez');
$pdf->SetTitle('Currículum Docente');
$pdf->SetMargins(20,30,20);
$pdf->SetAutoPageBreak(true,25);
$pdf->SetFont('dejavusans','',10);
$pdf->AddPage();
$pdf->Ln(20);
$pdf->Image('../files/usuarios/'.$imagen, 89, 20, 30);
$pdf->Ln(10);

$margins = $pdf->getMargins();
$pageH   = $pdf->getPageHeight();
$bottom  = $margins['bottom'];

foreach ($categorias as $cat) {
    $remain = $pageH - $pdf->GetY() - $bottom;
    if ($remain < 20) {
        $pdf->AddPage();
    }

    $pdf->setCategoryHeader('');
    $pdf->SetFillColor(52,73,94);
    $pdf->SetTextColor(255);
    $pdf->SetFont('dejavusans','B',12);
    $pdf->Cell(0,8,$n[$cat],0,1,'L',1);
    $pdf->Ln(2);

    $pdf->SetTextColor(0);
    $pdf->SetFont('dejavusans','',10);

    $rows = $Cur->consultaCurr($docente_id, $cat)->fetch_all(MYSQLI_ASSOC);

    if ($cat === 'cat1' && !empty($rows)) {
        $d = array_map(function($val) {
            return html_entity_decode($val, ENT_QUOTES | ENT_HTML5, 'UTF-8');
        }, $rows[0]);

        $html = <<<H
<style>
  table{font-size:9pt;width:100%}
  td{padding:3px;vertical-align:top}
  .label{font-weight:bold;width:35%}
  .value{width:65%}
</style>
<table>
  <tr><td class="label">NOMBRE COMPLETO:</td><td class="value">{$apellidos} {$nombre}</td></tr>
  <tr><td class="label">TÍTULO:</td><td class="value">{$d['titulo']}</td></tr>
  <tr><td class="label">CÉDULA:</td><td class="value">{$d['cedula']}</td></tr>
  <tr><td class="label">EDAD:</td><td class="value">{$d['edad']}</td></tr>
  <tr><td class="label">NACIONALIDAD:</td><td class="value">{$d['nacionalidad']}</td></tr>
  <tr><td class="label">CURP:</td><td class="value">{$d['curp']}</td></tr>
  <tr><td class="label">DOMICILIO:</td><td class="value">{$d['calle']} {$d['num']} {$d['colonia']}, {$d['delegacion']}, {$d['entidad']}, C.P. {$d['cp']}</td></tr>
  <tr><td class="label">TEL. LOCAL:</td><td class="value">{$d['tel1']}</td></tr>
  <tr><td class="label">TEL. CELULAR:</td><td class="value">{$d['tel2']}</td></tr>
  <tr><td class="label">CORREO:</td><td class="value">{$d['email']}</td></tr>
</table>
H;
        $pdf->writeHTML($html, true, false, false, false, '');
        $pdf->Ln(10);
        continue;
    }

    if (!empty($rows)) {
        foreach ($rows as &$r) {
            foreach ($r as $k => &$v) {
                $v = html_entity_decode($v, ENT_QUOTES | ENT_HTML5, 'UTF-8');
            }
            if ($cat === 'cat2') unset($r['ruta_probatorio']);
            else unset($r['ruta']);
        }
        unset($r);

        $headers = array_slice(array_keys($rows[0]), 3);
        $usableW = $pdf->getPageWidth() - $margins['left'] - $margins['right'];
        $colW = $usableW / count($headers);

        $pdf->SetFillColor(230,233,237);
        $pdf->SetDrawColor(200);
        $pdf->SetFont('dejavusans','B',9);
        foreach ($headers as $h) {
            $pdf->Cell($colW,7,ucwords(str_replace('_',' ',$h)),1,0,'C',1);
        }
        $pdf->Ln();

        $pdf->SetFont('dejavusans','',9);
        $fill = false;
        foreach ($rows as $r) {
            $heights = [];
            foreach ($headers as $h) {
                $heights[] = $pdf->getStringHeight($colW, $r[$h]);
            }
            $rowH = max($heights);

            if ($pdf->GetY() + $rowH > $pageH - $bottom) {
                $pdf->setCategoryHeader($n[$cat]);
                $pdf->AddPage();

                $pdf->SetFillColor(230,233,237);
                $pdf->SetDrawColor(200);
                $pdf->SetFont('dejavusans','B',9);
                foreach ($headers as $h) {
                    $pdf->Cell($colW,7,ucwords(str_replace('_',' ',$h)),1,0,'C',1);
                }
                $pdf->Ln();
                $pdf->SetFont('dejavusans','',9);
            }

            $fill = !$fill;
            foreach ($headers as $h) {
                $texto = html_entity_decode($r[$h], ENT_QUOTES | ENT_HTML5, 'UTF-8');
                $pdf->MultiCell($colW, $rowH, $texto, 1, 'L', $fill, 0, '', '', true, 0, false, true, $rowH, 'M');
            }
            $pdf->Ln();
        }
    } else {
        $pdf->Write(0, 'Sin registros para esta categoría', '', 0, 'L', true, 0, false, false, 0);
    }

    $pdf->Ln(8);
}
ob_clean();
$pdf->Output('Curriculum.pdf', 'I');
