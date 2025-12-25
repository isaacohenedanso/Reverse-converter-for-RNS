module top(R1, R0, R_1, N);
parameter n = 3;
input [n: 0] R1;
input [n-1: 0] R0, R_1;
output [3*n-1: 0] N;

wire [7: 0] from_opA;
wire [7: 0] from_opB;
wire [3: 0] aluOp;
wire [2: 0] shamt, sel;
wire shdir;
wire [7: 0] frommux_A, frommux_B;
wire [7: 0] N_2, N_1;
wire [n-1: 0] N0;
wire Cout_A, Cout_B;
wire is_zero_A;
wire is_zero_B;
wire [n-1: 0] N2, N1;

localparam signed [7: 0] in_AA = (2<<(n-1))-1;
localparam signed [7: 0] in_AB = ((2 << (n-1)) - 1) << 1;
localparam signed [7: 0] in_AC = -((2<<(n-1))+1); localparam signed [7: 0] in_AD = -2;
localparam signed [7: 0] in_AE = (2<<(n-1))<<1; localparam signed [7: 0] in_AF = (2<<n)+(2<<(n-1))-1;

localparam signed [7: 0] in_BA = (2<<(n-1))-1; localparam signed [7: 0] in_BB = ((2<<(n-1))-1)<<1; localparam signed [7: 0] in_BC = (2<<(n-1))+1; localparam signed [7: 0] in_BD = (2<<(n-1))<<1; localparam signed [7: 0] in_BE = -2;
localparam signed [7: 0] in_BF = (2<<(n-1))-3;

// op_A(R1, R0, R_1, A);
op_A from_A(R1, R0, R_1, from_opA);
// op_B(R1, R_1, B);
op_B from_B(R1, R_1, from_opB);

assign is_zero_A = (from_opA == 0)? 1'b1: 1'b0;
assign is_zero_B = (from_opB == 0)? 1'b1: 1'b0;


// decoder(msb_A, msb_B, lsb_A, lsb_B, is_zero_A, is_zero_B, aluOp_A, sel, shamt_A, shdir_A);
decoder dec(from_opA[n+1:n], from_opB[n], from_opA[0], from_opB[0], is_zero_A, is_zero_B,aluOp, sel, shamt, shdir);

// mux(in_A, in_B, in_C, in_D, in_E, in_F, sel, outp);
mux mux_A(in_AA, in_AB, in_AC, in_AD, in_AE, in_AF, sel, frommux_A);
mux mux_B(in_BA, in_BB, in_BC, in_BD, in_BE, in_BF, sel, frommux_B);

// alu(X, Y, S, shift_amount, shift_direction, Outp, Cout);

alu alu_A(from_opA, frommux_A, aluOp, shamt, shdir, N_2, Cout_A);
alu alu_B(from_opB, frommux_B, aluOp, shamt, shdir, N_1, Cout_B);

assign N2 = N_2[n-1: 0];
assign N1 = N_1[n-1: 0];

assign N0 = R0;
assign N = {N2, N1, N0};
endmodule
