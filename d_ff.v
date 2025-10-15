//design source
module d_ff(
input clk,
input d,
output reg q
);

    always @(posedge clk) begin
        q <= d;
     end
endmodule

//simulation source
module d_ff_tb;
reg clk, d;
wire q;

    d_ff uut(.clk(clk), .d(d), .q(q));
    
    always #5 clk = ~clk;
    
    initial begin
    clk = 0; d = 0;
    #10 d = 0;
    #10 d = 1;
    #10 d = 1;
    #10 d = 0;
    #20 $finish;
    end
endmodule
