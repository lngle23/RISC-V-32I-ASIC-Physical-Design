puts "======================================="
puts "        CLOCK TREE SYNTHESIS"
puts "======================================="

set_wire_rc -signal -layer metal2
set_wire_rc -clock  -layer metal3

set_dont_use */TAPCELL*
set_dont_use */FILLCELL*

estimate_parasitics -placement

repair_clock_inverters

clock_tree_synthesis \
    -root_buf  CLKBUF_X3 \
    -buf_list  {CLKBUF_X1 CLKBUF_X2 CLKBUF_X3} \
    -sink_clustering_size         20 \
    -sink_clustering_max_diameter 50 \
    -sink_clustering_enable

set_propagated_clock [all_clocks]

estimate_parasitics -placement

repair_clock_nets -max_wire_length 600

detailed_placement -max_displacement 20

estimate_parasitics -placement

puts "======================================="
puts "        REPAIR TIMING (post-CTS)"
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
    -verbose

detailed_placement -max_displacement 20

estimate_parasitics -placement

report_clock_skew
report_checks -path_delay max -fields {slew cap input_pins} -digits 3
report_checks -path_delay min -fields {slew cap input_pins} -digits 3

write_def SAVE/03_cts.def
puts "========== CTS DONE =========="
