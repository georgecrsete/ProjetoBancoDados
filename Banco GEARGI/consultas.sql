USE geargi;


-- 1. CONSULTAS


-- 1) Quais são todas as informações de todos os clientes?
SELECT * FROM cliente;

-- 2) Quais são o nome, o e-mail e o telefone dos clientes, em ordem alfabética?
SELECT nome, email, telefone
FROM cliente
ORDER BY nome;

-- 3) Quais clientes têm o nome começando com a letra "B"?
SELECT nome, email
FROM cliente
WHERE nome LIKE 'B%';

-- 4) Quais veículos estão disponíveis, do mais barato para o mais caro?
SELECT placa, marca, modelo, valor_diaria
FROM veiculo
WHERE status = 'DISPONIVEL'
ORDER BY valor_diaria;

-- 5) Quais veículos têm diária de pelo menos R$ 250,00, do mais caro para o mais barato?
SELECT marca, modelo, valor_diaria
FROM veiculo
WHERE valor_diaria >= 250
ORDER BY valor_diaria DESC;

-- 6) Quais locações estão em andamento, ordenadas pela data de retirada?
SELECT id_locacao, data_retirada, data_devolucao_prevista, valor_total
FROM locacao
WHERE status_locacao = 'EM_ANDAMENTO'
ORDER BY data_retirada;

-- 7) Quais pagamentos já foram pagos, do mais recente para o mais antigo?
SELECT id_pagamento, valor, data_pagamento
FROM pagamento
WHERE status = 'PAGO'
ORDER BY data_pagamento DESC;

-- 8) Quais avarias são de gravidade média ou grave?
SELECT descricao, local_veiculo, gravidade, valor_estimado
FROM avaria
WHERE gravidade in ('MEDIA', 'GRAVE');

-- 9) Quais funcionários têm o cargo de Vistoriador?
SELECT nome, cargo
FROM funcionario
WHERE cargo = 'Vistoriador';

-- 10) Quantos veículos a locadora possui?
SELECT COUNT(*) AS total_veiculos
FROM veiculo;

-- 11) Qual é o valor total já recebido (pagamentos com status PAGO)?
SELECT SUM(valor) AS total_recebido
FROM pagamento
WHERE status = 'PAGO';


-- 12) Qual é a categoria de cada veículo?
SELECT v.modelo, v.placa, c.nome AS categoria
FROM veiculo v
INNER JOIN categoria c ON c.id_categoria = v.id_categoria
ORDER BY c.nome, v.modelo;

-- 13) Qual é o nome do cliente de cada locação?
SELECT l.id_locacao, c.nome AS cliente, l.data_retirada, l.valor_total
FROM locacao l
INNER JOIN cliente c ON c.id_cliente = l.id_cliente
ORDER BY l.data_retirada;

-- 14) Qual funcionário atendeu cada locação?
SELECT l.id_locacao, f.nome AS funcionario, l.data_retirada
FROM locacao l
INNER JOIN funcionario f ON f.id_funcionario = l.id_funcionario
ORDER BY l.id_locacao;

-- 15) Qual foi a forma de pagamento de cada pagamento?
SELECT p.id_pagamento, p.valor, fp.nome AS forma_pagamento
FROM pagamento p
INNER JOIN formapagamento fp ON fp.id_forma = p.id_forma
ORDER BY p.id_pagamento;

-- 16) De qual cliente é cada pagamento? (pagamento -> locação -> cliente)
SELECT p.id_pagamento, c.nome AS cliente, p.valor, p.status
FROM pagamento p
INNER JOIN locacao l ON l.id_locacao = p.id_locacao
INNER JOIN cliente c ON c.id_cliente = l.id_cliente
ORDER BY c.nome, p.id_pagamento;

-- 17) Qual cliente alugou qual veículo, e por quanto a diária?
SELECT c.nome AS cliente, v.modelo, lv.valor_diaria_aplicada
FROM locacao l
INNER JOIN cliente c          ON c.id_cliente = l.id_cliente
INNER JOIN locacao_veiculo lv ON lv.id_locacao = l.id_locacao
INNER JOIN veiculo v          ON v.id_veiculo = lv.id_veiculo
ORDER BY c.nome;

-- 18) Em qual tipo de vistoria (retirada ou devolução) cada avaria foi registrada?
SELECT a.descricao, a.gravidade, vi.tipo, vi.data_vistoria
FROM avaria a
INNER JOIN vistoria vi ON vi.id_vistoria = a.id_vistoria
ORDER BY vi.data_vistoria;


-- 19) Quais são todos os clientes e suas locações, incluindo quem nunca alugou?
--     (quem nunca alugou aparece com NULL nas colunas da locação)
SELECT c.nome, l.id_locacao, l.data_retirada
FROM cliente c
LEFT JOIN locacao l ON l.id_cliente = c.id_cliente
ORDER BY c.nome;

-- 20) Quais clientes nunca fizeram uma locação?
SELECT c.nome, c.email
FROM cliente c
LEFT JOIN locacao l ON l.id_cliente = c.id_cliente
WHERE l.id_locacao IS NULL;

-- 21) Quais são todas as categorias e seus veículos, incluindo categorias sem veículos?
SELECT c.nome AS categoria, v.modelo
FROM categoria c
LEFT JOIN veiculo v ON v.id_categoria = c.id_categoria
ORDER BY c.nome;

-- 22) Quais categorias não possuem nenhum veículo?
SELECT c.nome AS categoria
FROM categoria c
LEFT JOIN veiculo v ON v.id_categoria = c.id_categoria
WHERE v.id_veiculo IS NULL;

-- 23) Quais são todos os veículos e suas locações, incluindo veículos nunca alugados? (RIGHT JOIN)
SELECT v.modelo, v.placa, lv.id_locacao
FROM locacao_veiculo lv
RIGHT JOIN veiculo v ON v.id_veiculo = lv.id_veiculo
ORDER BY v.modelo;

-- 24) Refaça a consulta 23 usando LEFT JOIN, invertendo a ordem das tabelas. O resultado é o mesmo?
SELECT v.modelo, v.placa, lv.id_locacao
FROM veiculo v
LEFT JOIN locacao_veiculo lv ON lv.id_veiculo = v.id_veiculo
ORDER BY v.modelo;

-- 25) Quais veículos nunca foram alugados?
SELECT v.modelo, v.placa
FROM veiculo v
LEFT JOIN locacao_veiculo lv ON lv.id_veiculo = v.id_veiculo
WHERE lv.id_locacao IS NULL;