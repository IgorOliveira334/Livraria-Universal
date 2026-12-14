<?php
declare(strict_types=1);

// Execute somente pela linha de comando: php scripts/create_admin.php
if (PHP_SAPI !== 'cli') {
    http_response_code(403);
    exit("Acesso permitido somente pela linha de comando.\n");
}

require_once __DIR__ . '/../DAO/Connection.php';

if (!isset($con) || !$con instanceof PDO) {
    fwrite(STDERR, "Não foi possível conectar ao banco de dados. Confira DAO/Connection.php.\n");
    exit(1);
}

$name = trim((string) getenv('LIVRARIA_ADMIN_NAME'));
$email = trim((string) getenv('LIVRARIA_ADMIN_EMAIL'));
$password = (string) getenv('LIVRARIA_ADMIN_PASSWORD');
$secret = (string) getenv('LIVRARIA_ADMIN_SECRET');

if ($name === '' || !filter_var($email, FILTER_VALIDATE_EMAIL)
    || strlen($password) < 12 || strlen($secret) < 12) {
    fwrite(STDERR, "Defina LIVRARIA_ADMIN_NAME, LIVRARIA_ADMIN_EMAIL, LIVRARIA_ADMIN_PASSWORD e LIVRARIA_ADMIN_SECRET.\n");
    fwrite(STDERR, "Senha e chave secreta devem ter pelo menos 12 caracteres.\n");
    exit(1);
}

try {
    $adminCount = (int) $con->query("SELECT COUNT(*) FROM users WHERE admin = 1")->fetchColumn();
    if ($adminCount > 0) {
        fwrite(STDERR, "Já existe um administrador. Nenhuma conta foi criada.\n");
        exit(1);
    }

    $stmt = $con->prepare(
        "INSERT INTO users (name, email, password, admin, secret_psw)
         VALUES (:name, :email, :password, 1, :secret)"
    );
    $stmt->execute([
        ':name' => $name,
        ':email' => $email,
        ':password' => password_hash($password, PASSWORD_DEFAULT),
        ':secret' => password_hash($secret, PASSWORD_DEFAULT),
    ]);

    echo "Administrador criado com sucesso. Guarde as credenciais em um gerenciador seguro.\n";
} catch (PDOException $exception) {
    fwrite(STDERR, "Falha ao criar administrador: " . $exception->getMessage() . "\n");
    exit(1);
}
