-- Banco de dados da Loja Web
-- Programacao para Web I
-- E-commerce com PostgreSQL

CREATE EXTENSION IF NOT EXISTS pgcrypto;

-- Tabela de usuarios
CREATE TABLE IF NOT EXISTS usuario (
    id SERIAL PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    email VARCHAR(150) NOT NULL UNIQUE,
    senha VARCHAR(255) NOT NULL,
    ativo BOOLEAN NOT NULL DEFAULT TRUE
);

-- Tabela de produtos
CREATE TABLE IF NOT EXISTS produto (
    id SERIAL PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    descricao TEXT NOT NULL,
    preco NUMERIC(10,2) NOT NULL CHECK (preco >= 0),
    ativo BOOLEAN NOT NULL DEFAULT TRUE
);

-- Tabela de pedidos
CREATE TABLE IF NOT EXISTS pedido (
    id SERIAL PRIMARY KEY,
    usuario_id INTEGER NOT NULL,
    data_hora TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    total NUMERIC(12,2) NOT NULL CHECK (total >= 0),

    CONSTRAINT fk_pedido_usuario
        FOREIGN KEY (usuario_id)
        REFERENCES usuario(id)
);

-- Tabela de itens do pedido
CREATE TABLE IF NOT EXISTS pedido_item (
    id SERIAL PRIMARY KEY,
    pedido_id INTEGER NOT NULL,
    produto_id INTEGER NOT NULL,
    quantidade INTEGER NOT NULL CHECK (quantidade > 0),
    preco_unitario NUMERIC(10,2) NOT NULL
        CHECK (preco_unitario >= 0),

    CONSTRAINT fk_item_pedido
        FOREIGN KEY (pedido_id)
        REFERENCES pedido(id),

    CONSTRAINT fk_item_produto
        FOREIGN KEY (produto_id)
        REFERENCES produto(id)
);

-- Usuarios iniciais
INSERT INTO usuario (nome, email, senha, ativo)
VALUES
(
    'Uriel Ribeiro',
    'uriel@ifto.com',
    crypt('ifto', gen_salt('bf')),
    TRUE
),
(
    'Aline Matos',
    'aline@fasec.com',
    crypt('fasec', gen_salt('bf')),
    TRUE
)
ON CONFLICT (email) DO NOTHING;

-- Produtos iniciais
INSERT INTO produto (id, nome, descricao, preco, ativo)
VALUES
(1, 'Notebook', 'Notebook para trabalho e estudos.', 3500.00, TRUE),
(2, 'Mouse', 'Mouse optico USB.', 80.00, TRUE),
(3, 'Teclado Mecânico', 'Teclado mecanico para produtividade.', 250.00, TRUE),
(4, 'Monitor', 'Monitor para estacao de trabalho.', 1200.00, TRUE),
(5, 'Headset', 'Headset para aulas e reunioes.', 180.00, TRUE)
ON CONFLICT (id) DO NOTHING;

-- Ajustar a sequencia dos produtos
SELECT setval(
    pg_get_serial_sequence('produto', 'id'),
    (SELECT MAX(id) FROM produto)
);