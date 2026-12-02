
module carry_gate(
    input wire c4,
    input wire simd_mode,
    output wire cin_upper
);
assign cin_upper=c4 & (~simd_mode);
endmodule

module cla8_simd(
    input wire [7:0] a,b,
    input wire cin,
    input wire simd_mode,
    output wire [7:0] sum,
    output wire cout
);

wire c4;
wire cin_upper;

carry_gate CG(
    .c4(c4),
    .simd_mode(simd_mode),
    .cin_upper(cin_upper)
);

cla4_adder CLA0(
    .a(a[3:0]),
    .b(b[3:0]),
    .cin(cin),
    .sum(sum[3:0]),
    .cout(c4)
);
cla4_adder CLA1(
    .a(a[7:4]),
    .b(b[7:4]),
    .cin(cin_upper),
    .sum(sum[7:4]),
    .cout(cout)
);
endmodule

module dff8(
    input wire clk,
    input wire rst,
    input wire [7:0] d,
    output wire [7:0] q
);
genvar i ;
generate
    for(i=0;i<8;i=i+1) begin : DFF
    dff D(
        .clk(clk),
        .rst(rst),
        .d(d[i]),
        .q(q[i])
    );
    end
endgenerate
endmodule

module cla8_simd_top(
    input wire clk,
    input wire rst,
    input wire[7:0] a,b,
    input wire cin,
    input wire simd_mode,
    output wire [7:0] sum,
    output wire cout
);
wire [7:0] a_reg,b_reg;
wire cin_reg,simd_reg;
wire[7:0] sum_temp;
wire cout_temp;

dff8 DFF_A(
    .clk(clk),
    .rst(rst),
    .d(a),
    .q(a_reg)
);

dff8 DFF_B(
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

dff DFF_SIMD(
    .clk(clk),
    .rst(rst),
    .d(simd_mode),
    .q(simd_reg)
);

cla8_simd CLA8(
    .a(a_reg),
    .b(b_reg),
    .cin(cin_reg),
    .simd_mode(simd_reg),
    .sum(sum_temp),
    .cout(cout_temp)
);

dff8 DFF_SUM(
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
