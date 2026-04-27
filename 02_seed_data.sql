-- ============================================================
-- MARKET BASKET ANALYSIS — Script de Inserção de Dados
-- Simula ~45 transações de supermercado com padrões reais
-- ============================================================

USE market_basket;

-- ------------------------------------------------------------
-- Categorias
-- ------------------------------------------------------------
INSERT INTO categorias (nome_categoria) VALUES
    ('Padaria'),        -- 1
    ('Laticínios'),     -- 2
    ('Bebidas'),        -- 3
    ('Hortifruti'),     -- 4
    ('Mercearia'),      -- 5
    ('Frios e Carnes'), -- 6
    ('Higiene');        -- 7

-- ------------------------------------------------------------
-- Produtos
-- ------------------------------------------------------------
INSERT INTO produtos (nome_produto, preco_unitario, id_categoria) VALUES
    -- Padaria (cat 1)
    ('Pão de Forma',          5.99, 1),   -- 1
    ('Pão Francês (kg)',       9.90, 1),   -- 2
    ('Bolo de Chocolate',     18.50, 1),   -- 3
    -- Laticínios (cat 2)
    ('Manteiga 200g',          8.90, 2),   -- 4
    ('Leite Integral 1L',      5.49, 2),   -- 5
    ('Queijo Muçarela 200g',  14.99, 2),   -- 6
    ('Iogurte Natural 170g',   4.99, 2),   -- 7
    -- Bebidas (cat 3)
    ('Suco de Laranja 1L',     7.50, 3),   -- 8
    ('Café em Pó 500g',       18.90, 3),   -- 9
    ('Refrigerante 2L',        9.99, 3),   -- 10
    ('Cerveja Lata 350ml',     4.50, 3),   -- 11
    -- Hortifruti (cat 4)
    ('Banana Prata (kg)',       5.99, 4),  -- 12
    ('Maçã Gala (kg)',          7.99, 4),  -- 13
    ('Alface Crespa',           3.49, 4), -- 14
    ('Tomate (kg)',              5.99, 4), -- 15
    -- Mercearia (cat 5)
    ('Macarrão Espaguete 500g', 4.29, 5), -- 16
    ('Arroz Agulhinha 5kg',    28.90, 5), -- 17
    ('Feijão Carioca 1kg',     10.99, 5), -- 18
    ('Molho de Tomate 340g',    4.49, 5), -- 19
    ('Azeite de Oliva 500ml',  39.90, 5), -- 20
    -- Frios e Carnes (cat 6)
    ('Presunto Fatiado 200g',  12.90, 6), -- 21
    ('Frango Inteiro (kg)',     14.99, 6), -- 22
    ('Ovo de Galinha (dz)',     14.50, 6), -- 23
    -- Higiene (cat 7)
    ('Shampoo 400ml',           18.90, 7), -- 24
    ('Sabonete Líquido 250ml',   9.90, 7); -- 25

-- ------------------------------------------------------------
-- Vendas + Itens (45 transações)
-- Padrões embutidos propositalmente:
--   Pão de Forma → Manteiga  (frequente)
--   Macarrão     → Molho de Tomate (frequente)
--   Leite        → Café / Banana
--   Cerveja      → Frango / Refrigerante
--   Presunto     → Queijo / Pão de Forma
-- ------------------------------------------------------------

-- Venda 1
INSERT INTO vendas (data_venda, cliente_id, canal) VALUES ('2024-01-05 09:10:00', 1,    'loja_fisica');
INSERT INTO itens_venda (id_venda, id_produto, quantidade, preco_pago) VALUES
    (1, 1,  1, 5.99),   -- Pão de Forma
    (1, 4,  1, 8.90),   -- Manteiga
    (1, 5,  2, 5.49);   -- Leite

-- Venda 2
INSERT INTO vendas (data_venda, cliente_id, canal) VALUES ('2024-01-05 10:25:00', 2,    'loja_fisica');
INSERT INTO itens_venda (id_venda, id_produto, quantidade, preco_pago) VALUES
    (2, 16, 1, 4.29),   -- Macarrão
    (2, 19, 2, 4.49),   -- Molho de Tomate
    (2, 17, 1, 28.90),  -- Arroz
    (2, 18, 1, 10.99);  -- Feijão

-- Venda 3
INSERT INTO vendas (data_venda, cliente_id, canal) VALUES ('2024-01-06 08:05:00', NULL, 'loja_fisica');
INSERT INTO itens_venda (id_venda, id_produto, quantidade, preco_pago) VALUES
    (3, 1,  1, 5.99),   -- Pão de Forma
    (3, 4,  1, 8.90),   -- Manteiga
    (3, 9,  1, 18.90);  -- Café

-- Venda 4
INSERT INTO vendas (data_venda, cliente_id, canal) VALUES ('2024-01-06 11:40:00', 3,    'loja_fisica');
INSERT INTO itens_venda (id_venda, id_produto, quantidade, preco_pago) VALUES
    (4, 11, 6, 4.50),   -- Cerveja
    (4, 22, 2, 14.99),  -- Frango
    (4, 10, 2, 9.99);   -- Refrigerante

-- Venda 5
INSERT INTO vendas (data_venda, cliente_id, canal) VALUES ('2024-01-07 09:50:00', 4,    'app_mobile');
INSERT INTO itens_venda (id_venda, id_produto, quantidade, preco_pago) VALUES
    (5, 21, 1, 12.90),  -- Presunto
    (5, 6,  1, 14.99),  -- Queijo
    (5, 1,  1, 5.99);   -- Pão de Forma

-- Venda 6
INSERT INTO vendas (data_venda, cliente_id, canal) VALUES ('2024-01-08 14:00:00', 5,    'loja_fisica');
INSERT INTO itens_venda (id_venda, id_produto, quantidade, preco_pago) VALUES
    (6, 5,  1, 5.49),   -- Leite
    (6, 9,  1, 18.90),  -- Café
    (6, 12, 1, 5.99);   -- Banana

-- Venda 7
INSERT INTO vendas (data_venda, cliente_id, canal) VALUES ('2024-01-09 16:30:00', 6,    'loja_fisica');
INSERT INTO itens_venda (id_venda, id_produto, quantidade, preco_pago) VALUES
    (7, 16, 2, 4.29),   -- Macarrão
    (7, 19, 2, 4.49),   -- Molho de Tomate
    (7, 15, 1, 5.99);   -- Tomate

-- Venda 8
INSERT INTO vendas (data_venda, cliente_id, canal) VALUES ('2024-01-10 10:00:00', NULL, 'loja_fisica');
INSERT INTO itens_venda (id_venda, id_produto, quantidade, preco_pago) VALUES
    (8, 1,  1, 5.99),   -- Pão de Forma
    (8, 4,  1, 8.90),   -- Manteiga
    (8, 7,  2, 4.99);   -- Iogurte

-- Venda 9
INSERT INTO vendas (data_venda, cliente_id, canal) VALUES ('2024-01-11 08:20:00', 7,    'app_mobile');
INSERT INTO itens_venda (id_venda, id_produto, quantidade, preco_pago) VALUES
    (9, 11, 4, 4.50),   -- Cerveja
    (9, 10, 1, 9.99),   -- Refrigerante
    (9, 22, 1, 14.99),  -- Frango
    (9, 14, 1, 3.49);   -- Alface

-- Venda 10
INSERT INTO vendas (data_venda, cliente_id, canal) VALUES ('2024-01-12 11:10:00', 8,    'loja_fisica');
INSERT INTO itens_venda (id_venda, id_produto, quantidade, preco_pago) VALUES
    (10, 17, 1, 28.90), -- Arroz
    (10, 18, 1, 10.99), -- Feijão
    (10, 23, 1, 14.50); -- Ovo

-- Venda 11
INSERT INTO vendas (data_venda, cliente_id, canal) VALUES ('2024-01-13 09:00:00', 9,    'loja_fisica');
INSERT INTO itens_venda (id_venda, id_produto, quantidade, preco_pago) VALUES
    (11, 21, 1, 12.90), -- Presunto
    (11, 6,  1, 14.99), -- Queijo
    (11, 1,  2, 5.99),  -- Pão de Forma
    (11, 4,  1, 8.90);  -- Manteiga

-- Venda 12
INSERT INTO vendas (data_venda, cliente_id, canal) VALUES ('2024-01-14 15:45:00', 10,   'loja_fisica');
INSERT INTO itens_venda (id_venda, id_produto, quantidade, preco_pago) VALUES
    (12, 5,  2, 5.49),  -- Leite
    (12, 9,  1, 18.90), -- Café
    (12, 1,  1, 5.99);  -- Pão de Forma

-- Venda 13
INSERT INTO vendas (data_venda, cliente_id, canal) VALUES ('2024-01-15 10:30:00', 1,    'loja_fisica');
INSERT INTO itens_venda (id_venda, id_produto, quantidade, preco_pago) VALUES
    (13, 16, 1, 4.29),  -- Macarrão
    (13, 19, 1, 4.49),  -- Molho de Tomate
    (13, 20, 1, 39.90); -- Azeite

-- Venda 14
INSERT INTO vendas (data_venda, cliente_id, canal) VALUES ('2024-01-16 08:55:00', NULL, 'loja_fisica');
INSERT INTO itens_venda (id_venda, id_produto, quantidade, preco_pago) VALUES
    (14, 12, 1, 5.99),  -- Banana
    (14, 13, 1, 7.99),  -- Maçã
    (14, 7,  1, 4.99),  -- Iogurte
    (14, 5,  1, 5.49);  -- Leite

-- Venda 15
INSERT INTO vendas (data_venda, cliente_id, canal) VALUES ('2024-01-17 17:00:00', 4,    'app_mobile');
INSERT INTO itens_venda (id_venda, id_produto, quantidade, preco_pago) VALUES
    (15, 11, 6, 4.50),  -- Cerveja
    (15, 22, 2, 14.99), -- Frango
    (15, 14, 1, 3.49),  -- Alface
    (15, 15, 1, 5.99);  -- Tomate

-- Venda 16
INSERT INTO vendas (data_venda, cliente_id, canal) VALUES ('2024-01-18 09:15:00', 11,   'loja_fisica');
INSERT INTO itens_venda (id_venda, id_produto, quantidade, preco_pago) VALUES
    (16, 1,  1, 5.99),  -- Pão de Forma
    (16, 4,  1, 8.90),  -- Manteiga
    (16, 9,  1, 18.90), -- Café
    (16, 5,  1, 5.49);  -- Leite

-- Venda 17
INSERT INTO vendas (data_venda, cliente_id, canal) VALUES ('2024-01-19 12:00:00', 12,   'loja_fisica');
INSERT INTO itens_venda (id_venda, id_produto, quantidade, preco_pago) VALUES
    (17, 17, 1, 28.90), -- Arroz
    (17, 18, 1, 10.99), -- Feijão
    (17, 22, 1, 14.99), -- Frango
    (17, 23, 1, 14.50); -- Ovo

-- Venda 18
INSERT INTO vendas (data_venda, cliente_id, canal) VALUES ('2024-01-20 14:30:00', 3,    'loja_fisica');
INSERT INTO itens_venda (id_venda, id_produto, quantidade, preco_pago) VALUES
    (18, 21, 1, 12.90), -- Presunto
    (18, 6,  1, 14.99), -- Queijo
    (18, 2,  1, 9.90);  -- Pão Francês

-- Venda 19
INSERT INTO vendas (data_venda, cliente_id, canal) VALUES ('2024-01-21 11:00:00', 5,    'app_mobile');
INSERT INTO itens_venda (id_venda, id_produto, quantidade, preco_pago) VALUES
    (19, 16, 1, 4.29),  -- Macarrão
    (19, 19, 2, 4.49),  -- Molho de Tomate
    (19, 15, 1, 5.99),  -- Tomate
    (19, 17, 1, 28.90); -- Arroz

-- Venda 20
INSERT INTO vendas (data_venda, cliente_id, canal) VALUES ('2024-01-22 08:45:00', NULL, 'loja_fisica');
INSERT INTO itens_venda (id_venda, id_produto, quantidade, preco_pago) VALUES
    (20, 5,  1, 5.49),  -- Leite
    (20, 12, 2, 5.99),  -- Banana
    (20, 9,  1, 18.90); -- Café

-- Venda 21
INSERT INTO vendas (data_venda, cliente_id, canal) VALUES ('2024-01-23 10:00:00', 6,    'loja_fisica');
INSERT INTO itens_venda (id_venda, id_produto, quantidade, preco_pago) VALUES
    (21, 1,  1, 5.99),  -- Pão de Forma
    (21, 4,  1, 8.90),  -- Manteiga
    (21, 21, 1, 12.90), -- Presunto
    (21, 6,  1, 14.99); -- Queijo

-- Venda 22
INSERT INTO vendas (data_venda, cliente_id, canal) VALUES ('2024-01-24 13:20:00', 7,    'loja_fisica');
INSERT INTO itens_venda (id_venda, id_produto, quantidade, preco_pago) VALUES
    (22, 11, 4, 4.50),  -- Cerveja
    (22, 10, 2, 9.99),  -- Refrigerante
    (22, 22, 1, 14.99); -- Frango

-- Venda 23
INSERT INTO vendas (data_venda, cliente_id, canal) VALUES ('2024-01-25 09:30:00', 8,    'app_mobile');
INSERT INTO itens_venda (id_venda, id_produto, quantidade, preco_pago) VALUES
    (23, 24, 1, 18.90), -- Shampoo
    (23, 25, 2, 9.90),  -- Sabonete
    (23, 5,  1, 5.49);  -- Leite

-- Venda 24
INSERT INTO vendas (data_venda, cliente_id, canal) VALUES ('2024-01-26 10:10:00', 9,    'loja_fisica');
INSERT INTO itens_venda (id_venda, id_produto, quantidade, preco_pago) VALUES
    (24, 16, 1, 4.29),  -- Macarrão
    (24, 19, 1, 4.49),  -- Molho de Tomate
    (24, 6,  1, 14.99), -- Queijo
    (24, 1,  1, 5.99);  -- Pão de Forma

-- Venda 25
INSERT INTO vendas (data_venda, cliente_id, canal) VALUES ('2024-01-27 15:00:00', 10,   'loja_fisica');
INSERT INTO itens_venda (id_venda, id_produto, quantidade, preco_pago) VALUES
    (25, 17, 1, 28.90), -- Arroz
    (25, 18, 1, 10.99), -- Feijão
    (25, 19, 1, 4.49),  -- Molho de Tomate
    (25, 16, 2, 4.29);  -- Macarrão

-- Venda 26
INSERT INTO vendas (data_venda, cliente_id, canal) VALUES ('2024-01-28 08:00:00', NULL, 'loja_fisica');
INSERT INTO itens_venda (id_venda, id_produto, quantidade, preco_pago) VALUES
    (26, 1,  2, 5.99),  -- Pão de Forma
    (26, 4,  1, 8.90),  -- Manteiga
    (26, 5,  2, 5.49),  -- Leite
    (26, 9,  1, 18.90); -- Café

-- Venda 27
INSERT INTO vendas (data_venda, cliente_id, canal) VALUES ('2024-01-29 11:45:00', 2,    'loja_fisica');
INSERT INTO itens_venda (id_venda, id_produto, quantidade, preco_pago) VALUES
    (27, 22, 1, 14.99), -- Frango
    (27, 23, 1, 14.50), -- Ovo
    (27, 17, 1, 28.90), -- Arroz
    (27, 14, 1, 3.49);  -- Alface

-- Venda 28
INSERT INTO vendas (data_venda, cliente_id, canal) VALUES ('2024-01-30 14:10:00', 11,   'app_mobile');
INSERT INTO itens_venda (id_venda, id_produto, quantidade, preco_pago) VALUES
    (28, 21, 1, 12.90), -- Presunto
    (28, 6,  1, 14.99), -- Queijo
    (28, 1,  1, 5.99),  -- Pão de Forma
    (28, 4,  1, 8.90);  -- Manteiga

-- Venda 29
INSERT INTO vendas (data_venda, cliente_id, canal) VALUES ('2024-02-01 09:00:00', 12,   'loja_fisica');
INSERT INTO itens_venda (id_venda, id_produto, quantidade, preco_pago) VALUES
    (29, 11, 8, 4.50),  -- Cerveja
    (29, 10, 2, 9.99),  -- Refrigerante
    (29, 22, 2, 14.99), -- Frango
    (29, 15, 1, 5.99);  -- Tomate

-- Venda 30
INSERT INTO vendas (data_venda, cliente_id, canal) VALUES ('2024-02-02 10:30:00', 1,    'loja_fisica');
INSERT INTO itens_venda (id_venda, id_produto, quantidade, preco_pago) VALUES
    (30, 5,  1, 5.49),  -- Leite
    (30, 9,  1, 18.90), -- Café
    (30, 12, 1, 5.99),  -- Banana
    (30, 7,  2, 4.99);  -- Iogurte

-- Venda 31
INSERT INTO vendas (data_venda, cliente_id, canal) VALUES ('2024-02-03 12:00:00', 3,    'loja_fisica');
INSERT INTO itens_venda (id_venda, id_produto, quantidade, preco_pago) VALUES
    (31, 16, 1, 4.29),  -- Macarrão
    (31, 19, 2, 4.49),  -- Molho de Tomate
    (31, 20, 1, 39.90), -- Azeite
    (31, 15, 1, 5.99);  -- Tomate

-- Venda 32
INSERT INTO vendas (data_venda, cliente_id, canal) VALUES ('2024-02-04 08:15:00', NULL, 'loja_fisica');
INSERT INTO itens_venda (id_venda, id_produto, quantidade, preco_pago) VALUES
    (32, 1,  1, 5.99),  -- Pão de Forma
    (32, 4,  1, 8.90),  -- Manteiga
    (32, 23, 1, 14.50); -- Ovo

-- Venda 33
INSERT INTO vendas (data_venda, cliente_id, canal) VALUES ('2024-02-05 13:00:00', 5,    'app_mobile');
INSERT INTO itens_venda (id_venda, id_produto, quantidade, preco_pago) VALUES
    (33, 17, 1, 28.90), -- Arroz
    (33, 18, 1, 10.99), -- Feijão
    (33, 23, 1, 14.50), -- Ovo
    (33, 22, 1, 14.99); -- Frango

-- Venda 34
INSERT INTO vendas (data_venda, cliente_id, canal) VALUES ('2024-02-06 09:40:00', 6,    'loja_fisica');
INSERT INTO itens_venda (id_venda, id_produto, quantidade, preco_pago) VALUES
    (34, 24, 1, 18.90), -- Shampoo
    (34, 25, 1, 9.90),  -- Sabonete
    (34, 1,  1, 5.99),  -- Pão de Forma
    (34, 4,  1, 8.90);  -- Manteiga

-- Venda 35
INSERT INTO vendas (data_venda, cliente_id, canal) VALUES ('2024-02-07 11:20:00', 7,    'loja_fisica');
INSERT INTO itens_venda (id_venda, id_produto, quantidade, preco_pago) VALUES
    (35, 11, 6, 4.50),  -- Cerveja
    (35, 22, 1, 14.99), -- Frango
    (35, 10, 1, 9.99);  -- Refrigerante

-- Venda 36
INSERT INTO vendas (data_venda, cliente_id, canal) VALUES ('2024-02-08 16:00:00', 8,    'loja_fisica');
INSERT INTO itens_venda (id_venda, id_produto, quantidade, preco_pago) VALUES
    (36, 21, 1, 12.90), -- Presunto
    (36, 6,  2, 14.99), -- Queijo
    (36, 2,  1, 9.90),  -- Pão Francês
    (36, 4,  1, 8.90);  -- Manteiga

-- Venda 37
INSERT INTO vendas (data_venda, cliente_id, canal) VALUES ('2024-02-09 10:05:00', 9,    'app_mobile');
INSERT INTO itens_venda (id_venda, id_produto, quantidade, preco_pago) VALUES
    (37, 5,  2, 5.49),  -- Leite
    (37, 9,  1, 18.90), -- Café
    (37, 12, 1, 5.99),  -- Banana
    (37, 1,  1, 5.99);  -- Pão de Forma

-- Venda 38
INSERT INTO vendas (data_venda, cliente_id, canal) VALUES ('2024-02-10 14:50:00', 10,   'loja_fisica');
INSERT INTO itens_venda (id_venda, id_produto, quantidade, preco_pago) VALUES
    (38, 16, 2, 4.29),  -- Macarrão
    (38, 19, 2, 4.49),  -- Molho de Tomate
    (38, 17, 1, 28.90); -- Arroz

-- Venda 39
INSERT INTO vendas (data_venda, cliente_id, canal) VALUES ('2024-02-11 08:30:00', 11,   'loja_fisica');
INSERT INTO itens_venda (id_venda, id_produto, quantidade, preco_pago) VALUES
    (39, 1,  1, 5.99),  -- Pão de Forma
    (39, 4,  1, 8.90),  -- Manteiga
    (39, 21, 1, 12.90), -- Presunto
    (39, 5,  1, 5.49);  -- Leite

-- Venda 40
INSERT INTO vendas (data_venda, cliente_id, canal) VALUES ('2024-02-12 12:15:00', NULL, 'loja_fisica');
INSERT INTO itens_venda (id_venda, id_produto, quantidade, preco_pago) VALUES
    (40, 11, 4, 4.50),  -- Cerveja
    (40, 10, 1, 9.99),  -- Refrigerante
    (40, 22, 1, 14.99), -- Frango
    (40, 23, 1, 14.50); -- Ovo

-- Venda 41
INSERT INTO vendas (data_venda, cliente_id, canal) VALUES ('2024-02-13 09:50:00', 12,   'app_mobile');
INSERT INTO itens_venda (id_venda, id_produto, quantidade, preco_pago) VALUES
    (41, 3,  1, 18.50), -- Bolo de Chocolate
    (41, 5,  1, 5.49),  -- Leite
    (41, 9,  1, 18.90); -- Café

-- Venda 42
INSERT INTO vendas (data_venda, cliente_id, canal) VALUES ('2024-02-14 11:00:00', 2,    'loja_fisica');
INSERT INTO itens_venda (id_venda, id_produto, quantidade, preco_pago) VALUES
    (42, 1,  1, 5.99),  -- Pão de Forma
    (42, 4,  1, 8.90),  -- Manteiga
    (42, 6,  1, 14.99), -- Queijo
    (42, 9,  1, 18.90); -- Café

-- Venda 43
INSERT INTO vendas (data_venda, cliente_id, canal) VALUES ('2024-02-15 13:30:00', 3,    'loja_fisica');
INSERT INTO itens_venda (id_venda, id_produto, quantidade, preco_pago) VALUES
    (43, 16, 1, 4.29),  -- Macarrão
    (43, 19, 1, 4.49),  -- Molho de Tomate
    (43, 18, 1, 10.99), -- Feijão
    (43, 14, 1, 3.49);  -- Alface

-- Venda 44
INSERT INTO vendas (data_venda, cliente_id, canal) VALUES ('2024-02-16 09:00:00', 4,    'loja_fisica');
INSERT INTO itens_venda (id_venda, id_produto, quantidade, preco_pago) VALUES
    (44, 5,  1, 5.49),  -- Leite
    (44, 12, 1, 5.99),  -- Banana
    (44, 7,  1, 4.99),  -- Iogurte
    (44, 9,  1, 18.90); -- Café

-- Venda 45
INSERT INTO vendas (data_venda, cliente_id, canal) VALUES ('2024-02-17 10:20:00', 5,    'loja_fisica');
INSERT INTO itens_venda (id_venda, id_produto, quantidade, preco_pago) VALUES
    (45, 21, 1, 12.90), -- Presunto
    (45, 6,  1, 14.99), -- Queijo
    (45, 1,  1, 5.99),  -- Pão de Forma
    (45, 4,  1, 8.90);  -- Manteiga
