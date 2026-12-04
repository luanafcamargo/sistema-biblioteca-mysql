# Sistema de Biblioteca – MySQL

Projeto de modelagem e criação de um banco de dados relacional para o gerenciamento de uma biblioteca, desenvolvido em **MySQL** com o **MySQL Workbench**. Ele controla o acervo (livros, autores, gêneros, editoras), os exemplares físicos e seus locais nas estantes, os usuários e funcionários, e os empréstimos realizados.

## Tecnologias

- MySQL
- MySQL Workbench (modelagem e diagrama)
- SQL (DDL e DML)

## Estrutura do banco

O banco `schema_biblioteca` possui 15 tabelas:

| Grupo | Tabelas |
| --- | --- |
| Acervo | `livro`, `autor`, `genero`, `idioma`, `editora`, `nacionalidade` |
| Ligação (N:N) | `autor_livro`, `livro_genero` |
| Localização física | `exemplar`, `estante` |
| Pessoas | `pessoa`, `usuario`, `funcionario` |
| Empréstimos | `emprestimo`, `item_emprestimo` |

### Principais relacionamentos

- Um **livro** pode ter vários **autores**, e um autor pode ter vários livros (`autor_livro`).
- Um **livro** pode pertencer a vários **gêneros** (`livro_genero`).
- Cada **autor** tem uma **nacionalidade**, e cada **livro** tem um **idioma**.
- Um **livro** pode ter vários **exemplares**, cada um guardado em uma **estante** e ligado a uma **editora**.
- **Usuários** e **funcionários** são especializações de **pessoa**.
- Um **empréstimo** é feito por um usuário e registrado por um funcionário, e pode conter vários exemplares (`item_emprestimo`).

## Diagrama

![Diagrama do banco de dados](diagrama_biblioteca.png)

## Como executar

1. Abra o MySQL Workbench e conecte-se ao seu servidor MySQL.
2. Execute o script `01_create_tables.sql` para criar o banco e as tabelas.
3. Execute o script `02_insert_data.sql` para inserir os dados de exemplo.

## Arquivos

- `01_create_tables.sql`: criação do schema e das tabelas
- `02_insert_data.sql`: inserção de dados de exemplo
- `diagrama_biblioteca.mwb`: modelo do MySQL Workbench
- `diagrama_biblioteca.png`: imagem do diagrama

## Autora

Luana Camargo – Estudante de Ciência da Computação
[LinkedIn](www.linkedin.com/in/luana-camargo-422b4a305)
