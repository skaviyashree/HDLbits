//notice there is no cout[99:0] declared that's why we are declaring a wire cout_temp[99:0]
//Module instantiation inside always @(*): You cannot instantiate hardware modules (bcd_fadd insti(...)) inside a procedural always @(*) block. Module instantiation must happen at the module level or inside a generate block (using genvar).
/*
You are provided with a BCD one-digit adder named bcd_fadd that adds two BCD digits and carry-in, and produces a sum and carry-out.

module bcd_fadd (
    input [3:0] a,
    input [3:0] b,
    input     cin,
    output   cout,
    output [3:0] sum );
Instantiate 100 copies of bcd_fadd to create a 100-digit BCD ripple-carry adder. Your adder should add two 100-digit BCD numbers (packed into 400-bit vectors) and a carry-in to produce a 100-digit sum and carry out.
*/

module top_module( 
    input [399:0] a, b,
    input cin,
    output cout,
    output [399:0] sum );
   
    wire [99:0] cout_temp;
    bcd_fadd inst0(.a(a[3:0]), .b(b[3:0]), .cin(cin), .cout(cout_temp[0]), .sum(sum[3:0]));
    
    genvar i;
    generate
        for(i=4;i<400;i=i+4) begin: bcd_loop //Avoiding name collisions in case of many generate blocks
            bcd_fadd insti(.a(a[i+3:i]), .b(b[i+3:i]), .cin(cout_temp[(i-4)/4]), .cout(cout_temp[i/4]), .sum(sum[i+3:i]));
        end
        assign cout = cout_temp[99];
    endgenerate
                        
endmodule