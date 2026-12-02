# Set report directory to current working directory
set reports_dir [pwd]

# Set target libraries
set target_library $reports_dir/NangateOpenCellLibrary_fast.db
set synthetic_library $reports_dir/dw_foundation.sldb
set link_library "* $target_library $synthetic_library"

# Set file names for the output netlists
set synthesized_verilog_file $reports_dir/top_cdc_handshake_syn_lib.v
set flattened_verilog_file $reports_dir/top_cdc_handshake_syn_flat_lib.v

# Analyze the SystemVerilog source files
analyze -format sverilog [list \
	$reports_dir/fsm_1_handshake.sv \
	$reports_dir/fsm_2_handshake.sv \
	$reports_dir/fsm_3_handshake.sv \
	$reports_dir/top_cdc_handshake.sv \
]

# Elaborate the design
elaborate top_cdc_handshake
current_design top_cdc_handshake
link
uniquify

# Set timing constraints (clkA = 10ns, clkB = 23ns)
create_clock -name clkA -period 10 [get_ports {clkA}]
create_clock -name clkB -period 23 [get_ports {clkB}]
set_clock_groups -asynchronous -group [get_clocks {clkA}] -group [get_clocks {clkB}]
set_false_path -from [get_ports {rstA_n rstB_n}]
set_dont_touch [get_cells -hierarchical *sync_ff*]

check_design -multiple_designs
compile

# Write the synthesized netlist with hierarchy
write -f verilog -hierarchy -o $synthesized_verilog_file

# Generate reports
report_timing -nosplit > $reports_dir/timing.log
report_area > $reports_dir/area.log
report_power -analysis_effort high -hier > $reports_dir/powerheir.log
report_power -analysis_effort high > $reports_dir/power.log

# Flatten the design and write the flattened netlist
ungroup -all -flatten
write -f verilog -o $flattened_verilog_file

# Report power at the cell level
report_power -cell > $reports_dir/powercell.log

# Generate switching activity information file (SAIF)
write_saif -output $reports_dir/ckt1.saif -propagated

# Open GUI after reports finish
gui_start

# exit
