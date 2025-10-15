//design_source

module sr_ff(
input clk,
input s, r,
output reg q
);

    always @(posedge clk) begin
        case ({s,r})
            2'b00: q <= q; //no change
            2'b01: q <= 0; //reset
            2'b10: q <= 1; //set
            2'b11: q <= 1'bx; //invalid
         endcase
     end
endmodule

//test_bench

module sr_ff_tb;
reg clk, s, r;
wire q;

    sr_ff uut(.clk(clk), .s(s), .r(r), .q(q));
    
    always #5 clk = ~clk;
    
    initial begin
    clk = 0; s = 0; r = 0;
    #10 s = 0; r = 0; //hold
    #10 s = 0; r = 1; // reset
    #10 s = 1; r = 0; //set
    #10 s = 1; r = 1; // invlaid
    #10 s = 0; r = 0; // hold
    #20 $finish;
    end
endmodule