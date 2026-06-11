// dispenser_output.sv - Arquivo fornecido pelo professor
// NÃO MODIFICAR
module dispenser_output (
    input  logic entregar,
    input  logic cola,
    input  logic guarana,
    input  logic laranja,
    output logic motor_cola,
    output logic motor_guarana,
    output logic motor_laranja
);
    always_comb begin
        motor_cola    = entregar & cola;
        motor_guarana = entregar & guarana;
        motor_laranja = entregar & laranja;
    end
endmodule
