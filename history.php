<?php
session_start();
if (!isset($_SESSION['user_id'])) {
    header("Location: login.php");
    exit();
}

require 'config.php';

$user_id = $_SESSION['user_id'];

// Buscar todas as tentativas do usuário
$sql = "SELECT attempt_id, total_correct, time_taken, attempt_date FROM quiz_attempts WHERE user_id = ? ORDER BY attempt_date DESC";
$stmt = $conn->prepare($sql);
$stmt->bind_param("i", $user_id);
$stmt->execute();
$result = $stmt->get_result();

$attempts = [];
if ($result->num_rows > 0) {
    while ($row = $result->fetch_assoc()) {
        $attempts[] = $row;
    }
}
$stmt->close();
$conn->close();
?>
<!DOCTYPE html>
<html lang="pt-BR">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Histórico de Tentativas</title>
    <!-- Bootstrap CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.1/dist/css/bootstrap.min.css" rel="stylesheet">
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.1/dist/js/bootstrap.bundle.min.js" defer></script>
</head>
<body class="bg-light">
    <div class="container mt-5">
        <div class="row">
            <div class="col-12 text-center">
                <h2>Histórico de Tentativas</h2>
            </div>
        </div>
        <?php if (count($attempts) > 0): ?>
            <div class="row mt-4">
                <div class="col-12">
                    <table class="table table-bordered table-striped shadow-sm">
                        <thead class="table-dark">
                            <tr>
                                <th>ID da Tentativa</th>
                                <th>Data</th>
                                <th>Acertos</th>
                                <th>Tempo Gasto (s)</th>
                            </tr>
                        </thead>
                        <tbody>
                            <?php foreach ($attempts as $attempt): ?>
                                <tr>
                                    <td><?php echo htmlspecialchars($attempt['attempt_id']); ?></td>
                                    <td><?php echo htmlspecialchars($attempt['attempt_date']); ?></td>
                                    <td><?php echo htmlspecialchars($attempt['total_correct']); ?></td>
                                    <td><?php echo htmlspecialchars($attempt['time_taken']); ?></td>
                                </tr>
                            <?php endforeach; ?>
                        </tbody>
                    </table>
                </div>
            </div>
        <?php else: ?>
            <div class="row mt-4">
                <div class="col-12 text-center">
                    <p class="alert alert-warning">Você ainda não realizou nenhuma tentativa de quiz.</p>
                </div>
            </div>
        <?php endif; ?>
        <div class="row mt-4">
            <div class="col-12 text-center">
                <button class="btn btn-primary" onclick="window.location.href='quiz.php'">Fazer Quiz</button>
                <button class="btn btn-danger" onclick="logout()">Logout</button>
            </div>
        </div>
    </div>

    <script>
        function logout() {
            window.location.href = 'logout.php';
        }
    </script>
</body>
</html>
