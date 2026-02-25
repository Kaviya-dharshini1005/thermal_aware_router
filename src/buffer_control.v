module buffer_controller(
    input clk,
    input reset,
    input write_enable,
    input read_enable,
    output reg full,
    output reg empty
);

reg [3:0] counter;

always @(posedge clk or posedge reset) begin
    if (reset) begin
        counter <= 0;
        full <= 0;
        empty <= 1;
    end else begin
        if (write_enable && !full)
            counter <= counter + 1;
        if (read_enable && !empty)
            counter <= counter - 1;

        full <= (counter == 15);
        empty <= (counter == 0);
    end
end

endmodule