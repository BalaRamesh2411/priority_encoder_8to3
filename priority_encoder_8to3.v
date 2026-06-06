module priority_encoder_8to3(
    input  [7:0] i,
    output reg [2:0] y,
    output reg valid
);

always @(*) begin
    valid = 1'b1;

    casex (i)
        8'b1xxxxxxx: y = 3'b111;   // I7 has highest priority
        8'b01xxxxxx: y = 3'b110;   // I6
        8'b001xxxxx: y = 3'b101;   // I5
        8'b0001xxxx: y = 3'b100;   // I4
        8'b00001xxx: y = 3'b011;   // I3
        8'b000001xx: y = 3'b010;   // I2
        8'b0000001x: y = 3'b001;   // I1
        8'b00000001: y = 3'b000;   // I0

        default: begin
            y = 3'b000;
            valid = 1'b0;
        end
    endcase
end

endmodule
