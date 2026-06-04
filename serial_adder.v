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
module serialadder#(parameter length =8 )(output [length :0]o_sum,input i_clk,i_resetn,i_start,[length-1:0]i_A,[length-1:0]i_B);
  wire carry_in,out_A,out_B,c_out,sum_out,enable,load,reset;
  wire [length:0]temp_sum;
  reg [length+1:0] count;
 // integer count;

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
	  if(!i_resetn | !i_start )
		  count <= { (length+2){1'b1}} ;
	  else if (enable & count !=0 & count != 8 )
		  count <= count>>1;
	  else if (count == 0|count == 8)
		  count <= 8;
  end
  //Assigning Output
  assign o_sum = count== 0 ?temp_sum:o_sum ; 
endmodule

// Testbench 
module ser_add_tb;
  parameter length = 8;
  reg clk,resetn,start;
  reg [length-1:0]A,B;
  wire [length :0]sum;
  // Innstantiation of Top_module
  serialadder#(length) sa1 ( sum, clk,resetn,start,A,B);

  //Test Vectors
  initial begin
	clk=1'b1;
	resetn = 1'b0;	start = 1'b0;
	A = 8'h99;	B = 8'hff;
	repeat(2) @(posedge clk);  resetn = 1'b1;
	 @(posedge clk);  start = 1'b1;
	 repeat(20) @(posedge clk);

	//case 2
	resetn = 1'b0;	start = 1'b0;
	A = 8'hfc;	B = 8'h4;
	repeat(12) @(posedge clk); resetn = 1'b1;
	@(posedge clk);  start = 1'b1;
	repeat (2) @(posedge clk);  start = 1'b0;
	repeat (2) @(posedge clk);  start = 1'b1;
	repeat(20) @(posedge clk);

	// case 3
	resetn = 1'b0;	start = 1'b0;
	A = 8'd125;	B = 8'd56;
	repeat(2) @(posedge clk);
	repeat(2) @(posedge clk); resetn = 1'b1;
	@(posedge clk);  start = 1'b1;
	repeat (2) @(posedge clk);  resetn = 1'b1; start = 1'b0;
	repeat (2) @(posedge clk);  start = 1'b1;
	repeat(20) @(posedge clk);

	// case4
	resetn = 1'b0;	start = 1'b0;
	A = 8'hf7;	B = 8'h7f;
	repeat(2) @(posedge clk);  resetn = 1'b1;
	@(posedge clk);  start = 1'b1;
	repeat(20) @(posedge clk);

	// case 5
	resetn = 1'b1;	start = 1'b0;
	repeat(2)  @(posedge clk); resetn =1'b0;
	A = 8'h0c;	B = 8'hbb;
	repeat(2) @(posedge clk);  resetn = 1'b1;
	@(posedge clk);  start = 1'b1;
	repeat(20) @(posedge clk);

	resetn = 1'b0;	start = 1'b0;
	repeat (2) @(posedge clk) ;
	resetn = 1'b1;	start = 1'b0;
	@(posedge clk) ;
	resetn = 1'b0;	start = 1'b0;
	repeat (2) @(posedge clk) ;
	resetn = 1'b1;	start = 1'b1;

	//case 6
	resetn = 1'b0;  start = 1'b0;
	A = 8'hff;	B = 8'hff;
	repeat(2) @(posedge clk);  resetn = 1'b1;
	@(posedge clk);  start = 1'b1;
	repeat(20) @(posedge clk);

	// case 7
	resetn = 1'b0;	start = 1'b0;
	A = 8'h0;	B = 8'h0;
	repeat(2) @(posedge clk);  resetn = 1'b1;
	@(posedge clk);  start = 1'b1;
	repeat(20) @(posedge clk);
	// case 8
	resetn = 1'b0;	start = 1'b0;
	A = $random;	B = $random;
	repeat(2) @(posedge clk);  resetn = 1'b1;
	@(posedge clk);  start = 1'b1;
	repeat(20) @(posedge clk);

  end
  initial $monitor("time = %0t , resetn = %0b, start = %0b, A = %0d, B = %0d, Sum = %0d ",$time,resetn,start,A,B,sum);
  always #5 clk = ~clk; // clock 
endmodule


