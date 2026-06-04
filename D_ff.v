//////////////////////////////////////////////////////////////////////////
//  File 	: D FlipFlop						//
//  Description : It takes previous carry and gives 			//
//  		  output as carry to Full Adder. 			//
//  Inputs	: clk, reset, data					//
//  Outputs	: q							//
//////////////////////////////////////////////////////////////////////////

module D_ff (
    output reg o_q,
    input i_clk,
    i_reset,
    i_data
);
  always @(posedge i_clk) begin
    if (i_reset) o_q <= 1'b0;
    else o_q <= i_data;
  end
endmodule
//Testbench
module D_ff_tb;
  reg clk, reset, d;
  wire Q;
  // Instantiation
  D_ff d1 (
      Q,
      clk,
      reset,
      d
  );
  initial begin
    clk   = 1'b0;
    reset = 1'b0;
    repeat (2) @(posedge clk);
    reset = 1'b1;
  end
  always #5 clk = ~clk;
  initial begin
    d = 1'b1;
  end
  always @(negedge clk) d = ~d;
endmodule
