<?php
require_once "connection.php";

$origen  = $_GET['origen']  ?? '';
$destino = $_GET['destino'] ?? '';
$fecha   = $_GET['fecha']   ?? '';

$sql = "SELECT * FROM vuelos 
        WHERE origen LIKE ? 
        AND destino LIKE ? 
        AND DATE(fecha) = ?";

$stmt = $pdo->prepare($sql);
$stmt->execute([
    "%$origen%",
    "%$destino%",
    $fecha
]);

$vuelos = $stmt->fetchAll(PDO::FETCH_ASSOC);
?>

<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>Resultados</title>
    <link rel="stylesheet" href="../Diseño/styles.css">
</head>
<body>

<section class="results-container">
    <h2>Vuelos encontrados</h2>

    <?php if (count($vuelos) === 0): ?>
        <p>No se encontraron vuelos.</p>
    <?php endif; ?>

    <?php foreach ($vuelos as $vuelo): ?>
        <div class="result-card">
            <div class="flight-info">
                <strong><?= $vuelo['origen'] ?> → <?= $vuelo['destino'] ?></strong>
                <span><?= date('d M Y', strtotime($vuelo['fecha'])) ?></span>
            </div>
            <a href="../pages/login.html" class="btn-primary">Reservar</a>
        </div>
    <?php endforeach; ?>

</section>

</body>
</html>
