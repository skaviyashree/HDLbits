//A "population count" circuit counts the number of '1's in an input vector. Build a population count circuit for a 3-bit input vector.

module top_module( 
    input [2:0] in,
    output [1:0] out );
    
    always@(*) begin
        out=2'b0;
        for(int i=0;i<$bits(in);i=i+1) begin
            if(in[i]==1)
                out=out+2'b1;
        end
    end

endmodule