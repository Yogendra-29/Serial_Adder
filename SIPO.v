//////////////////////////////////////////////////////////////////////////
//  File 	: Serial In Parallel Out Shift Register			//
//  Description : It takes serial input and gives parallel		//
//  		  Output. 						//
//  Inputs	: clk, enable, reset, in				//
//  Outputs	: out							//
//////////////////////////////////////////////////////////////////////////

module sipo #(
    parameter width = 9
) (
    output reg [width:0] o_out,
    input i_clk,
    i_enable,
    i_reset,
    i_in
);
  always @(posedge i_clk) begin
    if (i_reset) o_out <= 0;
    else if (i_enable) o_out <= {i_in, o_out[width:1]};
    else o_out <= o_out;
  end
endmodule
//Testbench
module sipo_tb;
  parameter width = 9;
  reg clk, enable, reset, in;
  wire [width:0] out;
  //Instantiation
  sipo #(width) s2 (
      out,
      clk,
      enable,
      reset,
      in
  );

  initial begin
    clk = 1'b0;
    reset = 1'b1;
    enable = 1'b0;
    @(posedge clk) {enable, reset} = 2'b10;
  end
  always #5 clk = ~clk;

  initial begin
    in = 1'b1;
    @(posedge clk) in = 1'b1;
    repeat (2) @(posedge clk);
    in = 1'b0;
    repeat (3) @(posedge clk);
    in = 1'b0;
    repeat (4) @(posedge clk);
    in = 1'b1;
    repeat (5) @(posedge clk);
    in = 1'b0;
    repeat (6) @(posedge clk);
    in = 1'b1;
    repeat (7) @(posedge clk);
    in = 1'b1;
    repeat (8) @(posedge clk);
    in = 1'b1;
    repeat (9) @(posedge clk);
    enable = 1'b0;
  end
endmodule

