//Given a 100-bit input vector [99:0], reverse its bit ordering.

module top_module( 
    input [99:0] in,
    output [99:0] out
);
    always @(*) begin
        for(int i=0; i<$bits(out); i++) //$bits() is a system function that returns the width of a signal//.
            out[i]=in[99-i];  
    end

endmodule
