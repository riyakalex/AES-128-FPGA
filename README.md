# FPGA-Based Pipelined AES-128 Encryption

A fully unrolled, pipelined AES-128 encryption core
implemented in Verilog HDL and verified using
AMD Vivado 2026.1.

## Project Overview

This project explores the hardware implementation
of the Advanced Encryption Standard (AES-128),
with emphasis on parallel processing, pipelining,
functional verification and FPGA resource analysis.

## Development Environment

- HDL: Verilog
- Tool: AMD Vivado 2026.1
- Target FPGA: Artix-7 XC7A35T-CPG236-1
- Operating System: Ubuntu 22.04 LTS
- Target Clock Frequency: 100 MHz

## Architecture

Plaintext (128 bits)
    |
Initial AddRoundKey
    |
Rounds 1-9:
SubBytes -> ShiftRows -> MixColumns -> AddRoundKey
    |
Final Round:
SubBytes -> ShiftRows -> AddRoundKey
    |
Ciphertext (128 bits)

The architecture uses 11 state register banks
and a valid-signal pipeline. Round keys are
generated using combinational key expansion.

## Features

- AES-128 encryption
- Fully unrolled encryption rounds
- Pipelined data processing
- Combinational key expansion
- Lookup-table-based S-box
- Consecutive block processing with a fixed key
- Self-checking Verilog testbenches
- FPGA synthesis and static timing analysis

## Experimental Results

| Parameter | Result |
|---|---:|
| Slice LUTs | 9,204 |
| LUT Utilization | 44.25% |
| Flip-Flops | 1,419 |
| Register Utilization | 3.41% |
| DSP Blocks | 0 |
| Block RAM | 0 |
| Target Clock | 100 MHz |
| Worst Setup Slack | +4.996 ns |
| Worst Hold Slack | +0.277 ns |
| Total Negative Slack | 0 ns |
| Pipeline Latency | 10 clock periods |
| Initiation Interval | 1 clock cycle |
| Theoretical Core Throughput | 12.8 Gbps |

Timing results are post-synthesis estimates.
Throughput is calculated for continuous input
at 100 MHz and is not a measured hardware result.

## Functional Verification

All seven testbenches passed behavioral simulation.

The standard AES-128 reference vector was verified:

Plaintext:
00112233445566778899aabbccddeeff

Key:
000102030405060708090a0b0c0d0e0f

Expected and observed ciphertext:
69c4e0d86a7b0430d8cdb78070b4c55a

Consecutive-block processing and valid-signal
propagation were also successfully verified.

## Repository Structure

- rtl/          : Verilog design modules
- testbench/    : Functional verification
- constraints/  : XDC clock constraint
- reports/      : Synthesis and timing reports

## Reproducing the Results

1. Create an RTL project in Vivado.
2. Select XC7A35T-CPG236-1 as the target device.
3. Add the Verilog files from rtl/.
4. Add the testbenches as simulation sources.
5. Add constraints/aes_timing.xdc.
6. Run the individual behavioral simulations.
7. Set aes128_pipeline_enc as the synthesis top.
8. Run out-of-context synthesis.
9. Generate utilization and timing reports.

## Current Limitations

- The encryption key must remain stable while
  blocks are in flight through the pipeline.
- No AXI interface or backpressure mechanism.
- Input and output timing delays are unspecified.
- Out-of-context clock skew estimation is limited.
- The original synthesis run was unconstrained;
  the clock constraint was applied before timing
  analysis of the synthesized netlist.
- Physical implementation and FPGA board testing
  have not yet been performed.
- Side-channel resistance has not been evaluated.

## Future Work

- Physical FPGA validation
- AXI4-Stream integration
- Pipelined key expansion
- Area and timing optimization
- AES decryption
- Broader functional verification

## Reference

NIST FIPS 197 - Advanced Encryption Standard (AES)
https://doi.org/10.6028/NIST.FIPS.197-upd1

## Author

Riya K Alex
Electronics and Communication Engineering
University of Visvesvaraya College of Engineering
(UVCE), Bengaluru
