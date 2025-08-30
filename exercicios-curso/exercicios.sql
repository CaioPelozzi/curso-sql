-- Exercício 1
-- Crie seu primeiro banco de dados
CREATE DATABASE banco;

-- Exercício 2
-- Selecione todos os dados de uma tabela
USE banco;
SELECT * FROM tabela_exemplo;

-- Exercício 3  
-- Crie um banco de dados com o nome de computador e verifique se o banco foi criado
CREATE DATABASE computador;
SHOW DATABASES;

-- Exercício 4
-- Crie uma tabela chamada "cadastro" e dois campos como VARCHAR, o nome e o sobrenome, limite para 100 caracteres
CREATE TABLE cadastro (
    nome VARCHAR(100),
    sobrenome VARCHAR(100)
);

-- Exercício 5
-- Insira dois registros na tabela cadastro
INSERT INTO cadastro(nome, sobrenome) VALUES ("João", "Pelozzi");
INSERT INTO cadastro(nome, sobrenome) VALUES ("Caio", "Pelozzi");

-- Exercício 6
-- Insira mais dois servidores na nossa tabela
INSERT INTO servidores(nome, espaco_disco, ligado) VALUES ("Servidor 1", 32323, 1);
INSERT INTO servidores(nome, espaco_disco, ligado) VALUES ("Servidor 2", 23232, 0);

-- Exercício 7
-- Insira seu nome e data de nascimento na tabela
INSERT INTO pessoa(nome, data_nascimento) VALUES ("Caio", "2004-07-05");

-- Exercício 8
-- Adicione duas colunas na tabela funcionarios, uma de CPF e outra de sua escolha
ALTER TABLE funcionarios ADD COLUMN cpf CHAR(11);
ALTER TABLE funcionarios ADD COLUMN cargo VARCHAR(50);

-- Exercício 9
-- Remova a coluna que você criou no exercício anterior
ALTER TABLE funcionarios DROP COLUMN cargo;

-- Exercício 10
-- Crie um banco de dados chamado cadastro e uma tabela chamada pessoas com os campos nome, rg, cpf e limite
-- Insira 3 registros nessa tabela
CREATE DATABASE cadastro;
USE cadastro;
CREATE TABLE pessoas(
    nome VARCHAR(100),
    rg CHAR(10),
    cpf CHAR(11),
    limite TINYINT
)
INSERT INTO pessoas(nome, rg, cpf, limite) VALUES ("Caio", "1234567891", "123.123.123-44", 1000);
INSERT INTO pessoas(nome, rg, cpf, limite) VALUES ("João", "9876543211", "987.987.987-55", 2000);
INSERT INTO pessoas(nome, rg, cpf, limite) VALUES ("Maria", "4567891234", "456.456.456-66", 1500);

-- Exercício 11
-- Atualize o limite do primeiro registro da sua tabela para 3000
UPDATE pessoas SET limite = 3000 WHERE nome = "Caio";

-- Exercício 12
-- Delete registro que tenham limites maiores que 2000
DELETE FROM pessoas WHERE limite > 2000;

-- Exercício 13
-- Selecione todos os registros da tabela titles onde o emp_no seja maior que 11500
SELECT * FROM titles WHERE emp_no > 11500;

-- Exercício 14
-- Selecione todos da tabela titles e ordene pelo emp_no em ordem decrescente
SELECT * FROM titles ORDER BY emp_no DESC;

-- Exercício 15
-- Selecione todos da tabela titles e ordene pelo emp_no em ordem ascendente, limitando a 5 registros
SELECT * FROM titles ORDER BY emp_no ASC LIMIT 5;

-- Exercício 16
-- Conte quantos registros existem na tabela departments
SELECT COUNT(*) FROM departments;

-- Exercício 17
-- Selecione todos os registros da tabela titles onde o título comece com a palavra "Engineer"
SELECT * FROM titles WHERE title LIKE 'Engineer%';

-- Exercício 18
-- Selecione todos os registros da tabela employees onde o sobrenome seja "Facello" ou "Peac"
SELECT * FROM employees WHERE last_name IN("Facello", "Peac");

-- Exercício 19
-- Selecione todos os registros da tabela salaries onde o salário esteja entre 125000 e 175000
SELECT * FROM salaries WHERE salary BETWEEN 125000 AND 175000;

-- Exercício 20
-- Crie um banco de dados banco e uma tabela chamada contas, insira as colunas id, nome, sobrenome, saldo, data_nascimento e encontre os melhores tipos de dados para as mesmas
CREATE DATABASE banco;
USE banco;
CREATE TABLE contas (
    id INT PRIMARY KEY AUTO_INCREMENT NOT NULL,
    nome VARCHAR(100) NOT NULL,
    sobrenome VARCHAR(100) NOT NULL,
    saldo INT, 
    data_nascimento DATE NOT NULL
);

-- Exercício 21
-- Selecione o primeiro nome, genero e cargo.
SELECT e.first_name, e.gender, t.title
FROM employees e
INNER JOIN titles t 
ON e.emp_no = t.emp_no;

-- Exercício 22
-- Agrupe os trabalhadores pela data de contradação, para ver se muitas pessoas foram contratadas no mesmo dia
SELECT hire_date, COUNT(hire_date) AS "Data de contatação"
FROM employees
GROUP BY hire_date;

-- Exercício 23
-- Mostre apenas os dias que tiveram menos de 50 contratações
SELECT hire_date, COUNT(hire_date) AS "Data de contatação"
FROM employees
GROUP BY hire_date HAVING COUNT(hire_date) < 50;

-- Exercício 24
-- Selecione a tabela "address" aplique a função CHAR_LENGHT em postalcode e ordene de forma descendente pelo ID
SELECT address_id, address, postal_code, CHAR_LENGTH(postal_code) AS tamanho
FROM address
ORDER BY address_id DESC;

-- Exercício 25
-- Use o CONCAT para unir o primeiro nome e o sobrenome da tabela actor
SELECT actor_id, CONCAT(first_name, " ", last_name) FROM actor;

-- Exercício 26
-- Selecione na tabela address as colunas id e last_updaye. 
-- Em last_update aplique a função LEFT apenas a data
-- Aplique um alias em last_updaye para data
-- Traga apenas ids maiores que 150
SELECT address_id, LEFT(last_update, 10) AS data
FROM address
WHERE address_id > 150;

-- Exercício 27
-- Selecione o usuario que tem sobrenome SMITH da tabela customer
-- Mude o nome para Mary e o sobrenome para Smith, vamos removar a caixa alta de todas as letras, deixar só nas iniciais
-- Crie alias para as duas colunas, que serão: nome e sobrenome
SELECT REPLACE(first_name, "MARY", "Mary") AS nome, 
REPLACE(last_name, "SMITH", "Smith") AS sobrenome
FROM customer
WHERE last_name = "SMITH";

-- Exercício 28
-- Selecione o id e pais da tabela country
-- Mude o nome dos paises para letras maiuculas
SELECT country_id, UCASE(country) AS pais FROM country;


