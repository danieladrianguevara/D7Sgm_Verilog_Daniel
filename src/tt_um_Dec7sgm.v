/*
 * Copyright (c) 2026 Daniel Guevara
 * SPDX-License-Identifier: Apache-2.0
 */

`default_nettype none

module tt_um_Dec7sgm (
    input  wire [7:0] ui_in,      // Dedicated inputs - bcd=ui_in[3:0], CE=ui_in[4], TST=ui_in[5], CC_AC=ui_in[6]
    output wire [7:0] uo_out,     // Dedicated outputs - segment = uo_out[6:0]
    input  wire [7:0] uio_in,
    output wire [7:0] uio_out,
    output wire [7:0] uio_oe,
    input  wire       ena,
    input  wire       clk,
    input  wire       rst_n
);

  // All output pins must be assigned. If not used, assign to 0.
  wire [6:0] segmento;

Dec7sgm_CC Dec7sgm_CC_inst(
    .bcd(ui_in[3:0]),
    .segment(segmento)
);

Dec7sgm_func Dec7sgm_func_inst(
    .CE(ui_in[4]),
    .TST(ui_in[5]),
    .CC_AC(ui_in[6]),
    .segmento(segmento),
    .segment(uo_out[6:0])
);

    assign uo_out[7] = 1'b0;
    
// Pines bidireccionales no utilizados
    assign uio_out = 8'b0;
    assign uio_oe  = 8'b0;

// Senales no utilizadas
    wire _unused = &{ena, clk, rst_n, uio_in, 1'b0};
    
endmodule
