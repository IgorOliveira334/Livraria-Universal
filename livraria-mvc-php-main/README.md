# Livraria Universal

A **Livraria Universal** é uma aplicação web desenvolvida em PHP com banco de dados MySQL. O projeto reúne páginas de catálogo, conta de usuário e funcionalidades relacionadas à administração de uma livraria.

A organização do código utiliza diretórios separados para Controller, DAO e Model, seguindo uma divisão de responsabilidades inspirada no padrão MVC.

## Funcionalidades presentes na estrutura

- **Catálogo:** apresentação e consulta de livros, com dados como título, descrição, preço e informações relacionadas.
- **Usuários:** páginas de cadastro e login.
- **Autores:** cadastro e relacionamento entre autores e livros.
- **Compras:** registro de compras vinculado a livros e usuários.
- **Carrinho:** página dedicada ao fluxo de carrinho.
- **Administração:** diretório e páginas voltados à área administrativa.
- **Banco de dados:** script SQL para criação das tabelas e inserção de registros de demonstração.

> A presença de uma página ou estrutura no repositório não significa que o sistema esteja pronto para operação comercial. Revise os fluxos e as regras de negócio antes de utilizá-lo em produção.

## Tecnologias

| Tecnologia | Aplicação no projeto |
| --- | --- |
| PHP | Lógica executada no servidor |
| MySQL | Persistência relacional |
| PDO | Comunicação entre PHP e banco de dados |
| HTML | Estrutura das páginas |
| JavaScript | Interações no navegador |
| Tailwind CSS | Estilização da interface |

## Organização dos diretórios

| Caminho | Responsabilidade |
| --- | --- |
| `admin/` | Páginas da área administrativa |
| `assets/` | Recursos estáticos |
| `Controller/` | Fluxos e controle da aplicação |
| `DAO/` | Acesso e operações no banco de dados |
| `Model/` | Modelos e regras relacionadas aos dados |
| `component/` | Componentes reutilizáveis da interface |
| `database_setup.sql` | Criação e carga inicial do banco |

## Requisitos

- PHP com suporte a PDO e PDO MySQL.
- MySQL ou MariaDB.
- Servidor web local (Apache, por exemplo) ou servidor embutido do PHP.

A versão mínima exata do PHP e do MySQL pode variar conforme o ambiente utilizado; utilize versões compatíveis com o código e com as extensões instaladas.

## Como executar localmente

1. Clone o repositório:

   ```bash
   git clone https://github.com/IgorOliveira334/Livraria-Universal.git
   ```

2. Acesse a pasta que contém a aplicação:

   ```bash
   cd Livraria-Universal/livraria-mvc-php-main
   ```

3. Crie o banco e as tabelas executando o script SQL:

   ```bash
   mysql -u root -p < database_setup.sql
   ```

   O script cria o banco `bookstore`, suas tabelas e registros iniciais de demonstração. Confira o conteúdo antes de executá-lo em um banco que já possua dados.

4. Abra `DAO/Connection.php` e configure os parâmetros de conexão para o seu ambiente local. Não publique senhas ou credenciais reais no repositório.

5. Inicie o servidor PHP na pasta da aplicação:

   ```bash
   php -S localhost:8000
   ```

6. Acesse [http://localhost:8000](http://localhost:8000).

## Modelo de dados

O script SQL define tabelas para:

- `users` — usuários e indicador de administrador.
- `authors` — autores.
- `books` — livros, preço, descrição e referências a arquivos.
- `book_author` — relacionamento entre livros e autores.
- `purchases` — compras associadas a usuários e livros.

## Cuidados antes de publicar

O banco de demonstração contém credenciais de exemplo e o esquema inclui campos sensíveis. Antes de disponibilizar a aplicação publicamente:

- Substitua credenciais de demonstração e mantenha segredos fora do código versionado.
- Revise o armazenamento e a verificação de senhas; utilize hash seguro.
- Valide e restrinja uploads de arquivos.
- Proteja rotas administrativas e sessões.
- Revise permissões, validação de entradas e tratamento de erros.
- Não utilize dados pessoais reais em ambientes de demonstração.

## Objetivo de aprendizagem

O projeto permite praticar desenvolvimento web com PHP, integração com banco relacional, operações CRUD, separação de responsabilidades e construção de páginas para um sistema de livraria.

## Autor

**Igor Oliveira**

- [GitHub](https://github.com/IgorOliveira334)
- [LinkedIn](https://www.linkedin.com/in/igor-oliveira-15b949320/)
- [E-mail](mailto:igor.oliveira7780@gmail.com)
