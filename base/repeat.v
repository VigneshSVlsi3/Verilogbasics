module repeat_example;
    integer n;
    initial begin
        n = 3;
        repeat(n) begin
            $display("Hello");
            n = n + 1;
        end
        $display("Final value of n = %0d", n);
    end
endmodule
//Output
Hello
Hello
Hello
Final value of n = 6
