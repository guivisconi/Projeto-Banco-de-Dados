CREATE TABLE Cliente (
    id_cliente       INTEGER          PRIMARY KEY    NOT NULL,
    cli_nome         VARCHAR(20)      NOT NULL,
    cli_endereco     VARCHAR(30)      NOT NULL,
    cli_cidade       VARCHAR(15)      NOT NULL,
    cli_cep          CHARACTER(8),           
    cli_uf           CHAR(2)          NOT NULL,
    cli_cnpj         CHARACTER(20)    NOT NULL,
    cli_ie           CHARACTER(12)           
);


CREATE TABLE Vendedor (
    id_vendedor          INTEGER       PRIMARY KEY    NOT NULL,
    vend_nome            VARCHAR(20)   NOT NULL,
    vend_salariofixo     REAL          NOT NULL,
    vend_faixacomissao   CHAR(1)       NOT NULL
);

CREATE TABLE Pedido (
    id_pedido        INTEGER       PRIMARY KEY    NOT NULL,
    ped_prazoentrega INTEGER       NOT NULL,
    id_cliente       INTEGER       NOT NULL,
    id_vendedor      INTEGER       NOT NULL,
    FOREIGN KEY (id_cliente) REFERENCES Cliente(id_cliente),
    FOREIGN KEY (id_vendedor) REFERENCES Vendedor(id_vendedor)
);

CREATE TABLE Produto (
    id_produto             INTEGER        PRIMARY KEY    NOT NULL,
    prod_unidade           CHARACTER(3)   NOT NULL,
    prod_descricaoproduto  VARCHAR(30)    NOT NULL,
    prod_precounitario     REAL           NOT NULL
);

CREATE TABLE ItemPedido (
    id_pedido INTEGER NOT NULL,
    id_produto INTEGER NOT NULL,
    item_quantidade INTEGER NOT NULL,
    item_precounitario REAL NOT NULL,
    item_desconto REAL, 
    PRIMARY KEY (id_pedido, id_produto),
    FOREIGN KEY (id_pedido) REFERENCES Pedido(id_pedido),
    FOREIGN KEY (id_produto) REFERENCES Produto(id_produto)
);


-- inserção dos dados de CLIENTES
INSERT INTO Cliente VALUES (720, 'Ana', 'Rua 17 n. 19', 'Rio Paranaíba', '38810000', 'MG', '12113231/0001-34', '2134');
INSERT INTO Cliente VALUES (157, 'Paulo', 'Tv. Moraes c/3', 'Londrina', NULL, 'PR', '32848223/324-2', '1923');
INSERT INTO Cliente VALUES (870, 'Flávio', 'Av. Pres. Vargas 10', 'São Paulo', '22763931', 'SP', '22534126/9387-9', '4631');
INSERT INTO Cliente VALUES (180, 'Lívio', 'Av. Beira Mar n. 1256', 'Florianópolis', '30077500', 'SC', '12736571/2347-4', NULL);
INSERT INTO Cliente VALUES (110, 'Jorge', 'Rua Caiapo 13', 'Curitiba', '30078500', 'PR', '14512764/9834-9', NULL);
INSERT INTO Cliente VALUES (222, 'Lúcia', 'Rua Itabira 123 loja 9', 'Belo Horizonte', '22124391', 'MG', '28315213/9348-8', '2985');
INSERT INTO Cliente VALUES (260, 'Susana', 'Rua Lopes Mendes 12', 'Niterói', '30046500', 'RJ', '21763571/232-9', '2530');
INSERT INTO Cliente VALUES (830, 'Maurício', 'Av. Paulista 1236 sl/2345', 'São Paulo', '3012683', 'SP', '32816985/7465-6', '9343');
INSERT INTO Cliente VALUES (290, 'Renato', 'Rua Meireles n.123 bl2 sl. 345', 'São Paulo', '30225900', 'SP', '13276571-1231-4', '1820');
INSERT INTO Cliente VALUES (130, 'Edmar', 'Rua da Praia sn', 'Salvador', '30079300', 'BA', '23463284/234-9', '7121');
INSERT INTO Cliente VALUES (390, 'Sebastião', 'Rua da Igreja n. 10', 'Uberaba', '30438700', 'MG', '32176547/213-3', '2931');
INSERT INTO Cliente VALUES (410, 'Rodolfo', 'Largo da Lapa 27 sobrado', 'Rio de Janeiro ', '30078900', 'RJ', '12835128/2346-9', '7431');
INSERT INTO Cliente VALUES (20, 'Beth', 'Av. Climério n. 45', 'São Paulo', '25679300', 'SP', '32485126/7326-8', '9280');
INSERT INTO Cliente VALUES (234, 'José', 'Quadra 3 bl. 3 sl. 1003', 'Brasília', '22841650', 'DF', '21763576/1232-3', '2931');

-- inserção dos dados de PRODUTO
INSERT INTO Produto VALUES (25, 'Kg ', 'Queijo', 0.97);
INSERT INTO Produto VALUES (31, 'BAR', 'Chocolate', 0.87);
INSERT INTO Produto VALUES (78, 'L  ', 'Vinho', 2.0);
INSERT INTO Produto VALUES (22, 'M  ', 'Linho', 0.11);
INSERT INTO Produto VALUES (30, 'SAC', 'Açucar', 0.30);
INSERT INTO Produto VALUES (53, 'M  ', 'Linha', 1.80);
INSERT INTO Produto VALUES (13, 'G  ', 'Ouro', 6.18);
INSERT INTO Produto VALUES (45, 'M  ', 'Madeira', 0.25);
INSERT INTO Produto VALUES (87, 'M  ', 'Cano', 1.97);
INSERT INTO Produto VALUES (77, 'M  ', 'Papel', 1.05);

-- -- inserção dos dados de VENDEDOR
INSERT INTO Vendedor VALUES (209, 'José', 1800.00, 'C');
INSERT INTO Vendedor VALUES (111, 'Carlos', 2490.00, 'A');
INSERT INTO Vendedor VALUES (11, 'João', 2780.00, 'C');
INSERT INTO Vendedor VALUES (240, 'Antônio', 9500.00, 'C');
INSERT INTO Vendedor VALUES (720, 'Felipe', 4600.00, 'A');
INSERT INTO Vendedor VALUES (213, 'Jonas', 2300.00, 'A');
INSERT INTO Vendedor VALUES (101, 'João', 2650.00, 'C');
INSERT INTO Vendedor VALUES (310, 'Josias', 870.00, 'B');
INSERT INTO Vendedor VALUES (250, 'Maurício', 2930.00, 'B');

-- inserção dos dados de PEDIDO
INSERT INTO Pedido VALUES (121, 20, 410, 209);
INSERT INTO Pedido VALUES (97, 20, 720, 101);
INSERT INTO Pedido VALUES (101, 15, 720, 101);
INSERT INTO Pedido VALUES (137, 20, 720, 720);
INSERT INTO Pedido VALUES (148, 20, 720, 101);
INSERT INTO Pedido VALUES (189, 15, 870, 213);
INSERT INTO Pedido VALUES (104, 30, 110, 101);
INSERT INTO Pedido VALUES (203, 30, 830, 250);
INSERT INTO Pedido VALUES (98, 20, 410, 209);
INSERT INTO Pedido VALUES (143, 30, 20, 111);
INSERT INTO Pedido VALUES (105, 15, 180, 240);
INSERT INTO Pedido VALUES (111, 20, 260, 240);
INSERT INTO Pedido VALUES (103, 20, 260, 11);
INSERT INTO Pedido VALUES (91, 20, 260, 11);
INSERT INTO Pedido VALUES (138, 20, 260, 11);
INSERT INTO Pedido VALUES (108, 15, 290, 310);
INSERT INTO Pedido VALUES (119, 20, 390, 250);
INSERT INTO Pedido VALUES (127, 10, 410, 11);

-- inserção dos dados de ITEMDOPEDIDO
INSERT INTO ItemPedido VALUES (138, 22, 10, 0.10, NULL);
INSERT INTO ItemPedido VALUES (119, 22, 10, 0.11, NULL);
INSERT INTO ItemPedido VALUES (121, 25, 10, 0.97, 0);
INSERT INTO ItemPedido VALUES (111, 25, 10, 0.97, NULL);
INSERT INTO ItemPedido VALUES (143, 31, 20, 0.80, NULL);
INSERT INTO ItemPedido VALUES (148, 31, 7, 0.82, NULL);
INSERT INTO ItemPedido VALUES (121, 31, 35, 0.87, 0.3);
INSERT INTO ItemPedido VALUES (203, 31, 6, 0.84, NULL);
INSERT INTO ItemPedido VALUES (148, 45, 8, 0.25, NULL);
INSERT INTO ItemPedido VALUES (97, 77, 20, 1.05, 0.1);
INSERT INTO ItemPedido VALUES (103, 53, 37, 1.80, NULL);
INSERT INTO ItemPedido VALUES (119, 53, 43, 1.85, NULL);
INSERT INTO ItemPedido VALUES (101, 31, 9, 0.87, 0);
INSERT INTO ItemPedido VALUES (138, 53, 18, 1.80, NULL);
INSERT INTO ItemPedido VALUES (104, 53, 32, 1.92, NULL);
INSERT INTO ItemPedido VALUES (101, 78, 18, 2.00, 0);
INSERT INTO ItemPedido VALUES (148, 77, 3, 1.05, NULL);
INSERT INTO ItemPedido VALUES (91, 77, 40, 1.10, NULL);
INSERT INTO ItemPedido VALUES (101, 13, 5, 6.18, 0.13);
INSERT INTO ItemPedido VALUES (138, 77, 35, 1.12, NULL);
INSERT INTO ItemPedido VALUES (119, 77, 40, 1.13, NULL);
INSERT INTO ItemPedido VALUES (98, 77, 5, 1.15, 0);
INSERT INTO ItemPedido VALUES (111, 78, 70, 1.98, NULL);
INSERT INTO ItemPedido VALUES (143, 78, 10, 2.00, NULL);
INSERT INTO ItemPedido VALUES (148, 78, 30, 1.93, NULL);
INSERT INTO ItemPedido VALUES (189, 78, 45, 1.98, 0.2);
INSERT INTO ItemPedido VALUES (105, 78, 10, 1.75, NULL);
INSERT INTO ItemPedido VALUES (137, 13, 8, 6.00, 0);
INSERT INTO ItemPedido VALUES (119, 13, 6, 553.00, 0.1);
INSERT INTO ItemPedido VALUES (108, 13, 17, 7.00, 0.25);


--1. Verifica as tabelas criadas com um SELECT simples;
SELECT * FROM Cliente;
SELECT * FROM Vendedor;
SELECT * FROM Pedido;
SELECT * FROM Produto;
SELECT * FROM ItemPedido;

--2. Listar nome dos vendedores sem duplicação;
SELECT DISTINCT vend_nome
FROM Vendedor

--3.Realizado em PDF

--4. Realizar junção das 5 tabelas;
SELECT * FROM Cliente;

SELECT 
    cli.cli_nome, cli.cli_endereco, cli.cli_cidade,
    
    cli.cli_uf, cli.cli_cep, cli.cli_cnpj, cli.cli_ie,
    
    vend.vend_nome, vend.vend_salariofixo, vend.vend_faixacomissao,
    
    ped.ped_prazoentrega,
    
    prod.prod_unidade, prod.prod_descricaoproduto, prod.prod_precounitario,
    
    item.item_quantidade, item.item_precounitario, item.item_desconto

FROM Pedido ped
INNER JOIN Cliente cli ON cli.id_cliente = ped.id_cliente
INNER JOIN Vendedor vend ON vend.id_vendedor = ped.id_vendedor
INNER JOIN ItemPedido item ON item.id_pedido = ped.id_pedido
INNER JOIN Produto prod ON prod.id_produto = item.id_produto;

--5.Realizado em PDF

--6.Quantida total realizado por clientes;
SELECT 
    c.cli_nome AS nome_cliente,
    SUM(item.item_quantidade) AS quantidade_total
FROM Cliente c
JOIN Pedido p ON c.id_cliente = p.id_cliente
JOIN ItemPedido item ON p.id_pedido = item.id_pedido
GROUP BY c.cli_nome;


--7. Media de preços unitarios dos produtos vendidos por cada vendedor;
SELECT vend.vend_nome, 
    ROUND(AVG(item.item_precounitario), 2) AS media_preco_unitario
FROM Vendedor vend
JOIN Pedido ped ON vend.id_vendedor = ped.id_vendedor
JOIN ItemPedido item ON ped.id_pedido = item.id_pedido
GROUP BY vend.vend_nome;


--8.Calcular o valor total dos descontos concedidios em pedidos com prazo de entrega entre 5 e 10 dias;
SELECT 
    COALESCE(SUM(ip.item_desconto), 0) AS total_descontos
FROM Pedido p
JOIN ItemPedido ip ON p.id_pedido = ip.id_pedido
WHERE p.ped_prazoentrega BETWEEN 5 AND 10;

--9. E entre 10 e 20 dias?

SELECT 
    SUM(COALESCE(item.item_desconto, 0)) AS total_descontos
FROM Pedido ped
JOIN ItemPedido item ON ped.id_pedido = item.id_pedido
WHERE ped.ped_prazoentrega BETWEEN 10 AND 20;

--10. Listar produtos com descrição contendo a palavra 'ouro’;
SELECT * FROM Produto 
WHERE prod_descricaoproduto
LIKE '%ouro%';

--11. Qual é o salário máximo e mínimo dos vendedores por faixa de comissão?

SELECT vend_faixacomissao AS faixa_comissao,
    MAX(vend_salariofixo) AS salario_maximo,
    MIN(vend_salariofixo) AS salario_minimo
FROM Vendedor
GROUP BY vend_faixacomissao;

--12. Listar as faixas de comissão por vendedor e seguir as seguintes regras:
--i. Caso a faixa de comissão for "A" informar "Comissão de 28%",
--ii. se a faixa de comissão for "B" informar "Comissão de 20%" e
--iii. se for "C" informar "Comissão de 15%".
--iv. Caso contrário exibir a mensagem "Não existe comissão"
SELECT vend_nome AS nome, vend_faixacomissao AS faixa_comissao,
    CASE vend_faixacomissao
        WHEN 'A' THEN 'Comissão de 28%'  
        WHEN 'B' THEN 'Comissão de 20%'    
        WHEN 'C' THEN 'Comissão de 15%'    
        ELSE 'Não existe comissão'
    END AS mensagem_comissao 
FROM  Vendedor;

--13. Quantos clientes tenho no cadastro de clientes?
select COUNT(*) AS total_clientes
from Cliente;


--14. E quantos vendedores eu tenho?
select COUNT(*) AS total_vendedores
FROM Vendedor; 

--15. listar nome do cliente, cidade e uf e seus respectivos vendedores que moram no estado de São Paulo
--classificados por ordem alfabética de cliente;
SELECT c.cli_nome AS nome_cliente,
    c.cli_cidade AS cidade, c.cli_uf AS uf,
    v.vend_nome AS nome_vendedor
FROM Cliente c
JOIN Pedido p ON c.id_cliente = p.id_cliente
JOIN Vendedor v ON p.id_vendedor = v.id_vendedor
WHERE c.cli_uf = 'SP'
ORDER BY c.cli_nome;

---16. Calcular o preço total do produto (quantidade * preço unitário) menos o desconto. Informar na lista, a
--descrição do produto, o nome do vendedor, a cidade do cliente, a quantidade, o preço unitário e o
--desconto além do total do produto. Classificar a descrição do produto em ordem alfabética;

SELECT prod.prod_descricaoproduto AS descricao_produto,
    vend.vend_nome AS nome_vendedor,cli.cli_cidade AS cidade_cliente,
    item.item_quantidade,item.item_precounitario,
    IFNULL(item.item_desconto, 0) AS desconto,
    ROUND((item.item_quantidade * item.item_precounitario - IFNULL(item.item_desconto, 0)), 2) AS total_produto
FROM ItemPedido item
  JOIN Produto prod ON item.id_produto = prod.id_produto
  JOIN Pedido ped ON item.id_pedido = ped.id_pedido
  JOIN Vendedor vend ON ped.id_vendedor = vend.id_vendedor
  JOIN Cliente cli ON ped.id_cliente = cli.id_cliente
    ORDER BY prod.prod_descricaoproduto ASC;

---17. Listar o total de vendas por vendedor;
	SELECT 
	    v.vend_nome AS nome_vendedor,
	    SUM(item.item_quantidade * (item.item_precounitario - IFNULL(item.item_desconto, 0))) AS total_vendas
	FROM Vendedor v
	JOIN Pedido p ON v.id_vendedor = p.id_vendedor
	JOIN ItemPedido item ON p.id_pedido = item.id_pedido
	GROUP BY v.vend_nome
	ORDER BY total_vendas DESC;


--18. Em relação a questão 15, quem vendeu mais e quem vendeu menos

SELECT v.vend_nome AS nome_vendedor,
    SUM(item.item_quantidade * item.item_precounitario - IFNULL(item.item_desconto, 0)) AS total_vendas
FROM Vendedor v
JOIN Pedido p ON v.id_vendedor = p.id_vendedor
JOIN Cliente c ON p.id_cliente = c.id_cliente
JOIN ItemPedido item ON p.id_pedido = item.id_pedido
WHERE c.cli_uf = 'SP'
GROUP BY v.vend_nome
ORDER BY total_vendas DESC;

--19. Listar o total de vendas por cidade;
SELECT 
    c.cli_cidade AS cidade,
    SUM(item.item_quantidade * (item.item_precounitario - IFNULL(item.item_desconto, 0))) AS total_vendas
FROM Cliente c
JOIN Pedido p ON c.id_cliente = p.id_cliente
JOIN ItemPedido item ON p.id_pedido = item.id_pedido
GROUP BY c.cli_cidade;


--20. Calcular o valor total de descontos concedidos por vendedor
SELECT v.vend_nome AS nome_vendedor,
    SUM(COALESCE(ip.item_desconto, 0)) AS total_descontos
FROM Vendedor v
JOIN Pedido p ON v.id_vendedor = p.id_vendedor
JOIN ItemPedido ip ON p.id_pedido = ip.id_pedido
GROUP BY v.vend_nome
ORDER BY total_descontos DESC;


--21. Calcular a média de preço unitário dos produtos por cidade 
SELECT cli.cli_cidade AS cidade,
    ROUND(AVG(item.item_precounitario), 2) AS media_preco_unitario
FROM Cliente cli
JOIN Pedido ped ON cli.id_cliente = ped.id_cliente
JOIN ItemPedido item ON ped.id_pedido = item.id_pedido
GROUP BY cli.cli_cidade
ORDER BY cli.cli_cidade;


-- 22. Listar os produtos mais vendidos;
SELECT prod.prod_descricaoproduto AS produto,
    SUM(item.item_quantidade) AS total_vendido
FROM ItemPedido item
JOIN Produto prod ON item.id_produto = prod.id_produto
GROUP BY prod.prod_descricaoproduto
ORDER BY total_vendido DESC;

--23. Listar os produtos menos vendidos;
SELECT prod.prod_descricaoproduto AS produto,
    SUM(item.item_quantidade) AS total_vendido
FROM ItemPedido item
JOIN Produto prod ON item.id_produto = prod.id_produto
GROUP BY prod.prod_descricaoproduto
ORDER BY total_vendido ASC;

--24. Calcular o total de vendas por categoria de produto 
SELECT prod.prod_descricaoproduto ,
    SUM(item.item_quantidade * item.item_precounitario) AS total_vendas
FROM Produto prod
JOIN ItemPedido item ON prod.id_produto = item.id_produto
GROUP BY prod.prod_descricaoproduto 
ORDER BY total_vendas DESC; 

