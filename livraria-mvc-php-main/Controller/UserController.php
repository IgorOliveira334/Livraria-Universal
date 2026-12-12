<?php

    class UserController {

        private $userModel;

        public function __construct(UserModel $userModel) {
            $this->userModel = $userModel;
        }

        public function login($email, $password, $secret) {
            $loginData = $this->userModel->login($email, $password, $secret);

            if (!$loginData) {
                header("Location: ./login.php?error=Email%20ou%20credenciais%20incorretas");
                exit;
            }

            if (session_status() !== PHP_SESSION_ACTIVE) {
                session_start();
            }

            session_regenerate_id(true);
            $_SESSION['email'] = $email;
            $_SESSION['admin'] = $loginData['admin'] ?? 0;

            header("Location: ./index.php");
            exit;
        }

        public function register($name, $email, $password, $admin, $secret) {
            $result = $this->userModel->register(
                $name,
                $email,
                $password,
                false,
                $secret
            );

            if ($result === null) {
                $this->login($email, $password, $secret);
                return;
            }

            header("Location: ./cadastro.php?error=Email%20ja%20cadastrado");
            exit;
        }

        public function logout() {
            if (session_status() !== PHP_SESSION_ACTIVE) {
                session_start();
            }

            $_SESSION = [];

            if (ini_get('session.use_cookies')) {
                $params = session_get_cookie_params();
                setcookie(
                    session_name(),
                    '',
                    time() - 42000,
                    $params['path'],
                    $params['domain'],
                    $params['secure'],
                    $params['httponly']
                );
            }

            session_destroy();
            header("Location: ./login.php");
            exit;
        }

        public function getIdByEmail($email) {
            return $this->userModel->getIdByEmail($email);
        }

        public function makePurchase($id_book, $id_user, $price) {
            return $this->userModel->makePurchase($id_book, $id_user, $price);
        }

        public function getAllUsers() {
            return $this->userModel->getAllUsers();
        }
    }

?>
