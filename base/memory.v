module memory_model ();
  reg [7:0] mem [0:1023];
  initial
    begin
      $readmemh("mem.dat", mem);
    end
endmodule

//Single Port RAM with synchronous read and write
module ram_1 (addr, data, clk, rd, wr, cs);
  input [9:0] addr;
  input clk, rd, wr, cs;
  inout [7:0] data;
  reg [7:0] mem [1023:0];
  reg [7:0] d_out;
  assign data = (cs && rd) ? d_out : 8'bz;
  always @(posedge clk)
    if (cs && wr && !rd)
      mem[addr] = data;
  always @(posedge clk)
    if (cs && rd && !wr)
      d_out = mem[addr];
endmodule
//Single Port RAM with asynchronous read and write
module ram_2 (addr, data, rd, wr, cs);
  input [9:0] addr;
  input rd, wr, cs;
  inout [7:0] data;
  reg [7:0] mem [1023:0];
  reg [7:0] d_out;
  assign data = (cs && rd) ? d_out : 8'bz;
  always @(addr or data or rd or wr or cs)
    if (cs && wr && !rd)
      mem[addr] = data;
  always @(addr or rd or wr or cs)
    if (cs && rd && !wr)
      d_out = mem[addr];
endmodule
