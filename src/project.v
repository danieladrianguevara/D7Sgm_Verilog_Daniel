/*
 * Copyright (c) 2026 Daniel Guevara
 * SPDX-License-Identifier: Apache-2.0
 */

`default_nettype none

module tt_um_Dec7sgm (
    input  wire [3:0] bcd,      // Dedicated inputs
    output wire [6:0] segment,  // Dedicated outputs
    input  wire       CE,       // chip enable - active low. 1=all segments off
    input  wire       TST,      // to test all the 7 segments
    input  wire       CC_AC     // 0=common cathode function, 1=common anode function
);

  // All output pins must be assigned. If not used, assign to 0.
  wire [6:0] segmento;

Dec7sgm_CC Dec7sgm_CC_inst(
    .bcd(bcd),
    .segment(segmento)
);

Dec7sgm_func Dec7sgm_func_inst(
    .CE(CE),
    .TST(TST),
    .CC_AC(CC_AC),
    .segmento(segmento),
    .segment(segment)
);

endmodule
