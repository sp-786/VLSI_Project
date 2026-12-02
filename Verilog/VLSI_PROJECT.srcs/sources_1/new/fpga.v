
module fpga_top(
    input wire clk,
    input wire [15:0] sw,
    input wire cin,
    input wire simd_mode,
    output wire [8:0] led
);

wire [7:0] A, B;
wire [7:0] Sum;
wire Cout;

assign A = sw[7:0];
assign B = sw[15:8];

cla8_simd_top uut(
    .clk(clk),
    .rst(1'b0),
    .a(A),
    .b(B),
    .cin(cin),
    .simd_mode(simd_mode),
    .sum(Sum),
    .cout(Cout)
);

assign led[7:0] = Sum;
assign led[8] = Cout;

endmodule
