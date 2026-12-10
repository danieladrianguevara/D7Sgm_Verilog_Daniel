# SPDX-FileCopyrightText: © 2024 Tiny Tapeout
# SPDX-License-Identifier: Apache-2.0

import cocotb
from cocotb.triggers import Timer

# Tabla del decodificador BCD:
# bit 0 = a, bit 1 = b, ... bit 6 = g
BCD_TABLE = [
    0b0111111,  # 0
    0b0000110,  # 1
    0b1011011,  # 2
    0b1001111,  # 3
    0b1100110,  # 4
    0b1101101,  # 5
    0b1111101,  # 6
    0b0000111,  # 7
    0b1111111,  # 8
    0b1101111,  # 9
    0b1110111,  # A
    0b1111100,  # b
    0b0111001,  # C
    0b1011110,  # d
    0b1111001,  # E
    0b1110001   # F
]

def expected_output(bcd, ce, tst, cc_ac):
    segment = BCD_TABLE[bcd]

    if ce == 0 and tst == 0:
        return segment if cc_ac == 0 else (segment ^ 0x7F)

    if ce == 0 and tst == 1:
        return 0x7F if cc_ac == 0 else 0x00

    # CE = 1: segmentos apagados
    return 0x00 if cc_ac == 0 else 0x7F


@cocotb.test()
async def test_all_combinations(dut):

    dut._log.info("Starting exhaustive functional test")

    tested = 0

    for ce in range(2):
        for tst in range(2):
            for cc_ac in range(2):
                for bcd in range(16):

                    ui_value = (
                        bcd
                        | (ce << 4)
                        | (tst << 5)
                        | (cc_ac << 6)
                    )

                    dut.ui_in.value = ui_value

                    await Timer(10, unit="ns")

                    expected = expected_output(
                        bcd, ce, tst, cc_ac
                    )

                    actual = int(dut.uo_out.value)

                    assert (actual & 0x7F) == expected, (
                        f"FAIL: BCD={bcd:X}, CE={ce}, "
                        f"TST={tst}, CC_AC={cc_ac}, "
                        f"Expected={expected:07b}, "
                        f"Actual={actual & 0x7F:07b}"
                    )

                    assert (actual >> 7) == 0, (
                        "Error: uo_out[7] should remain LOW"
                    )

                    tested += 1

    dut._log.info(
        f"SUCCESS: All {tested} combinations passed"
    )
