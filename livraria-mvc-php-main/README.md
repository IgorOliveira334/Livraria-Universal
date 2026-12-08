# Livraria Universal

Sistema web de livraria desenvolvido com **PHP e MySQL**, com organização de código inspirada no padrão **MVC** e interface estilizada com **Tailwind CSS**.

O projeto foi desenvolvido para praticar construção de aplicações web, integração com banco de dados e separação de responsabilidades.

## Funcionalidades

Com base na estrutura documentada do projeto, a aplicação contempla:

- Catálogo de livros com informações como título, descrição, preço e autores.
- Cadastro e autenticação de usuários.
- Relacionamento entre livros e autores.
- Registro de compras associado a usuários.
- Área administrativa para gerenciamento.
- Estrutura para armazenamento de imagens e arquivos PDF.
- Acesso ao banco de dados MySQL por meio de PDO.

## Tecnologias

| Tecnologia | Utilização |
| --- | --- |
| PHP 7.4 ou superior | Lógica do servidor |
| MySQL ou MariaDB | Banco de dados relacional |
| PDO | Conexão e acesso ao banco |
| Tailwind CSS | Estilização da interface |
| HTML | Estrutura das páginas |
| JavaScript | Interações no navegador |

## Organização do projeto

- `admin/` — páginas da área administrativa.
- `assets/` — recursos estáticos da interface.
- `Controller/` — coordenação do fluxo da aplicação.
- `DAO/` — acesso ao banco de dados.
- `Model/` — operações relacionadas aos dados.
- `component/` — componentes reutilizáveis.
- `database_setup.sql` — criação e carga inicial do banco.

## Requisitos

- PHP 7.4 ou superior.
- MySQL 5.7+ ou MariaDB 10.3+.
- Extensão PHP PDO MySQL habilitada.
- Servidor web local, como Apache, ou servidor embutido do PHP.

## Como executar localmente

1. Clone o repositório:

   ```bash
   git clone https://github.com/IgorOliveira334/Livraria-Universal.git
   ```

2. Entre na pasta da aplicação:

   ```bash
   cd Livraria-Universal/livraria-mvc-php-main
   ```

3. Crie o banco de dados executando o script `database_setup.sql` no MySQL:

   ```bash
   mysql -u root -p < database_setup.sql
   ```

4. Configure os dados de conexão no arquivo `DAO/Connection.php`, conforme seu ambiente local.

5. Inicie o servidor de desenvolvimento:

   ```bash
   php -S localhost:8000
   ```

6. Abra `http://localhost:8000` no navegador.

## Banco de dados

O script SQL disponibilizado no projeto prepara o banco `bookstore`, suas tabelas e registros de demonstração. Verifique o conteúdo do script antes de executá-lo em qualquer ambiente que contenha dados importantes.

## Segurança

Este repositório deve ser tratado como projeto de estudo e demonstração. Antes de disponibilizar a aplicação publicamente, revise:

- Armazenamento e validação de senhas.
- Credenciais e dados de demonstração do banco.
- Validação de arquivos enviados.
- Proteção das rotas administrativas e sessões.
- Tratamento de erros e armazenamento de credenciais fora do código versionado.

Não utilize credenciais de exemplo nem dados pessoais reais em uma instalação pública sem uma revisão de segurança.

## Objetivo

Praticar desenvolvimento web com PHP, integração com banco de dados relacional, separação de responsabilidades e construção de interfaces para um sistema de livraria.

## Autor

**Igor Oliveira**

- [GitHub](https://github.com/IgorOliveira334)
- [LinkedIn](https://www.linkedin.com/in/igor-oliveira-15b949320/)
- [E-mail](mailto:igor.oliveira.7780@gmail.com)
