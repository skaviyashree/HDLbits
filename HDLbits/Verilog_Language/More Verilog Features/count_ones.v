//A "population count" circuit counts the number of '1's in an input vector. Build a population count circuit for a 255-bit input vector.

module top_module( 
    input [254:0] in,
    output [7:0] out );
    
    reg [7:0] count;
    always@(*) begin
        out=8'b0;
        for(int i=0;i<$bits(in); i++)
            if(in[i]==1'b1)
                out=out+8'b1;
            else
                out=out+8'b0;
        
    end
            
endmodule