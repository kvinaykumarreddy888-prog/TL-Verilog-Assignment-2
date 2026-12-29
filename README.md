# TL-Verilog Assignment 2

## Student details
- Student ID: 10421
- Tool: Makerchip
- Language: TL-Verilog

## Operand calculation

| Operand | Calculation | Value |
|---|---|---:|
| A | First two digits: 10 | 10 |
| B | Middle digit: 4 | 4 |
| C | Last two digits: 21 | 21 |
| D | Sum of digits: 1 + 0 + 4 + 2 + 1 | 8 |

## Assigned operation

The last digit of the Student ID is 1, so the assigned operation is:

**Y = (A + B) × C**

Y = (10 + 4) × 21 = 14 × 21 = **294**

## Pipeline configuration
- Second-last digit: 2
- Required pipeline depth: 2 stages
- First digit: 1
- Valid-control condition: accept input data every cycle

## Pipeline partitioning
- Stage `@1`: calculate `A + B`.
- Stage `@2`: multiply the registered sum by the registered value of `C`.
- The valid signal is delayed by one pipeline boundary and accompanies the output.

## Simulation result

The Makerchip waveform shows:
- `A = 10` (hexadecimal `A`)
- `B = 4` (hexadecimal `4`)
- `C = 21` (hexadecimal `15`)
- `sum = 14` (hexadecimal `E`)
- `result = 294` (hexadecimal `126`)
- `valid_out = 1` when the output is meaningful

## Files
- `assignment2.tlv`: TL-Verilog pipeline code section used in Makerchip.
- `screenshots/`: screenshots of the code, pipeline diagram, and waveform.

## Conclusion

The two-stage pipelined arithmetic circuit was implemented and simulated in Makerchip. The final output is 294, matching the manual calculation.
