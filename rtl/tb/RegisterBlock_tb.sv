`timescale 1ns/1ps

module RegisterBlock_tb();

 logic               clk_i_tb;
 logic              rstn_i_tb;
 logic            acc_en_i_tb;
 logic             wr_en_i_tb;
 logic  [2:0]       addr_i_tb;
 logic [15:0]      wdata_i_tb;
 logic [15:0]      rdata_o_tb;
 logic [2:0]                 mode_o_tb;
 logic [9:0]           duty_cycle_o_tb;
 logic [1:0]  frequency_selection_o_tb;
 logic [3:0]      input_selection_o_tb;
 logic [1:0]    trigger_selection_o_tb;
 logic               out_function_o_tb;
 logic [1:0]        capture_selection_o_tb;
 logic [9:0]         target_value_o_tb;
 logic [9:0]        counter_value_i_tb;
 logic                      clear_o_tb;
 logic                 sw_trigger_o_tb;
 logic [9:0]        capture_value_i_tb;
 logic                 tm_running_i_tb;

 RegisterBlock dut(
    .clk_i(clk_i_tb),
    .rstn_i(rstn_i_tb),
    .acc_en_i(acc_en_i_tb),
    .wr_en_i(wr_en_i_tb),
    .addr_i(addr_i_tb),
    .wdata_i(wdata_i_tb),
    .rdata_o(rdata_o_tb),
    .mode_o(mode_o_tb),
    .duty_cycle_o(duty_cycle_o_tb),
    .frequency_selection_o(frequency_selection_o_tb),
    .input_selection_o(input_selection_o_tb),
    .trigger_selection_o(trigger_selection_o_tb),
    .out_function_o(out_function_o_tb),
    .capture_selection_o(capture_selection_o_tb),
    .target_value_o(target_value_o_tb),
    .counter_value_i(counter_value_i_tb),
    .clear_o(clear_o_tb),
    .sw_trigger_o(sw_trigger_o_tb),
    .capture_value_i(capture_value_i_tb),
    .tm_running_i(tm_running_i_tb));


    initial begin 

        clk_i_tb = 0;
        forever #1 clk_i_tb = !clk_i_tb;
    end

    initial begin 
        rstn_i_tb = 0;
        acc_en_i_tb = 0;
        wr_en_i_tb = 0;
        addr_i_tb = 0;
        wdata_i_tb = 0;
        counter_value_i_tb = 3;
        capture_value_i_tb = 7;
        tm_running_i_tb = 1;
      // pt ctrol0
        @(posedge clk_i_tb) 
        rstn_i_tb = 1;
        acc_en_i_tb <= 1;
        wr_en_i_tb <= 1;
        addr_i_tb <= 0;
        wdata_i_tb <= 16'h0001; 
        @(posedge clk_i_tb) 
        acc_en_i_tb <= 1;
        wr_en_i_tb <= 1;
        #2;
    
    
    //pt pwm mode
        @(posedge clk_i_tb) 
        acc_en_i_tb <= 1;
        wr_en_i_tb <= 1;
        addr_i_tb <= 1;
        wdata_i_tb <= 16'b00_11_00_0001010000; 
        @(posedge clk_i_tb) 
        acc_en_i_tb <= 0;
        wr_en_i_tb <= 0;
        #2;

    //pt CNt MODE0
        @(posedge clk_i_tb) 
        acc_en_i_tb <= 1;
        wr_en_i_tb <= 1;
        addr_i_tb <= 2;
        wdata_i_tb <= 16'b1010001111011001; 
        @(posedge clk_i_tb) 
        acc_en_i_tb <= 0;
        wr_en_i_tb <= 0;
        #2;

    //pt c nt mode1
        @(posedge clk_i_tb) 
        acc_en_i_tb <= 1;
        wr_en_i_tb <= 1;
        addr_i_tb <= 3;
        wdata_i_tb <= 16'b0000000000000000; 
        @(posedge clk_i_tb) 
        acc_en_i_tb <= 0;
        wr_en_i_tb <= 0;
        #2;


    // pt command

        @(posedge clk_i_tb) 
        acc_en_i_tb <= 1;
        wr_en_i_tb <= 1;
        addr_i_tb <= 5;
        wdata_i_tb <= 16'b00000000000_0_000_1; 
        @(posedge clk_i_tb) 
        acc_en_i_tb <= 0;
        wr_en_i_tb <= 0;
        #2; 


    //read CRL0
        @(posedge clk_i_tb) 
        acc_en_i_tb <= 1;
        wr_en_i_tb <= 0;
        addr_i_tb <= 0;
        
        @(posedge clk_i_tb) 
        acc_en_i_tb <= 0;
        wr_en_i_tb <= 0;
        #2;
    //read PWM MODE
    @(posedge clk_i_tb) 
        acc_en_i_tb <= 1;
        wr_en_i_tb <= 0;
        addr_i_tb <= 1;
        @(posedge clk_i_tb) 
        acc_en_i_tb <= 0;
        wr_en_i_tb <= 0;
        #2;
    //read CNT MODE0
     @(posedge clk_i_tb) 
        acc_en_i_tb <= 1;
        wr_en_i_tb <= 0;
        addr_i_tb <= 2;
    
        @(posedge clk_i_tb) 
        acc_en_i_tb <= 0;
        wr_en_i_tb <= 0;
        #2;
    //read CNT MODE1
         @(posedge clk_i_tb) 
        acc_en_i_tb <= 1;
        wr_en_i_tb <= 0;
        addr_i_tb <= 3;

        @(posedge clk_i_tb) 
        acc_en_i_tb <= 0;
        wr_en_i_tb <= 0;
        #2;
    // pt read counter_value 
        
        acc_en_i_tb <= 1;
        wr_en_i_tb <= 0;
        addr_i_tb <= 4;
        #2
        acc_en_i_tb <= 0;
        wr_en_i_tb <= 0;
        
    
    
    //pt read capture value
        #2
        acc_en_i_tb = 1;
        wr_en_i_tb <= 0;
        addr_i_tb <= 6;
        
        #2
        acc_en_i_tb <= 0;
        wr_en_i_tb <= 0;
        
        #2
        $stop();
    end

endmodule