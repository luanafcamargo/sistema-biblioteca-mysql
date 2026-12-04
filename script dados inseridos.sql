insert into nacionalidade (desc_nacionalidade) values('Brasileira');
insert into nacionalidade (desc_nacionalidade) values('Portuguesa');
insert into nacionalidade (desc_nacionalidade) values('Argentina');
insert into nacionalidade (desc_nacionalidade) values('Inglesa');
insert into nacionalidade (desc_nacionalidade) values('Francesa');

insert into genero (desc_genero) values('Romance');
insert into genero (desc_genero) values('Ficção Científica');
insert into genero (desc_genero) values('Terror');
insert into genero (desc_genero) values('Biografia');
insert into genero (desc_genero) values('Poesia');

insert into idioma (desc_idioma) values('Português');
insert into idioma (desc_idioma) values('Inglês');
insert into idioma (desc_idioma) values('Espanhol');
insert into idioma (desc_idioma) values('Francês');
insert into idioma (desc_idioma) values('Italiano');

insert into editora (num_cnpj, nm_editora) values(11111111111111,'Companhia das Letras');
insert into editora (num_cnpj, nm_editora) values(22222222222222,'Roccó');
insert into editora (num_cnpj, nm_editora) values(33333333333333,'Intrínseca');
insert into editora (num_cnpj, nm_editora) values(44444444444444,'Record');
insert into editora (num_cnpj, nm_editora) values(55555555555555,'Aleph');

insert into estante (id_corredor) values(1);
insert into estante (id_corredor) values(2);
insert into estante (id_corredor) values(3);
insert into estante (id_corredor) values(4);
insert into estante (id_corredor) values(5);

insert into pessoa (num_cpf, nm_pessoa, dt_nascimento) values(66666666666,'João','2000-05-23');
insert into pessoa (num_cpf, nm_pessoa, dt_nascimento) values(77777777777,'Sergio','1998-03-12');
insert into pessoa (num_cpf, nm_pessoa, dt_nascimento) values(88888888888,'Ana','2003-10-22');
insert into pessoa (num_cpf, nm_pessoa, dt_nascimento) values(99999999999,'Maria','2003-01-15');
insert into pessoa (num_cpf, nm_pessoa, dt_nascimento) values(11111111111,'José','1999-06-06');

insert into livro (desc_titulo, dt_ano_lancamento, idioma_id_idioma) values('Dom Casmurro',1899,1);
insert into livro (desc_titulo, dt_ano_lancamento, idioma_id_idioma) values('Ensaio sobre a Cegueira',1995,1);
insert into livro (desc_titulo, dt_ano_lancamento, idioma_id_idioma) values('O Aleph',1949,3);
insert into livro (desc_titulo, dt_ano_lancamento, idioma_id_idioma) values('1984',1949,2);
insert into livro (desc_titulo, dt_ano_lancamento, idioma_id_idioma) values('Os Miseráveis',1862,4);

insert into autor (nm_autor, nacionalidade_id_nacionalidade) values('Machado de Assis',1);
insert into autor (nm_autor, nacionalidade_id_nacionalidade) values('José Saramago',2);
insert into autor (nm_autor, nacionalidade_id_nacionalidade) values('Jorge Luis Borges',3);
insert into autor (nm_autor, nacionalidade_id_nacionalidade) values('George Orwell',4);
insert into autor (nm_autor, nacionalidade_id_nacionalidade) values('Victor Hugo',5);

insert into livro_genero (livro_id_livro, genero_id_genero) values(1,1);
insert into livro_genero (livro_id_livro, genero_id_genero) values(2,1);
insert into livro_genero (livro_id_livro, genero_id_genero) values(3,5);
insert into livro_genero (livro_id_livro, genero_id_genero) values(4,2);
insert into livro_genero (livro_id_livro, genero_id_genero) values(5,1);

insert into autor_livro (autor_id_autor, livro_id_livro) values(1,1);
insert into autor_livro (autor_id_autor, livro_id_livro) values(2,2);
insert into autor_livro (autor_id_autor, livro_id_livro) values(3,3);
insert into autor_livro (autor_id_autor, livro_id_livro) values(4,4);
insert into autor_livro (autor_id_autor, livro_id_livro) values(5,5);

insert into exemplar (livro_id_livro, estante_id_estante, vl_multa, editora_id_editora, idioma_id_idioma) values(1,1,NULL,1,1);
insert into exemplar (livro_id_livro, estante_id_estante, vl_multa, editora_id_editora, idioma_id_idioma) values(1,2,2.50,1,1);
insert into exemplar (livro_id_livro, estante_id_estante, vl_multa, editora_id_editora, idioma_id_idioma) values(2,1,NULL,2,1);
insert into exemplar (livro_id_livro, estante_id_estante, vl_multa, editora_id_editora, idioma_id_idioma) values(3,3,5.00,3,3);
insert into exemplar (livro_id_livro, estante_id_estante, vl_multa, editora_id_editora, idioma_id_idioma) values(4,4,NULL,4,2);

insert into usuario (nm_usuario, des_email, pessoa_id_pessoa) values('João','joao123@gmail.com',1);
insert into usuario (nm_usuario, des_email, pessoa_id_pessoa) values('Sergio','sergio123@gmail.com',2);
insert into usuario (nm_usuario, des_email, pessoa_id_pessoa) values('Ana','ana123@gmail.com',3);
insert into usuario (nm_usuario, des_email, pessoa_id_pessoa) values('Maria','maria123@gmail.com',4);
insert into usuario (nm_usuario, des_email, pessoa_id_pessoa) values('José','jose123@gmail.com',5);

insert into funcionario (nm_funcionario, vl_salario, dt_admissao, desc_cargo, pessoa_id_pessoa) values('João',2500.00,2024-05-23,'bibliotecário',1);
insert into funcionario (nm_funcionario, vl_salario, dt_admissao, desc_cargo, pessoa_id_pessoa) values('Sergio',3500.00,2020-03-10,'gerente',2);
insert into funcionario (nm_funcionario, vl_salario, dt_admissao, desc_cargo, pessoa_id_pessoa) values('Ana',2500.00,2026-03-22,'bibliotecária',3);
insert into funcionario (nm_funcionario, vl_salario, dt_admissao, desc_cargo, pessoa_id_pessoa) values('Maria',1500.00,2026-05-05,'auxiliar de biblioteca',4);
insert into funcionario (nm_funcionario, vl_salario, dt_admissao, desc_cargo, pessoa_id_pessoa) values('José',1500.00,2025-10-06,'auxiliar de biblioteca'5);

insert into emprestimo (dt_emprestimo, dt_devolucao_prevista, dt_devolucao_efetiva, usuario_id_usuario, funcionario_id_funcionario) values(2026-05-20,2026-06-20,NULL,3,1);
insert into emprestimo (dt_emprestimo, dt_devolucao_prevista, dt_devolucao_efetiva, usuario_id_usuario, funcionario_id_funcionario) values(2026-02-10,2026-03-10,NULL,2,5);
insert into emprestimo (dt_emprestimo, dt_devolucao_prevista, dt_devolucao_efetiva, usuario_id_usuario, funcionario_id_funcionario) values(2026-10-19,2026-11-19,NULL,4,3);
insert into emprestimo (dt_emprestimo, dt_devolucao_prevista, dt_devolucao_efetiva, usuario_id_usuario, funcionario_id_funcionario) values(2026-04-22,2026-05-22,NULL,5,4);
insert into emprestimo (dt_emprestimo, dt_devolucao_prevista, dt_devolucao_efetiva, usuario_id_usuario, funcionario_id_funcionario) values(2026-03-15,2026-04-15,NULL,1,2);

insert into item_emprestimo (exemplar_id_exemplar, emprestimo_id_emprestimo) values(1,1);
insert into item_emprestimo (exemplar_id_exemplar, emprestimo_id_emprestimo) values(2,3);
insert into item_emprestimo (exemplar_id_exemplar, emprestimo_id_emprestimo) values(3,5);
insert into item_emprestimo (exemplar_id_exemplar, emprestimo_id_emprestimo) values(5,4);
insert into item_emprestimo (exemplar_id_exemplar, emprestimo_id_emprestimo) values(4,2);
