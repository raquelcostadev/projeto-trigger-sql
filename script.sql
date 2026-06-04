
CREATE DATABASE ecommerce_db;
USE ecommerce_db;


CREATE TABLE produtos (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    preco DECIMAL(10, 2) NOT NULL,
    estoque INT NOT NULL
);


CREATE TABLE historico_precos (
    id INT AUTO_INCREMENT PRIMARY KEY,
    produto_id INT,
    preco_antigo DECIMAL(10, 2),
    preco_novo DECIMAL(10, 2),
    data_alteracao TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (produto_id) REFERENCES produtos(id) ON DELETE CASCADE
);


DELIMITER $$

CREATE TRIGGER tg_log_alteracao_preco
AFTER UPDATE ON produtos
FOR EACH ROW
BEGIN
    
    IF OLD.preco <> NEW.preco THEN
        INSERT INTO historico_precos (produto_id, preco_antigo, preco_novo)
        VALUES (OLD.id, OLD.preco, NEW.preco);
    END IF;
END$$

DELIMITER ;




INSERT INTO produtos (nome, preco, estoque) VALUES ('Teclado Mecânico', 250.00, 15);


UPDATE produtos SET preco = 229.90 WHERE id = 1;


SELECT * FROM historico_precos;