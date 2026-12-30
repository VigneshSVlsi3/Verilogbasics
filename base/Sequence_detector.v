// Sequence detector for pattern 0110
module seq_detector (
    input x,
    input clk,
    input reset,
    output reg z
);

    parameter S0 = 2'b00,
              S1 = 2'b01,
              S2 = 2'b10,
              S3 = 2'b11;

    reg [1:0] PS, NS;

    // 1. Sequential block: Present State
    always @(posedge clk or posedge reset) begin
        if (reset)
            PS <= S0;
        else
            PS <= NS;
    end

    // 2. Combinational block: Next State and Output
    always @(*) begin

        // Default assignments
        NS = S0;
        z  = 0;

        case (PS)

            S0: begin
                if (x == 0)
                    NS = S1;
                else
                    NS = S0;
            end

            S1: begin
                if (x == 1)
                    NS = S2;
                else
                    NS = S1;
            end

            S2: begin
                if (x == 1)
                    NS = S3;
                else
                    NS = S1;
            end

            S3: begin
                if (x == 0) begin
                    z  = 1;
                    NS = S1;
                end
                else begin
                    NS = S0;
                end
            end

            default: begin
                NS = S0;
                z  = 0;
            end

        endcase
    end

endmodule
