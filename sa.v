//////////////////////////////////////////////////////////////////////////
//  File 	: Serial Adder						//
//  Description : It takes two N bit inputs and gives N+1 bits Sum	//
//  		  as Output. 						//
//  Inputs	: clk, resetn, start, A, B				//
//  Outputs	: sum							//
//////////////////////////////////////////////////////////////////////////

`include "FSM.v"
`include "PISO.v"
`include "SIPO.v"
`include "Full_Adder.v"
`include "D_ff.v"

// Top Module
module serialadder#(parameter length =8 )(output [length :0]o_sum, input i_clk,i_resetn,i_start,[length-1:0]i_A,[length-1:0]i_B);
  wire carry_in,out_A,out_B,c_out,sum_out,enable,load,reset;
  wire [length:0]temp_sum;
  integer count;

  //FSM instantiation
  fsm f1(load,enable,reset,i_clk,i_start,i_resetn);
  
  //Shift Register instantiation for inputs A and B
  piso#(length) s1(out_A,i_clk,load,enable, i_A);
  piso#(length) s2(out_B,i_clk,load,enable, i_B);
  
  //Full Adder Instantiation
  Full_Adder f2(  sum_out,c_out,  out_A,out_B,carry_in);
  
  //D_Flip_Flop instantiation
  D_ff d1(carry_in,i_clk,reset,c_out);
  
  //Shift Register instantiation for output
  sipo#(length) s3(temp_sum,i_clk,enable,reset,sum_out);
  
  //Counter for asigning output after adding all bits
  
  always@(posedge i_clk)
  begin
	  count <= (enable)? count-1:length+2;
  end
  //Assigning Output
  assign o_sum = count==0 ?temp_sum:o_sum ; 
endmodule

// Testbench 
module ser_d_tb;
  parameter length = 2;
  reg clk,resetn,start;
  reg [length-1:0]A,B;
  wire [length :0]sum;
  // Innstantiation of Top_module
  serialadder#(length) sa1 ( sum, clk,resetn,start,A,B);

  initial begin
	clk=1'b1;
	resetn = 1'b0;
	start = 1'b0;
	A = 2'd0;
	B = 2'd1;
	repeat(2) @(posedge clk);  resetn = 1'b1;
	 @(posedge clk);  start = 1'b1;
	 repeat(20) @(posedge clk);
	 //case 2
	resetn = 1'b0;
	start = 1'b0;
	A = 2'h1;
	B = 2'h2;
	repeat(2) @(posedge clk);
	repeat(12) @(posedge clk); resetn = 1'b1;
	 @(posedge clk);  start = 1'b1;
	 repeat (2) @(posedge clk);  start = 1'b0;
	 repeat (2) @(posedge clk);  start = 1'b1;
	  repeat(20) @(posedge clk);

	  // case 3
	 	resetn = 1'b0;
	start = 1'b0;
	A = 2'd2;
	B = 2'd3;
	repeat(22) @(posedge clk);
	repeat(24) @(posedge clk); resetn = 1'b1;
	 @(posedge clk);  start = 1'b1;
	  repeat (2) @(posedge clk);  resetn = 1'b1; start = 1'b0;
	  repeat (2) @(posedge clk);  start = 1'b1;
	   repeat(20) @(posedge clk);

	  // case4
	 resetn = 1'b0;
	start = 1'b0;
	A = 2'd1;
	B = 2'd3;
	repeat(2) @(posedge clk);  resetn = 1'b1;
	 @(posedge clk);  start = 1'b1;
	  repeat(20) @(posedge clk);

	  // case 5
	 resetn = 1'b1;
	start = 1'b0;
	repeat(28)  @(posedge clk); resetn =1'b0;
	A = 2'd1;
	B = 2'd2;
	repeat(29) @(posedge clk);  resetn = 1'b1;
	 @(posedge clk);  start = 1'b1;
	  repeat(20) @(posedge clk);
	  	  // case 6
	 resetn = 1'b1;
	start = 1'b0;
	repeat(28)  @(posedge clk); resetn =1'b0;
	A = 2'd3;
	B = 2'd2;
	repeat(29) @(posedge clk);  resetn = 1'b1;
	 @(posedge clk);  start = 1'b1;
	  repeat(20) @(posedge clk);












  end
  always #5 clk = ~clk;
endmodule

