# Linux System Profile

| Component | Specification |
| --- | --- |
| CPU model | Record the `Model name` from `lscpu`. |
| CPU cores | Record the unique core/socket pairs from `lscpu -p=Core,Socket` and the logical CPU count from `lscpu`. |
| RAM | Record the total and available values on the `Mem:` row of `free -h`. |
| Primary storage | Record the relevant disk size and type from `lsblk`. A rotational value of `1` indicates HDD for a physical disk, and `0` indicates nonrotational storage. For a VM, verify the physical drive type separately. |
| Operating system | Record `PRETTY_NAME` from `/etc/os-release`. |
| Linux kernel | Record the kernel release from `uname -a`. |

Run `./Linux/collect_evidence.sh` from the repository root. Copy the workstation specifications printed in the terminal into the table. The script also writes the required command output to `Linux/commands_output.txt`.

## Binary Number Representation

### Decimal 75 to binary

| Division by 2 | Quotient | Remainder |
| --- | ---: | ---: |
| 75 ÷ 2 | 37 | 1 |
| 37 ÷ 2 | 18 | 1 |
| 18 ÷ 2 | 9 | 0 |
| 9 ÷ 2 | 4 | 1 |
| 4 ÷ 2 | 2 | 0 |
| 2 ÷ 2 | 1 | 0 |
| 1 ÷ 2 | 0 | 1 |

Reading the remainders from bottom to top gives **1001011₂**.

### Binary 110101 to decimal

`(1 × 2⁵) + (1 × 2⁴) + (0 × 2³) + (1 × 2²) + (0 × 2¹) + (1 × 2⁰)`

`32 + 16 + 0 + 4 + 0 + 1 = 53`

Computers represent data in binary because electronic circuits can reliably distinguish between two voltage states.
