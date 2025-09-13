<?php
session_start();
if (!isset($_SESSION['user_id'])) {
    header("Location: login.php");
    exit();
}

require 'config.php';

if ($_SERVER['REQUEST_METHOD'] == 'POST') {
    $questions = isset($_POST['questions']) ? $_POST['questions'] : [];
    $time_taken = isset($_POST['time_taken']) ? intval($_POST['time_taken']) : 0; // Captura o tempo passado

    if (empty($questions)) {
        echo "Nenhuma pergunta foi respondida.";
        exit();
    }

    $total_correct = 0;
    $detailed_answers = []; // Array para armazenar detalhes das respostas

    // Iniciar transação para garantir a integridade dos dados
    $conn->begin_transaction();

    try {
        // Inserir uma nova tentativa de quiz
        $user_id = $_SESSION['user_id'];
        $sql_attempt = "INSERT INTO quiz_attempts (user_id, total_correct, time_taken) VALUES (?, 0, ?)";
        $stmt_attempt = $conn->prepare($sql_attempt);
        $stmt_attempt->bind_param("ii", $user_id, $time_taken); // Agora estamos passando o tempo também
        $stmt_attempt->execute();
        $attempt_id = $stmt_attempt->insert_id;
        $stmt_attempt->close();

        // Preparar a declaração para inserir respostas
        $sql_answer = "INSERT INTO user_answers (attempt_id, question_id, user_answer, is_correct) VALUES (?, ?, ?, ?)";
        $stmt_answer = $conn->prepare($sql_answer);

        // Buscar todas as respostas corretas de uma vez para otimizar
        $question_ids = array_map(function($q) {
            return intval($q['id']);
        }, $questions);

        $placeholders = implode(',', array_fill(0, count($question_ids), '?'));
        $sql_correct = "SELECT id, resposta_correta FROM questions WHERE id IN ($placeholders)";
        $stmt_correct = $conn->prepare($sql_correct);

        // Dinamicamente vincular os parâmetros
        $types = str_repeat('i', count($question_ids));
        $stmt_correct->bind_param($types, ...$question_ids);
        $stmt_correct->execute();
        $result_correct = $stmt_correct->get_result();

        $correct_answers = [];
        while ($row = $result_correct->fetch_assoc()) {
            $correct_answers[$row['id']] = $row['resposta_correta'];
        }
        $stmt_correct->close();

        // Processar cada resposta do usuário
        foreach ($questions as $q) {
            $question_id = intval($q['id']);
            $user_answer = intval($q['answer']);
            $correct_answer = isset($correct_answers[$question_id]) ? intval($correct_answers[$question_id]) : 0;
            $is_correct = ($user_answer === $correct_answer) ? 1 : 0;

            if ($is_correct) {
                $total_correct++;
            }

            // Inserir a resposta no banco de dados
            $stmt_answer->bind_param("iiii", $attempt_id, $question_id, $user_answer, $is_correct);
            $stmt_answer->execute();

            // Armazenar detalhes para feedback, incluindo "is_correct"
            $detailed_answers[] = [
                'question_id' => $question_id,
                'user_answer' => $user_answer,
                'correct_answer' => $correct_answer,
                'is_correct' => $is_correct
            ];
        }

        $stmt_answer->close();

        // Atualizar o total de acertos na tentativa
        $sql_update = "UPDATE quiz_attempts SET total_correct = ? WHERE attempt_id = ?";
        $stmt_update = $conn->prepare($sql_update);
        $stmt_update->bind_param("ii", $total_correct, $attempt_id);
        $stmt_update->execute();
        $stmt_update->close();

        // Confirmar a transação
        $conn->commit();

    } catch (Exception $e) {
        // Em caso de erro, reverter a transação
        $conn->rollback();
        echo "Erro ao processar o quiz: " . $e->getMessage();
        exit();
    }

    // Preparar feedback detalhado
    // Buscar as perguntas novamente para exibir no feedback
    $sql_feedback = "SELECT id, pergunta, opcao1, opcao2, opcao3, opcao4 FROM questions WHERE id IN ($placeholders)";
    $stmt_feedback = $conn->prepare($sql_feedback);
    $stmt_feedback->bind_param($types, ...$question_ids);
    $stmt_feedback->execute();
    $result_feedback = $stmt_feedback->get_result();

    $questions_feedback = [];
    while ($row = $result_feedback->fetch_assoc()) {
        $questions_feedback[$row['id']] = $row;
    }
    $stmt_feedback->close();

    // Fechar conexão
    $conn->close();

    // Exibir resultado com feedback
    ?>
    <!DOCTYPE html>
    <html lang='pt-BR'>
    <head>
        <meta charset='UTF-8'>
        <title>Resultado do Quiz</title>
        <link rel='stylesheet' href='styles.css'>
        <style>
            .correct {
                color: green;
                font-weight: bold;
            }
            .incorrect {
                color: red;
                font-weight: bold;
            }
            .answer {
                margin-bottom: 10px;
            }
        </style>
    </head>
    <body>
        <h2>Resultado do Quiz</h2>
        <p>Você acertou <strong><?php echo $total_correct; ?></strong> de <?php echo count($questions); ?> perguntas.</p>
        <p>Tempo gasto: <strong><?php echo $time_taken; ?></strong> segundos.</p>

        <h3>Detalhes das Respostas:</h3>
        <div class="feedback">
            <?php foreach ($detailed_answers as $index => $ans): 
                $q = $questions_feedback[$ans['question_id']]; ?>
                <div class="answer">
                    <p><strong><?php echo ($index + 1) . ". " . htmlspecialchars($q['pergunta']); ?></strong></p>
                    <p>Sua resposta: 
                        <?php 
                        $user_option = 'opcao' . $ans['user_answer'];
                        echo htmlspecialchars($q[$user_option]); 
                        ?>
                        <?php if($ans['is_correct']): ?>
                            <span class="correct"> (Correta)</span>
                        <?php else: ?>
                            <span class="incorrect"> (Errada)</span>
                        <?php endif; ?>
                    </p>
                    <?php if(!$ans['is_correct']): ?>
                        <p>Resposta correta: <?php echo htmlspecialchars($q['opcao' . $ans['correct_answer']]); ?></p>
                    <?php endif; ?>
                    <hr>
                </div>
            <?php endforeach; ?>
        </div>

        <button onclick="window.location.href='quiz.php'">Tentar Novamente</button>
        <button onclick="window.location.href='history.php'">Histórico de Tentativas</button>
        <button onclick="logout()">Logout</button>

        <script>
            function logout(){
                window.location.href = 'logout.php';
            }
        </script>
    </body>
    </html>
    <?php
} else {
    header("Location: quiz.php");
    exit();
}
?>
