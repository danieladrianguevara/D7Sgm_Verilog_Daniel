`default_nettype none
`timescale 1ns / 1ps

/* This testbench just instantiates the module and makes some convenient wires
   that can be driven / tested by the cocotb test.py.
*/
module tb ();

  // Dump the signals to a FST file. You can view it with gtkwave or surfer.
  initial begin
    $dumpfile("tb.fst");
    $dumpvars(0, tb);
    #1;
  end

  // Wire up the inputs and outputs:
   reg CE;
   reg TST;
   reg CC_AC;
   reg [3:0] bcd;
   reg [7:0] segment;
   
`ifdef GL_TEST
  wire VPWR = 1'b1;
  wire VGND = 1'b0;
`endif

  // Replace tt_um_example with your module name:
  tt_um_Dec7sgm user_project (

      // Include power ports for the Gate Level test:
`ifdef GL_TEST
      .VPWR(VPWR),
      .VGND(VGND),
`endif

     .ui_in({1'b0, CC_AC, TST, CE, bcd}),          // Dedicated inputs
     .uo_out(segment),                             // Dedicated outputs
     .uio_in(),
     .uio_out(),
     .uio_oe(),
     .ena(),
     .clk(),
     .rst_n()
  );

endmodule
