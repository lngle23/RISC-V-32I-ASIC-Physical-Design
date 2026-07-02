#======================================
#       FLOORPLAN - riscv32i
#======================================
puts "======================================="
puts "        FLOORPLAN"
puts "======================================="

#======================================
# 1. Initialize Floorplan
#======================================
initialize_floorplan \
    -die_area  "0 0 340 340" \
    -core_area "30 30 310 310" \
    -site      FreePDK45_38x28_10R_NP_162NW_34O

#======================================
# 2. Make Tracks
#======================================
make_tracks

#======================================
# 3. Place Hard Macro (fakeram45_256x32)
# Size: 78.66 x 64.4 um
# Layout:
#   [dmem1]   [dmem3]
#   [dmem0]   [dmem2]
# Dung place_inst thay vi place_cell
#======================================
place_inst -name dmem.dmem0 -origin {30 175}   -orientation R0  -status FIRM
place_inst -name dmem.dmem1 -origin {30 245}  -orientation R0  -status FIRM
place_inst -name dmem.dmem2 -origin {188 175}  -orientation MY  -status FIRM
place_inst -name dmem.dmem3 -origin {188 245}  -orientation MY  -status FIRM

#======================================
# 4. Place IO Pins
#======================================
# Thay dong place_pins cu
source scripts/place_pins_uniform.tcl
#======================================
# 5. Physical Cell Insertion
#======================================
tapcell \
    -tapcell_master TAPCELL_X1 \
    -tap_prefix     TAP \
    -endcap_prefix  ENDCAP \
    -distance       14

#======================================
# 6. Global Power/Ground Connection
#======================================
make_net VDD
make_net VSS

connect_pin VDD VDD
connect_pin VSS VSS

add_global_connection -net VDD -inst_pattern .* -pin VPWR -power
add_global_connection -net VSS -inst_pattern .* -pin VGND -ground
add_global_connection -net VDD -inst_pattern .* -pin VDD  -power
add_global_connection -net VSS -inst_pattern .* -pin VSS  -ground

#======================================
# 7. PDN
#======================================
source scripts/create_pg.tcl

#======================================
# 8. Report & Save
#======================================
report_design_area
write_def SAVE/01_floorplan.def
puts "========== FLOORPLAN DONE =========="
