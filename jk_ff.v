//design source
module jk_ff(
input clk,
input j,k,
output reg q
);

    always @(posedge clk)begin
        case({j,k})
        2'b00: q <= q; //no change
        2'b01: q <= 0; //reset
        2'b10: q <= 1; // set
        2'b11: q <= ~q; // toggle (1 - 0; 0 - 1)
        endcase
    end
endmodule

//tb
module jk_ff_tb;
reg clk, j,k;
wire q;

    jk_ff uut(.clk(clk), .j(j), .k(k), .q(q));
    
    always #5 clk = ~clk;
    
    initial begin
    clk = 0; j = 0; k = 0;
    #10 j = 0; k = 0;
    #10 j = 0; k = 1;
    #10 j = 1; k = 0;
    #10 j = 1; k = 1;
    #10 j = 0; k = 0;
    #20 $finish;
    end
endmodule