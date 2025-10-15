module alu (
    input [3:0] A, B,
    input [2:0] Sel,
    output reg [3:0] Y,
    output reg Carry,
    output reg Zero
);
    always @(*) begin
        Carry = 0;
        case (Sel)
            3'b000: Y = A + B;          // ADD
            3'b001: Y = A - B;          // SUB
            3'b010: Y = A & B;          // AND
            3'b011: Y = A | B;          // OR
            3'b100: Y = ~A;             // NOT A
            3'b101: Y = A ^ B;          // XOR
            3'b110: Y = A << 1;         // Shift Left
            3'b111: Y = A >> 1;         // Shift Right
        endcase
        Zero = (Y == 4'b0000) ? 1 : 0;
        if (Sel == 3'b000 && (A + B) > 4'b1111)
            Carry = 1;
    end
endmodule