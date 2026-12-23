module simple_counter(clk,rst,count);
  input clk,rst;
  output[31:0] count;
  reg[31:0]count;
  always @(posedge clk or posedge rst)
    begin
      if(rst)
        count=32'b0;
      else
        count=count+1;
    end
endmodule
//here reset occurs instantaneously when the rst is 0 not wait for clock posedge.
