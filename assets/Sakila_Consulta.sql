/*Atividade 1 — Fluxo de Produção: Elenco e Classificação por Categoria
Cadeia de tabelas: categorias + atores + idiomas → filmes → filmes_categorias e filmes_atores

Consulte a tabela categorias e verifique se existe alguma categoria chamada 'Video Aulas'.
Inspecione a estrutura da tabela categorias, cadastre 'Video Aulas' e consulte o último registro inserido para anotar o id_categoria.
Consulte a tabela atores e verifique se já existe algum ator com o sobrenome 'Zenatti'.
Inspecione a estrutura da tabela atores, cadastre um novo ator com primeiro nome 'Ronan' e último nome 'Zenatti', e consulte o último registro inserido para anotar o id_ator.
Consulte a tabela idiomas filtrando por 'Português' se não encontrar, cadastre o idioma e anote seu id_idioma;
Inspecione a estrutura da tabela filmes, cadastre um novo filme com os dados de tema de uma aula utilizando o id_idioma anotado e consulte o último registro inserido para obter o id_filme.
Inspecione a estrutura da tabela filmes_categorias e insira o vínculo relacionando o id_filme recém-criado ao id_categoria criado no passo 2.
Inspecione a estrutura da tabela filmes_atores e insira o vínculo relacionando o id_ator criado no passo 4 ao id_filme recém-criado.
Consulte as tabelas filmes_categorias e filmes_atores filtrando pelo id_filme recém-criado para confirmar que os relacionamentos foram gravados corretamente.
Atualize o ator recém-criado na tabela atores, alterando o primeiro_nome para 'Ronan Adriel'.
Adicione o idioma mandarim na coluna idioma_original_id do filme recem criado.
Atividade 2 — Fluxo de Contratação de Funcionário
Cadeia de tabelas: paises → cidades → enderecos → funcionarios (com consulta em lojas)

Consulte a tabela paises e localize o registro do país 'Argentina' (ou 'Brasil') para anotar seu id_pais.
Verifique na tabela cidades se já existe uma cidade chamada 'Mendoza' (caso tenha escolhido 'Argentina') ou 'Jaú' (caso tenha escolhido 'Brasil').
Inspecione a estrutura da tabela cidades, cadastre a nova cidade vinculada ao id_pais anotado e consulte o último registro inserido para obter o id_cidade.
Inspecione a estrutura da tabela enderecos, cadastre um novo endereço completo vinculado ao id_cidade recém-criado (informando logradouro, complemento opcional, bairro, código postal e telefone) e consulte o último registro inserido para anotar o id_endereco.
Consulte a tabela lojas para verificar quais id_loja existem cadastrados.
Inspecione a estrutura da tabela funcionarios para identificar todos os campos obrigatórios (como nome, sobrenome, endereço, loja, status ativo e nome de usuário).
Cadastre um novo funcionário na tabela funcionarios vinculado ao id_endereco recém-criado e à loja 1 (deixando os campos opcionais como foto e senha como nulos, se preferir).
Consulte o último registro inserido na tabela funcionarios para confirmar o cadastro e anotar o id_funcionario.
Atualize o registro do funcionário recém-criado na tabela funcionarios (filtrando pelo seu id_funcionario), alterando o email, o nome_usuario e transferindo-o para a loja 2 (loja_id). Em seguida, consulte o registro novamente para validar as alterações.
Atividade 3 — Consultas Analíticas com SELECT (Dificuldade Crescente)
Regras desta atividade:

Utilize apenas as cláusulas: SELECT, FROM, WHERE, INNER JOIN, GROUP BY, ORDER BY e LIMIT.
Quando necessário, utilize no máximo uma função de agregação simples por consulta (SUM, AVG, MIN ou MAX).
Os itens 1 a 5 devem ser resolvidos sem INNER JOIN (apenas uma tabela).
Os itens 6 a 10 devem ser resolvidos com INNER JOIN (relacionando duas ou mais tabelas).
Parte 1 — Consultas em tabela única (sem INNER JOIN)
Liste o titulo, a taxa_aluguel e a duracao dos filmes da tabela filmes que possuem classificação 'PG-13', ordenados pelo titulo em ordem alfabética.
Apresente os 10 filmes com maior custo de reposição (custo_reposicao) da tabela filmes, exibindo o titulo, a classificacao e o custo_reposicao, ordenados do maior para o menor valor.
Calcule a média (usando AVG no campo taxa_aluguel) dos filmes da tabela filmes cuja classificacao seja 'G'.
Na tabela filmes, apresente a maior duração (usando MAX no campo duracao) para cada classificação, agrupando (GROUP BY) pelo campo classificacao, e ordene o resultado da maior para a menor duração.
Considerando apenas os registros com valor maior que 0 na tabela pagamentos, apresente o cliente_id e o valor total pago (usando SUM no campo valor) dos 5 clientes que mais gastaram, agrupando (GROUP BY) pelo campo cliente_id e ordenando do maior para o menor total.
Parte 2 — Consultas relacionais (com INNER JOIN)
Liste o primeiro_nome, ultimo_nome e email de todos os clientes ativos (ativo = 1), juntamente com o logradouro e o telefone de seus respectivos endereços (relacionando clientes e enderecos), ordenados por primeiro_nome em ordem alfabética.
Apresente o funcionário com maior valor total em vendas, exibindo primeiro_nome, ultimo_nome e o total vendido (usando SUM no campo pagamentos.valor), relacionando funcionarios e pagamentos e agrupando (GROUP BY) pelos campos funcionarios.id_funcionario, funcionarios.primeiro_nome e funcionarios.ultimo_nome.
Apresente os 5 melhores clientes ativos (ativo = 1) da locadora, exibindo primeiro_nome, ultimo_nome, email e o valor total gasto (usando SUM no campo pagamentos.valor), relacionando clientes e pagamentos, agrupando (GROUP BY) pelos campos clientes.id_cliente, clientes.primeiro_nome, clientes.ultimo_nome e clientes.email, e ordenando do maior para o menor valor gasto.

Atividade 4 — Exclusão Segura de Registros (DELETE)
Orientações: Antes de executar cada exclusão, faça um SELECT com o mesmo filtro WHERE para conferir o registro que será removido e, após o DELETE, execute a consulta novamente para confirmar que ele não existe mais. Todos os 4 registros abaixo não possuem dependências bloqueadoras (ON DELETE RESTRICT) no banco sakila_pt.

Tabela idiomas: Exclua o idioma 'Alemão' (id_idioma = 6), que não está vinculado a nenhum filme na tabela filmes.
Tabela pagamentos: Exclua o pagamento de id_pagamento = 424 (registro de valor 1.99 que não está vinculado a nenhum aluguel — aluguel_id nulo).
Tabela filmes_atores: Exclua o vínculo entre a atriz 'Penelope Guiness' (ator_id = 1) e o filme 'DESAFIO NAS MONTANHAS ROCHOSAS' (filme_id = 1), filtrando pelos dois campos da chave primária composta.
Tabela inventarios: Exclua o exemplar de id_inventario = 5 (cópia do filme id_filme = 1 na loja_id = 2), que nunca foi alugado na tabela alugueis.*/





USE sakila_pt;

/* Atividade 1 */

DESCRIBE categorias;

SELECT nome FROM categorias;

INSERT INTO categorias (nome) VALUES ('Video Aulas');

SELECT * FROM categorias WHERE nome = 'Video Aulas';/*17*/

DESCRIBE atores;

SELECT * FROM atores WHERE ultimo_nome ='Zenatti';/*201*/

INSERT INTO atores (primeiro_nome, ultimo_nome) VALUES ('rONAN','Zenatti');

DESCRIBE idiomas;

SELECT * FROM idiomas;

SELECT * FROM idiomas WHERE nome = 'Português';/*7*/

INSERT INTO idiomas (nome) VALUES ('Português');

DESCRIBE filmes;

INSERT INTO filmes (titulo,idioma_id) VALUES ('CRUD MYSQL', 7);

SELECT * FROM filmes WHERE titulo = 'CRUD MYSQL'; /*1001*/

DESCRIBE filmes_categorias;

INSERT INTO filmes_categorias ( filme_id, categoria_id) VALUES ( 1001 , 17);

SELECT * FROM filmes_categorias WHERE filme_id = 1001; 

DESCRIBE filmes_atores;

INSERT INTO filmes_atores (ator_id, filme_id) VALUES (201, 1001);

SELECT * FROM filmes_atores WHERE filme_id = 1001;

UPDATE atores SET primeiro_nome = 'Ronan Adriel' WHERE id_ator = 201;

SELECT * FROM atores;

SELECT * FROM idiomas; /*4*/

UPDATE filmes SET idioma_original_id = 4 WHERE id_filme = 1001;

SELECT * FROM filmes WHERE ID_FILME = 1001; 

/* Atividade 2 */

DESCRIBE paises;

SELECT * FROM paises WHERE pais = 'Brasil'; /*15*/

Describe cidades;

SELECT * FROM cidades WHERE cidade = 'Jaú'; /*601*/

INSERT INTO cidades (cidade, pais_id) VALUES ('Jaú', 15);

DESCRIBE enderecos;

INSERT INTO enderecos (logradouro, complemento, bairro, cidade_id, codigo_postal, telefone)
VALUES ('rua joao miloso', 'Fundos', 'Jardim São José', 601, '17206-050', '14-997582804');

SELECT * FROM enderecos WHERE logradouro = 'rua joao miloso';/*606*/

SELECT * FROM lojas;

DESCRIBE funcionarios;

INSERT INTO funcionarios (primeiro_nome, ultimo_nome,endereco_id,loja_id,nome_usuario)
VALUES ('Gabriel', 'Teixeira', 606, 1, 'GPTEIXEIRA');

SELECT * FROM funcionarios WHERE nome_usuario = 'GPTEIXEIRA';/*3*/

UPDATE funcionarios SET email = 'Gabriel@Hotwheels.com', nome_usuario = 'GABRIELPT', loja_id = 2
WHERE id_funcionario = 3;

SELECT * FROM funcionarios;

/*Atividade 4*/

SELECT * FROM idiomas WHERE id_idioma = 6;

DELETE FROM idiomas WHERE id_idioma = 6;

SELECT * FROM pagamentos WHERE id_pagamento = 424;

DELETE FROM pagamentos WHERE id_pagamento = 424;

DESCRIBE filmes_atores;

SELECT * FROM filmes_atores WHERE ator_id = 1 AND filme_id = 1;  

DELETE FROM filmes_atores WHERE ator_id = 1 AND filme_id = 1;

SELECT * FROM inventarios WHERE id_inventario = 5;

DELETE FROM inventarios WHERE id_inventario = 5;

/* Atividade 3 */

DESCRIBE filmes;

SELECT titulo, taxa_aluguel, duracao FROM filmes WHERE classificacao = 'PG-13'
ORDER BY titulo ASC;

SELECT titulo, classificacao, custo_reposicao FROM filmes 
ORDER BY custo_reposicao DESC LIMIT 10;

SELECT AVG(taxa_aluguel) FROM filmes WHERE classificacao = 'G';

SELECT MAX(duracao) FROM filmes GROUP BY classificacao ORDER BY duracao DESC;

DESCRIBE pagamentos;

SELECT SUM(valor), cliente_id FROM pagamentos GROUP BY cliente_id ORDER BY SUM(valor) DESC LIMIT 5;

/*Parte 2 da Atividade 3*/

DESCRIBE clientes;
DESCRIBE enderecos;

SELECT clientes.primeiro_nome, clientes.ultimo_nome, enderecos.logradouro, enderecos.telefone
FROM clientes INNER JOIN enderecos ON enderecos.id_endereco=clientes.endereco_id WHERE clientes.ativo = 1
ORDER BY clientes.primeiro_nome ASC; 

DESCRIBE funcionarios;
DESCRIBE pagamentos;

SELECT funcionarios.primeiro_nome, funcionarios.ultimo_nome, SUM(pagamentos.valor)
FROM funcionarios INNER JOIN pagamentos 
ON funcionarios.id_funcionario = pagamentos.funcionario_id
GROUP BY funcionarios.id_funcionario, funcionarios.primeiro_nome, funcionarios.ultimo_nome
ORDER BY SUM(pagamentos.valor) DESC;

DESCRIBE clientes;
DESCRIBE pagamentos;

SELECT clientes.primeiro_nome, clientes.ultimo_nome, clientes.email, SUM(pagamentos.valor)
FROM clientes INNER JOIN pagamentos
ON clientes.id_cliente = pagamentos.cliente_id
GROUP BY clientes.id_cliente, clientes.primeiro_nome, clientes.ultimo_nome,clientes.email
ORDER BY SUM(pagamentos.valor) DESC LIMIT 5;
