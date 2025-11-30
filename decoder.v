module decoder(msb_A, msb_B, lsb_A, lsb_B, aluOp_A,  aluOp_B, sel_A, sel_B, shamt_A, shamt_B, shdir_A, shdir_B);

input [1: 0] msb_A;
input msb_B, lsb_A, lsb_B;
output reg [3: 0] aluOp_A, aluOp_B;
output reg [2: 0] sel_A, sel_B, shamt_A, shamt_B;
output reg shdir_A, shdir_B;

always @* begin
    shamt_A <= 3'b001;
    shdir_A <= 1'b1;
    shamt_B <= 3'b001;
    shdir_B <= 1'b1;
    aluOp_A <= 4'b0010;
    aluOp_B <= 4'b0010;

    if({lsb_A, lsb_B} == 2'b00) begin
        if({msb_A[1], msb_B} == 2'b00) begin
            sel_A <= 3'b111;
            sel_B <= 3'b111;
        end
        else if({msb_A[1], msb_B} == 2'b11) begin
            sel_A <= 3'b010;
            sel_B <= 3'b010;
        end
        else if({msb_A[1], msb_B} == 2'b01) begin
            sel_A <= 3'b100;
            sel_B <= 3'b100;
        end
        else if({msb_A[1], msb_B} == 2'b10) begin
            sel_A <= 3'b101;
            sel_B <= 3'b101;
        end
    end
    else if({lsb_A, lsb_B} == 2'b11) begin
        if(msb_A == 2'b10) begin
            sel_A <= 3'b110;
            sel_B <= 3'b110;
        end
        else if(msb_A == 2'b01) begin
            sel_A <= 3'b011;
            sel_B <= 3'b011;
        end
        else begin
            sel_A <= 3'b001;
            sel_B <= 3'b001;
        end
    end
end
endmodule
