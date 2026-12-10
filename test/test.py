
# SPDX-FileCopyrightText: © 2024 Tiny Tapeout
# SPDX-License-Identifier: Apache-2.0

import cocotb
from cocotb.triggers import Timer


@cocotb.test()
async def test_project(dut):

    dut._log.info("Starting combinational 7-segment decoder test")

    dut.ui_in.value = 0
    dut.uio_in.value = 0
    dut.ena.value = 1
    dut.clk.value = 0
    dut.rst_n.value = 1

    await Timer(10, unit="ns")

    # Test all 16 BCD input combinations
    for bcd in range(16):

        # ui_in[6:3] = BCD
        # ui_in[2]   = CC_AC
        # ui_in[1]   = TST
        # ui_in[0]   = CE

        for cc_ac in range(2):
            for tst in range(2):
                for ce in range(2):

                    value = (bcd << 3) | (cc_ac << 2) | (tst << 1) | ce

                    dut.ui_in.value = value

                    await Timer(10, unit="ns")

                    dut._log.info(
                        f"BCD={bcd}, CC_AC={cc_ac}, "
                        f"TST={tst}, CE={ce}, "
                        f"OUTPUT={int(dut.uo_out.value):02X}"
                    )

    dut._log.info("Combinational input sweep completed")
