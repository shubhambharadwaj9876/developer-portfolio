# System Profile

| Component | Specification |
| --- | --- |
| CPU Model Name and Cores | AMD Ryzen 5 5500U with Radeon Graphics (12 cores shown in /proc/cpuinfo) |
| Total RAM and Available RAM | Check Windows Settings / Task Manager (free -h is not available in default MINGW64 Git Bash) |
| Primary Storage Size and Type | 476G total, 327G used, 149G available (69% used); check storage type (SSD/NVMe) in Windows |
| Operating System and Kernel Version | Windows (MINGW64_NT-10.0-26300), MSYS kernel 3.6.10-710e5275.x86_64 |

## Binary Number Representation

### Decimal 75 to Binary (Repeated Division by 2)
- 75 ÷ 2 = 37, remainder **1**
- 37 ÷ 2 = 18, remainder **1**
- 18 ÷ 2 = 9, remainder **0**
- 9 ÷ 2 = 4, remainder **1**
- 4 ÷ 2 = 2, remainder **0**
- 2 ÷ 2 = 1, remainder **0**
- 1 ÷ 2 = 0, remainder **1**

Reading remainders from bottom to top gives binary **1001011** (8-bit: **01001011**).

### Binary 110101 to Decimal (Positional Weight Method)
- (1 × 2⁵) = 1 × 32 = **32**
- (1 × 2⁴) = 1 × 16 = **16**
- (0 × 2³) = 0 × 8 = **0**
- (1 × 2²) = 1 × 4 = **4**
- (0 × 2¹) = 0 × 2 = **0**
- (1 × 2⁰) = 1 × 1 = **1**

Sum: 32 + 16 + 0 + 4 + 0 + 1 = **53**.

### Why Computers Use Binary Internally
Computers use binary internally because electronic switches and logic gates reliably distinguish between two stable voltage states (on/off or high/low, represented as 1 and 0) even in the presence of electrical noise.
