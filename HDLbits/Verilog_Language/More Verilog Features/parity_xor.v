#If in has an even number of 1s (0, 2, 4, 6, or 8), ^in evaluates to 0.
#If in has an odd number of 1s (1, 3, 5, 7), ^in evaluates to 1.
#&in in[7] & in[6] & in[5] & in[4] & in[3] & in[2] & in[1] & in[0]
#|in in[7] | in[6] | in[5] | in[4] | in[3] | in[2] | in[1] | in[0]

module top_module (
    input [7:0] in,
    output parity
    );
  
  assign parity = ^in;

endmodule