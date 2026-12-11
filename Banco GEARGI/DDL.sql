drop database if exists geargi;

create database geargi
    character set utf8mb4
    collate utf8mb4_unicode_ci;

use geargi;

create table funcionario (
    id_funcionario bigint       not null auto_increment,
    nome           varchar(100) not null,
    cpf            varchar(14)  not null,
    cargo          varchar(50)  not null,
    primary key (id_funcionario),
    unique (cpf)
) engine=InnoDB;

create table cliente (
    id_cliente bigint       not null auto_increment,
    nome       varchar(100) not null,
    cpf        varchar(14)  not null,
    telefone   varchar(20),
    email      varchar(100) not null,
    cnh        varchar(20)  not null,
    primary key (id_cliente),
    unique (cpf),
    unique (email),
    unique (cnh),
    index idx_cliente_nome (nome)
) engine=InnoDB;

create table categoria (
    id_categoria bigint      not null auto_increment,
    nome         varchar(50) not null,
    primary key (id_categoria),
    unique (nome)
) engine=InnoDB;

create table veiculo (
    id_veiculo   bigint        not null auto_increment,
    id_categoria bigint        not null,
    placa        varchar(10)   not null,
    marca        varchar(50)   not null,
    modelo       varchar(50)   not null,
    ano          int           not null,
    cor          varchar(30)   not null,
    valor_diaria decimal(10,2) not null,
    status       varchar(30)   not null,
    primary key (id_veiculo),
    unique (placa),
    index idx_veiculo_categoria (id_categoria),
    index idx_veiculo_status (status),
    index idx_veiculo_marca_modelo (marca, modelo),
    constraint fk_veiculo_categoria
        foreign key (id_categoria) references categoria (id_categoria),
    constraint ck_veiculo_valor_diaria check (valor_diaria > 0),
    constraint ck_veiculo_status check (status in ('DISPONIVEL', 'ALUGADO', 'MANUTENCAO')),
    constraint ck_veiculo_ano check (ano between 1980 and 2100)
) engine=InnoDB;

create table locacao (
    id_locacao              bigint        not null auto_increment,
    id_funcionario          bigint        not null,
    id_cliente              bigint        not null,
    valor_total             decimal(10,2) not null,
    data_devolucao_prevista date          not null,
    data_retirada           date          not null,
    status_locacao          varchar(30)   not null,
    primary key (id_locacao),
    index idx_locacao_funcionario (id_funcionario),
    index idx_locacao_cliente (id_cliente),
    index idx_locacao_status (status_locacao),
    index idx_locacao_periodo (data_retirada, data_devolucao_prevista),
    constraint fk_locacao_funcionario
        foreign key (id_funcionario) references funcionario (id_funcionario),
    constraint fk_locacao_cliente
        foreign key (id_cliente) references cliente (id_cliente),
    constraint ck_locacao_datas check (data_devolucao_prevista >= data_retirada),
    constraint ck_locacao_valor check (valor_total >= 0),
    constraint ck_locacao_status check (status_locacao in ('EM_ANDAMENTO', 'FINALIZADA', 'ATRASADA', 'CANCELADA'))
) engine=InnoDB;

create table locacao_veiculo (
    id_locacao            bigint        not null,
    id_veiculo            bigint        not null,
    data_devolucao_real   date,
    km_inicial            bigint        not null,
    km_final              bigint,
    valor_diaria_aplicada decimal(10,2) not null,
    combustivel_inicial   decimal(5,2)  not null,
    combustivel_final     decimal(5,2),
    primary key (id_locacao, id_veiculo),
    index idx_lv_veiculo (id_veiculo),
    index idx_lv_devolucao_real (data_devolucao_real),
    constraint fk_lv_locacao
        foreign key (id_locacao) references locacao (id_locacao),
    constraint fk_lv_veiculo
        foreign key (id_veiculo) references veiculo (id_veiculo),
    constraint ck_lv_km check (km_final is null or km_final >= km_inicial),
    constraint ck_lv_diaria check (valor_diaria_aplicada > 0),
    constraint ck_lv_km_inicial check (km_inicial >= 0),
    constraint ck_lv_combustivel check (combustivel_inicial between 0 and 100
                                    and combustivel_final between 0 and 100)
) engine=InnoDB;

create table formapagamento (
    id_forma bigint      not null auto_increment,
    nome     varchar(30) not null,
    primary key (id_forma),
    unique (nome)
) engine=InnoDB;

create table pagamento (
    id_pagamento   bigint        not null auto_increment,
    id_locacao     bigint        not null,
    id_forma       bigint        not null,
    valor          decimal(10,2) not null,
    data_pagamento datetime      not null,
    status         varchar(30)   not null,
    primary key (id_pagamento),
    index idx_pagamento_locacao (id_locacao),
    index idx_pagamento_forma (id_forma),
    index idx_pagamento_data (data_pagamento),
    index idx_pagamento_status (status),
    constraint fk_pagamento_locacao
        foreign key (id_locacao) references locacao (id_locacao),
    constraint fk_pagamento_forma
        foreign key (id_forma) references formapagamento (id_forma),
    constraint ck_pagamento_valor check (valor > 0),
    constraint ck_pagamento_status check (status in ('PENDENTE', 'PAGO', 'CANCELADO', 'ESTORNADO'))
) engine=InnoDB;

create table vistoria (
    id_vistoria    bigint       not null auto_increment,
    id_funcionario bigint       not null,
    id_locacao     bigint       not null,
    id_veiculo     bigint       not null,
    tipo           varchar(20)  not null,
    data_vistoria  datetime     not null,
    observacoes    varchar(255),
    primary key (id_vistoria),
    unique (id_locacao, id_veiculo, tipo),
    index idx_vistoria_funcionario (id_funcionario),
    index idx_vistoria_veiculo (id_veiculo),
    index idx_vistoria_data (data_vistoria),
    constraint fk_vistoria_funcionario
        foreign key (id_funcionario) references funcionario (id_funcionario),
    constraint fk_vistoria_locacao_veiculo
        foreign key (id_locacao, id_veiculo)
        references locacao_veiculo (id_locacao, id_veiculo),
    constraint ck_vistoria_tipo check (tipo in ('RETIRADA', 'DEVOLUCAO'))
) engine=InnoDB;

create table avaria (
    id_avaria      bigint        not null auto_increment,
    id_vistoria    bigint        not null,
    descricao      varchar(255)  not null,
    local_veiculo  varchar(50)   not null,
    gravidade      varchar(20)   not null,
    valor_estimado decimal(10,2),
    primary key (id_avaria),
    unique (id_avaria, id_vistoria),
    index idx_avaria_vistoria (id_vistoria),
    index idx_avaria_gravidade (gravidade),
    constraint fk_avaria_vistoria
        foreign key (id_vistoria) references vistoria (id_vistoria),
    constraint ck_avaria_valor check (valor_estimado is null or valor_estimado >= 0),
    constraint ck_avaria_gravidade check (gravidade in ('LEVE', 'MEDIA', 'GRAVE'))
) engine=InnoDB;

create table anexo (
    id_anexo        bigint       not null auto_increment,
    id_vistoria     bigint       not null,
    id_avaria       bigint,
    tipo_arquivo    varchar(40)  not null,
    caminho_arquivo varchar(255) not null,
    data_envio      datetime     not null,
    primary key (id_anexo),
    index idx_anexo_vistoria (id_vistoria),
    index idx_anexo_avaria_vistoria (id_avaria, id_vistoria),
    constraint fk_anexo_vistoria
        foreign key (id_vistoria) references vistoria (id_vistoria),
    constraint fk_anexo_avaria_vistoria
        foreign key (id_avaria, id_vistoria)
        references avaria (id_avaria, id_vistoria)
) engine=InnoDB;