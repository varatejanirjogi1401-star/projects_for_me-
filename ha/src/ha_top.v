module ha_top(
  input wire [1:0] sw,
  output wire [1:0] led
);
  ha u_ha(
    .a(sw[0]),
    .b(sw[1]),
    .s(led[0]),
    .c(led[1])
  );
endmodule