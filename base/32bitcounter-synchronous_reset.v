/*to keep in mind for sequential logic (flip-flops) in Verilog: 
use non-blocking assignments (<=) instead of blocking assignments (=). 
Using = works in this tiny standalone module, 
but in larger designs with multiple always @(posedge clk) blocks, 
it can cause simulation race conditions and mismatch between simulation and synthesis.
*/
module simple_counter(clk,rst,count);
  input clk,rst;
  output[31:0] count;
  reg[31:0] count;
  always @(posedge clk)
    begin
      if(rst)
        count=32'b0;
      else
        count = count+1;
    end
endmodule
//count value increases at the pos edge of the clock .
//if rst high the counter is reset at the positive edge of the next clock.
