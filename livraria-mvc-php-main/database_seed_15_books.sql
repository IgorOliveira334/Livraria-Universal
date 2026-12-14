-- Livraria Universal: inclui os 15 livros adicionais sem duplicar registros.
-- Execute depois de confirmar que o banco bookstore possui as colunas category e rating.
USE bookstore;
SET NAMES utf8mb4;

-- Garante as colunas em bancos criados antes desta atualização.
SET @has_category = (SELECT COUNT(*) FROM INFORMATION_SCHEMA.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'books' AND COLUMN_NAME = 'category');
SET @sql_category = IF(@has_category = 0, 'ALTER TABLE books ADD COLUMN category VARCHAR(50) CHARACTER SET utf8mb4 NOT NULL DEFAULT ''Ficção''', 'SELECT 1');
PREPARE stmt_category FROM @sql_category; EXECUTE stmt_category; DEALLOCATE PREPARE stmt_category;
SET @has_rating = (SELECT COUNT(*) FROM INFORMATION_SCHEMA.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'books' AND COLUMN_NAME = 'rating');
SET @sql_rating = IF(@has_rating = 0, 'ALTER TABLE books ADD COLUMN rating DECIMAL(2,1) NOT NULL DEFAULT 5.0', 'SELECT 1');
PREPARE stmt_rating FROM @sql_rating; EXECUTE stmt_rating; DEALLOCATE PREPARE stmt_rating;
ALTER TABLE books MODIFY category VARCHAR(50) CHARACTER SET utf8mb4 NOT NULL DEFAULT 'Ficção';

START TRANSACTION;

-- Categorias e notas demonstrativas para os cinco livros já existentes.
UPDATE books SET category = 'Romance', rating = 4.8 WHERE title = 'Dom Casmurro';
UPDATE books SET category = 'Ficção', rating = 4.7 WHERE title = 'A Hora da Estrela';
UPDATE books SET category = 'Ficção', rating = 4.8 WHERE title = 'Capitães da Areia';
UPDATE books SET category = 'Ficção', rating = 4.6 WHERE title = 'Romanceiro da Inconfidência';
UPDATE books SET category = 'Ficção', rating = 4.7 WHERE title = 'A Rosa do Povo';

-- Autores (inserção idempotente: não cria outro registro se o nome já existir).
INSERT INTO authors (name) SELECT 'Machado de Assis' WHERE NOT EXISTS (SELECT 1 FROM authors WHERE name = 'Machado de Assis');
INSERT INTO authors (name) SELECT 'Aluísio Azevedo' WHERE NOT EXISTS (SELECT 1 FROM authors WHERE name = 'Aluísio Azevedo');
INSERT INTO authors (name) SELECT 'Graciliano Ramos' WHERE NOT EXISTS (SELECT 1 FROM authors WHERE name = 'Graciliano Ramos');
INSERT INTO authors (name) SELECT 'Paulo Freire' WHERE NOT EXISTS (SELECT 1 FROM authors WHERE name = 'Paulo Freire');
INSERT INTO authors (name) SELECT 'Jostein Gaarder' WHERE NOT EXISTS (SELECT 1 FROM authors WHERE name = 'Jostein Gaarder');
INSERT INTO authors (name) SELECT 'Stephen Hawking' WHERE NOT EXISTS (SELECT 1 FROM authors WHERE name = 'Stephen Hawking');
INSERT INTO authors (name) SELECT 'Pierluigi Piazzi' WHERE NOT EXISTS (SELECT 1 FROM authors WHERE name = 'Pierluigi Piazzi');
INSERT INTO authors (name) SELECT 'Robert C. Martin' WHERE NOT EXISTS (SELECT 1 FROM authors WHERE name = 'Robert C. Martin');
INSERT INTO authors (name) SELECT 'Aditya Bhargava' WHERE NOT EXISTS (SELECT 1 FROM authors WHERE name = 'Aditya Bhargava');
INSERT INTO authors (name) SELECT 'Eric Freeman' WHERE NOT EXISTS (SELECT 1 FROM authors WHERE name = 'Eric Freeman');
INSERT INTO authors (name) SELECT 'Elisabeth Robson' WHERE NOT EXISTS (SELECT 1 FROM authors WHERE name = 'Elisabeth Robson');
INSERT INTO authors (name) SELECT 'Nilo Ney Coutinho Menezes' WHERE NOT EXISTS (SELECT 1 FROM authors WHERE name = 'Nilo Ney Coutinho Menezes');
INSERT INTO authors (name) SELECT 'José de Alencar' WHERE NOT EXISTS (SELECT 1 FROM authors WHERE name = 'José de Alencar');
INSERT INTO authors (name) SELECT 'Jane Austen' WHERE NOT EXISTS (SELECT 1 FROM authors WHERE name = 'Jane Austen');

-- Livros: sem ISBN inventado, sem PDF e sem capa não verificada.
INSERT INTO books (title, description, price, isbn, image, file, is_active, category, rating)
SELECT 'O Alienista', 'Novela de Machado de Assis que acompanha as experiências do médico Simão Bacamarte e questiona os limites entre razão e loucura.', 24.90, NULL, NULL, NULL, 1, 'Ficção', 4.8
WHERE NOT EXISTS (SELECT 1 FROM books WHERE title = 'O Alienista');
INSERT INTO books (title, description, price, isbn, image, file, is_active, category, rating)
SELECT 'Memórias Póstumas de Brás Cubas', 'Romance narrado por um personagem que conta sua vida depois da morte, com ironia e crítica social.', 29.90, NULL, NULL, NULL, 1, 'Ficção', 4.9
WHERE NOT EXISTS (SELECT 1 FROM books WHERE title = 'Memórias Póstumas de Brás Cubas');
INSERT INTO books (title, description, price, isbn, image, file, is_active, category, rating)
SELECT 'O Cortiço', 'Romance naturalista que retrata a vida coletiva de moradores de um cortiço no Rio de Janeiro do século XIX.', 32.90, NULL, NULL, NULL, 1, 'Ficção', 4.6
WHERE NOT EXISTS (SELECT 1 FROM books WHERE title = 'O Cortiço');
INSERT INTO books (title, description, price, isbn, image, file, is_active, category, rating)
SELECT 'Vidas Secas', 'Romance de Graciliano Ramos sobre uma família de retirantes que enfrenta a seca e a desigualdade no sertão.', 34.90, NULL, NULL, NULL, 1, 'Ficção', 4.8
WHERE NOT EXISTS (SELECT 1 FROM books WHERE title = 'Vidas Secas');

INSERT INTO books (title, description, price, isbn, image, file, is_active, category, rating)
SELECT 'Pedagogia do Oprimido', 'Obra de Paulo Freire sobre educação crítica, diálogo e emancipação dos sujeitos.', 39.90, NULL, NULL, NULL, 1, 'Educação', 4.9
WHERE NOT EXISTS (SELECT 1 FROM books WHERE title = 'Pedagogia do Oprimido');
INSERT INTO books (title, description, price, isbn, image, file, is_active, category, rating)
SELECT 'O Mundo de Sofia', 'Romance de formação que apresenta conceitos e pensadores da história da filosofia por meio de uma narrativa.', 44.90, NULL, NULL, NULL, 1, 'Educação', 4.7
WHERE NOT EXISTS (SELECT 1 FROM books WHERE title = 'O Mundo de Sofia');
INSERT INTO books (title, description, price, isbn, image, file, is_active, category, rating)
SELECT 'Uma Breve História do Tempo', 'Introdução de Stephen Hawking a questões sobre universo, espaço, tempo e cosmologia.', 49.90, NULL, NULL, NULL, 1, 'Educação', 4.8
WHERE NOT EXISTS (SELECT 1 FROM books WHERE title = 'Uma Breve História do Tempo');
INSERT INTO books (title, description, price, isbn, image, file, is_active, category, rating)
SELECT 'Aprendendo Inteligência', 'Livro de divulgação sobre hábitos de estudo, aprendizagem e desenvolvimento da capacidade intelectual.', 35.90, NULL, NULL, NULL, 1, 'Educação', 4.5
WHERE NOT EXISTS (SELECT 1 FROM books WHERE title = 'Aprendendo Inteligência');

INSERT INTO books (title, description, price, isbn, image, file, is_active, category, rating)
SELECT 'Código Limpo', 'Princípios e práticas para escrever, organizar, revisar e manter código-fonte com qualidade.', 59.90, NULL, NULL, NULL, 1, 'Tecnologia', 4.9
WHERE NOT EXISTS (SELECT 1 FROM books WHERE title = 'Código Limpo');
INSERT INTO books (title, description, price, isbn, image, file, is_active, category, rating)
SELECT 'Entendendo Algoritmos', 'Introdução visual a algoritmos fundamentais, estruturas de dados e técnicas de resolução de problemas.', 54.90, NULL, NULL, NULL, 1, 'Tecnologia', 4.8
WHERE NOT EXISTS (SELECT 1 FROM books WHERE title = 'Entendendo Algoritmos');
INSERT INTO books (title, description, price, isbn, image, file, is_active, category, rating)
SELECT 'Use a Cabeça! HTML e CSS', 'Material introdutório sobre criação de páginas web com HTML e estilização com CSS.', 69.90, NULL, NULL, NULL, 1, 'Tecnologia', 4.6
WHERE NOT EXISTS (SELECT 1 FROM books WHERE title = 'Use a Cabeça! HTML e CSS');
INSERT INTO books (title, description, price, isbn, image, file, is_active, category, rating)
SELECT 'Introdução à Programação com Python', 'Apresentação dos fundamentos da programação utilizando a linguagem Python.', 49.90, NULL, NULL, NULL, 1, 'Tecnologia', 4.7
WHERE NOT EXISTS (SELECT 1 FROM books WHERE title = 'Introdução à Programação com Python');

INSERT INTO books (title, description, price, isbn, image, file, is_active, category, rating)
SELECT 'Senhora', 'Romance de José de Alencar que aborda relações sociais, casamento e dinheiro na sociedade urbana do século XIX.', 27.90, NULL, NULL, NULL, 1, 'Romance', 4.6
WHERE NOT EXISTS (SELECT 1 FROM books WHERE title = 'Senhora');
INSERT INTO books (title, description, price, isbn, image, file, is_active, category, rating)
SELECT 'Iracema', 'Romance indianista de José de Alencar que constrói uma narrativa de amor ligada às origens míticas do Ceará.', 25.90, NULL, NULL, NULL, 1, 'Romance', 4.5
WHERE NOT EXISTS (SELECT 1 FROM books WHERE title = 'Iracema');
INSERT INTO books (title, description, price, isbn, image, file, is_active, category, rating)
SELECT 'Orgulho e Preconceito', 'Romance de Jane Austen sobre Elizabeth Bennet, relações familiares, julgamentos e convenções sociais.', 31.90, NULL, NULL, NULL, 1, 'Romance', 4.9
WHERE NOT EXISTS (SELECT 1 FROM books WHERE title = 'Orgulho e Preconceito');

-- Associações livro-autor.
INSERT INTO book_author (id_book, id_author)
SELECT b.id, a.id FROM books b JOIN authors a ON a.name = 'Machado de Assis' WHERE b.title IN ('O Alienista', 'Memórias Póstumas de Brás Cubas') AND NOT EXISTS (SELECT 1 FROM book_author ba WHERE ba.id_book = b.id AND ba.id_author = a.id);
INSERT INTO book_author (id_book, id_author)
SELECT b.id, a.id FROM books b JOIN authors a ON a.name = 'Aluísio Azevedo' WHERE b.title = 'O Cortiço' AND NOT EXISTS (SELECT 1 FROM book_author ba WHERE ba.id_book = b.id AND ba.id_author = a.id);
INSERT INTO book_author (id_book, id_author)
SELECT b.id, a.id FROM books b JOIN authors a ON a.name = 'Graciliano Ramos' WHERE b.title = 'Vidas Secas' AND NOT EXISTS (SELECT 1 FROM book_author ba WHERE ba.id_book = b.id AND ba.id_author = a.id);
INSERT INTO book_author (id_book, id_author)
SELECT b.id, a.id FROM books b JOIN authors a ON a.name = 'Paulo Freire' WHERE b.title = 'Pedagogia do Oprimido' AND NOT EXISTS (SELECT 1 FROM book_author ba WHERE ba.id_book = b.id AND ba.id_author = a.id);
INSERT INTO book_author (id_book, id_author)
SELECT b.id, a.id FROM books b JOIN authors a ON a.name = 'Jostein Gaarder' WHERE b.title = 'O Mundo de Sofia' AND NOT EXISTS (SELECT 1 FROM book_author ba WHERE ba.id_book = b.id AND ba.id_author = a.id);
INSERT INTO book_author (id_book, id_author)
SELECT b.id, a.id FROM books b JOIN authors a ON a.name = 'Stephen Hawking' WHERE b.title = 'Uma Breve História do Tempo' AND NOT EXISTS (SELECT 1 FROM book_author ba WHERE ba.id_book = b.id AND ba.id_author = a.id);
INSERT INTO book_author (id_book, id_author)
SELECT b.id, a.id FROM books b JOIN authors a ON a.name = 'Pierluigi Piazzi' WHERE b.title = 'Aprendendo Inteligência' AND NOT EXISTS (SELECT 1 FROM book_author ba WHERE ba.id_book = b.id AND ba.id_author = a.id);
INSERT INTO book_author (id_book, id_author)
SELECT b.id, a.id FROM books b JOIN authors a ON a.name = 'Robert C. Martin' WHERE b.title = 'Código Limpo' AND NOT EXISTS (SELECT 1 FROM book_author ba WHERE ba.id_book = b.id AND ba.id_author = a.id);
INSERT INTO book_author (id_book, id_author)
SELECT b.id, a.id FROM books b JOIN authors a ON a.name = 'Aditya Bhargava' WHERE b.title = 'Entendendo Algoritmos' AND NOT EXISTS (SELECT 1 FROM book_author ba WHERE ba.id_book = b.id AND ba.id_author = a.id);
INSERT INTO book_author (id_book, id_author)
SELECT b.id, a.id FROM books b JOIN authors a ON a.name = 'Eric Freeman' WHERE b.title = 'Use a Cabeça! HTML e CSS' AND NOT EXISTS (SELECT 1 FROM book_author ba WHERE ba.id_book = b.id AND ba.id_author = a.id);
INSERT INTO book_author (id_book, id_author)
SELECT b.id, a.id FROM books b JOIN authors a ON a.name = 'Elisabeth Robson' WHERE b.title = 'Use a Cabeça! HTML e CSS' AND NOT EXISTS (SELECT 1 FROM book_author ba WHERE ba.id_book = b.id AND ba.id_author = a.id);
INSERT INTO book_author (id_book, id_author)
SELECT b.id, a.id FROM books b JOIN authors a ON a.name = 'Nilo Ney Coutinho Menezes' WHERE b.title = 'Introdução à Programação com Python' AND NOT EXISTS (SELECT 1 FROM book_author ba WHERE ba.id_book = b.id AND ba.id_author = a.id);
INSERT INTO book_author (id_book, id_author)
SELECT b.id, a.id FROM books b JOIN authors a ON a.name = 'José de Alencar' WHERE b.title IN ('Senhora', 'Iracema') AND NOT EXISTS (SELECT 1 FROM book_author ba WHERE ba.id_book = b.id AND ba.id_author = a.id);
INSERT INTO book_author (id_book, id_author)
SELECT b.id, a.id FROM books b JOIN authors a ON a.name = 'Jane Austen' WHERE b.title = 'Orgulho e Preconceito' AND NOT EXISTS (SELECT 1 FROM book_author ba WHERE ba.id_book = b.id AND ba.id_author = a.id);

-- Arquivos placeholder antigos não podem liberar leitura. Mantém somente arquivos que
-- tenham sido verificados manualmente; os PDFs placeholder conhecidos são removidos da associação.
UPDATE books SET file = NULL WHERE file IN ('dom_casmurro.pdf', 'hora_estrela.pdf', 'capitaes_areia.pdf', 'romanceiro.pdf', 'rosa_povo.pdf');

COMMIT;

-- Conferência: deve retornar 20 livros ativos e autores associados.
SELECT COUNT(*) AS total_livros_ativos FROM books WHERE is_active = 1;
SELECT category, COUNT(*) AS quantidade FROM books WHERE is_active = 1 GROUP BY category ORDER BY category;
SELECT b.id, b.title, b.category, b.rating, COALESCE(GROUP_CONCAT(a.name SEPARATOR ', '), 'Autor não associado') AS autores
FROM books b LEFT JOIN book_author ba ON ba.id_book = b.id LEFT JOIN authors a ON a.id = ba.id_author
WHERE b.is_active = 1 GROUP BY b.id ORDER BY b.id;
