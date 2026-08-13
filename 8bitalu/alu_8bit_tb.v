`timescale 1ns/1ps

module alu_8bit_tb;

reg [7:0] A;
reg [7:0] B;
reg [2:0] opcode;

wire [7:0] result;
wire carry;
wire zero;

alu_8bit DUT (
    .A(A),
    .B(B),
    .opcode(opcode),
    .result(result),
    .carry(carry),
    .zero(zero)
);

initial begin

    $dumpfile("alu_8bit.vcd");
    $dumpvars(0, alu_8bit_tb);

    A = 8'd10;
    B = 8'd5;

    opcode = 3'b000;
    #10;
    $display("ADD: A=%d B=%d Result=%d Carry=%b",
             A, B, result, carry);

    opcode = 3'b001;
    #10;
    $display("SUB: A=%d B=%d Result=%d Carry=%b",
             A, B, result, carry);

    opcode = 3'b010;
    #10;
    $display("AND: A=%d B=%d Result=%d",
             A, B, result);

    opcode = 3'b011;
    #10;
    $display("OR : A=%d B=%d Result=%d",
             A, B, result);

    opcode = 3'b100;
    #10;
    $display("XOR: A=%d B=%d Result=%d",
             A, B, result);

    opcode = 3'b101;
    #10;
    $display("NOT: A=%d Result=%d",
             A, result);

    opcode = 3'b110;
    #10;
    $display("INC: A=%d Result=%d",
             A, result);

    opcode = 3'b111;
    #10;
    $display("DEC: A=%d Result=%d",
             A, result);

    #10;
    $finish;

end

endmodule