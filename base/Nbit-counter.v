module counter(clr,clk,count);
  parameter N=7;
  input clr,clk;
  output[1:N] count;
  reg[1:N] count;
  always @(negedge clk)
    if(clr)
      count<=0;
    else
      count<=count+1;
endmodule

//dataflow style

module counter(clr, clk, count);
  parameter N = 7;
  input clr, clk;
  output reg [N-1:0] count;
  wire [N-1:0] next_count;
  assign next_count = clr ? 0 : count + 1'b1;
  always @(negedge clk)
    count <= next_count;
endmodule
