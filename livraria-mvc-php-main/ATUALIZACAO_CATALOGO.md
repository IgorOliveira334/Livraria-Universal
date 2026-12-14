# Atualização do catálogo para 20 livros

O código PHP foi atualizado para trabalhar com categoria, nota, capas opcionais e PDFs opcionais. O arquivo `database_seed_15_books.sql` cadastra os 15 livros adicionais, associa os autores e ajusta as categorias/notas dos cinco livros que já existiam. O script pode ser executado novamente sem repetir os 15 livros.

## Aplicar no XAMPP (Windows PowerShell)

1. Faça uma cópia de segurança do banco `bookstore` antes de importar.
2. Inicie o MySQL no painel do XAMPP.
3. Abra o PowerShell e entre na pasta do projeto.
4. Execute este comando (ajuste o caminho se extrair o ZIP em outro local):

```powershell
cmd /c '"C:\xampp\mysql\bin\mysql.exe" -u root --default-character-set=utf8mb4 < "database_seed_15_books.sql"'
```

5. Confira se a consulta final mostra 20 livros ativos e a distribuição por categoria.

## Arquivos de mídia

Os 15 novos registros ficam sem ISBN, capa e PDF até que esses dados/arquivos sejam verificados. O catálogo usa uma capa genérica quando não há imagem. Nenhum PDF placeholder é liberado; a página de detalhes só mostra o link de leitura para uma compra confirmada e um arquivo que começa com a assinatura `%PDF-`. O PDF válido que já existia no projeto não foi associado a um título porque o conteúdo/título interno ainda não foi confirmado.

As notas são valores iniciais demonstrativos, não avaliações coletadas de clientes.
