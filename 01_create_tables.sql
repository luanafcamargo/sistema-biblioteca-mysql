CREATE DATABASE IF NOT EXISTS schema_biblioteca;

CREATE TABLE IF NOT EXISTS nacionalidade (
id_nacionalidade INT NOT NULL AUTO_INCREMENT,
desc_nacionalidade VARCHAR(45) NOT NULL,
PRIMARY KEY (id_nacionalidade)
);
CREATE TABLE IF NOT EXISTS genero (
id_genero INT NOT NULL AUTO_INCREMENT,
desc_genero VARCHAR(30) NOT NULL,
PRIMARY KEY (id_genero)
);
CREATE TABLE IF NOT EXISTS idioma (
id_idioma INT NOT NULL AUTO_INCREMENT,
desc_idioma VARCHAR(20) NOT NULL,
PRIMARY KEY (id_idioma)
);
CREATE TABLE IF NOT EXISTS editora (
id_editora INT NOT NULL AUTO_INCREMENT,
num_cnpj VARCHAR(14) NOT NULL,
nm_editora VARCHAR(45) NOT NULL,
PRIMARY KEY (id_editora)
);
CREATE TABLE IF NOT EXISTS estante (
id_estante INT NOT NULL AUTO_INCREMENT,
id_corredor INT NOT NULL,
PRIMARY KEY (id_estante)
);
CREATE TABLE IF NOT EXISTS pessoa (
id_pessoa INT NOT NULL AUTO_INCREMENT,
num_cpf VARCHAR(11) NOT NULL UNIQUE,
nm_pessoa VARCHAR(45) NOT NULL,
dt_nascimento DATETIME NOT NULL,
PRIMARY KEY (id_pessoa)
);
CREATE TABLE IF NOT EXISTS livro (
id_livro INT NOT NULL AUTO_INCREMENT,
desc_titulo VARCHAR(45) NOT NULL,
dt_ano_lancamento INT NOT NULL,
idioma_id_idioma INT NOT NULL,
PRIMARY KEY (id_livro),
FOREIGN KEY (idioma_id_idioma)
 REFERENCES idioma (id_idioma)
 );
 CREATE TABLE IF NOT EXISTS autor (
 id_autor INT NOT NULL AUTO_INCREMENT,
 nm_autor VARCHAR(45) NOT NULL,
 nacionalidade_id_nacionalidade INT NOT NULL,
 PRIMARY KEY (id_autor),
 FOREIGN KEY (nacionalidade_id_nacionalidade)
  REFERENCES nacionalidade (id_nacionalidade)
  );
CREATE TABLE IF NOT EXISTS livro_genero (
livro_id_livro INT NOT NULL,
genero_id_genero INT NOT NULL,
PRIMARY KEY (livro_id_livro, genero_id_genero),
FOREIGN KEY (livro_id_livro)
 REFERENCES livro (id_livro),
FOREIGN KEY (genero_id_genero)
 REFERENCES genero (id_genero)
);
CREATE TABLE IF NOT EXISTS autor_livro (
autor_id_autor INT NOT NULL,
livro_id_livro INT NOT NULL,
PRIMARY KEY (autor_id_autor, livro_id_livro),
FOREIGN KEY (autor_id_autor)
 REFERENCES autor (id_autor),
FOREIGN KEY (livro_id_livro)
 REFERENCES livro (id_livro)
 );
CREATE TABLE IF NOT EXISTS exemplar (
id_exemplar INT NOT NULL AUTO_INCREMENT,
livro_id_livro INT NOT NULL,
estante_id_estante INT NOT NULL,
vl_multa DECIMAL(6,2) NULL,
editora_id_editora INT NULL,
idioma_id_idioma INT NULL,
PRIMARY KEY (id_exemplar),
FOREIGN KEY (livro_id_livro)
 REFERENCES livro (id_livro),
FOREIGN KEY (estante_id_estante)
 REFERENCES estante (id_estante),
FOREIGN KEY (editora_id_editora)
 REFERENCES editora (id_editora),
FOREIGN KEY (idioma_id_idioma)
 REFERENCES idioma (id_idioma)
);
CREATE TABLE IF NOT EXISTS usuario (
id_usuario INT NOT NULL AUTO_INCREMENT,
nm_usuario VARCHAR(45) NOT NULL,
des_email VARCHAR(45) UNIQUE NOT NULL,
pessoa_id_pessoa INT NOT NULL,
PRIMARY KEY (id_usuario),
FOREIGN KEY (pessoa_id_pessoa)
 REFERENCES pessoa (id_pessoa)
 );
 CREATE TABLE IF NOT EXISTS funcionario (
 id_funcionario INT NOT NULL AUTO_INCREMENT,
 nm_funcionario VARCHAR(45) NOT NULL,
 vl_salario DECIMAL(10,2) NOT NULL,
 dt_admissao DATETIME NOT NULL,
 desc_cargo VARCHAR(45) NOT NULL,
 pessoa_id_pessoa INT NOT NULL,
 PRIMARY KEY (id_funcionario),
 FOREIGN KEY (pessoa_id_pessoa)
  REFERENCES pessoa (id_pessoa)
  );
CREATE TABLE IF NOT EXISTS emprestimo (
id_emprestimo INT NOT NULL AUTO_INCREMENT,
dt_emprestimo DATETIME NOT NULL,
dt_devolucao_prevista DATETIME NOT NULL,
dt_devolucao_efetiva DATETIME NULL,
usuario_id_usuario INT NOT NULL,
funcionario_id_funcionario INT NOT NULL,
PRIMARY KEY (id_emprestimo),
FOREIGN KEY (usuario_id_usuario)
 REFERENCES usuario (id_usuario),
FOREIGN KEY (funcionario_id_funcionario)
 REFERENCES funcionario (id_funcionario)
);
CREATE TABLE IF NOT EXISTS item_emprestimo (
id_item_emprestimo INT NOT NULL AUTO_INCREMENT,
exemplar_id_exemplar INT NOT NULL,
emprestimo_id_emprestimo INT NOT NULL,
PRIMARY KEY (id_item_emprestimo),
FOREIGN KEY (exemplar_id_exemplar)
 REFERENCES exemplar (id_exemplar),
FOREIGN KEY (emprestimo_id_emprestimo)
 REFERENCES emprestimo (id_emprestimo)
);




 




