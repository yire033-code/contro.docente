<?php 
ob_start();
session_start();
if (!isset($_SESSION['nombre'])) {
	header("Location: ../admin/vistas/login.html");
}
else{

?>
<!DOCTYPE html>
<html lang="es">

<head>
    <meta charset="utf-8">
    <meta http-equiv="X-UA-Compatible" content="IE=edge">
    <title>CD - Siglo XXI</title>
    <meta content="width=device-width, initial-scale=1, maximum-scale=1, user-scalable=no" name="viewport">

    <!-- Bootstrap 3 -->
    <link rel="stylesheet" href="../admin/public/css/bootstrap.min.css">
    <!-- Font Awesome -->
    <link rel="stylesheet" href="../admin/public/css/font-awesome.css">
    <!-- Theme style -->
    <link rel="stylesheet" href="../admin/public/css/AdminLTE.min.css">
    <link rel="stylesheet" href="../admin/public/css/_all-skins.min.css">
    <link rel="apple-touch-icon" href="../admin/public/img/apple-touch-icon.png">
    <link rel="shortcut icon" href="../admin/public/img/favicon.ico">
    <!-- Custom Styles -->
    <style>
        body {
            background-color: #f7f7f7;
        }

        .container {
            margin-top: 50px;
            background-color: #fff;
            padding: 30px;
            border-radius: 10px;
            box-shadow: 0px 0px 10px rgba(0, 0, 0, 0.1);
        }

        h1 {
            color: #3c8dbc;
            font-weight: bold;
            text-align: center;
            margin-bottom: 30px;
        }

        .btn-primary {
            background-color: #3c8dbc;
            border-color: #367fa9;
            margin-top: 20px;
        }

        .btn-primary:hover {
            background-color: #367fa9;
            border-color: #204d74;
        }

        #restoreForm {
            margin-top: 30px;
        }

        #loading {
            display: none;
            text-align: center;
            font-size: 20px;
            color: #333;
            margin-top: 20px;
        }

        #response {
            margin-top: 20px;
            font-size: 18px;
            text-align: center;
        }

        .footer {
            margin-top: 50px;
            padding-top: 20px;
            padding-bottom: 20px;
            background-color: #3c8dbc;
            color: white;
            text-align: center;
        }
    </style>
</head>

<body onload="contrasenia()">
    <div class="container">
        <h1>Copia de seguridad y restauraci&oacute;n</h1>

        <button id="backupBtn" class="btn btn-primary btn-block">Presiona para crear un punto de restauraci&oacute;n</button>

        <form id="restoreForm" class="form-inline">
            <div class="form-group">
                <label for="restorePoint">Selecciona un punto de restauración:</label>
                <select id="restorePoint" class="form-control">
                    <option value="" disabled selected>Selecciona un punto de restauración</option>
                    <?php
                    include_once 'Connet.php';
                    $ruta = BACKUP_PATH;
                    if (is_dir($ruta)) {
                        if ($aux = opendir($ruta)) {
                            while (($archivo = readdir($aux)) !== false) {
                                if ($archivo != "." && $archivo != "..") {
                                    $nombrearchivo = str_replace(".sql", "", $archivo);
                                    $nombrearchivo = str_replace("-", ":", $nombrearchivo);
                                    $ruta_completa = $ruta . $archivo;
                                    if (!is_dir($ruta_completa)) {
                                        echo '<option value="' . $ruta_completa . '">' . $nombrearchivo . '</option>';
                                    }
                                }
                            }
                            closedir($aux);
                        }
                    } else {
                        echo "No es ruta válida";
                    }
                    ?>
                </select>
            </div>
            <button type="submit" class="btn btn-success">Restaurar</button>
            <button type="button" class="btn btn-default" onclick="window.open('../admin','_top')">Regresar</button>
        </form>

        <div id="loading">
            <img src="load.gif" width="100">
            <p>Restaurando, no salgas de la p&aacute;gina, esto podr&iacute;a tardar un poco...</p>
        </div>

        <div id="response" class="alert alert-info" role="alert"></div>
    </div>

    <footer class="footer">
        <strong>Copyright &copy; 2024-2025 <a target="_blank"
                href="https://escuelademedicinacus21.mx/">UNIPRE - Campus Universitario Siglo XXI </a></strong> Todos los
        derechos reservados.
        <div class="pull-right hidden-xs">
            <b>Version</b> 0.1.0
        </div>
    </footer>

    <!-- jQuery -->
    <script src="https://ajax.googleapis.com/ajax/libs/jquery/3.5.1/jquery.min.js"></script>
    <!-- Bootstrap -->
    <script src="../admin/public/js/bootstrap.min.js"></script>
    <!-- Custom Script -->
	<script src="../admin/public/js/bootbox.min.js"></script>
	<script src="https://cdnjs.cloudflare.com/ajax/libs/crypto-js/3.1.2/rollups/aes.js"></script>
<script src="http://crypto-js.googlecode.com/svn/tags/3.1.2/build/rollups/md5.js"></script>
</body>

</html>

   
    <script>
    $(document).ready(function() {
        $('#backupBtn').click(function() {
            $('#loading').show();
            $('#response').hide();
            $.ajax({
                url: 'Backup.php',
                method: 'POST',
                beforeSend: function() {
                    $('#loading').show('slow');
                },
                success: function(response) {
                    $('#loading').hide('slow');
                    $('#response').text(response.message).show();
                    setTimeout(function() {
                        window.open('../admin', '_top')
                    }, 990)
                },
                error: function() {
                    $('#loading').hide();
                    $('#response').text('Error al realizar la copia de seguridad').show();
                }
            });
        });

        $('#restoreForm').submit(function(e) {
            e.preventDefault();
            $('#loading').show();
            $('#response').hide();
            var restorePoint = $('#restorePoint').val();
            $.ajax({
                url: 'Restore.php',
                method: 'POST',
                data: {
                    restorePoint: restorePoint
                },
                beforeSend: function() {
                    $('#loading').show('slow');
                },
                success: function(response) {
                    $('#loading').hide('slow');
                    $('#response').text(response.message).show();
                    setTimeout(function() {
                        window.open('../admin', '_top')
                    }, 990)
                },
                error: function() {
                    $('#loading').hide();
                    $('#response').text('Error al restaurar la base de datos').show();
                }
            });
        });
    });

    function contrasenia() {
    bootbox.prompt({
        title: 'Ingresa la contraseña de mantenimiento',
        centerVertical: true,
        inputType: 'password',
        callback: function (result) {
            if (result !== null) { // Verifica si el usuario ingresó algo
                var hash = CryptoJS.MD5(result).toString(); // Convertir el hash a string
                if (hash === "fddf985164d7a25702e32887e9d6a770") {

                } else {
                    bootbox.alert({
                        message: "Contraseña incorrecta, redirigiendo...",
                        callback: function () {
                            window.open('../admin/vistas/escritorio.php', '_top');
                        }
                    });
                }
            } else {
                bootbox.alert({
                    message: "No se ingresó ninguna contraseña, redirigiendo...",
                    callback: function () {
                        window.open('../admin/vistas/escritorio.php', '_top');
                    }
                });
            }
        }
    });
}

    </script>
</body>
 
</html>
<?php } ?>
<!-- <script src="https://ajax.googleapis.com/ajax/libs/jquery/3.5.1/jquery.min.js"></script> -->