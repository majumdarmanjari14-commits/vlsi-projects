
module traffic_light (
    input            clk,
    input            rst_n,
    input            car,
    output reg [2:0] main_light,
    output reg [2:0] side_light
);

    localparam RED = 3'b100,
               YELLOW = 3'b010,
               GREEN = 3'b001;

    localparam MAIN_GREEN  = 2'd0,
               MAIN_YELLOW = 2'd1,
               SIDE_GREEN  = 2'd2,
               SIDE_YELLOW = 2'd3;

    localparam T_MAIN_GREEN = 5,
               T_SIDE_GREEN = 3,
               T_YELLOW = 2;

    reg [1:0] state, next_state;
    reg [3:0] timer;

    // Block 1: State register and timer
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            state <= MAIN_GREEN;
            timer <= 4'd0;
        end
        else if (next_state != state) begin
            state <= next_state;
            timer <= 4'd0;
        end
        else begin
            timer <= timer + 1;
        end
    end

    // Block 2: Next-state logic
    always @(*) begin
        next_state = state;

        case (state)

            MAIN_GREEN:
                if (timer >= T_MAIN_GREEN - 1 && car)
                    next_state = MAIN_YELLOW;

            MAIN_YELLOW:
                if (timer == T_YELLOW - 1)
                    next_state = SIDE_GREEN;

            SIDE_GREEN:
                if (timer == T_SIDE_GREEN - 1)
                    next_state = SIDE_YELLOW;

            SIDE_YELLOW:
                if (timer == T_YELLOW - 1)
                    next_state = MAIN_GREEN;

            default:
                next_state = MAIN_GREEN;

        endcase
    end

    // Block 3: Output logic
    always @(*) begin
        case (state)

            MAIN_GREEN: begin
                main_light = GREEN;
                side_light = RED;
            end

            MAIN_YELLOW: begin
                main_light = YELLOW;
                side_light = RED;
            end

            SIDE_GREEN: begin
                main_light = RED;
                side_light = GREEN;
            end

            SIDE_YELLOW: begin
                main_light = RED;
                side_light = YELLOW;
            end

            default: begin
                main_light = RED;
                side_light = RED;
            end

        endcase
    end

endmodule
