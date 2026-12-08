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
   reg [6:0] segment;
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

     .CE  (CE),            // Dedicated input
     .TST (TST),           // Dedicated input
      .CC_AC (CC_AC),      // Dedicated input
     .bcd(bcd),            // Dedicated inputs
     .segment (segment),   // Dedicated outputs
  );

endmodule
