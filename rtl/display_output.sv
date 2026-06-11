// display_output.sv - Arquivo fornecido pelo professor
// NÃO MODIFICAR
module display_output (
    input  logic [1:0] credito,
    input  logic [2:0] estado,
    output logic [3:0] display_credito,
    output logic [2:0] display_estado
);
    always_comb begin
        display_credito = {2'b00, credito};
        display_estado  = estado;
    end
endmodule
