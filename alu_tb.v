module alu_tb;
reg [3:0] A;
reg [3:0] B;
reg [2:0] opcode;
wire [3:0] Result;
wire Carry;
wire Zero;

integer pass_count = 0;
integer fail_count = 0;

alu uut (
    .A(A),
    .B(B),
    .opcode(opcode),
    .Result(Result),
    .Carry(Carry),
    .Zero(Zero)
);

task check;
    input [3:0] expected_result;
    input expected_carry;
    input [23:0] op_name;
    begin
        #10;
        if (Result === expected_result && Carry === expected_carry) begin
            $display("PASS | %s | A=%b B=%b | Result=%b Carry=%b Zero=%b",
                      op_name, A, B, Result, Carry, Zero);
            pass_count = pass_count + 1;
        end else begin
            $display("FAIL | %s | A=%b B=%b | Expected Result=%b Carry=%b | Got Result=%b Carry=%b",
                      op_name, A, B, expected_result, expected_carry, Result, Carry);
            fail_count = fail_count + 1;
        end
    end
endtask

initial begin
    $display("========== ALU 4-BIT TESTBENCH ==========");

    // --- ADD ---
    A = 4'b0011; B = 4'b0101; opcode = 3'b000;
    check(4'b1000, 0, "ADD     ");

    A = 4'b1111; B = 4'b0001; opcode = 3'b000;
    check(4'b0000, 1, "ADD_CRY ");

    A = 4'b0000; B = 4'b0000; opcode = 3'b000;
    check(4'b0000, 0, "ADD_ZERO");

    // --- SUB ---
    A = 4'b1000; B = 4'b0011; opcode = 3'b001;
    check(4'b0101, 0, "SUB     ");

    A = 4'b0100; B = 4'b0100; opcode = 3'b001;
    check(4'b0000, 0, "SUB_ZERO");

    // --- AND ---
    A = 4'b1100; B = 4'b1010; opcode = 3'b010;
    check(4'b1000, 0, "AND     ");

    A = 4'b1111; B = 4'b1111; opcode = 3'b010;
    check(4'b1111, 0, "AND_ALL1");

    A = 4'b0000; B = 4'b1111; opcode = 3'b010;
    check(4'b0000, 0, "AND_ZERO");

    // --- OR ---
    A = 4'b1100; B = 4'b0011; opcode = 3'b011;
    check(4'b1111, 0, "OR      ");

    A = 4'b0000; B = 4'b0000; opcode = 3'b011;
    check(4'b0000, 0, "OR_ZERO ");

    // --- XOR ---
    A = 4'b1010; B = 4'b0101; opcode = 3'b100;
    check(4'b1111, 0, "XOR     ");

    A = 4'b1111; B = 4'b1111; opcode = 3'b100;
    check(4'b0000, 0, "XOR_SAME");

    // --- NOT A ---
    A = 4'b1010; B = 4'b0000; opcode = 3'b101;
    check(4'b0101, 0, "NOT     ");

    A = 4'b0000; B = 4'b0000; opcode = 3'b101;
    check(4'b1111, 0, "NOT_ZERO");

    // --- SHIFT LEFT ---
    A = 4'b0001; B = 4'b0000; opcode = 3'b110;
    check(4'b0010, 0, "SHL     ");

    A = 4'b1000; B = 4'b0000; opcode = 3'b110;
    check(4'b0000, 0, "SHL_OVF ");

    // --- SHIFT RIGHT ---
    A = 4'b1000; B = 4'b0000; opcode = 3'b111;
    check(4'b0100, 0, "SHR     ");

    A = 4'b0001; B = 4'b0000; opcode = 3'b111;
    check(4'b0000, 0, "SHR_ZERO");

    $display("=========================================");
    $display("TOTAL: %0d PASSED | %0d FAILED", pass_count, fail_count);
    $display("=========================================");

    $finish;
end

endmodule
