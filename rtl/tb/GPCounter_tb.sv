`timescale 1ns/1ps

module GPCounter_tb();

 logic               clk_i_tb;
 logic              rstn_i_tb;
 logic            acc_en_i_tb;
 logic             wr_en_i_tb;
 logic  [2:0]       addr_i_tb;
 logic [15:0]      wdata_i_tb;
 logic [15:0]      rdata_o_tb;

 logic            input1_i_tb;
 logic            input2_i_tb;
 logic            input3_i_tb;
 logic            input4_i_tb;
 logic            input5_i_tb;
 logic            input6_i_tb;
 logic            input7_i_tb;
 logic            input8_i_tb;
 logic            input9_i_tb;
 logic           input10_i_tb;
 logic           input11_i_tb;
 logic           input12_i_tb;
 logic           input13_i_tb;
 logic           input14_i_tb;
 logic           input15_i_tb;

 GPCounter dut(
    .clk_i(clk_i_tb),
    .rstn_i(rstn_i_tb),
    .acc_en_i(acc_en_i_tb),
    .wr_en_i(wr_en_i_tb),
    .addr_i(addr_i_tb),
    .wdata_i(wdata_i_tb),
    .rdata_o(rdata_o_tb),

    .input1_i(input1_i_tb),
    .input2_i(input2_i_tb),
    .input3_i(input3_i_tb),
    .input4_i(input4_i_tb),
    .input5_i(input5_i_tb),
    .input6_i(input6_i_tb),
    .input7_i(input7_i_tb),
    .input8_i(input8_i_tb),
    .input9_i(input9_i_tb),
    .input10_i(input10_i_tb),
    .input11_i(input11_i_tb),
    .input12_i(input12_i_tb),
    .input13_i(input13_i_tb),
    .input14_i(input14_i_tb),
    .input15_i(input15_i_tb)
    );

    initial begin 

        clk_i_tb = 0;
        forever #12.5  clk_i_tb = !clk_i_tb;
    end

    initial begin 
        rstn_i_tb <= 0;
        acc_en_i_tb <= 0;
        wr_en_i_tb <= 0;
        addr_i_tb <= 0;
        wdata_i_tb <= 0;

        input1_i_tb <= 0;
        input2_i_tb <= 0;
        input3_i_tb <= 0;
        input4_i_tb <= 0;
        input5_i_tb <= 0;
        input6_i_tb <= 0;
        input7_i_tb <= 0;
        input8_i_tb <= 0;
        input9_i_tb <= 0;
        input10_i_tb <= 0;
        input11_i_tb <= 0;
        input12_i_tb <= 0;
        input13_i_tb <= 0;
        input14_i_tb <= 0;
        input15_i_tb <= 0;

        
     //  rstn_i_tb <= 1;
     //  acc_en_i_tb <= 1;
     //  wr_en_i_tb <= 1;

     //  //modul pwm

     //  addr_i_tb   <= 3'd0;       // ctrlo
     //  wdata_i_tb  <= 16'b 000000_0000000001;      //mode pwm
     //  @(posedge clk_i_tb);
     //  addr_i_tb   <= 3'd1;       // Adresa pentru pwm mode
     //  wdata_i_tb  <= 16'b 001000_0111110100; 
     //  #3125000     //duty cycle value 500 320hz
     //  @(posedge clk_i_tb);
     //  wdata_i_tb  <= 16'b 000000_0011111010;      //duty cycle value 250  100hz   1/100*25
     //  
     //  @(posedge clk_i_tb);
     //  acc_en_i_tb <= 0;
     //  wr_en_i_tb <= 0;
       
        
        #25
        // modul capture

         rstn_i_tb <= 1;
        acc_en_i_tb <= 1;
        wr_en_i_tb <= 1;

        addr_i_tb   <= 3'd0;       // ctrlo
        wdata_i_tb  <= 16'b 000000_0000000010;
         #25;
   
        
        addr_i_tb <= 2;
        wdata_i_tb <= 16'b00_00_000_0_00_01_0011;  //mode input 3 count on fall  capture rising 
        #25
        addr_i_tb <= 3'd3;
        wdata_i_tb <= 16'd3; //target = 3
        @(posedge clk_i_tb);
        
        #1;
        input3_i_tb <= 1; #12.5; 
        input3_i_tb <= 0; #100; 
        input3_i_tb <= 1; #100;
         input3_i_tb <= 0; #150; 
         input3_i_tb <= 1; #100; 
         input3_i_tb <= 0; #100;
         input3_i_tb <= 1; #150; 
         input3_i_tb <= 0; #150;
         input3_i_tb <= 1; #100; 
         input3_i_tb <= 0; #100;
         input3_i_tb <= 1; #150; 
         input3_i_tb <= 0; #150;
          input3_i_tb <= 1; #100; 
         input3_i_tb <= 0; #100;
         input3_i_tb <= 1; #150; 
         input3_i_tb <= 0; #150;

        #10;

        rstn_i_tb <= 0;
        acc_en_i_tb <= 0;
        wr_en_i_tb <= 0;
        
        #1000
         rstn_i_tb <= 1;
        acc_en_i_tb <= 1;
        wr_en_i_tb <= 1;

        addr_i_tb   <= 3'd0;       // ctrlo
        wdata_i_tb  <= 16'b 000000_0000000011;
         #25;
   
        
        addr_i_tb <= 2;
        wdata_i_tb <= 16'b00_00_000_0_00_01_0011;  //mode input 3 count on fall  capture rising 
        #25
        addr_i_tb <= 3'd3;
        wdata_i_tb <= 16'd3; //target = 3
        @(posedge clk_i_tb);
        
        #1;
        input3_i_tb <= 1; #12.5; 
        input3_i_tb <= 0; #100; 
        input3_i_tb <= 1; #100;
         input3_i_tb <= 0; #150; 
         input3_i_tb <= 1; #100; 
         input3_i_tb <= 0; #100;
         input3_i_tb <= 1; #150; 
         input3_i_tb <= 0; #150;
         input3_i_tb <= 1; #100; 
         input3_i_tb <= 0; #100;
         input3_i_tb <= 1; #150; 
         input3_i_tb <= 0; #150;
          input3_i_tb <= 1; #100; 
         input3_i_tb <= 0; #100;
         input3_i_tb <= 1; #150; 
         input3_i_tb <= 0; #150;




$stop();


    end
endmodule

//LEsbDuWKsfbHkQoH