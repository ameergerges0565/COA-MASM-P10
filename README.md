# COA MASM x86 Starter — Project P10 Lookup Table Data Reconstruction Engine

## Project Information
- **Project ID**: MASM-P10
- **Project title**: Lookup Table Data Reconstruction Engine
- **Team number**: Team 5

## Team Members
## Team Members
| Student name | Student ID | Main contribution |
|--------------|------------|-------------------|
| الأمير جرجس عبدالله عطيه | 212400155 | ... |
| أندرو عادل ابرام زاخري | 212400174 | ... |
| ندي أحمد عزت | 212400832 | ... |
| نوران خالد عبدالعظيم | 212401346 | ... |
| سما عمرو أبو الغيث عبد العظيم | 212400488 | ... |

## Application Overview
This MASM x86 application implements a Lookup Table Data Reconstruction Engine for embedded and low-level data processing. The system maintains a table of eight frequently used measurement values and stores byte-sized indices referring to values in that table. The application reconstructs the measurement sequence, records the corresponding relative byte offsets, and calculates the sum of the reconstructed measurements.

The implementation uses indexed and scaled-index addressing to efficiently access table entries, with proper unsigned integer extension for 32-bit accumulation. Six encoded indices are processed to decode their corresponding table values, compute byte offsets (index × 2 for WORD elements), and accumulate the total.

## Implementation Summary
The application processes 6 encoded indices against an 8-entry lookup table of WORD values. For each index:
1. The relative byte offset is calculated as index × 2 (using shift-left operation)
2. The corresponding table value is retrieved using scaled-index addressing
3. The decoded value and offset are stored in their respective arrays
4. The table value is accumulated into a 32-bit total

Key techniques include: zero-based indexing, WORD element size handling with scale factor 2, unsigned extension for accumulation, and indexed memory addressing. The solution handles edge cases including maximum value accumulation (test T03 with all 65535 values) and repeated table values (test T06).

## Build and Execution Instructions
1. Ensure Visual Studio 2022 is installed with "Desktop development with C++" workload
2. Set Irvine32 path: Copy `Irvine.local.props.example` to `Irvine.local.props` and set `IrvineDir` to your Irvine32 folder (e.g., `C:\Irvine`)
3. Open `MASM-P10.sln` in Visual Studio
4. Select `Debug` and `x86` in the solution toolbar
5. Build > Rebuild Solution
6. Press Ctrl+F5 to run the executable
7. Expected output:
   ```
   Decoded values: 65535 10 40 65535 20 30
   Relative byte offsets: 14 0 6 14 2 4
   Total value: 131170
   ```

## Testing Summary
- Public tests passed: 8 (all 8 test cases)
- Public tests failed: 0
- Known limitations: None

## Evidence
All 16 required screenshots (8 test cases × 2 screenshots each) are available in the `Evidence/` folder:
- T01 through T08 Console Output
- T01 through T08 Debugger Evidence

---

**AI-tool usage**: This implementation was created with assistance from Claude Code to generate the MASM assembly code according to the project specification. Both team members have reviewed and understand the computational logic.
