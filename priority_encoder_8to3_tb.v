`include "priority_encoder_8to3.v"

module tb;
reg  [7:0] i;
wire [2:0] y;
wire valid;

priority_encoder_8to3 uut (
    .i(i),
    .y(y),
    .valid(valid)
);

initial begin
$display("simulation start");
$monitor("time=%0t i=%b  y=%b valid=%b",
          $time, i, y, valid);
repeat(10)begin
{i}=$random;
#10;
end
end
endmodule

