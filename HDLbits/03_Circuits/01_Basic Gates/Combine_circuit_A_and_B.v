//The top-level design consists of two instantiations each of subcircuits A and B, as shown below.

module top_module (input x, input y, output z);
    
    assign z = (((x^y)&x) | (~(x^y))) ^ (((x^y)&x) & (~(x^y)));

endmodule