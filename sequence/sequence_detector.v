//=====================================================
// 1011 Sequence Detector (Mealy FSM)
// Overlapping sequences supported
//=====================================================

module sequence_detector(
    input clk,
    input rst,
    input din,
    output reg detected
);

reg [2:0] state;

parameter S0 = 3'd0,
          S1 = 3'd1,
          S2 = 3'd2,
          S3 = 3'd3;

always @(posedge clk or posedge rst) begin
    if (rst) begin
        state <= S0;
        detected <= 0;
    end
    else begin
        detected <= 0;

        case (state)

            S0: begin
                if (din)
                    state <= S1;
                else
                    state <= S0;
            end

            S1: begin
                if (din)
                    state <= S1;
                else
                    state <= S2;
            end

            S2: begin
                if (din)
                    state <= S3;
                else
                    state <= S0;
            end

            S3: begin
                if (din) begin
                    detected <= 1;
                    state <= S1;   // Overlapping support
                end
                else
                    state <= S2;
            end

            default:
                state <= S0;

        endcase
    end
end

endmodule