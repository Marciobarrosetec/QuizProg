<?php
//Declaração de variaveis 

$servername = "localhost";
$username = "root";
$password = "230498";
$dbname = "odonto";

// Criar conexão
$conn = new mysqli($servername, $username, $password, $dbname);

// Verificar conexão
if ($conn->connect_error) {
    die("Conexão falhou: " . $conn->connect_error);
    
}
?>
