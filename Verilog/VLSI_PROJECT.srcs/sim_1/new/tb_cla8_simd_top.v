`timescale 1ns / 1ps
module tb_cla8_simd_top;
reg clk;
reg rst;
reg [7:0] a,b;
reg cin;
reg simd_mode;
wire [7:0] sum;
wire cout;
cla8_simd_top DUT(
.clk(clk),
.rst(rst),
.a(a),
.b(b),
.cin(cin),
.simd_mode(simd_mode),
.sum(sum),
.cout(cout)
);

always #5 clk =~clk;
initial begin
clk=0;
rst=1;
a=0;
b=0;
cin=0;
simd_mode=0;

#12;
rst=0;
a = 8'b00001111;
b = 8'b00000001;
cin = 0;
simd_mode = 0;

#10;
a = 8'b00001111;
b = 8'b00000001;
cin = 0;
simd_mode = 1;

#10;
a = 8'b11111111;
b = 8'b00000001;
cin = 0;
simd_mode = 0;

 #10;
a = 8'b11111111;
b = 8'b00000001;
cin = 0;
simd_mode = 1;

#10;
a = 8'b00001010;
b = 8'b00000101;
cin = 1;
simd_mode = 0;

#10;
    a = 8'b00001010;
    b = 8'b00000101;
    cin = 1;
    simd_mode = 1;

    #30;
    $finish;
end

endmodule


