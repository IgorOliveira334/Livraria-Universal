<?php

if (session_status() !== PHP_SESSION_ACTIVE) {
    session_start();
}

if ($_SERVER['REQUEST_METHOD'] !== 'POST') {
    header('Location: ./index.php');
    exit;
}

if (empty($_SESSION['email'])) {
    header('Location: ./login.php');
    exit;
}

$idBook = filter_input(INPUT_POST, 'id_book', FILTER_VALIDATE_INT);
if (!$idBook || $idBook < 1) {
    http_response_code(400);
    exit('Livro inválido.');
}

include_once './DAO/Connection.php';
include_once './DAO/UserDTO.php';
include_once './Model/UserModel.php';
include_once './Controller/UserController.php';

$userDTO = new UserDTO($con);
$userModel = new UserModel($userDTO);
$userController = new UserController($userModel);

$userId = $userController->getIdByEmail($_SESSION['email']);
if (!$userId) {
    session_unset();
    session_destroy();
    header('Location: ./login.php');
    exit;
}

if (!$userController->makePurchase($idBook, $userId)) {
    http_response_code(404);
    exit('Livro não encontrado ou indisponível.');
}

header('Location: ./index.php?purchase=success');
exit;

?>
