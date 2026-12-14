<?php

$requiredDatabaseSettings = [
    'LIVRARIA_DB_HOST',
    'LIVRARIA_DB_PORT',
    'LIVRARIA_DB_NAME',
    'LIVRARIA_DB_USER',
    'LIVRARIA_DB_PASSWORD'
];

$databaseSettings = [];
foreach ($requiredDatabaseSettings as $setting) {
    $value = getenv($setting);

if ($value === false && $setting === 'LIVRARIA_DB_PASSWORD') {
    $value = '';
}
    if ($value === false || ($setting !== 'LIVRARIA_DB_PASSWORD' && trim($value) === '')) {
        error_log('Database configuration is incomplete. Missing: ' . $setting);
        http_response_code(500);
        exit('Não foi possível conectar ao banco de dados. Verifique a configuração do ambiente.');
    }
    $databaseSettings[$setting] = $value;
}

try {
    $dsn = sprintf(
        'mysql:host=%s;port=%s;dbname=%s;charset=utf8mb4',
        $databaseSettings['LIVRARIA_DB_HOST'],
        $databaseSettings['LIVRARIA_DB_PORT'],
        $databaseSettings['LIVRARIA_DB_NAME']
    );

    $con = new PDO(
        $dsn,
        $databaseSettings['LIVRARIA_DB_USER'],
        $databaseSettings['LIVRARIA_DB_PASSWORD'],
        [
            PDO::ATTR_ERRMODE => PDO::ERRMODE_EXCEPTION,
            PDO::ATTR_DEFAULT_FETCH_MODE => PDO::FETCH_ASSOC,
            PDO::ATTR_EMULATE_PREPARES => false
        ]
    );
} catch (PDOException $e) {
    error_log('Database connection failed: ' . $e->getMessage());
    http_response_code(500);
    exit('Não foi possível conectar ao banco de dados. Verifique a configuração do ambiente.');
}

?>
