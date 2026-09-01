module GPCounter(
input       logic               clk_i,
input       logic              rstn_i,
input       logic            acc_en_i,
input       logic             wr_en_i ,
input       logic  [2:0]       addr_i,
input       logic [15:0]      wdata_i,
output      logic [15:0]      rdata_o,

input       logic            input1_i,
input       logic            input2_i,
input       logic            input3_i,
input       logic            input4_i,
input       logic            input5_i,
input       logic            input6_i,
input       logic            input7_i,
input       logic            input8_i,
input       logic            input9_i,
input       logic           input10_i,
input       logic           input11_i,
input       logic           input12_i,
input       logic           input13_i,
input       logic           input14_i,
input       logic           input15_i,
output      logic               out_o

);
logic [1:0]                 mode;
logic [9:0]           duty_cycle;
logic [1:0]  frequency_selection;
logic [3:0]      input_selection;
logic [1:0]    trigger_selection;
logic               out_function;
logic [1:0]    capture_selection;
logic [9:0]         target_value;
logic [9:0]        counter_value;
logic                      clear;
logic                 sw_trigger;
logic [9:0]        capture_value;
logic                 tm_running;
logic            input_source;  
RegisterBlock RGBLOCK(

.clk_i(clk_i),
.rstn_i(rstn_i),
.acc_en_i(acc_en_i),
.wr_en_i(wr_en_i),
.addr_i(addr_i),
.wdata_i(wdata_i),
.rdata_o(rdata_o),
.mode_o(mode),
.duty_cycle_o(duty_cycle),
.frequency_selection_o(frequency_selection),
.input_selection_o(input_selection),
.trigger_selection_o(trigger_selection),
.out_function_o(out_function),
.capture_selection_o(capture_selection),
.target_value_o(target_value),
.counter_value_i(counter_value),
.clear_o(clear),
.sw_trigger_o(sw_trigger),
.capture_value_i(capture_value),
.tm_running_i(tm_running)
);

CounterCore CounterCore(
.clk_i(clk_i),
.rstn_i(rstn_i),
.mode_i(mode),
.duty_cycle_i(duty_cycle),
.frequency_selection_i(frequency_selection),
.trigger_selection_i(trigger_selection),
.out_function_i(out_function),
.capture_selection_i(capture_selection),
.target_value_i(target_value),
.counter_value_o(counter_value),
.clear_i(clear),
.capture_value_o(capture_value),
.tm_running_o(tm_running),
.input_source  (input_source),
.out_o(out_o)
);
logic   mux_out;
logic   mux_out_sync;

always_comb begin
case(input_selection)    
0: mux_out = 0;
1: mux_out = input1_i;
2: mux_out = input2_i;
3: mux_out = input3_i;
4: mux_out = input4_i;
5: mux_out = input5_i;
6: mux_out = input6_i;
7: mux_out = input7_i;
8: mux_out = input8_i;
9: mux_out = input9_i;
10: mux_out = input10_i;
11: mux_out = input11_i;
12: mux_out = input12_i;
13: mux_out = input13_i;
14: mux_out = input14_i;
15: mux_out = input15_i;
default: mux_out = 0;
endcase
end

always_ff @(posedge clk_i or negedge rstn_i) begin
    if(rstn_i == 0) begin
        mux_out_sync <= 0;
    end
    else begin
        mux_out_sync <= mux_out;
    end
end

always_comb begin
    case(input_selection == 0)
        1'b0: input_source = mux_out_sync;
        1'b1: input_source = sw_trigger;
    endcase
end
endmodule   