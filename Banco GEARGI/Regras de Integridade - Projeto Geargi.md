# 4. Regras de integridade

## 4.1 Integridade de entidade

Toda tabela possui chave primária do tipo bigint, única e não nula. Em LOCACAO\_VEICULO a chave primária é composta (id\_locacao, id\_veiculo), o que impede o mesmo veículo de aparecer duas vezes na mesma locação.

## 4.2 Integridade referencial

- VEICULO.id\_categoria → CATEGORIA.id\_categoria
- LOCACAO.id\_cliente → CLIENTE.id\_cliente
- LOCACAO.id\_funcionario → FUNCIONARIO.id\_funcionario
- LOCACAO\_VEICULO.id\_locacao → LOCACAO.id\_locacao
- LOCACAO\_VEICULO.id\_veiculo → VEICULO.id\_veiculo
- PAGAMENTO.id\_locacao → LOCACAO.id\_locacao
- PAGAMENTO.id\_forma → FORMAPAGAMENTO.id\_forma
- VISTORIA.id\_funcionario → FUNCIONARIO.id\_funcionario
- VISTORIA.(id\_locacao, id\_veiculo) → LOCACAO\_VEICULO.(id\_locacao, id\_veiculo), de modo que só existe vistoria de um veículo que faz parte da locação
- AVARIA.id\_vistoria → VISTORIA.id\_vistoria
- ANEXO.id\_vistoria → VISTORIA.id\_vistoria
- ANEXO.(id\_avaria, id\_vistoria) → AVARIA.(id\_avaria, id\_vistoria), de modo que o anexo e a avaria a que ele se refere pertencem sempre à mesma vistoria

Exclusão restrita (ON DELETE RESTRICT) em todas as relações: não se exclui registro que possua registros relacionados, para preservar o histórico. Uma locação não é apagada, e sim marcada como Cancelada. As chaves são geradas automaticamente e não são alteradas (ON UPDATE RESTRICT).

## 4.3 Unicidade

- cpf (em CLIENTE e em FUNCIONARIO), email, cnh e placa não podem se repetir.
- nome não pode se repetir em CATEGORIA e em FORMAPAGAMENTO.
- Em VISTORIA, a combinação (id\_locacao, id\_veiculo, tipo) é única: cada veículo de uma locação tem no máximo uma vistoria de retirada e uma de devolução.
- telefone não é único, pois pessoas diferentes podem compartilhar o mesmo número.

## 4.4 Obrigatoriedade

- Não podem ser nulos: nome, cpf, email e cnh do cliente; nome, cpf e cargo do funcionário; id\_categoria, placa, marca, modelo, ano, cor, valor\_diaria e status do veículo; id\_cliente, id\_funcionario, valor\_total, data\_retirada, data\_devolucao\_prevista e status\_locacao da locação; km\_inicial, combustivel\_inicial e valor\_diaria\_aplicada em LOCACAO\_VEICULO; id\_locacao, id\_forma, valor, data\_pagamento e status do pagamento; id\_funcionario, id\_locacao, id\_veiculo, tipo e data\_vistoria da vistoria; id\_vistoria, descricao, local\_veiculo e gravidade da avaria; id\_vistoria, tipo\_arquivo, caminho\_arquivo e data\_envio do anexo.
- Podem ser nulos: data\_devolucao\_real, km\_final e combustivel\_final (até a devolução); observacoes da vistoria; valor\_estimado da avaria; id\_avaria do anexo.

## 4.5 Domínio dos atributos

- Status do veículo: Disponível, Alugado ou Manutenção.
- Status da locação: Em andamento, Finalizada, Atrasada ou Cancelada.
- Status do pagamento: Pendente, Pago, Cancelado ou Estornado.
- Tipo da vistoria: Retirada ou Devolução.
- Gravidade da avaria: Leve, Média ou Grave.
- Combustível: valor entre 0 e 100 (percentual do tanque).
- valor\_diaria, valor\_diaria\_aplicada e valor do pagamento: maiores que zero.
- valor\_total, valor\_estimado e quilometragem: maiores ou iguais a zero.
- Ano do veículo: valor inteiro entre 1980 e 2100.

Todos esses domínios são garantidos pelo banco de dados.

## 4.6 Regras entre atributos

- data\_devolucao\_prevista deve ser maior ou igual a data\_retirada.
- km\_final, quando preenchido, deve ser maior ou igual a km\_inicial.

## 4.7 Regras que dependem da aplicação

Algumas regras de negócio não podem ser garantidas apenas pela estrutura das tabelas e devem ser validadas pelo sistema na implementação:

- RN05: impedir que um veículo esteja em duas locações com períodos sobrepostos.
- RN07: impedir a locação de veículo com status Manutenção.
- RN04: garantir que toda locação seja gravada com pelo menos um veículo, na mesma operação.
- RN10: manter o valor\_total coerente com os valores aplicados e os dias de locação.
- data\_devolucao\_real, quando preenchida, deve ser maior ou igual a data\_retirada da locação (os dois campos ficam em tabelas diferentes).
- Atualização automática dos status do veículo (Disponível e Alugado) e da locação (Atrasada) conforme as datas.
