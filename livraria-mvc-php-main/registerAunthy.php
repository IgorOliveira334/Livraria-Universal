<?php

    include_once("./DAO/Connection.php");
    include_once("./DAO/UserDTO.php");
    include_once("./Model/UserModel.php");
    include_once("./Controller/UserController.php");

if (isset($_POST['register'])) {
    $name = trim($_POST['name'] ?? '');
    $email = trim($_POST['email'] ?? '');
    $password = $_POST['password'] ?? '';
    $secret = trim($_POST['secret'] ?? '');

    $userDTO = new UserDTO($con);
    $userModel = new UserModel($userDTO);
    $userController = new UserController($userModel);

    // Public registration must never grant administrator privileges.
    $userController->register($name, $email, $password, false, $secret);
}
