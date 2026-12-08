# Livraria Universal

Sistema web de livraria desenvolvido em **PHP e MySQL**, com organização em camadas inspirada no padrão **MVC** e interface estilizada com **Tailwind CSS**.

O projeto reúne recursos para apresentação de livros, gerenciamento de usuários e administração do catálogo.

## Funcionalidades

Com base na estrutura do projeto e no banco de dados incluído, a aplicação contempla:

- Catálogo de livros com informações como título, descrição, preço e autores.
- Cadastro e autenticação de usuários.
- Relacionamento entre livros e autores.
- Registro de compras associado a usuários.
- Área administrativa para operações de gerenciamento.
- Estrutura para armazenamento de imagens e arquivos PDF.
- Persistência de dados em MySQL por meio de PDO.

## Tecnologias

| Tecnologia | Utilização |
| --- | --- |
| PHP 7.4+ | Lógica de servidor |
| MySQL ou MariaDB | Banco de dados relacional |
| PDO | Conexão e acesso ao banco |
| Tailwind CSS | Estilização da interface |
| HTML | Estrutura das páginas |
| JavaScript | Interações no navegador |

## Organização do projeto

- admin — páginas da área administrativa.
- assets — recursos estáticos e arquivos utilizados pela interface.
- Controller — coordenação do fluxo da aplicação.
- DAO — acesso ao banco de dados.
- Model — regras e operações relacionadas aos dados.
- component — componentes reutilizáveis.
- database_setup.sql — criação e carga inicial do banco.

## Requisitos

- PHP 7.4 ou superior.
- MySQL 5.7+ ou MariaDB 10.3+.
- Extensão PHP PDO MySQL habilitada.
- Servidor web local, como Apache, ou servidor embutido do PHP.

## Como configurar

### 1. Clone o repositório

    git clone https://github.com/IgorOliveira334/Livraria-Universal.git
    cd Livraria-Universal/livraria-mvc-php-main

### 2. Crie o banco de dados

O script de configuração está em database_setup.sql. Execute-o no MySQL:

    mysql -u root -p < database_setup.sql

O script cria o banco bookstore, as tabelas principais e registros de exemplo.

### 3. Configure a conexão

Edite DAO/Connection.php para informar os dados do seu ambiente local: host, porta, nome do banco, usuário e senha.

Não utilize credenciais de desenvolvimento em um ambiente público ou de produção.

### 4. Inicie o servidor local

Na pasta livraria-mvc-php-main, execute:

    php -S localhost:8000

Abra http://localhost:8000 no navegador.

## Banco de dados

O script SQL define tabelas para usuários, livros, autores, relacionamento entre livros e autores e compras. Os registros inseridos pelo script são dados de demonstração.

## Segurança

Este repositório deve ser tratado como projeto de estudo e demonstração. Antes de disponibilizar a aplicação publicamente, revise especialmente:

- Armazenamento e validação de senhas.
- Credenciais padrão e dados de demonstração do banco.
- Validação de arquivos enviados.
- Proteção de rotas administrativas e sessões.
- Configuração de erros e credenciais fora do código versionado.

Não reutilize credenciais de exemplo nem cadastre dados pessoais reais em uma instalação pública sem uma revisão de segurança.

## Objetivo do projeto

Praticar desenvolvimento web com PHP, integração com banco de dados relacional, separação de responsabilidades e construção de interfaces para um sistema de livraria.

## Autor

**Igor Oliveira**

- GitHub: [IgorOliveira334](https://github.com/IgorOliveira334)
- LinkedIn: [Perfil profissional](https://www.linkedin.com/in/igor-oliveira-15b949320/)
