<?php

session_start();
require 'config.php';

// Coletar dados do formulário
$email = $_POST['email'];
$senha = $_POST['senha'];

// Buscar usuário no banco
$sql = "SELECT id, senha FROM users WHERE email = ?";
$stmt = $conn->prepare($sql);
$stmt->bind_param("s", $email);
$stmt->execute();
$stmt->store_result();

if($stmt->num_rows == 1){
    $stmt->bind_result($id, $hashed_password);
    $stmt->fetch();

    if(password_verify($senha, $hashed_password)){
        // Senha correta, iniciar sessão
        $_SESSION['user_id'] = $id;
        header("Location: quiz.php");
        exit();
    } else {
        $_SESSION['error'] = "Senha incorreta.";
        header("Location: login.php");
        exit();
    }
} else {
    $_SESSION['error'] = "E-mail não encontrado.";
    header("Location: login.php");
    exit();
}

$stmt->close();
$conn->close();
?>
