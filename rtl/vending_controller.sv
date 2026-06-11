// vending_controller.sv
// ARQUIVO A SER IMPLEMENTADO PELO ALUNO
module vending_controller (
    input  logic clk,
    input  logic rst,
    input  logic moeda,
    input  logic [1:0] sabor,
    input  logic sabor_valido,
    output logic [1:0] credito,
    output logic [2:0] estado_debug,
    output logic entregar,
    output logic cola,
    output logic guarana,
    output logic laranja
);

    // TODO 1: criar enum com os estados:
    // S0, S1, S2, ESCOLHA, ENTREGA

    // TODO 2: criar estado e prox_estado

    // TODO 3: BLOCO 1 - always_ff para registrar o estado

    // TODO 4: BLOCO 2 - always_comb para calcular o próximo estado

    // TODO 5: BLOCO 3 - always_comb para calcular as saídas

endmodule
