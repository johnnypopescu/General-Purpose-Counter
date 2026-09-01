module CounterCore(
input       logic               clk_i,
input       logic              rstn_i,

 input      logic [1:0]                 mode_i,
 input      logic [9:0]           duty_cycle_i,
 input      logic [1:0]  frequency_selection_i,
 input      logic [1:0]    trigger_selection_i,
 input      logic               out_function_i,
 input      logic [1:0]    capture_selection_i,
 input      logic [9:0]         target_value_i,
output      logic [9:0]        counter_value_o,
input       logic                      clear_i,
output      logic [9:0]        capture_value_o,
output      logic                 tm_running_o,

input       logic               input_source  ,
output      logic                        out_o
);

logic [9:0] counter;
logic [8:0] prescaler_cnt;
logic [8:0] limit_f1;
logic       prescaler;
logic       pwm;

logic       input_source_d;    
logic       rise_event;
logic       fall_event;
logic       event_detected;  
logic       event_detected_capture;

always_comb begin
    case(frequency_selection_i)
        2'd0: limit_f1 = 9'd399;
        2'd1: limit_f1 = 9'd199;
        2'd2: limit_f1 = 9'd124;
        2'd3: limit_f1 = 9'd99;
        default: limit_f1 = 9'd0;
    endcase
end




always_ff @(posedge clk_i or negedge rstn_i) begin 
if(rstn_i == 0) begin 
    counter <= 10'd0;

end
else if(clear_i) begin 
    counter <= 10'd0;


end
else if (mode_i == 2'd0) begin //module disabled 
    counter <= counter;
end


else if (mode_i == 2'd1) begin //module pwm
    if(counter == 999 && prescaler == 1) begin 
        counter <= 10'd0;
    end 
    else if(prescaler == 1) begin 
        counter <= counter + 1;
    end
end



else if (mode_i == 2'd2) begin //module counter mode 
    if(counter == target_value_i) begin 
        counter <= 10'd0;
    end 
    else if(event_detected) begin 
        counter <= counter + 1;
    end   
    else begin 
        counter <= counter;
    end
end




else if (mode_i == 2'd3) begin //module timer mode 
    if(event_detected) begin 
        counter <= 1;
    end 
    else if(counter == target_value_i) begin 
        counter <= 0;
    end   
    else if(counter >0 && counter < target_value_i) begin 
        counter <= counter + 1;
    end
end 
end


// PWM LOGIC
always_ff @(posedge clk_i or negedge rstn_i) begin
    if(rstn_i == 0) begin 
        prescaler_cnt <= 9'd0;
    end
    else if(prescaler_cnt == limit_f1)
    prescaler_cnt <= 9'd0;
    else
    prescaler_cnt <= prescaler_cnt + 1;

end
// counter mode logic
always_ff @(posedge clk_i or negedge rstn_i) begin
        if (rstn_i == 0)
            input_source_d <= 1'b0;
        else
            input_source_d <= input_source;
end 
 
    assign rise_event = input_source & ~input_source_d;
    assign fall_event = ~input_source & input_source_d;
 
always_comb begin
        case (trigger_selection_i)
            2'b00:   event_detected = rise_event;              // rising edge
            2'b01:   event_detected = fall_event;               // falling edge
            2'b10:   event_detected = rise_event | fall_event;  // both edges
            2'b11:   event_detected = 1'b0;                     // none
            default: event_detected = 1'b0;
        endcase
    end
always_comb begin
        case (capture_selection_i)
            2'b00:   event_detected_capture = rise_event;              // rising edge
            2'b01:   event_detected_capture = fall_event;               // falling edge
            2'b10:   event_detected_capture = rise_event | fall_event;  // both edges
            2'b11:   event_detected_capture = 1'b0;                     // none
            default: event_detected_capture = 1'b0;
        endcase
    end

assign prescaler = (prescaler_cnt == limit_f1) ;
assign pwm = (duty_cycle_i >= 999) ? 1 : (counter < duty_cycle_i);

//capture logic

always_ff @(posedge clk_i or negedge rstn_i) begin
    if (rstn_i == 0) begin
            capture_value_o <= 0;
        end
    else if ((mode_i == 2 || mode_i == 3) && event_detected_capture) begin
            capture_value_o <= counter;
        end
    end

assign counter_value_o = counter ;

assign tm_running_o = (counter > 0) ;
// output mode
always_ff@(posedge clk_i or negedge rstn_i) begin
    if (rstn_i == 0) begin
        out_o <= 0;
    end
    else if (mode_i == 1) begin
        out_o <= pwm;
    end
    else if (mode_i[1]) begin
       if(out_function_i == 0) begin
            out_o <= (counter == target_value_i);
        end
        else begin
            out_o <= (counter == target_value_i)  ? ~out_o : out_o; 
        end
    end
end
endmodule

//pt timer mode , daca tarer value i e setata ca 0 ce s ar intampla? 
// tot asa pt timer mode zice ca se modifica val in 1 daca apr un eveniment 