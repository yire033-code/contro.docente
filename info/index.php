<?php
require_once "../modelos/Card.php";
$card = new Card();
$clave = isset($_GET['codeU']) ? $_GET['codeU'] : '';

$SQL = mysqli_query($conexion, 'SELECT * FROM usuarios WHERE clave = "' . $clave . '";');
$num = mysqli_num_rows($SQL);

if($clave ==='')
{
    header("Location: 403_ERROR.html");
    exit();
}
else
{
    if ($num == 0) {
        header("Location: 404_ERROR.html");
        exit();
    } else {
        $result = $card->datosU($clave);
        $nombre = $result['nombre'];
        $apellidos = $result['apellidos'];
        $dpto = $result['nombreDp'];
        $rfc = $result['RFC'];
        $image = $result['imagen'];
    
    
        // Dividir el nombre en palabras
        $palabrasNombre = explode(' ', $nombre);
        // Obtener la primera letra de cada nombre
        $inicialesNombre = "";
        foreach ($palabrasNombre as $palabra) {
            $inicialesNombre .= strtoupper(substr($palabra, 0, 1));
        }
        // Dividir los apellidos en palabras
        $palabrasApellidos = explode(' ', $apellidos);
        // Obtener las primeras dos letras de cada apellido en mayúsculas
        $inicialesApellidos = "";
        foreach ($palabrasApellidos as $apellido) {
            $inicialesApellidos .= strtoupper(substr($apellido, 0, 2));
        }
        $Clave = $inicialesNombre . $inicialesApellidos . $rfc;
    }
}




?>

<!DOCTYPE html>
<html lang="es">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1, shrink-to-fit=no">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet"
        integrity="sha384-T3c6CoIi6uLrA9TneNEoa7RxnatzjcDSCmG1MXxSR1GAsXEV/Dwwykc2MPK8M2HN" crossorigin="anonymous">
    <title>Página para informacion de usuario</title>
</head>

<body>
    <nav class="navbar navbar-expand-lg shadow">
        <div class="container-fluid">
            <img src = "../admin/public/images/LOGO.png" width = "70px">
            <a class="navbar-brand" href="#"> Informaci&oacute;n <span class="badge bg-primary fw-bold"># 7221320167</span></a>
            <button class="navbar-toggler collapsed" type="button" data-bs-toggle="collapse"
                data-bs-target="#navbar-content">
                <div class="hamburger-toggle">
                    <div class="hamburger">
                        <span></span>
                        <span></span>
                        <span></span>
                    </div>
                </div>
            </button>
            <div class="collapse navbar-collapse" id="navbar-content">
                <ul class="navbar-nav mr-auto mb-2 mb-lg-0">
                    <li class="nav-item">
                        <a class="nav-link active" aria-current="page" href="#">Inicio</a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link disabled" href="#" tabindex="-1" aria-disabled="true">Diseño: Yire</a>
                    </li>
                </ul>
                <ul class="navbar-nav ms-auto">
                    <li class="nav-item">
                        <a class="nav-link" href="#" tabindex="-1" data-bs-toggle-theme="true" aria-disabled="true"><i
                                class="fa fa-adjust"></i></a>
                    </li>
                </ul>
            </div>
        </div>
    </nav>

    <section class="my-5">
        <div class="container-fluid">
            <div class="p-4 border text-center">
                <h1>Informacion de <span class="text-primary">
                        <?php echo $nombre . ' ' . $apellidos ?>
                    </span></h1>
                <!-- New content: User Info -->
                <div class="mt-5 d-flex justify-content-center">
                    <div class="card text-center">
                        <div class="card-body ">
                            <img src='<?php echo '../admin/files/usuarios/' . $image; ?>' alt="User Photo"
                                class="img-fluid rounded-circle mb-3" style="width: 150px; height: 150px;">
                            <h5 class="card-title">
                                <?php echo $nombre . ' ' . $apellidos ?>
                            </h5>
                            <p class="card-text"> <strong>
                                    <?php echo $dpto; ?>
                                </strong></p>
                            <p class="card-text">Codigo: <strong>
                                    <?php echo $Clave ?>
                                </strong></p>
                            <hr>
                            <p>
                            <p><strong>CAMPUS UNIVERSITARIO SIGLO XXI</strong></p>
                            <p><strong>FACULTAD DE MEDICINA</strong></p>
                        </div>
                    </div>
                </div>

            </div>
        </div>
    </section>

    <footer class="p-4 text-center">
        <div class="icons">
		<a style="text-decoration:none" href="https://sigloxxienlinea.mx/Campus/campus-universitario-siglo-21-sc/1#"
                target="_blank">
                <i class="fa-solid fa-house"></i>
            </a>
            <a style="text-decoration:none" href="https://www.facebook.com/p/Grupo-Educativo-Siglo-XXI-Oficial-100090304582551/"
                target="_blank">
                <i class="fa-brands fa-facebook"></i>
            </a>
            <a style="text-decoration:none" href="https://www.instagram.com/grupoeducativosiglo21/" target="_blank">
                <i class="fa-brands fa-instagram"></i>
            </a>
        </div>
        <p class="text-primary">&#169; 2024</p>
        <p>GRUPO EDUCATIVO SIGLO XXI</strong>
        <p>
        <p>CAMPUS UNIVERSITARIO SIGLO XXI</strong></p>
        <p>FACULTAD DE MEDICINA</strong></p>
    </footer>
    <script>

        document.addEventListener('DOMContentLoaded', function () {
            var html = document.querySelector('html');

            // Verificar si el navegador admite la Media Query prefers-color-scheme
            if (window.matchMedia('(prefers-color-scheme: dark)').matches) {
                // Si el tema preferido es oscuro, establecer el tema oscuro
                html.setAttribute('data-bs-theme', 'dark');
                // alert("oscuro");
            } else {
                // Si el tema preferido no es oscuro, establecer el tema claro (opcional)
                html.setAttribute('data-bs-theme', 'light');
                // alert("claro");
            }
        });

        // Wait for the DOM (Document Object Model) to be fully loaded
        document.addEventListener('DOMContentLoaded', function (event) {

            // Hamburger menu
            var navbarToggler = document.querySelectorAll('.navbar-toggler')[0];
            navbarToggler.addEventListener('click', function (e) {
                e.target.children[0].classList.toggle('active');
            });

            // Select the <html> element
            var html = document.querySelectorAll('html')[0];

            // Select the first element with the attribute 'data-bs-toggle-theme'
            var themeToggle = document.querySelectorAll('*[data-bs-toggle-theme]')[0];

            // Set the default theme to 'dark' for the <html> element
            // html.setAttribute('data-bs-theme', 'dark');

            // Check if a themeToggle element is found
            if (themeToggle) {
                // Add a click event listener to the themeToggle element
                themeToggle.addEventListener('click', function (event) {
                    // Prevent the default behavior of the click event
                    event.preventDefault();

                    // Check the current theme attribute value of the <html> element
                    if (html.getAttribute('data-bs-theme') === 'dark') {
                        // If the current theme is 'dark', change it to 'light'
                        html.setAttribute('data-bs-theme', 'light');
                    } else {
                        // If the current theme is not 'dark', change it back to 'dark'
                        html.setAttribute('data-bs-theme', 'dark');
                    }
                });
            }
        });
    </script>

    <script src="https://code.jquery.com/jquery-3.5.1.slim.min.js"></script>
    <script src="https://kit.fontawesome.com/082fc0dfd8.js" crossorigin="anonymous"></script>
    <script src="https://cdn.jsdelivr.net/npm/@popperjs/core@2.10.2/dist/umd/popper.min.js"></script>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"
        integrity="sha384-C6RzsynM9kWDrMNeT87bh95OGNyZPhcTNXj1NW7RuBCsyN/o0jlpcV8Qyq46cDfL"
        crossorigin="anonymous"></script>

</body>

</html>