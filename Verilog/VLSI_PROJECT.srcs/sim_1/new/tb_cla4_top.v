`timescale 1ns /1ps 

module tb_cla4_top;

reg clk;
reg rst;
reg [3:0]a,b;
reg cin;

wire [3:0] sum;
wire cout;

cla4_top DUT(
.clk(clk),
.rst(rst),
.a(a),
.b(b),
.cin(cin),
.sum(sum),
.cout(cout)
);

always #5 clk= ~clk;

initial begin
clk=0;
rst=1;
a=0;
b=0;
cin=0;

#12;
 rst = 0; 

a= 4'b1011;
b=4'b1001;
cin=0;

#10;
a = 4'b1111;
b = 4'b0001;
cin = 0;

#10;
a = 4'b1010;
b = 4'b0101;
cin = 1;

#10;
a = 4'b0111;
b = 4'b0011;
cin = 0;

#30;
$finish;

end
endmodule
