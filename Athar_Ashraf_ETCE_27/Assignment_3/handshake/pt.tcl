# ==============================================================================
# Synopsys PrimeTime STA Script - top_cdc_handshake
# ==============================================================================

# 1. Set working directory and library paths
set reports_dir [pwd]
set search_path [list . $reports_dir]
set target_library $reports_dir/NangateOpenCellLibrary_fast.db
set link_library [list "*" $target_library]

# 2. Read the gate-level synthesized netlist from Design Compiler
read_verilog $reports_dir/top_cdc_handshake_syn_lib.v
current_design top_cdc_handshake
link_design -verbose

# 3. Timing Constraints (Matching dc.tcl & Testbench: clkA = 10ns, clkB = 23ns)
create_clock -name clkA -period 10.0 [get_ports {clkA}]
create_clock -name clkB -period 23.0 [get_ports {clkB}]

# Declare asynchronous clock domains so PrimeTime skips false CDC timing paths
set_clock_groups -asynchronous -group [get_clocks {clkA}] -group [get_clocks {clkB}]

# Asynchronous resets
set_false_path -from [get_ports {rstA_n rstB_n}]

# Clock uncertainty / transition modeling (optional realistic STA margins)
set_clock_uncertainty 0.1 [all_clocks]

# 4. Update timing and check constraint completeness
update_timing -full
check_timing -verbose > $reports_dir/pt_check_timing.rpt

# 5. Generate PrimeTime STA Reports (Setup, Hold, Constraints, Summary)
report_global_timing > $reports_dir/pt_global_timing.rpt
report_timing -delay_type max -max_paths 10 -nosplit -input_pins -nets > $reports_dir/pt_timing_setup.rpt
report_timing -delay_type min -max_paths 10 -nosplit -input_pins -nets > $reports_dir/pt_timing_hold.rpt
report_constraint -all_violators -nosplit > $reports_dir/pt_violators.rpt
report_clock -attributes -skew > $reports_dir/pt_clocks.rpt
report_analysis_coverage > $reports_dir/pt_coverage.rpt

# 6. Write out SDF for gate-level simulation with timing (optional)
write_sdf $reports_dir/top_cdc_handshake.sdf

# Open PrimeTime GUI (comment out if running pure batch mode)
gui_start

# exit
