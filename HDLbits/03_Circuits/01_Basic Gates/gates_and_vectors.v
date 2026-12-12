module top_module( 
    input [3:0] in,
    output [2:0] out_both,
    output [3:1] out_any,
    output [3:0] out_different );
    
    genvar i;
    generate 
        for(i=0;i<($bits(in)-1);i=i+1) begin : both
            assign out_both[i]=in[i]&in[i+1];
        end
        
        for(i=($bits(in)-1);i>0;i=i-1) begin : any
            assign out_any[i]=in[i]|in[i-1];
        end
        
        for(i=0;i<3;i=i+1) begin : different
            assign out_different[i]=in[i]^in[i+1];
        end
        assign out_different[3] = in[3] ^ in[0];
       
    endgenerate
            
    

endmodule
