//you cannot put assign statements inside an always @(*) block.

//Create a 100-bit binary ripple-carry adder by instantiating 100 full adders. (You also need to write the full adder module, possibly by reusing your solution to fadd.)

//The adder adds two 100-bit numbers and a carry-in to produce a 100-bit sum and carry out. To encourage you to actually instantiate full adders, also output the carry-out from each full adder in the ripple-carry adder. cout[99] is the final carry-out from the last full adder, and is the carry-out you usually see.

module top_module( 
    input [99:0] a, b,
    input cin,
    output [99:0] cout,
    output [99:0] sum );
    
    assign sum[0]=a[0]^b[0]^cin;
    assign cout[0]=(a[0]&b[0])|(b[0]&cin)|(cin&a[0]);
    
    always@(*) begin
        for(int i=1;i<$bits(a);i=i+1) begin
            sum[i]=a[i]^b[i]^cout[i-1];
            cout[i]=(a[i]&b[i])|(b[i]&cout[i-1])|(cout[i-1]&a[i]);
        end
    end
            
endmodule