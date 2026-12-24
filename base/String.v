module test;
reg [8*5-1:0] name;
initial begin
    name = "HELLO";
    $display("Name = %s", name);
end
endmodule

//Name = HELLO
