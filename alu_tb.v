`timescale 1ns/1ps
module alu_tb;

    reg [3:0] A, B;
    reg [2:0] Sel;
    wire [3:0] Y;
    wire Carry, Zero;

    alu uut (
        .A(A), .B(B), .Sel(Sel),
        .Y(Y), .Carry(Carry), .Zero(Zero)
    );

    initial begin
        $dumpfile("simulation/waveform.vcd");
        $dumpvars(0, alu_tb);
        
        A = 4'b0011; B = 4'b0001; Sel = 3'b000; #10; // ADD
        A = 4'b0110; B = 4'b0010; Sel = 3'b001; #10; // SUB
        A = 4'b1100; B = 4'b1010; Sel = 3'b010; #10; // AND
        A = 4'b1100; B = 4'b1010; Sel = 3'b011; #10; // OR
        A = 4'b1100; B = 4'b0000; Sel = 3'b100; #10; // NOT A
        A = 4'b1100; B = 4'b1010; Sel = 3'b101; #10; // XOR
        A = 4'b1100; B = 4'b0000; Sel = 3'b110; #10; // Shift Left
        A = 4'b1100; B = 4'b0000; Sel = 3'b111; #10; // Shift Right
        
        $finish;
    end

endmodule