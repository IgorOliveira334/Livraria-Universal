<?php
require 'DAO/Connection.php';
$resultado = $con->query("SELECT id, title, image FROM books");
foreach ($resultado as $livro) {
    echo $livro['id'] . " | " . $livro['title'] . " | " . $livro['image'] . PHP_EOL;
}
