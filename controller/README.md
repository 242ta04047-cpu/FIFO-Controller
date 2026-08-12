# FIFO Controller in Verilog

## Description

This project implements a simple **FIFO (First-In, First-Out) Controller using Verilog HDL**.

A FIFO stores data in the order it is written and returns the oldest data first. The design uses memory, read and write pointers, and a counter to manage the stored data.

The FIFO also provides `full` and `empty` status signals to prevent invalid read and write operations.

## Features

* Verilog HDL implementation
* 8-bit data width
* 16-word FIFO depth
* Synchronous read and write
* Write pointer
* Read pointer
* Full flag
* Empty flag
* Testbench included
* VCD waveform generation
* GTKWave simulation support

## FIFO Configuration

| Parameter  |       Value |
| ---------- | ----------: |
| Data Width |      8 bits |
| FIFO Depth |          16 |
| Clock      |      50 MHz |
| Reset      | Synchronous |
| Read       | Synchronous |
| Write      | Synchronous |

## Block Diagram

```text
                  +-------------------+
                  |   FIFO CONTROLLER |
                  |                   |
     data_in ---->|     Memory        |
                  |                   |
     wr_en ------>| Write Pointer     |
                  |                   |
     rd_en ------>| Read Pointer      |
                  |                   |
                  |     Counter       |
                  |                   |
                  +--------+----------+
                           |
                           v
                       data_out

                  +----------------+
                  | Status Signals |
                  |                |
                  | FULL           |
                  | EMPTY          |
                  +----------------+
```

## Working Principle

FIFO means:

**First-In, First-Out**

For example, if the following data is written:

```text
11 → 22 → 33 → 44
```

The data will be read in the same order:

```text
11 → 22 → 33 → 44
```

### Write Operation

When `wr_en` is HIGH and the FIFO is not full:

```text
data_in → Memory
```

The write pointer moves to the next memory location.

### Read Operation

When `rd_en` is HIGH and the FIFO is not empty:

```text
Memory → data_out
```

The read pointer moves to the next memory location.

### Empty Flag

The `empty` signal becomes HIGH when there is no data stored in the FIFO.

```text
empty = 1
```

### Full Flag

The `full` signal becomes HIGH when all 16 memory locations contain data.

```text
full = 1
```

## Project Structure

```text
FIFO-Controller-Verilog/
│
├── README.md
│
├── src/
│   └── fifo_controller.v
│
├── tb/
│   └── fifo_controller_tb.v
│
└── simulation/
    └── simulation_output.txt
```

## Simulation

### Compile

```bash
iverilog -o fifo_sim src/fifo_controller.v tb/fifo_controller_tb.v
```

### Run

```bash
vvp fifo_sim
```

### Expected Output

```text
WRITE: Data = 11
WRITE: Data = 22
WRITE: Data = 33
WRITE: Data = 44
READ : Data = 11
READ : Data = 22
READ : Data = 33
READ : Data = 44
----------------------------------------
FIFO CONTROLLER SIMULATION
----------------------------------------
Data Width : 8 bits
FIFO Depth : 16
Status     : SIMULATION COMPLETED
----------------------------------------
```

## Waveform

The testbench generates:

```text
fifo.vcd
```

Open it using GTKWave:

```bash
gtkwave fifo.vcd
```

Important signals to observe:

```text
clk
rst
wr_en
rd_en
data_in
data_out
full
empty
```

The waveform should show data entering the FIFO during write operations and leaving the FIFO in the same order during read operations.

## Applications

FIFO controllers are commonly used in:

* Digital systems
* FPGA designs
* Processor interfaces
* UART communication
* Data buffering
* Clock-domain interfaces
* Networking systems
* Embedded systems

## Future Improvements

* Parameterized FIFO depth
* Parameterized data width
* Asynchronous FIFO
* Almost-full flag
* Almost-empty flag
* Error detection
* FIFO overflow/underflow detection

## Tools Used

* Verilog HDL
* Icarus Verilog
* GTKWave
* Git
* GitHub

## Author

**Your Name**

## License


