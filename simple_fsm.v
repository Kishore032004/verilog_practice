// desgin source

`timescale 1ns / 1ps
module simple_fsm(
input clk, reset, start,
output reg[1:0]state
);

    //state encoding
    parameter idle = 2'b00, load = 2'b01, done = 2'b10;
    
    //state register
    always @(posedge clk or posedge reset) begin
        if(reset)
            state <= idle;
        
        else begin //output logic
            case(state)
                idle: if(start) state <= load;
                load: state <= done;
                done: state <= idle;
                default: state <= idle;
             endcase
       end
   end    
endmodule


//tb

`timescale 1ns / 1ps
module simple_fsm_tb;
reg clk, reset, start;
wire [1:0]state;

    simple_fsm uut(.clk(clk), .reset(reset), .start(start), .state(state));
    
    always #5 clk = ~clk;
    
    initial begin 
    clk = 0; reset = 0; start = 0;
    #20 start = 0;
    #20 reset = 1;
    #20 start = 1;
    #20 reset = 0;
    #10 $finish;
    
    end
endmodule
