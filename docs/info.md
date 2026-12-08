<!---

This file is used to generate your project datasheet. Please fill in the information below and delete any unused
sections.

You can also include images in this folder and reference them in the markdown. Each image must be less than
512 kb in size, and the combined size of all images must be less than 1 MB.
-->

## How it works

This is a Binary-Coded Hexadecimal circuit that works for common cathode
and common anode 7-segment display.
The main code is tt_um_Dec7sgm.v and it instances the following codes:
- Dec7sgm_func.v (makes the function of the three control signals: 
    -- CE: 1=all segments off, 0=segments depend on bcd, TST and CC_CA signals.
    -- TST: IF CE=0 -> 1=all segments on, 0=all segments off.
    -- CC_CA: 0=common cathode function, 1=common anode function
- Dec7sgm_CC.v (is a simple binary-coded hexadecimal circuit for common cathode, 
  where bcd is the 4-bits input signal and segment is the 7-bits output signal).

## How to test

This is a purely combinational circuit; therefore, the truth table, which defines the entire behavior of the circuit, is presented below:

CE    TST    CC_CA    bcd    segment    comments            
0      0       0      0000   0111111    #0 for common cathode func        
0      0       0	  0001   0000110    #1 for common cathode func        
0      0       0	  0010   1011011    #2 for common cathode func        
0      0       0      0011   1001111    #3 for common cathode func        
0      0       0      0100   1100110    #4 for common cathode func        
0      0       0      0101   1101101    #5 for common cathode func        
0      0       0      0110   1111101    #6 for common cathode func        
0      0       0      0111   0000111    #7 for common cathode func        
0      0       0      1000   1111111    #8 for common cathode func        
0      0       0      1001   1101111    #9 for common cathode func        
0      0       0      1010   1110111    #A for common cathode func        
0      0       0      1011   1111100    #b for common cathode func        
0      0       0      1100   0111001    #C for common cathode func        
0      0       0      1101   1011110    #d for common cathode func        
0      0       0      1110   1111001    #E for common cathode func        
0      0       0      1111   1110001    #F for common cathode func        
0      0       1	  0000   1000000    #0 for common anode func        
0      0       1      0001   1111001    #1 for common anode func        
0      0       1      0010   0100100    #2 for common anode func        
0      0       1      0011   0110000    #3 for common anode func        
0      0       1      0100   0011001    #4 for common anode func        
0      0       1      0101   0010010    #5 for common anode func        
0      0       1      0110   0000010    #6 for common anode func        
0      0       1      0111   1111000    #7 for common anode func        
0      0       1      1000   0000000    #8 for common anode func        
0      0       1      1001   0010000    #9 for common anode func        
0      0       1      1010   0001000    #A for common anode func        
0      0       1      1011   0000011    #b for common anode func        
0      0       1      1100   1000110    #C for common anode func        
0      0       1      1101   0100001    #d for common anode func        
0      0       1      1110   0000110    #E for common anode func        
0      0       1      1111   0001110    #F for common anode func        
0      1       0      xxxx   1111111    #test for common cathode        
0      1       1      xxxx   0000000    #test for common anode        
1      x       0      xxxx   0000000    #all segments off for common cathode func        
1      x       1      xxxx   1111111    #all segments off for common anode func

## External hardware

- 10k pull down for all the inputs (CE, TST, CC_CA and bcd)
- Each output is connected to a 220-ohm resistor, which is then connected to the corresponding LED (segment of the 7-segment display).
