# System Profile

| Component | Specification |
| :--- | :--- |
| **CPU Model Name & Cores** | AMD Ryzen 5 5600H with Radeon Graphics (6 Physical Cores, 12 Logical Processors) |
| **Total RAM & Available RAM** | Total: 8.00 GB (7.34 GB Usable) / Available: ~1 GB - 2 GB (varies by load; 6.5–7.0 GB in use) |
| **Primary Storage Size & Type** | 477 GB (512 GB class) NVMe SSD (SK hynix PC711 HFS512GDE9X073N) |
| **OS Name & Kernel/Build Version** | Windows 11 Home Single Language (Version 25H2, OS Build 26200.9445) |

---

## Binary Number Representation

### 1. Decimal to Binary Conversion: $75_{10}$

To convert the decimal number $75$ to binary, we repeatedly divide by $2$ and record the remainders:

* $75 \div 2 = 37$ remainder **$1$** (LSB - Least Significant Bit)
* $37 \div 2 = 18$ remainder **$1$**
* $18 \div 2 = 9$ remainder **$0$**
* $9 \div 2 = 4$ remainder **$1$**
* $4 \div 2 = 2$ remainder **$0$**
* $2 \div 2 = 1$ remainder **$0$**
* $1 \div 2 = 0$ remainder **$1$** (MSB - Most Significant Bit)

Reading the remainders from bottom to top (MSB to LSB):
$$75_{10} = 1001011_2$$

### 2. Binary to Decimal Conversion: $110101_2$

Using the positional weight method, each binary digit is multiplied by $2^n$ (where $n$ is its position starting from $0$ on the right):

| Binary Digit | $1$ | $1$ | $0$ | $1$ | $0$ | $1$ |
| :--- | :---: | :---: | :---: | :---: | :---: | :---: |
| **Positional Weight** | $2^5$ | $2^4$ | $2^3$ | $2^2$ | $2^1$ | $2^0$ |
| **Decimal Value** | $32$ | $16$ | $8$ | $4$ | $2$ | $1$ |

$$\begin{aligned}
110101_2 &= (1 \times 2^5) + (1 \times 2^4) + (0 \times 2^3) + (1 \times 2^2) + (0 \times 2^1) + (1 \times 2^0) \\
&= (1 \times 32) + (1 \times 16) + (0 \times 8) + (1 \times 4) + (0 \times 2) + (1 \times 1) \\
&= 32 + 16 + 0 + 4 + 0 + 1 \\
&= 53_{10}
\end{aligned}$$

### 3. Why Computers Use Binary

Computers use binary internally because their fundamental hardware components, such as transistors, operate most reliably as simple electronic switches with two distinct physical states: **ON** (high voltage, represented as $1$) and **OFF** (low voltage, represented as $0$).