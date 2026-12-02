

module prefix_block(
    input wire GH,PH,
    input wire GL,PL,
    output wire Gout,Pout
);

assign Gout = GH | (PH & GL);
assign Pout = PH & PL;
endmodule

module pg_block(
    input wire [3:0]a,b,
    output wire [3:0] p,g
);
assign p = a^b;
assign g = a &b;
endmodule

module sum_block(
    input wire [3:0] p,
    input wire [3:0] c,
    output wire [3:0] sum
);

assign sum = p ^ c;

endmodule

module cla4_adder(
    input wire [3:0]a,b,
    input wire cin,
    output wire [3:0] sum,
    output wire cout
);
wire [3:0]p,g;
wire[4:0]c;

wire g10 , p10;
wire g32, p32;
wire g20, p20;
wire g30,p30;

pg_block PG(
    .a(a),
    .b(b),
    .p(p),
    .g(g)
);

prefix_block level1(
    .GH(g[1]) , .PH(p[1]),
    .GL(g[0]) , .PL(p[0]),
    .Gout(g10) , .Pout(p10)
);
prefix_block level2(
    .GH(g[3]) , .PH(p[3]),
    .GL(g[2]) , .PL(p[2]),
    .Gout(g32) , .Pout(p32)
);

prefix_block level_2_2(
    .GH(g[2]) , .PH(p[2]),
    .GL(g10) , .PL(p10),
    .Gout(g20) , .Pout(p20)
);

prefix_block level3(
    .GH(g32) , .PH(p32),
    .GL(g10) , .PL(p10),
    .Gout(g30) , .Pout(p30)
);

assign c[0]=cin;
assign c[1] = g[0] | (p[0]&c[0]);
assign c[2] = g10 | (p10 & c[0]);
assign c[3] = g20 | (p20 & c[0]);
assign c[4] = g30 | (p30 & c[0]);

sum_block SUM(
    .p(p),
    .c(c[3:0]),
    .sum(sum)
);
assign cout = c[4];

endmodule

module dff(
    input wire clk,
    input wire rst,
    input wire d,
    output reg q
);
always @(posedge clk or posedge rst)
begin
   if (rst)
        q <= 1'b0;
    else
        q <= d;
end
endmodule

module dff4(
    input wire clk,
    input wire rst,
    input wire [3:0] d,
    output wire [3:0] q
);
dff D0(.clk(clk), .rst(rst), .d(d[0]), .q(q[0]));
dff D1(.clk(clk), .rst(rst), .d(d[1]), .q(q[1]));
dff D2(.clk(clk), .rst(rst), .d(d[2]), .q(q[2]));
dff D3(.clk(clk), .rst(rst), .d(d[3]), .q(q[3]));

endmodule

module cla4_top(
    input wire clk,
    input wire rst,
    input wire [3:0]a,b,
    input wire cin,
    output wire [3:0] sum,
    output wire cout
);
wire [3:0] a_reg,b_reg;
wire cin_reg;
wire [3:0]sum_temp;
wire cout_temp;

dff4 DFF_A(
    .clk(clk),
    .rst(rst),
    .d(a),
    .q(a_reg)
);
dff4 DFF_B(
    .clk(clk),
    .rst(rst),
    .d(b),
    .q(b_reg)
);
dff DFF_CIN(
    .clk(clk),
    .rst(rst),
    .d(cin),
    .q(cin_reg)
);

cla4_adder CLA(
    .a(a_reg),
    .b(b_reg),
    .cin(cin_reg),
    .sum(sum_temp),
    .cout(cout_temp)
);

dff4 DFF_SUM(
    .clk(clk),
     .rst(rst),
    .d(sum_temp),
    .q(sum)
);
dff DFF_COUT(
    .clk(clk),
     .rst(rst),
    .d(cout_temp),
    .q(cout)
);

endmodule