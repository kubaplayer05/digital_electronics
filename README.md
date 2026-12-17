# digital_electronics

My work from the digital electronics labs (UEC1, AGH), written in SystemVerilog and simulated with the Vivado simulator (`xvlog` / `xelab` / `xsim`).

| Lab | Topic | Folder | Modules |
| --- | --- | --- | --- |
| 1.1 | Getting started | [`uec1-lab01/`](uec1-lab01) | `ex1` (5-input NAND) |
| 1.2 | Combinational circuits | [`uec1-lab02/`](uec1-lab02) | `alarm`, `mux4_4`, `lab2_decoder` |
| 1.3 | Sequential circuits | [`uec1-lab02/`](uec1-lab02) | `counter`, `counters` |
| 1.4 | Finite state machines | [`uec1-lab02/`](uec1-lab02) | `fsm` with a `DONE` state, `led` output and `en` input |
| 1.5 | 7-segment display controller | [`uec1-lab02/`](uec1-lab02) | `ring_counter`, `sseg` (`sseg_mux` + `hex2sseg`), `top`, and `top_basys3` for the Basys 3 board |

Labs 1.2–1.5 build on one project in `uec1-lab02/`, which started from the course template [lkmtm/uec1-lab02-v2026](https://github.com/lkmtm/uec1-lab02-v2026).

## Running the simulations

**uec1-lab01**

```bash
cd uec1-lab01
./run_exercise_lab2.sh
```

**uec1-lab02**: each test lives in `sim/<name>/`. The tests are `alarm`, `mux4_4`, `lab2_decoder`, `counter`, `counters`, `fsm`, `ring_counter`, `sseg` and `top`.

```bash
cd uec1-lab02
source env.sh
run_simulation.py top        # add -g to open the xsim GUI
```

`top_test` sets `MAX_COUNT` to 10 with `defparam` so the display refreshes every few clock cycles. Comment that line out to simulate the real 16 ms refresh.

## Running on the Basys 3

Files for the FPGA build live in `uec1-lab02/fpga/`: the `top_basys3` wrapper, the constraints, the Vivado project config and scripts.

```bash
cd uec1-lab02
source env.sh
generate_bitstream.py        # bitstream ends up in results/top_basys3.bit
vivado -mode tcl -source fpga/scripts/program_fpga.tcl -tclargs results/top_basys3.bit
```

The 16 switches set the four hex digits: `sw[3:0]` is the rightmost digit and `sw[15:12]` the leftmost. `btnC` resets.
