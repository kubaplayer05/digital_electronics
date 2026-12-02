# digital_electronics

My work from the digital electronics labs (UEC1, AGH), written in SystemVerilog and simulated with the Vivado simulator (`xvlog` / `xelab` / `xsim`).

| Folder | What's inside |
| --- | --- |
| [`uec1-lab01/`](uec1-lab01) | Lab 1: `ex1` (5-input NAND) with testbenches |
| [`uec1-lab02/`](uec1-lab02) | Lab 2: `lab2_decoder`, `mux4_4`, `alarm` · Lab 3: `counter`, `counters` · `fsm` with `DONE` state and LED output |

`uec1-lab02/` started from the course template [lkmtm/uec1-lab02-v2026](https://github.com/lkmtm/uec1-lab02-v2026).

## Running the simulations

**uec1-lab01**

```bash
cd uec1-lab01
./run_exercise_lab2.sh
```

**uec1-lab02**: each test lives in `sim/<name>/`:

```bash
cd uec1-lab02
source env.sh
run_simulation.py fsm        # add -g to open the xsim GUI
```
