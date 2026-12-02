module sequence_detector (
    input wire clk,
    input wire reset,
    input wire w,
    output wire z
);

    localparam IDLE     = 3'b000;
    localparam S1       = 3'b001;
    localparam S2       = 3'b010;
    localparam S3       = 3'b011;
    localparam S4       = 3'b100;
    localparam S5       = 3'b101;
    localparam S6       = 3'b110;
    localparam DETECTED = 3'b111;

    reg [2:0] state;
    reg [2:0] next_state;

    always @(posedge clk or posedge reset) begin
        if (reset)
            state <= IDLE;
        else
            state <= next_state;
    end

    always @(*) begin
        next_state = IDLE;

        case (state)
            IDLE: begin
                if (w == 1'b0)
                    next_state = S1;
            end

            S1: begin
                if (w == 1'b1)
                    next_state = S2;
                else
                    next_state = S1;
            end

            S2: begin
                if (w == 1'b1)
                    next_state = S3;
                else
                    next_state = S1;
            end

            S3: begin
                if (w == 1'b1)
                    next_state = S4;
                else
                    next_state = S1;
            end

            S4: begin
                if (w == 1'b1)
                    next_state = S5;
                else
                    next_state = S1;
            end

            S5: begin
                if (w == 1'b1)
                    next_state = S6;
                else
                    next_state = S1;
            end

            S6: begin
                if (w == 1'b0)
                    next_state = DETECTED;
                else
                    next_state = S6;
            end

            DETECTED: begin
                if (w == 1'b0)
                    next_state = S1;
            end

            default: next_state = IDLE;
        endcase
    end

    assign z = (state == DETECTED);

endmodule
