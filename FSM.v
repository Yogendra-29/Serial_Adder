//////////////////////////////////////////////////////////////////////////
//  File 	: FSM							//
//  Description : It has 3 states Reset,Load,Enable			//
//  Inputs	: clk, start, resetn					//
//  Outputs	: load, enable, reset					//
//////////////////////////////////////////////////////////////////////////

module fsm #(parameter length =8) (
    output o_load,
    o_enable,
    o_reset,
    input  i_clk,
    i_start,
    i_resetn
);
  reg [1:0] state, next_state;
  parameter Rst = 0, Ld = 1, En = 2;
  always @(*) begin
    case (state)
      Rst: next_state = i_resetn ? Ld : Rst;
      Ld: next_state = i_resetn ? En : Rst;
      En: next_state = i_resetn ? (i_start ? En : Ld) : Rst;
      default next_state = Rst;
    endcase
  end

  always @(posedge i_clk) begin
    if (!i_resetn) state <= Rst;
    else state <= next_state;
  end

  assign o_reset  = ~i_resetn;
  assign o_load   = (state == Ld);
  assign o_enable = (state == En) & i_start ;
endmodule
//Testbench
module fsm_tb;
  reg clk, start, resetn;
  wire load, enable, reset;
  //Instntiation
  fsm f1 (
      load,
      enable,
      reset,
      clk,
      start,
      resetn
  );
  initial begin
    clk = 1'b0;
    start = 1'b0;
    resetn = 1'b0;
    @(posedge clk) resetn = 1'b1;
  end
  initial begin
    repeat (3) @(posedge clk);
    start = 1'b1;
    @(posedge clk) start = 1'b0;
  end
  always #5 clk = ~clk;
endmodule
