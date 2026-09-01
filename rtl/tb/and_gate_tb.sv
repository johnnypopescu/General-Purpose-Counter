`timescale 1ns/1ps

module and_gate_tb;

    logic a_tb;
    logic b_tb;
    logic y_tb;

    and_gate dut (
        .a(a_tb),
        .b(b_tb),
        .y(y_tb)
    );

    initial begin
       
        a_tb = 0; b_tb = 0;
        #2;

        b_tb = 1;
        #2;
       

        a_tb = 1; b_tb = 0;
        #2;
       

        b_tb = 1;
        #2;
       

        $display("Hello world");


        $stop();
    end

endmodule