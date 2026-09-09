# Lab 01 — Variable Rate Knight Rider Flasher

**To-Do**

Name: Fredy Pena-Cruz

Student ID: 1001937827

Date: 9/9/2026

# CSE 3341/5357 — Lab Assignment 1

## Variable Rate Knight Rider Flasher

**100 Points**

**Due Date: Sep 18 @ 5:00 PM**

---

## Overview

In this laboratory assignment, you will design, implement, and demonstrate a **Variable Rate Knight Rider Flasher** using **SystemVerilog** and the **DE10-Lite FPGA development board**.

The circuit will illuminate the DE10-Lite red LEDs in a continuous back-and-forth pattern similar to the scanning light on **KITT** from *Knight Rider*.

Only **one LED should be illuminated at a time**.

Your completed design will include:

* 50-MHz FPGA clock input
* On/Off control
* Flash-rate control
* Clock divider
* Up/Down counter
* LED pattern generation
* Binary-to-seven-segment decoder
* Hierarchical SystemVerilog module instantiation
* FPGA pin assignments
* Hardware implementation on the DE10-Lite

---

# 1. Learning Outcomes

After completing this lab, you should be able to:

1. Design a sequential digital system using SystemVerilog.
2. Divide a high-frequency FPGA clock to generate lower-frequency timing signals.
3. Control the operating rate of a sequential circuit.
4. Implement an Up/Down counter.
5. Generate an LED pattern from the state of a counter.
6. Display a decimal value on a seven-segment display.
7. Design a system using multiple SystemVerilog modules.
8. Instantiate lower-level modules inside a top-level module.
9. Compile a SystemVerilog project using Quartus Prime.
10. Assign FPGA pins to pushbuttons, LEDs, clocks, and seven-segment displays.
11. Program and demonstrate a design on the DE10-Lite FPGA.

---

# 2. Hardware and Software

You will need:

### Hardware

* DE10-Lite FPGA Development Board
* USB cable
* Computer capable of running Quartus Prime

### Software

* Quartus Prime Lite
* Questa FPGA Edition
* Git
* GitHub

---

# 3. System Specifications

Design a **Variable Rate Knight Rider Flasher** with the following inputs and outputs.

## Inputs

| Signal     | DE10-Lite Resource          | Description                              |
| ---------- | --------------------------- | ---------------------------------------- |
| `CLOCK_50` | 50-MHz oscillator           | Main FPGA clock                          |
| `KEY1`     | Pushbutton / assigned input | Turns the flasher On or Off              |
| `KEY2`     | Pushbutton / assigned input | Cycles through the available flash rates |

## Outputs

| Signal      | DE10-Lite Resource    | Description                                |
| ----------- | --------------------- | ------------------------------------------ |
| `LEDR[9:0]` | Red LEDs              | Displays the Knight Rider scanning pattern |
| `HEX0[6:0]` | Seven-segment display | Displays the current Up/Down counter value |

---

# 4. Required Behavior

The DE10-Lite provides a **50-MHz clock** through `CLOCK_50`.

Your design must use this clock as the main timebase for the entire circuit.

The red LEDs must illuminate in a continuous back-and-forth pattern.

For example:

```text
LEDR9 → LEDR8 → LEDR7 → ... → LEDR1 → LEDR0
                                        ↓
LEDR9 ← LEDR8 ← LEDR7 ← ... ← LEDR1 ← LEDR0
```

Only **one red LED may be illuminated at a time**.

A conceptual sequence may look like:

```text
1000000000
0100000000
0010000000
0001000000
0000100000
0000010000
0000001000
0000000100
0000000010
0000000001
0000000010
0000000100
...
```

The sequence must repeat continuously while the flasher is enabled.

---

# 5. On/Off Control

`KEY1` controls whether the Knight Rider flasher is running.

The button must behave as a **toggle**.

For example:

```text
Initial State:
Flasher OFF

KEY1 pressed:
Flasher ON

KEY1 pressed again:
Flasher OFF

KEY1 pressed again:
Flasher ON
```

When the flasher is turned off, the LED scanning behavior must stop.

Your implementation should maintain a stored On/Off state rather than requiring the user to continuously hold the button.

---

# 6. Variable Flash Rate

The Knight Rider flasher must support the following four operating rates:

| Rate Selection | Flash Rate |
| -------------: | ---------: |
|              0 |      50 Hz |
|              1 |      25 Hz |
|              2 |    12.5 Hz |
|              3 |    6.25 Hz |

`KEY2` must operate as a **rate-selection toggle**.

Each valid press of `KEY2` should advance to the next rate.

For example:

```text
50 Hz
  ↓ KEY2
25 Hz
  ↓ KEY2
12.5 Hz
  ↓ KEY2
6.25 Hz
  ↓ KEY2
50 Hz
```

The rate selection must wrap around after the final rate.

---

# 7. Clock Divider

The FPGA provides a:

```text
50 MHz CLOCK_50
```

Your circuit must derive the required lower-frequency timing signal from this clock.

The clock-control portion of the design must allow the flasher to operate at:

```text
50 Hz
25 Hz
12.5 Hz
6.25 Hz
```

Do **not** manually control the LEDs using delays.

The LED timing must be generated using sequential hardware driven by `CLOCK_50`.

---

# 8. Up/Down Counter

Your design must contain an **Up/Down Counter**.

The counter determines which LED should currently be illuminated.

The counter must:

* Count in one direction toward one end of the LED array.
* Reverse direction when the end is reached.
* Count toward the opposite end.
* Continue this process indefinitely while the circuit is enabled.

For ten LEDs, the expected count sequence is conceptually:

```text
0
1
2
3
4
5
6
7
8
9
8
7
6
5
4
3
2
1
0
1
...
```

The counter must **not** simply wrap directly from `9` to `0` or from `0` to `9`.

The direction must reverse at each endpoint.

---

# 9. Seven-Segment Display

The current value of the internal Up/Down Counter must be displayed on:

```text
HEX0
```

You must create a **binary-to-seven-segment decoder** module.

For example:

```text
Counter = 0  → HEX0 displays 0
Counter = 1  → HEX0 displays 1
Counter = 2  → HEX0 displays 2
...
Counter = 9  → HEX0 displays 9
```

Remember that the DE10-Lite seven-segment displays are **active-low**.

---

# 10. Required Design Hierarchy

This assignment must use a **top-down hierarchical design**.

Your project must contain a top-level module that connects the FPGA I/O to appropriate lower-level SystemVerilog modules.

Your design must include functionality for:

* Top-level module
* On/Off toggle
* Rate-control toggle
* Clock divider / rate control
* Up/Down counter
* LED output logic
* Seven-segment decoder

You may organize these functions into separate modules as appropriate.

A possible design hierarchy is:

```text
                     +-------------------------+
                     |       Top Module        |
                     |                         |
CLOCK_50 ----------->|                         |---------> LEDR[9:0]
KEY1 --------------->|                         |
KEY2 --------------->|                         |---------> HEX0[6:0]
                     +------------+------------+
                                  |
           +----------------------+----------------------+
           |                      |                      |
           v                      v                      v
     On/Off Toggle          Rate Control          Clock Divider
                                                          |
                                                          v
                                                   Up/Down Counter
                                                          |
                                            +-------------+-------------+
                                            |                           |
                                            v                           v
                                      LED Generation             7-Seg Decoder
```

Your exact organization may differ, but the design must remain hierarchical.

---

# 11. SystemVerilog Requirements

All design modules must be written in **SystemVerilog**.

Use the `.sv` file extension.

All SystemVerilog source files must be stored inside the:

```text
System Verilog/
```

directory.

Example:

```text
System Verilog/
├── lab1.sv
├── clock_divider.sv
├── rate_control.sv
├── updown_counter.sv
└── seven_segment_decoder.sv
```

Your modules should use meaningful:

* Module names
* Signal names
* Port names
* Comments

Your design should be organized so that the function of each module is clear.

---

# 12. Top-Level Module

Create one top-level SystemVerilog module for the complete FPGA design.

The top-level module must include the FPGA I/O required for this assignment.

For example:

```systemverilog
module lab1 (
    input  logic        CLOCK_50,
    input  logic        KEY1,
    input  logic        KEY2,
    output logic [9:0]  LEDR,
    output logic [6:0]  HEX0
);

    // Internal signals

    // Lower-level module instantiations

endmodule
```

You may modify signal names if required by the supplied pin-assignment file or instructor requirements.

The top-level module should primarily connect the lower-level components together.

---

# 13. Module Instantiation

Lower-level modules must be instantiated from the top-level design.

For example:

```systemverilog
updown_counter counter0 (
    .clk       (...),
    .enable    (...),
    .count     (...)
);
```

Do not place the entire design into one large module.

The goal of this lab is partially to demonstrate **hierarchical hardware design and module reuse**.

---

# 14. Quartus Compilation

After completing your design:

1. Open the project in Quartus Prime.
2. Verify that the correct top-level module is selected.
3. Add all required `.sv` files from the **`System Verilog`** directory to the Quartus project.
4. Compile the project.
5. Correct all compilation errors.
6. Review any significant warnings.
7. Verify that Quartus successfully generates the FPGA programming file.

Your final project must compile successfully.

The Quartus project files should remain inside the:

```text
Quartus Project/
```

directory.

Do **not** move or copy your SystemVerilog source files into the `Quartus Project` directory.

---

# 15. Compilation Evidence

After successfully compiling the project, capture a screenshot showing a successful Quartus compilation.

The screenshot should clearly show:

* Project name
* Successful compilation
* `0 errors`

Save the screenshot in:

```text
Screenshots/compilation.png
```

---

# 16. Pin Assignments

Assign the required top-level signals to the appropriate DE10-Lite FPGA pins.

Your design will require pin assignments for:

* `CLOCK_50`
* `KEY1`
* `KEY2`
* `LEDR[9:0]`
* `HEX0[6:0]`

Use the pin assignments provided by the instructor and/or the DE10-Lite documentation.

Verify that:

* All required FPGA I/O signals are assigned.
* The correct pin numbers are used.
* The correct I/O standard is selected where required.

---

# 17. Pin Assignment Evidence

Capture a screenshot showing the pin assignments used for the project.

The screenshot should clearly show the signal names and assigned FPGA pins.

Save the screenshot as:

```text
Screenshots/pin_assignments.png
```

---

# 18. FPGA Demonstration and Video

Program your completed design onto the **DE10-Lite** and record a short demonstration video showing the operation of your design.

The video must be recorded in a **well-lit area**, and the DE10-Lite board, LEDs, pushbuttons, and seven-segment display must be clearly visible.

Your demonstration video must show:

1. The DE10-Lite board running your completed design.
2. The Knight Rider scanning pattern moving across `LEDR[9:0]`.
3. Only one red LED illuminated at a time.
4. The LED pattern reversing direction at both ends.
5. `KEY1` turning the flasher **On and Off**.
6. `KEY2` changing the selected flash rate.
7. Operation at all four required flash rates:

   * 50 Hz
   * 25 Hz
   * 12.5 Hz
   * 6.25 Hz
8. `HEX0` displaying the current Up/Down Counter value.

Upload the demonstration video to the:

```text
Demonstration Video/
```

directory.

Recommended file name:

```text
Demonstration Video/
└── lab1_demo.mp4
```

The demonstration video must be committed and pushed to GitHub as part of your final submission.

---

# 19. Repository Organization

Your final repository should be organized approximately as follows:

```text
Lab1/
│
├── README.md
│
├── System Verilog/
│   ├── lab1.sv
│   ├── on_off_toggle.sv
│   ├── rate_control.sv
│   ├── clock_divider.sv
│   ├── updown_counter.sv
│   └── seven_segment_decoder.sv
│
├── Screenshots/
│   ├── compilation.png
│   └── pin_assignments.png
│
├── Demonstration Video/
│   └── lab1_demo.mp4
│
└── Quartus Project/
    └── <Quartus project files>
```

The exact number of SystemVerilog files may vary depending on your module organization.

All `.sv` source files should remain in the **`System Verilog`** directory.

The **`Quartus Project`** directory should contain the Quartus project files, but should **not contain duplicate copies of your SystemVerilog source files**.

---

# 20. Files That Must Be Submitted

The final GitHub repository must contain all files necessary to inspect, compile, and evaluate your design.

At minimum, submit:

### SystemVerilog

Inside the **`System Verilog`** directory:

* Top-level `.sv` file
* All lower-level `.sv` modules
* Any other SystemVerilog files required by your design

### Quartus

Inside the **`Quartus Project`** directory:

* Quartus project file
* Quartus settings file
* Any other project files necessary to open and compile the design

### Documentation

Inside the **`Screenshots`** directory:

* Successful compilation screenshot
* Pin-assignment screenshot

### Demonstration

Inside the **`Demonstration Video`** directory:

* FPGA demonstration video

Do **not** submit only screenshots of your source code.

Do **not** place SystemVerilog source files inside the **`Quartus Project`** directory.

Your actual SystemVerilog source files must be committed and pushed to GitHub inside the **`System Verilog`** directory.

---

# 21. Git/GitHub Requirements

All work must be committed and pushed to your assignment repository.

Use meaningful commit messages as you develop your design.

Examples:

```bash
git add .
git commit -m "Implement clock divider"
git push
```

```bash
git add .
git commit -m "Add up down counter"
git push
```

```bash
git add .
git commit -m "Complete Lab 1 FPGA implementation"
git push
```

Students are encouraged to commit throughout the development process rather than making only one final commit.

---

# 22. Final Submission Checklist

Before submitting the assignment, verify each item below.

## SystemVerilog

* [ ] Top-level module is included.
* [ ] On/Off toggle is implemented.
* [ ] Rate-control toggle is implemented.
* [ ] Clock divider is implemented.
* [ ] Up/Down Counter is implemented.
* [ ] Counter reverses correctly at `0` and `9`.
* [ ] LED output logic is implemented.
* [ ] Seven-segment decoder is implemented.
* [ ] Lower-level modules are instantiated correctly.
* [ ] All `.sv` files are located in the `System Verilog` directory.
* [ ] SystemVerilog source files are pushed to GitHub.
* [ ] No duplicate SystemVerilog source files are stored in the `Quartus Project` directory.

## Functional Requirements

* [ ] Only one red LED is illuminated at a time.
* [ ] LED pattern moves in both directions.
* [ ] Pattern reverses at each endpoint.
* [ ] `KEY1` turns the flasher On/Off.
* [ ] `KEY2` changes the flash rate.
* [ ] 50-Hz operation works.
* [ ] 25-Hz operation works.
* [ ] 12.5-Hz operation works.
* [ ] 6.25-Hz operation works.
* [ ] `HEX0` displays the counter value.

## Quartus

* [ ] Quartus files are located in the `Quartus Project` directory.
* [ ] Project compiles with 0 errors.
* [ ] All FPGA pins are assigned correctly.
* [ ] Compilation screenshot is included.
* [ ] Pin-assignment screenshot is included.
* [ ] FPGA is successfully programmed.

## Demonstration

* [ ] Demonstration video is located in the `Demonstration Video` directory.
* [ ] Video shows the Knight Rider pattern.
* [ ] Video shows direction reversal.
* [ ] Video shows On/Off operation.
* [ ] Video demonstrates all four rates.
* [ ] Video shows the seven-segment counter display.

## GitHub

* [ ] All required files have been committed.
* [ ] All commits have been pushed.
* [ ] Repository contains the final version of the project.
* [ ] README has been completed.

---

## Final Submission

Your **GitHub assignment repository is your submission**.

Before the deadline, ensure that the final version of your project has been committed and pushed to GitHub.

And finally, use the **gh submit** command to submit your assignment for grading.

A file that exists only on your local computer has **not been submitted**.
