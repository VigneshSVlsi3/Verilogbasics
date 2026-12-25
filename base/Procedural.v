
`timescale 1ns/1ps

module all_constructs;

    // --------------------------------
    // VARIABLE DECLARATIONS
    // --------------------------------

    reg clk;
    reg [7:0] value;
    reg [1:0] mode;
    reg [3:0] state;
    reg [3:0] pattern_in;

    reg [7:0] result;
    reg [7:0] case_result;
    reg [7:0] casex_result;
    reg [7:0] casez_result;

    integer i;
    integer count;
    integer n;


    // --------------------------------
    // 1. INITIAL BLOCK
    // --------------------------------

    // Initial executes only once at simulation start.

    initial begin

        clk = 0;
        value = 0;
        mode = 0;
        state = 0;
        pattern_in = 0;

        $display("Simulation started");

    end


    // --------------------------------
    // 2. FOREVER LOOP
    // --------------------------------

    // Forever executes continuously.
    // Here it generates a clock signal.
    // Clock toggles every 5 time units.

    initial begin

        forever begin
            #5 clk = ~clk;
        end

    end


    // --------------------------------
    // 3. ALWAYS BLOCK
    // --------------------------------

    // always @(*) executes whenever
    // an input used in this block changes.
    // This describes combinational logic.

    always @(*) begin

        // 4. IF, ELSE IF, ELSE

        if (value > 100) begin
            result = 1;
        end

        else if (value > 50) begin
            result = 2;
        end

        else if (value > 10) begin
            result = 3;
        end

        else begin
            result = 0;
        end


        // 5. CASE STATEMENT

        // Checks the exact value of mode.

        case (mode)

            2'b00: case_result = 10;
            2'b01: case_result = 20;
            2'b10: case_result = 30;
            2'b11: case_result = 40;

            default: case_result = 0;

        endcase


        // 6. CASEX STATEMENT

        // X and Z in case expressions act
        // as don't-care bits.

        casex (state)

            4'b1xxx: casex_result = 1;
            4'bx1xx: casex_result = 2;
            4'bxx1x: casex_result = 3;
            4'bxxx1: casex_result = 4;

            default: casex_result = 0;

        endcase


        // 7. CASEZ STATEMENT

        // Z and ? in case expressions act
        // as don't-care bits.

        casez (pattern_in)

            4'b1zzz: casez_result = 1;
            4'b01zz: casez_result = 2;
            4'b001z: casez_result = 3;
            4'b0001: casez_result = 4;

            default: casez_result = 0;

        endcase

    end


    // --------------------------------
    // 8. WHILE LOOP
    // --------------------------------

    initial begin

        count = 0;

        // Executes while count is less than 3.

        while (count < 3) begin

            $display("While loop: count = %0d", count);

            count = count + 1;

        end

    end


    // --------------------------------
    // 9. FOR LOOP
    // --------------------------------

    initial begin

        // Initialization: i = 0
        // Condition: i < 5
        // Increment: i = i + 1

        for (i = 0; i < 5; i = i + 1) begin

            $display("For loop: i = %0d", i);

        end

    end


    // --------------------------------
    // 10. REPEAT LOOP
    // --------------------------------

    initial begin

        n = 3;

        // Executes exactly 3 times.
        // n is evaluated only once at the start.

        repeat (n) begin

            $display("Repeat loop: Hello");

            n = n + 1;

        end

        $display("Final n = %0d", n);

    end


    // --------------------------------
    // 11. TESTING THE LOGIC
    // --------------------------------

    initial begin

        #1;

        value = 120;
        mode = 2'b10;
        state = 4'b1000;
        pattern_in = 4'b1000;

        #1;

        $display("--------------------------------");
        $display("IF-ELSE result = %0d", result);
        $display("CASE result = %0d", case_result);
        $display("CASEX result = %0d", casex_result);
        $display("CASEZ result = %0d", casez_result);
        $display("--------------------------------");

        #10;

        value = 60;
        mode = 2'b01;
        state = 4'b0100;
        pattern_in = 4'b0100;

        #1;

        $display("New IF-ELSE result = %0d", result);
        $display("New CASE result = %0d", case_result);

        #30;

        $finish;

    end

endmodule
//Output
Simulation started

While loop: count = 0
While loop: count = 1
While loop: count = 2

For loop: i = 0
For loop: i = 1
For loop: i = 2
For loop: i = 3
For loop: i = 4

Repeat loop: Hello
Repeat loop: Hello
Repeat loop: Hello
Final n = 6

--------------------------------
IF-ELSE result = 1
CASE result = 30
CASEX result = 1
CASEZ result = 1
--------------------------------

New IF-ELSE result = 2
New CASE result = 20



