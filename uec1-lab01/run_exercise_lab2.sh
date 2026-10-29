#!/usr/bin/env bash

if [[ -d xsim.dir ]]; then
    rm -rf xsim.dir
fi

xvlog -sv rtl/ex1.sv sim/tb_ex1.sv
xelab --debug typical tb_ex1 --snapshot top_sim
xsim -t xsim_run.tcl top_sim