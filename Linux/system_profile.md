# System Profile

| Component | Specification |
|-----------|---------------|
| CPU Model | 11th Gen Intel(R) Core(TM) i5-1135G7 @ 2.40GHz |
| CPU Cores | 4 cores / 8 threads |
| Total RAM | 7.6 GiB |
| Available RAM | 7.1 GiB |
| Primary Storage | 512 GB SSD (WSL virtual disk: 1 TB) |
| Operating System | Ubuntu 26.04 LTS (WSL2) |
| Kernel Version | 6.6.87.2-microsoft-standard-WSL2 |

## Binary Number Representation

### Decimal 75 to Binary (repeated division by 2)

| Division | Quotient | Remainder |
|----------|----------|-----------|
| 75 ÷ 2 | 37 | 1 |
| 37 ÷ 2 | 18 | 1 |
| 18 ÷ 2 | 9 | 0 |
| 9 ÷ 2 | 4 | 1 |
| 4 ÷ 2 | 2 | 0 |
| 2 ÷ 2 | 1 | 0 |
| 1 ÷ 2 | 0 | 1 |

Reading the remainders from bottom to top: **75 = 1001011** in binary.

### Binary 110101 to Decimal (positional weights)

| Bit | 1 | 1 | 0 | 1 | 0 | 1 |
|-----|---|---|---|---|---|---|
| Weight | 2⁵ = 32 | 2⁴ = 16 | 2³ = 8 | 2² = 4 | 2¹ = 2 | 2⁰ = 1 |
| Value | 32 | 16 | 0 | 4 | 0 | 1 |

32 + 16 + 0 + 4 + 0 + 1 = **53**

### Why computers use binary

Computers use binary because transistors are electronic switches with only two states, on and off, which makes two-state circuits simple, fast and reliable compared to circuits that must tell many voltage levels apart.
