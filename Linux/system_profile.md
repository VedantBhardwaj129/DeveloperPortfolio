# System Profile — Vedant Bhardwaj

**Student:** Vedant Bhardwaj
**Course:** B.Tech CSE (AI & ML), Section E
**Batch:** 2026–30
**University:** K.R. Mangalam University, Gurugram
**Laptop:** MacBook Air, Apple M5 chip, 16 GB RAM, 1 TB SSD

## Hardware Specifications

| Component | Specification |
|---|---|
| Laptop model | MacBook Air |
| CPU | Apple M5 chip |
| Number of CPU cores | Not specified (not recorded on this machine) |
| Total RAM | 16 GB |
| Available RAM | Not measured on this machine |
| Primary storage | 1 TB SSD |
| Operating system | macOS (version not recorded) |
| Kernel version | Not recorded on this machine |

> Note: The specifications above describe the student's own laptop. The
> command outputs in `commands_output.txt` were captured on the Linux VM
> used to run the commands for this capstone, because the terminal work
> for this lab was done on that machine.

## Binary Number Representation

### Decimal 75 to binary (repeated division by 2)

| Step | Division | Quotient | Remainder |
|---|---|---|---|
| 1 | 75 ÷ 2 | 37 | 1 |
| 2 | 37 ÷ 2 | 18 | 1 |
| 3 | 18 ÷ 2 | 9 | 0 |
| 4 | 9 ÷ 2 | 4 | 1 |
| 5 | 4 ÷ 2 | 2 | 0 |
| 6 | 2 ÷ 2 | 1 | 0 |
| 7 | 1 ÷ 2 | 0 | 1 |

Reading the remainders from the last step back to the first:

**75₁₀ = 1001011₂**

Check: 1×64 + 0×32 + 0×16 + 1×8 + 0×4 + 1×2 + 1×1 = 64 + 8 + 2 + 1 = 75. ✓

### Binary 110101 to decimal (positional weights)

| Bit | 1 | 1 | 0 | 1 | 0 | 1 |
|---|---|---|---|---|---|---|
| Weight | 2⁵ = 32 | 2⁴ = 16 | 2³ = 8 | 2² = 4 | 2¹ = 2 | 2⁰ = 1 |
| Value | 32 | 16 | 0 | 4 | 0 | 1 |

**110101₂ = 32 + 16 + 0 + 4 + 0 + 1 = 53₁₀**

### Why computers use binary

Computers use binary internally because their hardware is built from transistors that have only two stable states — on and off — which map directly to the digits 1 and 0, making binary the simplest and most reliable way to store and process data.
