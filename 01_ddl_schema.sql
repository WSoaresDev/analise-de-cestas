-- ============================================================
-- MARKET BASKET ANALYSIS — DDL Script
-- Banco: MySQL 8.0+
-- ============================================================

CREATE DATABASE IF NOT EXISTS market_basket
    CHARACTER SET utf8mb4
    COLLATE utf8mb4_unicode_ci;

USE market_basket;

-- ------------------------------------------------------------
-- Tabela: categorias
-- ------------------------------------------------------------
CREATE TABLE IF NOT EXISTS categorias (
    id_categoria   INT          NOT NULL AUTO_INCREMENT,
    nome_categoria VARCHAR(60)  NOT NULL,
    PRIMARY KEY (id_categoria)
) ENGINE=InnoDB;

-- ------------------------------------------------------------
-- Tabela: produtos
-- ------------------------------------------------------------
CREATE TABLE IF NOT EXISTS produtos (
    id_produto    INT           NOT NULL AUTO_INCREMENT,
    nome_produto  VARCHAR(100)  NOT NULL,
    preco_unitario DECIMAL(10,2) NOT NULL,
    id_categoria  INT           NOT NULL,
    PRIMARY KEY (id_produto),
    CONSTRAINT fk_produto_categoria
        FOREIGN KEY (id_categoria)
        REFERENCES categorias (id_categoria)
        ON DELETE RESTRICT
        ON UPDATE CASCADE
) ENGINE=InnoDB;

-- ------------------------------------------------------------
-- Tabela: vendas  (cabeçalho da transação / cesta)
-- ------------------------------------------------------------
CREATE TABLE IF NOT EXISTS vendas (
    id_venda      INT          NOT NULL AUTO_INCREMENT,
    data_venda    DATETIME     NOT NULL DEFAULT CURRENT_TIMESTAMP,
    cliente_id    INT          NULL,          -- nullable: compra anônima
    canal         VARCHAR(30)  NOT NULL DEFAULT 'loja_fisica',
    PRIMARY KEY (id_venda)
) ENGINE=InnoDB;

-- ------------------------------------------------------------
-- Tabela: itens_venda  (linhas da cesta)
-- ------------------------------------------------------------
CREATE TABLE IF NOT EXISTS itens_venda (
    id_item       INT           NOT NULL AUTO_INCREMENT,
    id_venda      INT           NOT NULL,
    id_produto    INT           NOT NULL,
    quantidade    INT           NOT NULL DEFAULT 1,
    preco_pago    DECIMAL(10,2) NOT NULL,
    PRIMARY KEY (id_item),
    CONSTRAINT fk_item_venda
        FOREIGN KEY (id_venda)
        REFERENCES vendas (id_venda)
        ON DELETE CASCADE
        ON UPDATE CASCADE,
    CONSTRAINT fk_item_produto
        FOREIGN KEY (id_produto)
        REFERENCES produtos (id_produto)
        ON DELETE RESTRICT
        ON UPDATE CASCADE
) ENGINE=InnoDB;

-- Índices auxiliares para acelerar as queries de análise
CREATE INDEX idx_itens_venda_id   ON itens_venda (id_venda);
CREATE INDEX idx_itens_produto_id ON itens_venda (id_produto);
