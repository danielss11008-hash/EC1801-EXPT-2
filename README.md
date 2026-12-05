# EXPT 2 - Verification of Logic Gates
### SIMULATION AND VERIFICATION OF AND, OR, AND NOT GATES

## Aim
To design, implement, and verify the functionality of basic AND, OR, and NOT logic gates using Verilog HDL, and verify the functionality using Synopsys VCS and DVE.

## Software Required
- Synopsys VCS
- Synopsys DVE
- Linux Terminal
- Verilog HDL

## Boolean Function
The basic logic gates realize the following Boolean functions:
- **AND:** `Y_AND = A . B`
- **OR:** `Y_OR = A + B`
- **NOT:** `Y_NOT = A'`

## Theory / Synopsis
Logic gates are the basic building blocks of digital systems. NAND and NOR are universal gates. XOR produces 1 when its inputs differ, while XNOR produces 1 when its inputs are equal.

## Files to be Created
| File name | Purpose |
| :--- | :--- |
| `logic_gates.v` | Logic-gate RTL |
| `logic_gates_tb.v` | All input combinations and VCD generation |
| `basic_gates.vcd` | VCD waveform dump generated during simulation |

## Verilog Program
```verilog
module basic_gates (
    input  wire a,
    input  wire b,
    output wire y_and,
    output wire y_or,
    output wire y_not
);
    assign y_and = a & b;   // AND gate
    assign y_or  = a | b;   // OR gate
    assign y_not = ~a;      // NOT gate (inverter)
endmodule
```

## TestBench Program
```verilog
module tb2;
    reg a, b;
    wire y_and, y_or, y_not;

    // Instantiate the design under test (DUT)
    basic_gates uut (
        .a(a),
        .b(b),
        .y_and(y_and),
        .y_or(y_or),
        .y_not(y_not)
    );

    initial begin
        // ---- VCD dump setup ----
        $dumpfile("basic_gates.vcd");   // name of the VCD file to be generated
        $dumpvars(0, tb2);              // dump all signals in this testbench hierarchy

        // ---- Apply all 4 input combinations ----
        $monitor("Time=%0t a=%b b=%b | AND=%b OR=%b NOT(a)=%b", $time, a, b, y_and, y_or, y_not);

        a = 0; b = 0; #10;
        a = 0; b = 1; #10;
        a = 1; b = 0; #10;
        a = 1; b = 1; #10;

        #10 $finish;
    end
endmodule
```

## Truth Table
<img width="940" height="318" alt="image" src="https://github.com/user-attachments/assets/8a343bdb-ffb4-4aac-8b88-cf59eca374a8" />

## Simulation Procedure

**STEP 1 – Open Terminal**  
Open a terminal in the experiment folder.

**STEP 2 – Load Synopsys Environment**
```bash
source /synopsys/start.sh
```

**STEP 3 – Compile Using VCS**
```bash
vcs logic_gates.v logic_gates_tb.v -full64
```
If compilation is successful, VCS generates the simulation executable: `simv`

**STEP 4 – Run Simulation**
```bash
./simv
```
The terminal displays the input combinations and corresponding outputs (`y_and`, `y_or`, `y_not`).  
A VCD waveform file is also generated: `basic_gates.vcd`

**STEP 5 – Open DVE**
```bash
dve -full64
```
Other option:
```bash
dve -full64 &
```
A DVE environment will open.

## DVE Waveform Verification
In DVE:
1. Open the testbench hierarchy (`tb2`).
2. Locate the signals:
   - `a`
   - `b`
   - `y_and`
   - `y_or`
   - `y_not`
3. Add the signals to the waveform window.
4. Run/inspect the waveform.
5. Verify that `y_and = 1` only when `a = 1` AND `b = 1` — the single combination where both inputs are high.
6. Verify that `y_or = 1` whenever `a = 1` OR `b = 1` (any input high forces the output high).
7. Verify that `y_not` is always the exact complement of `a`, regardless of `b`.

The waveform should agree with the truth table.

## Expected Result
The basic logic gates — AND, OR, and NOT — were realized using Verilog HDL:
- `Y_AND = A . B`
- `Y_OR = A + B`
- `Y_NOT = A'`

The design was compiled and simulated using Synopsys VCS, and the functionality was verified using DVE waveform analysis, matching the expected truth table.

## OUTPUT
<!-- Paste your DVE waveform screenshot here -->

## Viva-Voce Questions
1. What is a logic gate?
2. What are the basic logic gates in digital electronics?
3. What is the Boolean expression for an AND gate? An OR gate? A NOT gate?
4. Why is the NOT gate also called an inverter?
5. What is a universal gate, and how can NAND/NOR realize AND, OR, and NOT?
6. What is the purpose of a Verilog testbench?
7. Why is a VCD file generated?
8. What is the purpose of `./simv`?
9. What is the purpose of DVE?
10. What is the difference between simulation and synthesis?
11. What is the difference between `$dumpfile` and `$dumpvars`?

## Result
Thus, the basic AND, OR, and NOT logic gates were designed using Verilog HDL, successfully simulated using Synopsys VCS, and verified using Synopsys DVE.
