//////////////////////////////////////////////////////////////////////////
//  File 	: Full Adder						//
//  Description : It takes two inputs and previous carry and gives 	//
//  		  output sum and carry. 				//
//  Inputs	: clk, load, enable, in					//
//  Outputs	: out							//
//////////////////////////////////////////////////////////////////////////



module Full_Adder (
    output o_sum,
    o_c_out,
    input  i_a,
    i_b,
    i_c_in
);
  assign {o_c_out, o_sum} = i_a + i_b + i_c_in;
endmodule
//Testbench
module Full_Adder_tb;
  reg a, b, c_in;
  wire sum, c_out;
  // Instantiation
  Full_Adder f1 (
      sum,
      c_out,
      a,
      b,
      c_in
  );
  initial begin
    {a, b, c_in} = 3'b000;
    #10{a, b, c_in} = 3'b001;
    #10{a, b, c_in} = 3'b010;
    #10{a, b, c_in} = 3'b011;
    #10{a, b, c_in} = 3'b100;
    #10{a, b, c_in} = 3'b101;
    #10{a, b, c_in} = 3'b110;
    #10{a, b, c_in} = 3'b111;
  end
endmodule
