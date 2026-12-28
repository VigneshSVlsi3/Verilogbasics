// 1. Top-level Datapath (matches the Lecture 26 slide)
module GCD_datapath (gt, lt, eq, ldA, ldB, sel1, sel2, sel_in, data_in, clk);
    input ldA, ldB, sel1, sel2, sel_in, clk;
    input [15:0] data_in;
    output gt, lt, eq;
    wire [15:0] Aout, Bout, X, Y, Bus, SubOut;

    PIPO    A        (Aout, Bus, ldA, clk);
    PIPO    B        (Bout, Bus, ldB, clk);
    MUX     MUX_in1  (X, Aout, Bout, sel1);
    MUX     MUX_in2  (Y, Aout, Bout, sel2);
    MUX     MUX_load (Bus, SubOut, data_in, sel_in);
    SUB     SB       (SubOut, X, Y);
    COMPARE COMP     (lt, gt, eq, Aout, Bout);
endmodule

// 2. 16-bit Parallel-In Parallel-Out Register
module PIPO (data_out, data_in, load, clk);
    input [15:0] data_in;
    input load, clk;
    output reg [15:0] data_out;

    always @(posedge clk)
        if (load) data_out <= data_in;
endmodule

// 3. 16-bit 2:1 Multiplexer
module MUX (out, in0, in1, sel);
    input [15:0] in0, in1;
    input sel;
    output [15:0] out;

    assign out = sel ? in1 : in0;
endmodule

// 4. 16-bit Subtractor
module SUB (out, in1, in2);
    input [15:0] in1, in2;
    output reg [15:0] out;

    always @(*)
        out = in1 - in2;
endmodule

// 5. 16-bit Magnitude Comparator
module COMPARE (lt, gt, eq, data1, data2);
    input [15:0] data1, data2;
    output lt, gt, eq;

    assign lt = data1 < data2;
    assign gt = data1 > data2;
    assign eq = data1 == data2;
endmodule

// 6. 6-State FSM Controller
module controller (ldA, ldB, sel1, sel2, sel_in, done, clk, lt, gt, eq, start);
    input clk, lt, gt, eq, start;
    output reg ldA, ldB, sel1, sel2, sel_in, done;

    parameter S0 = 3'b000,
              S1 = 3'b001,
              S2 = 3'b010,
              S3 = 3'b011,
              S4 = 3'b100,
              S5 = 3'b101;

    reg [2:0] state;

    // Next-state logic
    always @(posedge clk) begin
        case (state)
            S0: if (start) state <= S1;
            S1: state <= S2;
            S2: if      (eq) state <= S5;
                else if (lt) state <= S3;
                else if (gt) state <= S4;
            S3: if      (eq) state <= S5;
                else if (lt) state <= S3;
                else if (gt) state <= S4;
            S4: if      (eq) state <= S5;
                else if (lt) state <= S3;
                else if (gt) state <= S4;
            S5: state <= S5;
            default: state <= S0;
        endcase
    end

    // Output control logic
    always @(state) begin
        case (state)
            S0: begin sel_in = 1; ldA = 1; ldB = 0; sel1 = 0; sel2 = 0; done = 0; end
            S1: begin sel_in = 1; ldA = 0; ldB = 1; sel1 = 0; sel2 = 0; done = 0; end
            S2: begin
                sel_in = 0;
                if (eq)      begin done = 1; ldA = 0; ldB = 0; sel1 = 0; sel2 = 0; end
                else if (lt) begin sel1 = 1; sel2 = 0; ldA = 0; ldB = 1; done = 0; end
                else if (gt) begin sel1 = 0; sel2 = 1; ldA = 1; ldB = 0; done = 0; end
                else         begin sel1 = 0; sel2 = 0; ldA = 0; ldB = 0; done = 0; end
            end
            S3: begin
                sel_in = 0;
                if (eq)      begin done = 1; ldA = 0; ldB = 0; sel1 = 0; sel2 = 0; end
                else if (lt) begin sel1 = 1; sel2 = 0; ldA = 0; ldB = 1; done = 0; end
                else if (gt) begin sel1 = 0; sel2 = 1; ldA = 1; ldB = 0; done = 0; end
                else         begin sel1 = 0; sel2 = 0; ldA = 0; ldB = 0; done = 0; end
            end
            S4: begin
                sel_in = 0;
                if (eq)      begin done = 1; ldA = 0; ldB = 0; sel1 = 0; sel2 = 0; end
                else if (lt) begin sel1 = 1; sel2 = 0; ldA = 0; ldB = 1; done = 0; end
                else if (gt) begin sel1 = 0; sel2 = 1; ldA = 1; ldB = 0; done = 0; end
                else         begin sel1 = 0; sel2 = 0; ldA = 0; ldB = 0; done = 0; end
            end
            S5: begin done = 1; sel1 = 0; sel2 = 0; ldA = 0; ldB = 0; sel_in = 0; end
            default: begin ldA = 0; ldB = 0; sel1 = 0; sel2 = 0; sel_in = 0; done = 0; end
        endcase
    end
endmodule

// 7. Testbench (computes GCD(143, 78) = 13)
module GCD_test;
    reg [15:0] data_in;
    reg clk, start;
    wire done, gt, lt, eq;
    wire ldA, ldB, sel1, sel2, sel_in;

    GCD_datapath DP  (gt, lt, eq, ldA, ldB, sel1, sel2, sel_in, data_in, clk);
    controller   CON (ldA, ldB, sel1, sel2, sel_in, done, clk, lt, gt, eq, start);

    initial begin
        clk = 1'b0;
        #3 start = 1'b1;
        #1000 $finish;
    end

    always #5 clk = ~clk;

    initial begin
        #12 data_in = 143;
        #10 data_in = 78;
    end

    initial begin
        $monitor($time, " A=%d B=%d done=%b", DP.Aout, DP.Bout, done);
        $dumpfile("gcd.vcd");
        $dumpvars(0, GCD_test);
    end
endmodule

//Output
/*                 0 A=    x B=    x done=x
                   5 A=    x B=    x done=0
                  12 A=    x B=    x done=0
                  15 A=  143 B=    x done=0
                  25 A=  143 B=   78 done=0
                  35 A=   65 B=   78 done=0
                  45 A=   65 B=   13 done=0
                  55 A=   52 B=   13 done=0
                  65 A=   39 B=   13 done=0
                  75 A=   26 B=   13 done=0
                  85 A=   13 B=   13 done=1
*/
