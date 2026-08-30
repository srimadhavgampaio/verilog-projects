module tb;
reg a,b;
wire out;
and_gate uut(
    .a(a),
    .b(b),
    .out(out)
);
initial begin
    $dumpfile("waves.vcd");
    $dumpvars(0,tb);
    a = 0; b = 0; #10;
    a = 0; b = 1; #10;
    a = 1; b = 0; #10;
    a = 1; b = 1; #10;
    $finish;
end 
endmodule