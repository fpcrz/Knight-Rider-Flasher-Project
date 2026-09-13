transcript on
if {[file exists rtl_work]} {
	vdel -lib rtl_work -all
}
vlib rtl_work
vmap work rtl_work

vlog -sv -work work +incdir+C:/Users/Fredy/Documents/CSE3341/cse-3341-fall-2026-lab-01-knight-rider-flasher-fpcrz10/System\ Verilog/clock_ladder {C:/Users/Fredy/Documents/CSE3341/cse-3341-fall-2026-lab-01-knight-rider-flasher-fpcrz10/System Verilog/clock_ladder/clock_ladder.sv}

