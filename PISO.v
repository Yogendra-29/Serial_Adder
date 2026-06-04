//////////////////////////////////////////////////////////////////////////
//  File 	: Parallel In Serial Out Shift Register			//
//  Description : It takes parallel input and gives serial		//
//  		  Output. 						//
//  Inputs	: clk, load, enable, in					//
//  Outputs	: out							//
//////////////////////////////////////////////////////////////////////////


module piso #(parameter width = 8)(output reg o_out , input i_clk, i_load, i_enable, [width-1:0]i_in);
  reg [width-1: 0] data;
  always@(posedge i_clk)
  begin
	  if(i_load)
		  data <= i_in;
	  else if(i_enable)
		  {data,o_out} <= {data>>1,data[0]};
	  else
		  o_out<=0;
  end
endmodule
//Testbench
module piso_tb;
  parameter width =8;
  reg clk,load,enable;
  reg [width-1 :0] in;
  wire out;
  // Instantiation
  piso#(width) s1 ( out,clk,load,enable, in);

  initial begin
  clk = 1'b0;
  in = 8'b11011011;
  load = 1'b0;
  enable = 1'b0;
  @(posedge clk) enable = 1'b1;
  repeat(2) @(posedge clk) ; enable = 1'b0;
  repeat(3) @(posedge clk) ; enable = 1'b1;
  end
  always  #5 clk = ~clk;

  initial begin
	  repeat(2) @(posedge clk) ;  load =1'b1;
	  repeat(3) @(posedge clk) ;  load =1'b0;
  end
endmodule

