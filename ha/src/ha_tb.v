`timescale 1ns/1ps
module ha_tb;
  reg a, b;
  wire s, c;
  ha ha_inst(a, b, s, c);
  initial begin
    $dumpfile("sim/ha.vcd");
    $dumpvars(0, ha_tb);
    a = 0; b = 0; #10;
    a = 0; b = 1; #10;
    a = 1; b = 0; #10;
    a = 1; b = 1; #10;
    $finish;
  end
endmodule