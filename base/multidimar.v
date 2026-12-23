module multidimar;

  reg [31:0] register_bank [15:0];
  integer matrix [7:0][15:0];
  reg mem_bit [0:2047];
  reg [15:0] mem_word [0:1023];

  initial begin
    register_bank[5] = 32'hABCD_EF01;
    $display("register_bank[5] = %h", register_bank[5]);

    matrix[3][10] = 42;
    $display("matrix[3][10]    = %0d", matrix[3][10]);

    mem_bit[100] = 1'b1;
    $display("mem_bit[100]     = %b", mem_bit[100]);

    mem_word[0]    = 16'h1234;
    mem_word[1023] = 16'hABCD;
    $display("mem_word[0]      = %h", mem_word[0]);
    $display("mem_word[1023]   = %h", mem_word[1023]);
  end

endmodule
//RESULT
//register_bank [5]= abcdef01
//matrix [3] [10]=42
//mem_bit[100]=1
//mem_word[0]=1234
//mem_word [1023]=abcd
