# # SPDX-FileCopyrightText: © 2024 Tiny Tapeout
# # SPDX-License-Identifier: Apache-2.0

# import cocotb
# from cocotb.clock import Clock
# from cocotb.triggers import ClockCycles


# @cocotb.test()
# async def test_project(dut):
#     dut._log.info("Start")

#     # Set the clock period to 10 us (100 KHz)
#     clock = Clock(dut.clk, 10, unit="us")
#     cocotb.start_soon(clock.start())

#     # Reset
#     dut._log.info("Reset")
#     dut.ena.value = 1
#     dut.ui_in.value = 0
#     dut.uio_in.value = 0
#     dut.rst_n.value = 0
#     await ClockCycles(dut.clk, 10)
#     dut.rst_n.value = 1

#     dut._log.info("Test project behavior")

#     # Set the input values you want to test
#     dut.ui_in.value = 20
#     dut.uio_in.value = 30

#     # Wait for one clock cycle to see the output values
#     await ClockCycles(dut.clk, 1)

#     # The following assersion is just an example of how to check the output values.
#     # Change it to match the actual expected output of your module:
#     assert dut.uo_out.value == 50

#     # Keep testing the module by changing the input values, waiting for
#     # one or more clock cycles, and asserting the expected output values.



import cocotb
from cocotb.clock import Clock
from cocotb.triggers import ClockCycles

@cocotb.test()
async def test_project(dut):
    dut._log.info("Start")

    # Clock: 10 us period (100 kHz) - OK
    clock = Clock(dut.clk, 10, unit="us")
    cocotb.start_soon(clock.start())

    # --- Reset ---
    dut._log.info("Reset")
    dut.ena.value = 0          # keep disabled during reset
    dut.ui_in.value = 0
    dut.uio_in.value = 0
    dut.rst_n.value = 0
    await ClockCycles(dut.clk, 5)
    dut.rst_n.value = 1
    await ClockCycles(dut.clk, 1)

    # After reset, counter should be 0
    assert dut.uo_out.value.integer == 0, f"Expected 0 after reset, got {dut.uo_out.value.integer}"

    # --- Enable counting ---
    dut._log.info("Enable counting")
    dut.ena.value = 1

    # Wait N cycles and check counter increments by N
    N = 10
    await ClockCycles(dut.clk, N)

    got = dut.uo_out.value.integer
    assert got == N, f"Expected counter={N}, got {got}"

    # --- Disable and verify it stops ---
    dut._log.info("Disable counting")
    dut.ena.value = 0
    hold = dut.uo_out.value.integer
    await ClockCycles(dut.clk, 5)
    got2 = dut.uo_out.value.integer
    assert got2 == hold, f"Expected hold at {hold}, got {got2}"
