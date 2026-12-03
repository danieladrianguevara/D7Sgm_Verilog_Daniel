`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 25.09.2026 22:12:23
// Design Name: 
// Module Name: Dec7sgm_func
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


module Dec7sgm_func(
    input CE, TST, CC_AC,
    input [6:0] segmento,
    output [6:0] segment
    );
    
wire [2:0] func;

assign func = {CE, TST, CC_AC};
                                        
assign segment =    (func == 3'b000)?    segmento :     //para cátodo común
                    (func == 3'b001)?   ~segmento :     //para ánodo común
                    (func == 3'b010)?   7'b1111111:     //todos los segmentos prendidos para cátodo común
                    (func == 3'b011)?   7'b0000000:     //todos los segmentos prendidos para ánodo común
                    (func == 3'b100)?   7'b0000000:     //todos los segmentos apagados para cátodo común
                    (func == 3'b110)?   7'b0000000:     //todos los segmentos apagados para cátodo común
                                        7'b1111111;     //todos los segmentos apagados para ánodo común

endmodule
