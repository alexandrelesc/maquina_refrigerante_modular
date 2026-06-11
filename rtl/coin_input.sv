// coin_input.sv - Arquivo fornecido pelo professor
// NÃO MODIFICAR
module coin_input (
    input  logic clk,
    input  logic rst,
    input  logic botao_moeda,
    output logic moeda
);
    logic botao_moeda_d;

    always_ff @(posedge clk or posedge rst) begin
        if (rst) begin
            botao_moeda_d <= 0;
            moeda         <= 0;
        end else begin
            botao_moeda_d <= botao_moeda;
            moeda         <= botao_moeda & ~botao_moeda_d; // borda de subida
        end
    end
endmodule
