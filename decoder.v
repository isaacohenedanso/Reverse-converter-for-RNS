module decoder(msb_A, msb_B, lsb_A, lsb_B, is_zero_A, is_zero_B, aluOp, sel, shamt, shdir);
parameter n = 3;
input is_zero_A;
input is_zero_B;
input [1: 0] msb_A;
input msb_B, lsb_A, lsb_B;
output reg [3: 0] aluOp;
output reg [2: 0] sel, shamt;
output reg shdir;

always @* begin
    shamt = 3'b001;
    shdir = 1'b1;
    aluOp = 4'b0010;
    sel = 3'b000;

    case ({lsb_A, lsb_B})
        2'b11:
            case(msb_A)
                2'b01: sel = 3'b011; //G3
                2'b10: sel = 3'b110; //G6
                default: sel =  3'b001; //G1
            endcase
        2'b00: begin
            case({is_zero_A, is_zero_B})
                2'b11: sel = 3'b000;
                2'b10: sel = (msb_B == 1'b0)? 3'b000: 3'b010; //G0: G2
                2'b01: sel = (msb_A[1] == 1'b0)? 3'b000: 3'b010; //G0: G2
                2'b00:
                    case ({msb_A[1], msb_B})
                        2'b00: sel = 3'b000; //G0
                        2'b11: sel = 3'b010; //G2
                        2'b01: sel = 3'b100; //G4
                        2'b10: sel = 3'b101; //G5
                    endcase
            endcase
        end
    endcase
end
endmodule
