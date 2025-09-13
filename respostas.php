<?php
session_start();
if (!isset($_SESSION['user_id'])) {
    header("Location: login.php");
    exit();
}

require 'config.php';

// Consulta para obter o histórico de respostas erradas
$sql_history = "
    SELECT 
        qa.attempt_id, 
        qa.attempt_date, 
        q.pergunta, 
        COUNT(ua.id) AS wrong_count,
        qa.total_correct, 
        qa.time_taken
    FROM 
        user_answers ua
    JOIN 
        questions q ON ua.question_id = q.id
    JOIN 
        quiz_attempts qa ON ua.attempt_id = qa.attempt_id
    WHERE 
        ua.is_correct = 0 AND qa.user_id = ?  -- Filtra por usuário
    GROUP BY 
        ua.attempt_id, q.id
    ORDER BY 
        qa.attempt_date DESC";

$stmt_history = $conn->prepare($sql_history);
$stmt_history->bind_param("i", $_SESSION['user_id']); // Filtra pelo ID do usuário logado
$stmt_history->execute();
$result_history = $stmt_history->get_result();

$wrong_history = [];
while ($row = $result_history->fetch_assoc()) {
    $wrong_history[] = $row;
}
$stmt_history->close();
$conn->close();
?>
<!DOCTYPE html>
<html lang="pt-BR">
<head>
    <meta charset="UTF-8">
    <title>Histórico de Erros</title>
</head>
<body>
    <h2>Histórico de Respostas Erradas</h2>
    <p>Aqui estão as perguntas que você respondeu incorretamente em cada tentativa:</p>
    
    <table border="1">
        <thead>
            <tr>
                <th>Data da Tentativa</th>
                <th>Pergunta</th>
                <th>Erros</th>
                <th>Acertos</th>
                <th>Tempo Gasto</th>
            </tr>
        </thead>
        <tbody>
            <?php foreach ($wrong_history as $attempt): ?>
                <tr>
                    <td><?php echo htmlspecialchars($attempt['attempt_date']); ?></td>
                    <td><?php echo htmlspecialchars($attempt['pergunta']); ?></td>
                    <td><?php echo $attempt['wrong_count']; ?> vez(es)</td>
                    <td><?php echo $attempt['total_correct']; ?> acerto(s)</td>
                    <td><?php echo $attempt['time_taken']; ?> segundos</td>
                </tr>
            <?php endforeach; ?>
        </tbody>
    </table>

    <button onclick="window.location.href='quiz.php'">Tentar Novamente</button>
</body>
</html>
