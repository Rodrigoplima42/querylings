CREATE TABLE produtos (id INTEGER PRIMARY KEY, nome TEXT, categoria TEXT, preco REAL, estoque INTEGER);
INSERT INTO produtos VALUES
    (1, 'Caderno', 'papelaria', 18.5, 40),
    (2, 'Caneta', 'papelaria', 2.5, 300),
    (3, 'Mochila', 'acessórios', 120.0, 8),
    (4, 'Estojo', 'acessórios', 25.0, 0),
    (5, 'Garrafa', 'cozinha', 45.0, 15),
    (6, 'Caneca', 'cozinha', 30.0, 22),
    (7, 'Agenda', 'papelaria', 35.0, 0),
    (8, 'Luminária', 'casa', 89.9, 5);

CREATE TABLE clientes (id INTEGER PRIMARY KEY, nome TEXT, cidade TEXT, email TEXT);
INSERT INTO clientes VALUES
    (1, 'Ana', 'Recife', 'ana@exemplo.com'),
    (2, 'Bruno', 'Curitiba', NULL),
    (3, 'Carla', 'Recife', 'carla@exemplo.com'),
    (4, 'Davi', 'Manaus', NULL),
    (5, 'Elisa', 'Belém', 'elisa@exemplo.com'),
    (6, 'Fábio', 'Curitiba', 'fabio@exemplo.com');

-- Davi e Elisa nunca fizeram um pedido.
CREATE TABLE pedidos (id INTEGER PRIMARY KEY, cliente_id INTEGER, data TEXT, status TEXT);
INSERT INTO pedidos VALUES
    (1, 1, '2026-01-10', 'entregue'),
    (2, 3, '2026-01-15', 'entregue'),
    (3, 1, '2026-02-03', 'entregue'),
    (4, 2, '2026-02-20', 'cancelado'),
    (5, 3, '2026-03-05', 'enviado'),
    (6, 6, '2026-03-05', 'pago'),
    (7, 1, '2026-03-22', 'pago');

-- O preço é o do dia da venda, e pode ser diferente do atual. O Estojo nunca foi vendido.
CREATE TABLE itens (pedido_id INTEGER, produto_id INTEGER, quantidade INTEGER, preco REAL);
INSERT INTO itens VALUES
    (1, 1, 2, 18.5),
    (1, 2, 10, 2.5),
    (2, 3, 1, 110.0),
    (3, 5, 1, 45.0),
    (3, 6, 2, 30.0),
    (4, 8, 1, 89.9),
    (5, 2, 20, 2.0),
    (5, 7, 1, 35.0),
    (6, 1, 5, 18.0),
    (7, 6, 1, 30.0),
    (7, 2, 4, 2.5);
