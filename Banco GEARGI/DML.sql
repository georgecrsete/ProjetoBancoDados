USE geargi;

INSERT INTO funcionario (nome, cpf, cargo) VALUES
('Carlos Eduardo Lima',  '111.222.333-01', 'Gerente'),
('Mariana Souza',        '111.222.333-02', 'Atendente'),
('Rafael Oliveira',      '111.222.333-03', 'Atendente'),
('Juliana Costa',        '111.222.333-04', 'Vistoriador'),
('Pedro Henrique Alves', '111.222.333-05', 'Vistoriador');


INSERT INTO cliente (nome, cpf, telefone, email, cnh) VALUES
('Ana Beatriz Silva',   '222.333.444-01', '(84) 99911-0001', 'ana.silva@email.com',       '10000000001'),
('Bruno Fernandes',     '222.333.444-02', '(84) 99911-0002', 'bruno.fernandes@email.com', '10000000002'),
('Camila Rodrigues',    '222.333.444-03', '(84) 99911-0003', 'camila.rodrigues@email.com','10000000003'),
('Daniel Pereira',      '222.333.444-04', '(84) 99911-0004', 'daniel.pereira@email.com',  '10000000004'),
('Eduarda Santos',      '222.333.444-05', '(84) 99911-0005', 'eduarda.santos@email.com',  '10000000005'),
('Felipe Araújo',       '222.333.444-06', '(84) 99911-0006', 'felipe.araujo@email.com',   '10000000006'),
('Gabriela Nunes',      '222.333.444-07', '(84) 99911-0007', 'gabriela.nunes@email.com',  '10000000007'),
('Henrique Barbosa',    '222.333.444-08', '(84) 99911-0008', 'henrique.barbosa@email.com','10000000008'),
('Isabela Carvalho',    '222.333.444-09', '(84) 99911-0009', 'isabela.carvalho@email.com','10000000009'),
('João Victor Mendes',  '222.333.444-10', NULL,              'joao.mendes@email.com',     '10000000010');

INSERT INTO categoria (nome) VALUES
('Econômico'),
('Sedan'),
('SUV'),
('Utilitário'),
('Luxo');


INSERT INTO veiculo (id_categoria, placa, marca, modelo, ano, cor, valor_diaria, status) VALUES
(1, 'QFR1A23', 'Fiat',       'Mobi',    2023, 'Branco',   110.00, 'DISPONIVEL'),
(1, 'QGT2B34', 'Chevrolet',  'Onix',    2024, 'Prata',    130.00, 'DISPONIVEL'),
(1, 'QHU3C45', 'Hyundai',    'HB20',    2023, 'Preto',    135.00, 'DISPONIVEL'),
(2, 'QJV4D56', 'Toyota',     'Corolla', 2024, 'Cinza',    220.00, 'ALUGADO'),
(2, 'QKW5E67', 'Honda',      'Civic',   2023, 'Preto',    240.00, 'DISPONIVEL'),
(3, 'QLX6F78', 'Jeep',       'Compass', 2024, 'Branco',   320.00, 'ALUGADO'),
(3, 'QMY7G89', 'Hyundai',    'Creta',   2023, 'Vermelho', 280.00, 'DISPONIVEL'),
(3, 'QNZ8H90', 'Volkswagen', 'T-Cross', 2024, 'Azul',     270.00, 'DISPONIVEL'),
(4, 'QOA9I01', 'Fiat',       'Strada',  2023, 'Prata',    200.00, 'DISPONIVEL'),
(4, 'QPB0J12', 'Toyota',     'Hilux',   2024, 'Preto',    380.00, 'MANUTENCAO');


INSERT INTO formapagamento (nome) VALUES
('Dinheiro'),
('Cartão de Crédito'),
('Cartão de Débito'),
('Pix');


INSERT INTO locacao (id_funcionario, id_cliente, valor_total, data_devolucao_prevista, data_retirada, status_locacao) VALUES
(2, 1,  440.00, '2026-10-05', '2026-10-01', 'FINALIZADA'),
(3, 2, 1540.00, '2026-10-10', '2026-10-03', 'FINALIZADA'),
(2, 3,  960.00, '2026-10-11', '2026-10-08', 'FINALIZADA'),
(3, 4, 1000.00, '2026-10-20', '2026-10-15', 'FINALIZADA'),
(2, 5, 1855.00, '2026-10-29', '2026-10-22', 'FINALIZADA'),
(1, 6,  720.00, '2026-11-08', '2026-11-05', 'FINALIZADA'),
(3, 7, 2660.00, '2026-11-19', '2026-11-12', 'FINALIZADA'),
(2, 1, 1120.00, '2026-11-24', '2026-11-20', 'CANCELADA'),
(2, 8, 1890.00, '2026-12-08', '2026-12-01', 'FINALIZADA'),
(3, 9, 1540.00, '2026-12-14', '2026-12-07', 'EM_ANDAMENTO'),
(1, 2, 1280.00, '2026-12-12', '2026-12-08', 'EM_ANDAMENTO');


INSERT INTO locacao_veiculo
    (id_locacao, id_veiculo, data_devolucao_real, km_inicial, km_final, valor_diaria_aplicada, combustivel_inicial, combustivel_final) VALUES
(1,  1, '2026-10-05', 15200, 15540, 110.00, 100.00,  75.00),
(2,  4, '2026-10-10',  8300,  9150, 220.00, 100.00,  50.00),
(3,  6, '2026-10-12',  5100,  5420, 320.00, 100.00,  60.00),
(4,  9, '2026-10-20', 22000, 22310, 200.00, 100.00,  80.00),
(5,  2, '2026-10-29',  6000,  6780, 130.00, 100.00,  40.00),
(5,  3, '2026-10-29',  9500, 10230, 135.00, 100.00,  45.00),
(6,  5, '2026-11-08', 12000, 12290, 240.00, 100.00,  90.00),
(7, 10, '2026-11-19',  3000,  3980, 380.00, 100.00,  35.00),
(9,  8, '2026-12-08',  7000,  7650, 270.00, 100.00,  55.00),
(10, 4, NULL,          9150,  NULL, 220.00, 100.00,  NULL),
(11, 6, NULL,          5420,  NULL, 320.00, 100.00,  NULL);


INSERT INTO pagamento (id_locacao, id_forma, valor, data_pagamento, status) VALUES
(1,  4,  440.00, '2026-10-01 08:50:00', 'PAGO'),
(2,  2,  770.00, '2026-10-03 09:45:00', 'PAGO'),
(2,  2,  770.00, '2026-10-10 16:30:00', 'PAGO'),
(3,  3,  960.00, '2026-10-12 11:15:00', 'PAGO'),
(4,  1, 1000.00, '2026-10-15 09:00:00', 'PAGO'),
(5,  2, 1855.00, '2026-10-22 08:30:00', 'PAGO'),
(6,  4,  720.00, '2026-11-05 09:50:00', 'PAGO'),
(7,  4, 1330.00, '2026-11-12 08:45:00', 'PAGO'),
(7,  2, 1330.00, '2026-11-19 17:20:00', 'PAGO'),
(8,  4, 1120.00, '2026-11-20 10:00:00', 'ESTORNADO'),
(9,  2, 1890.00, '2026-12-01 09:20:00', 'PAGO'),
(10, 4,  770.00, '2026-12-07 09:50:00', 'PAGO'),
(10, 4,  770.00, '2026-12-14 10:00:00', 'PENDENTE'),
(11, 3, 1280.00, '2026-12-08 08:50:00', 'PAGO');


INSERT INTO vistoria (id_funcionario, id_locacao, id_veiculo, tipo, data_vistoria, observacoes) VALUES
(4, 1,  1, 'RETIRADA',  '2026-10-01 09:00:00', 'Veículo em bom estado.'),
(4, 1,  1, 'DEVOLUCAO', '2026-10-05 17:30:00', 'Sem observações.'),
(5, 2,  4, 'RETIRADA',  '2026-10-03 10:00:00', 'Veículo limpo, sem avarias.'),
(5, 2,  4, 'DEVOLUCAO', '2026-10-10 16:00:00', 'Pequeno risco no para-choque traseiro.'),
(4, 3,  6, 'RETIRADA',  '2026-10-08 08:30:00', 'Veículo em perfeito estado.'),
(4, 3,  6, 'DEVOLUCAO', '2026-10-12 11:00:00', 'Devolvido com um dia de atraso. Arranhão na lateral.'),
(5, 4,  9, 'RETIRADA',  '2026-10-15 09:15:00', 'Riscos antigos na caçamba.'),
(5, 4,  9, 'DEVOLUCAO', '2026-10-20 15:40:00', 'Sem novas avarias.'),
(4, 5,  2, 'RETIRADA',  '2026-10-22 08:00:00', 'Veículo em bom estado.'),
(4, 5,  2, 'DEVOLUCAO', '2026-10-29 18:00:00', 'Sem observações.'),
(4, 5,  3, 'RETIRADA',  '2026-10-22 08:20:00', 'Veículo em bom estado.'),
(4, 5,  3, 'DEVOLUCAO', '2026-10-29 18:10:00', 'Farol dianteiro com trinca.'),
(5, 6,  5, 'RETIRADA',  '2026-11-05 10:00:00', 'Veículo em perfeito estado.'),
(5, 6,  5, 'DEVOLUCAO', '2026-11-08 14:00:00', 'Sem observações.'),
(4, 7, 10, 'RETIRADA',  '2026-11-12 09:00:00', 'Veículo em perfeito estado.'),
(4, 7, 10, 'DEVOLUCAO', '2026-11-19 17:00:00', 'Amassado na porta e pneu danificado.'),
(5, 9,  8, 'RETIRADA',  '2026-12-01 09:30:00', 'Veículo em bom estado.'),
(5, 9,  8, 'DEVOLUCAO', '2026-12-08 16:30:00', 'Sem observações.'),
(4, 10, 4, 'RETIRADA',  '2026-12-07 10:00:00', 'Veículo em bom estado.'),
(5, 11, 6, 'RETIRADA',  '2026-12-08 09:00:00', 'Veículo em bom estado.');


INSERT INTO avaria (id_vistoria, descricao, local_veiculo, gravidade, valor_estimado) VALUES
(4,  'Risco superficial na pintura', 'Para-choque traseiro',      'LEVE',  350.00),
(6,  'Arranhão na lateral',          'Porta dianteira direita',   'LEVE',  280.00),
(12, 'Farol com trinca',             'Farol dianteiro esquerdo',  'MEDIA', 650.00),
(16, 'Amassado profundo',            'Porta traseira esquerda',   'GRAVE', 2800.00),
(16, 'Pneu rasgado',                 'Pneu dianteiro direito',    'MEDIA', 1200.00),
(7,  'Riscos antigos na caçamba',    'Caçamba',                   'LEVE',  NULL);


INSERT INTO anexo (id_vistoria, id_avaria, tipo_arquivo, caminho_arquivo, data_envio) VALUES
(1,  NULL, 'FOTO', '/anexos/vistorias/1/retirada_geral.jpg',        '2026-10-01 09:10:00'),
(4,  1,    'FOTO', '/anexos/vistorias/4/risco_para_choque.jpg',     '2026-10-10 16:10:00'),
(6,  2,    'FOTO', '/anexos/vistorias/6/arranhao_porta.jpg',        '2026-10-12 11:10:00'),
(7,  6,    'FOTO', '/anexos/vistorias/7/riscos_cacamba.jpg',        '2026-10-15 09:25:00'),
(12, 3,    'FOTO', '/anexos/vistorias/12/farol_trincado.jpg',       '2026-10-29 18:20:00'),
(16, 4,    'FOTO', '/anexos/vistorias/16/amassado_porta.jpg',       '2026-11-19 17:10:00'),
(16, 5,    'FOTO', '/anexos/vistorias/16/pneu_rasgado.jpg',         '2026-11-19 17:15:00'),
(16, NULL, 'PDF',  '/anexos/vistorias/16/laudo_vistoria.pdf',       '2026-11-19 17:30:00'),
(19, NULL, 'FOTO', '/anexos/vistorias/19/retirada_geral.jpg',       '2026-12-07 10:10:00');