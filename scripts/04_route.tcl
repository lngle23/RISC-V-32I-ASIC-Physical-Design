puts "======================================="
puts "            ROUTING"
puts "======================================="

set_thread_count 6

set_wire_rc -signal -layer metal2
set_wire_rc -clock  -layer metal3

set_propagated_clock [all_clocks]

# Layer adjustments - giam PG congestion
#set_global_routing_layer_adjustment metal2 0.5
#set_global_routing_layer_adjustment metal3 0.5
#set_global_routing_layer_adjustment metal4 0.3

# Buffer zone quanh macro
set_macro_extension 2

set_routing_layers \
    -signal metal2-metal7 \
    -clock  metal3-metal5

#======================================
# GLOBAL ROUTE
#======================================
global_route \
    -guide_file             SAVE/route.guide \
    -congestion_iterations  30 \
    -congestion_report_file SAVE/congestion.rpt \
    -verbose

check_antennas -verbose

estimate_parasitics -global_routing

#======================================
# REPAIR TIMING (post-GRT)
# Fix timing truoc DRT => giam iteration DRT
#======================================
puts "======================================="
puts "        REPAIR TIMING (post-GRT)"
puts "======================================="

repair_timing \
    -setup \
    -setup_margin        0.1 \
    -max_buffer_percent  20 \
    -verbose

repair_timing \
    -hold \
    -setup_margin        0.1 \
    -hold_margin         0.03 \
    -max_buffer_percent  20 \
    -allow_setup_violations \
    -verbose

detailed_placement -max_displacement 20

# Re-GRT sau repair
global_route \
    -guide_file             SAVE/route_post_repair.guide \
    -congestion_iterations  10 \
    -verbose

estimate_parasitics -global_routing

puts "========== GLOBAL ROUTE DONE =========="

#======================================
# DETAILED ROUTE
#======================================
puts "======================================="
puts "        DETAILED ROUTING"
puts "======================================="

detailed_route \
    -droute_end_iter    20 \
    -output_drc           SAVE/drc.rpt \
    -or_seed              42 \
    -verbose              1

puts "========== DETAILED ROUTE DONE =========="

#======================================
# POST-ROUTE CHECKS
#======================================
check_antennas -verbose

estimate_parasitics -global_routing

report_checks -path_delay max -digits 3
report_checks -path_delay min -digits 3
report_tns
report_wns
report_design_area

write_def SAVE/04_route.def
puts "========== ROUTING DONE =========="
