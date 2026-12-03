`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 25.09.2026 21:48:56
// Design Name: 
// Module Name: CI_Dec7sgm
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////


module CI_Dec7sgm(
    input CE, TST, CC_AC,
    input [3:0] bcd,
    output [6:0] segment
    );
    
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