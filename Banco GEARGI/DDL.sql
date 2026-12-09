DROP DATABASE IF EXISTS geargi;

CREATE DATABASE geargi
    CHARACTER SET utf8mb4
    COLLATE utf8mb4_unicode_ci;

USE geargi;

CREATE TABLE funcionario (
    id_funcionario BIGINT       NOT NULL AUTO_INCREMENT,
    nome           VARCHAR(100) NOT NULL,
    cpf            VARCHAR(14)  NOT NULL,
    cargo          VARCHAR(50)  NOT NULL,
    PRIMARY KEY (id_funcionario),
    UNIQUE (cpf)
) ENGINE=InnoDB;

CREATE TABLE cliente (
    id_cliente BIGINT       NOT NULL AUTO_INCREMENT,
    nome       VARCHAR(100) NOT NULL,
    cpf        VARCHAR(14)  NOT NULL,
    telefone   VARCHAR(20),
    email      VARCHAR(100) NOT NULL,
    cnh        VARCHAR(20)  NOT NULL,
    PRIMARY KEY (id_cliente),
    UNIQUE (cpf),
    UNIQUE (email),
    UNIQUE (cnh),
    INDEX idx_cliente_nome (nome)
) ENGINE=InnoDB;

CREATE TABLE categoria (
    id_categoria BIGINT      NOT NULL AUTO_INCREMENT,
    nome         VARCHAR(50) NOT NULL,
    PRIMARY KEY (id_categoria),
    UNIQUE (nome)
) ENGINE=InnoDB;

CREATE TABLE veiculo (
    id_veiculo   BIGINT        NOT NULL AUTO_INCREMENT,
    id_categoria BIGINT        NOT NULL,
    placa        VARCHAR(10)   NOT NULL,
    marca        VARCHAR(50)   NOT NULL,
    modelo       VARCHAR(50)   NOT NULL,
    ano          INT           NOT NULL,
    cor          VARCHAR(30)   NOT NULL,
    valor_diaria DECIMAL(10,2) NOT NULL,
    status       VARCHAR(30)   NOT NULL,
    PRIMARY KEY (id_veiculo),
    UNIQUE (placa),
    INDEX idx_veiculo_categoria (id_categoria),
    INDEX idx_veiculo_status (status),
    INDEX idx_veiculo_marca_modelo (marca, modelo),
    CONSTRAINT fk_veiculo_categoria
        FOREIGN KEY (id_categoria) REFERENCES categoria (id_categoria),
    CONSTRAINT ck_veiculo_valor_diaria CHECK (valor_diaria > 0)
) ENGINE=InnoDB;

CREATE TABLE locacao (
    id_locacao              BIGINT        NOT NULL AUTO_INCREMENT,
    id_funcionario          BIGINT        NOT NULL,
    id_cliente              BIGINT        NOT NULL,
    valor_total             DECIMAL(10,2) NOT NULL,
    data_devolucao_prevista DATE          NOT NULL,
    data_retirada           DATE          NOT NULL,
    status_locacao          VARCHAR(30)   NOT NULL,
    PRIMARY KEY (id_locacao),
    INDEX idx_locacao_funcionario (id_funcionario),
    INDEX idx_locacao_cliente (id_cliente),
    INDEX idx_locacao_status (status_locacao),
    INDEX idx_locacao_periodo (data_retirada, data_devolucao_prevista),
    CONSTRAINT fk_locacao_funcionario
        FOREIGN KEY (id_funcionario) REFERENCES funcionario (id_funcionario),
    CONSTRAINT fk_locacao_cliente
        FOREIGN KEY (id_cliente) REFERENCES cliente (id_cliente),
    CONSTRAINT ck_locacao_datas CHECK (data_devolucao_prevista >= data_retirada),
    CONSTRAINT ck_locacao_valor CHECK (valor_total >= 0)
) ENGINE=InnoDB;

CREATE TABLE locacao_veiculo (
    id_locacao            BIGINT        NOT NULL,
    id_veiculo            BIGINT        NOT NULL,
    data_devolucao_real   DATE,
    km_inicial            BIGINT        NOT NULL,
    km_final              BIGINT,
    valor_diaria_aplicada DECIMAL(10,2) NOT NULL,
    combustivel_inicial   DECIMAL(5,2)  NOT NULL,
    combustivel_final     DECIMAL(5,2),
    PRIMARY KEY (id_locacao, id_veiculo),
    INDEX idx_lv_veiculo (id_veiculo),
    INDEX idx_lv_devolucao_real (data_devolucao_real),
    CONSTRAINT fk_lv_locacao
        FOREIGN KEY (id_locacao) REFERENCES locacao (id_locacao),
    CONSTRAINT fk_lv_veiculo
        FOREIGN KEY (id_veiculo) REFERENCES veiculo (id_veiculo),
    CONSTRAINT ck_lv_km CHECK (km_final IS NULL OR km_final >= km_inicial),
    CONSTRAINT ck_lv_diaria CHECK (valor_diaria_aplicada > 0)
) ENGINE=InnoDB;

CREATE TABLE formapagamento (
    id_forma BIGINT      NOT NULL AUTO_INCREMENT,
    nome     VARCHAR(30) NOT NULL,
    PRIMARY KEY (id_forma),
    UNIQUE (nome)
) ENGINE=InnoDB;

CREATE TABLE pagamento (
    id_pagamento   BIGINT        NOT NULL AUTO_INCREMENT,
    id_locacao     BIGINT        NOT NULL,
    id_forma       BIGINT        NOT NULL,
    valor          DECIMAL(10,2) NOT NULL,
    data_pagamento DATETIME      NOT NULL,
    status         VARCHAR(30)   NOT NULL,
    PRIMARY KEY (id_pagamento),
    INDEX idx_pagamento_locacao (id_locacao),
    INDEX idx_pagamento_forma (id_forma),
    INDEX idx_pagamento_data (data_pagamento),
    INDEX idx_pagamento_status (status),
    CONSTRAINT fk_pagamento_locacao
        FOREIGN KEY (id_locacao) REFERENCES locacao (id_locacao),
    CONSTRAINT fk_pagamento_forma
        FOREIGN KEY (id_forma) REFERENCES formapagamento (id_forma),
    CONSTRAINT ck_pagamento_valor CHECK (valor > 0)
) ENGINE=InnoDB;

CREATE TABLE vistoria (
    id_vistoria    BIGINT       NOT NULL AUTO_INCREMENT,
    id_funcionario BIGINT       NOT NULL,
    id_locacao     BIGINT       NOT NULL,
    id_veiculo     BIGINT       NOT NULL,
    tipo           VARCHAR(20)  NOT NULL,
    data_vistoria  DATETIME     NOT NULL,
    observacoes    VARCHAR(255),
    PRIMARY KEY (id_vistoria),
    UNIQUE (id_locacao, id_veiculo, tipo),
    INDEX idx_vistoria_funcionario (id_funcionario),
    INDEX idx_vistoria_veiculo (id_veiculo),
    INDEX idx_vistoria_data (data_vistoria),
    CONSTRAINT fk_vistoria_funcionario
        FOREIGN KEY (id_funcionario) REFERENCES funcionario (id_funcionario),
    CONSTRAINT fk_vistoria_locacao_veiculo
        FOREIGN KEY (id_locacao, id_veiculo)
        REFERENCES locacao_veiculo (id_locacao, id_veiculo),
    CONSTRAINT ck_vistoria_tipo CHECK (tipo IN ('RETIRADA', 'DEVOLUCAO'))
) ENGINE=InnoDB;

CREATE TABLE avaria (
    id_avaria      BIGINT        NOT NULL AUTO_INCREMENT,
    id_vistoria    BIGINT        NOT NULL,
    descricao      VARCHAR(255)  NOT NULL,
    local_veiculo  VARCHAR(50)   NOT NULL,
    gravidade      VARCHAR(20)   NOT NULL,
    valor_estimado DECIMAL(10,2),
    PRIMARY KEY (id_avaria),
    UNIQUE (id_avaria, id_vistoria),
    INDEX idx_avaria_vistoria (id_vistoria),
    INDEX idx_avaria_gravidade (gravidade),
    CONSTRAINT fk_avaria_vistoria
        FOREIGN KEY (id_vistoria) REFERENCES vistoria (id_vistoria),
    CONSTRAINT ck_avaria_valor CHECK (valor_estimado IS NULL OR valor_estimado >= 0)
) ENGINE=InnoDB;

CREATE TABLE anexo (
    id_anexo        BIGINT       NOT NULL AUTO_INCREMENT,
    id_vistoria     BIGINT       NOT NULL,
    id_avaria       BIGINT,
    tipo_arquivo    VARCHAR(40)  NOT NULL,
    caminho_arquivo VARCHAR(255) NOT NULL,
    data_envio      DATETIME     NOT NULL,
    PRIMARY KEY (id_anexo),
    INDEX idx_anexo_vistoria (id_vistoria),
    INDEX idx_anexo_avaria_vistoria (id_avaria, id_vistoria),
    CONSTRAINT fk_anexo_vistoria
        FOREIGN KEY (id_vistoria) REFERENCES vistoria (id_vistoria),
    CONSTRAINT fk_anexo_avaria_vistoria
        FOREIGN KEY (id_avaria, id_vistoria)
        REFERENCES avaria (id_avaria, id_vistoria)
) ENGINE=InnoDB;