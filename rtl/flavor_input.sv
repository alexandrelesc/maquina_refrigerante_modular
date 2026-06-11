// flavor_input.sv - Arquivo fornecido pelo professor
// NÃO MODIFICAR
module flavor_input (
    input  logic [1:0] chave_sabor,
    output logic [1:0] sabor,
    output logic       sabor_valido
);
    always_comb begin
        sabor = chave_sabor;
        sabor_valido = (chave_sabor == 2'b00) ||
                       (chave_sabor == 2'b01) ||
                       (chave_sabor == 2'b10);
    end
endmodule
