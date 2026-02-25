module arbiter(
    input [2:0] request,
    output reg [2:0] grant
);

always @(*) begin
    case (request)
        3'b001: grant = 3'b001;
        3'b010: grant = 3'b010;
        3'b100: grant = 3'b100;
        default: grant = 3'b000;
    endcase
end

endmodule