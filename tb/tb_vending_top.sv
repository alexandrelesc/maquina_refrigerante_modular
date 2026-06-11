// tb_vending_top.sv - Testbench fornecido pelo professor
module tb_vending_top;

    logic clk;
    logic rst;
    logic botao_moeda;
    logic [1:0] chave_sabor;

    logic motor_cola;
    logic motor_guarana;
    logic motor_laranja;

    logic [3:0] display_credito;
    logic [2:0] display_estado;

    vending_top dut (
        .clk(clk),
        .rst(rst),
        .botao_moeda(botao_moeda),
        .chave_sabor(chave_sabor),
        .motor_cola(motor_cola),
        .motor_guarana(motor_guarana),
        .motor_laranja(motor_laranja),
        .display_credito(display_credito),
        .display_estado(display_estado)
    );

    always #5 clk = ~clk;

    task automatic inserir_moeda();
        begin
            botao_moeda = 1;
            #10;
            botao_moeda = 0;
            #20;
        end
    endtask

    initial begin
        clk = 0;
        rst = 1;
        botao_moeda = 0;
        chave_sabor = 2'b11; // sabor inválido inicialmente

        $dumpfile("vending_top.vcd");
        $dumpvars(0, tb_vending_top);

        #20;
        rst = 0;

        // Compra de Guaraná
        chave_sabor = 2'b01;
        
        inserir_moeda();
        inserir_moeda();
        inserir_moeda();

        @(posedge clk);

        if (motor_guarana)
            $display("OK: Guarana entregue.");
        else
            $display("ERRO: Guarana nao foi entregue.");

        #50;
        $finish;
    end

endmodule
