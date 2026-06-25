module tb_alu;
reg [3:0] A,B;
reg [2:0] opcode;
wire [3:0] result;
alu_4bit uut(
    .A(A),
    .B(B),
    .opcode(opcode),
    .result(result)
);
initial begin
    $monitor("Time=%0t|op=%b|A=%d,B=%d|result=%d",$time,opcode,A,B,result);
    A=4'd5,B=4'd3;
    opcode=3'b000;#10;
    opcode=3'b010;#10;
    opcode=3'b100;#10;
    $finish
end
endmodule