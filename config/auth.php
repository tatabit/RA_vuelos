<?php
require_once (__DIR__.'../connection.php');
session_start();

if (!isset($_POST['action'])) {
    http_response_code(400);
    exit("Acción no válida");
}

$action = $_POST['action'];

/*hice registro y login en el mismo archivo para simplificar*/

/* registro */
if ($action === "register") {

    $name     = $_POST['name'];
    $email    = $_POST['email'];
    $password = password_hash($_POST['password'], PASSWORD_BCRYPT);

    $sql = "INSERT INTO usuarios (name, email, password) VALUES (?, ?, ?)";
    $stmt = $pdo->prepare($sql);

    try {
        $stmt->execute([$name, $email, $password]);
        echo "<script>
        alert('Registro exitoso');
        </script>";
        header("Location: ../pages/login.html");
        exit;
    } catch (PDOException $e) {
        echo "<script>
        alert('Correo ya registrado')
        </script>";
    }
}

/* login */
if ($action === "login") {

    $email    = $_POST['email'];
    $password = $_POST['password'];

    $sql = "SELECT * FROM usuarios WHERE email = ?";
    $stmt = $pdo->prepare($sql);
    $stmt->execute([$email]);

    $user = $stmt->fetch(PDO::FETCH_ASSOC);

    if ($user && password_verify($password, $user['password'])) {
        $_SESSION['user_id'] = $user['id'];
        $_SESSION['user_name'] = $user['name'];
        echo "<script>
        alert('Inicio de sesión exitoso');
        </script>";
        header("Location: ../pages/results.html");
        exit;
    } else {
        echo "<script>
        alert('Credenciales incorrectas')
        </script>";
    }
}
