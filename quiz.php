<?php
session_start();
if (!isset($_SESSION['user_id'])) {
    header("Location: login.php");
    exit();
}
require 'config.php';

// Buscar 10 perguntas aleatórias
$sql = "SELECT id, pergunta, opcao1, opcao2, opcao3, opcao4, resposta_correta FROM questions ORDER BY RAND() LIMIT 10";
$result = $conn->query($sql);

$questions = [];
if ($result->num_rows > 0) {
    while ($row = $result->fetch_assoc()) {
        $questions[] = $row;
    }
} else {
    echo "Nenhuma pergunta encontrada.";
    exit();
}

$conn->close();
?>
<!DOCTYPE html>
<html lang="pt-BR">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Quiz</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.1/dist/css/bootstrap.min.css" rel="stylesheet">
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.1/dist/js/bootstrap.bundle.min.js" defer></script>
</head>
<body class="bg-light">
    <div class="container mt-5">
        <div class="row">
            <div class="col-12 text-center">
                <h2 class="mb-4">Quiz de Conhecimentos Gerais</h2>
                <div id="timer" class="mb-3">Tempo: <span id="timeRemaining">0</span> segundos</div>
            </div>
        </div>
        <form id="quizForm" action="quiz_process.php" method="POST" class="card p-4 shadow-sm" onsubmit="setTimeTaken()">
        <input type="hidden" name="time_taken" id="time_taken" value="0">
            <div id="questionsContainer">
                <?php foreach ($questions as $index => $question): ?>
                    <div class="question-container mb-4" id="question-<?php echo $index; ?>" style="display: none;">
                        <h5><?php echo ($index + 1) . ". " . htmlspecialchars($question['pergunta']); ?></h5>
                        <input type="hidden" name="questions[<?php echo $index; ?>][id]" value="<?php echo $question['id']; ?>">
                        <?php foreach (['opcao1', 'opcao2', 'opcao3', 'opcao4'] as $i => $option): ?>
                            <div class="form-check">
                                <input class="form-check-input" type="radio" name="questions[<?php echo $index; ?>][answer]" value="<?php echo ($i + 1); ?>" id="q<?php echo $index; ?>o<?php echo ($i + 1); ?>" required>
                                <label class="form-check-label" for="q<?php echo $index; ?>o<?php echo ($i + 1); ?>">
                                    <?php echo htmlspecialchars($question[$option]); ?>
                                </label>
                            </div>
                        <?php endforeach; ?>
                    </div>
                <?php endforeach; ?>
            </div>

            <div class="d-grid gap-2">
                <button type="button" class="btn btn-primary" id="nextButton" onclick="nextQuestion()">Próxima Pergunta</button>
                <button type="button" class="btn btn-secondary" id="prevButton" onclick="prevQuestion()" style="display:none;">Pergunta Anterior</button>
                <button type="submit" class="btn btn-success" id="submitButton" style="display:none;">Enviar Respostas</button>
                <button type="button" class="btn btn-secondary" onclick="window.location.href='history.php'">Histórico de Tentativas</button>
                <button type="button" class="btn btn-danger" onclick="logout()">Logout</button>
            </div>
        </form>
    </div>

    <script>
        let currentQuestionIndex = 0;
        const totalQuestions = <?php echo count($questions); ?>;
        let startTime = Date.now();
        let timerInterval;

        // Armazenar as respostas corretas
        const correctAnswers = <?php echo json_encode(array_column($questions, 'resposta_correta')); ?>;

        function nextQuestion() {
            const currentQuestion = document.querySelector(`#question-${currentQuestionIndex}`);
            const selectedAnswer = currentQuestion.querySelector('input[type="radio"]:checked');
            if (!selectedAnswer) {
                alert('Por favor, selecione uma resposta antes de continuar!');
                return;
            }

            // Esconde a questão atual
            currentQuestion.style.display = 'none';

            // Avança para a próxima
            currentQuestionIndex++;

            // Exibe a próxima questão
            if (currentQuestionIndex < totalQuestions) {
                document.getElementById(`question-${currentQuestionIndex}`).style.display = 'block';
                document.getElementById('prevButton').style.display = 'inline-block';
            } else {
                // Finaliza o quiz
                document.getElementById('submitButton').style.display = 'block';
                document.getElementById('nextButton').style.display = 'none';
                document.getElementById('prevButton').style.display = 'none';
                clearInterval(timerInterval);
                showResults();
            }
        }

        function prevQuestion() {
            document.getElementById(`question-${currentQuestionIndex}`).style.display = 'none';
            currentQuestionIndex--;
            document.getElementById(`question-${currentQuestionIndex}`).style.display = 'block';
            document.getElementById('nextButton').style.display = 'inline-block';

            if (currentQuestionIndex === 0) {
                document.getElementById('prevButton').style.display = 'none';
            }
        }

        document.getElementById('question-0').style.display = 'block';

        // Timer
        function startTimer() {
            timerInterval = setInterval(function() {
                let elapsed = Math.floor((Date.now() - startTime) / 1000);
                document.getElementById('timeRemaining').innerText = elapsed;
            }, 1000);
        }

        startTimer();

        function setTimeTaken() {
            let endTime = Date.now();
            let timeTaken = Math.floor((endTime - startTime) / 1000);
            document.getElementById('time_taken').value = timeTaken;
        }

        function showResults() {
            const form = document.getElementById('quizForm');
            const questions = form.querySelectorAll('.question-container');
            questions.forEach((question, index) => {
                const userAnswer = form.querySelector(`input[name="questions[${index}][answer]"]:checked`);
                const correctAnswer = correctAnswers[index];
                if (userAnswer) {
                    const label = question.querySelector(`label[for="${userAnswer.id}"]`);
                    if (userAnswer.value == correctAnswer) {
                        label.style.backgroundColor = 'green';
                        label.style.color = 'white';
                    } else {
                        label.style.backgroundColor = 'red';
                        label.style.color = 'white';
                    }
                }
            });
        }

        function logout() {
            window.location.href = 'logout.php';
        }
    </script>
</body>
</html>
