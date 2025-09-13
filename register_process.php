<?php

session_start();
require 'config.php';

// Coletar dados do formulário
$nome = $_POST['nome'];
$email = $_POST['email'];
$senha = password_hash($_POST['senha'], PASSWORD_DEFAULT);
$data_nascimento = $_POST['data_nascimento'];
$escolaridade = $_POST['escolaridade'];

// Verificar se o e-mail já está registrado
$sql = "SELECT id FROM users WHERE email = ?";
$stmt = $conn->prepare($sql);
$stmt->bind_param("s", $email);
$stmt->execute();
$stmt->store_result();

if($stmt->num_rows > 0){
    $_SESSION['error'] = "E-mail já está registrado.";
    header("Location: register.php");
    exit();
}

$stmt->close();

// Inserir novo usuário
$sql = "INSERT INTO users (nome, email, senha, data_nascimento, escolaridade) VALUES (?, ?, ?, ?, ?)";
$stmt = $conn->prepare($sql);
$stmt->bind_param("sssss", $nome, $email, $senha, $data_nascimento, $escolaridade);

if($stmt->execute()){
    $_SESSION['success'] = "Cadastro realizado com sucesso. Faça login.";
    header("Location: login.php");
} else {
    $_SESSION['error'] = "Erro ao cadastrar. Tente novamente.";
    header("Location: register.php");
}

$stmt->close();
$conn->close();
?>
