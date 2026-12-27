module nand_gate_tb;

reg A, B;
wire Y;

nand_gate uut(A, B, Y);

initial
begin
    $dumpfile("nand_gate.vcd");
    $dumpvars(0,nand_gate_tb );

    A=0; B=0; #10;
    A=0; B=1; #10;
    A=1; B=0; #10;
    A=1; B=1; #10;

    $finish;
end

endmodule