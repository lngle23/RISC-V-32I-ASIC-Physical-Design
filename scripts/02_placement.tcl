puts "======================================="
puts "           GLOBAL PLACEMENT"
puts "======================================="

set_wire_rc -signal -layer metal2
set_wire_rc -clock  -layer metal3

# Giam su dung metal2/3 - PG dang chiem nhieu track o day
set_global_routing_layer_adjustment metal2 0.5
set_global_routing_layer_adjustment metal3 0.5
set_global_routing_layer_adjustment metal4 0.3

# Tao buffer zone quanh macro
set_macro_extension 2

# Chạy Global Placement chỉ tập trung vào Routability 
# (Bỏ qua Timing-Driven do thư viện PDK lỗi max_cap)
global_placement \
    -routability_driven \
    -density              0.36 \
    -pad_left             2 \
    -pad_right            2 \
    -init_wirelength_coef 0.25

estimate_parasitics -placement

detailed_placement -max_displacement 20

optimize_mirroring

check_placement -verbose

estimate_parasitics -placement

report_design_area
report_checks -path_delay max -digits 3

write_def SAVE/02_placement.def
puts "======================================="
puts "        PLACEMENT COMPLETED"
puts "======================================="
