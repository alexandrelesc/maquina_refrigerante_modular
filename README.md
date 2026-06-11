# Projeto: Máquina de Refrigerante Modular

## Ideia da atividade

O professor entrega os módulos de entrada e saída prontos.
O aluno implementa apenas a camada intermediária:

- `rtl/vending_controller.sv`
- `rtl/vending_top.sv`

## Funcionamento

A máquina aceita moedas de R$1. O refrigerante custa R$3.

Após inserir três moedas, o aluno deve permitir a escolha do sabor:

- `00` = Cola
- `01` = Guaraná
- `10` = Laranja
- `11` = inválido

## Arquivos fornecidos

- `coin_input.sv`
- `flavor_input.sv`
- `dispenser_output.sv`
- `display_output.sv`
- `tb_vending_top.sv`

## Arquivos que o aluno implementa

- `vending_controller.sv`
- `vending_top.sv`

## Conceitos avaliados

- Interconexão de módulos
- FSM de 3 blocos
- `enum`
- `always_ff`
- `always_comb`
- Testbench com `task`

## Simulação

```bash
cd run
bash run_xcelium.sh
```
