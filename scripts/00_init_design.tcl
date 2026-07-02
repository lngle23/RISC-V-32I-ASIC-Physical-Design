puts "======================================"
puts "        INIT DESIGN"
puts "======================================"
# === LEF ===
read_lef input/lef/NangateOpenCellLibrary.tech.lef
read_lef input/lef/NangateOpenCellLibrary.macro.mod.lef
foreach lef_file [glob input/lef/fakeram45_*.lef] {
    read_lef $lef_file
}

# === LIB ===
read_liberty input/lib/NangateOpenCellLibrary_typical.lib
foreach lib_file [glob input/lib/fakeram45_*.lib] {
    read_liberty $lib_file
}

# === NETLIST ===
read_verilog input/riscv32i_netlist.v
link_design riscv_top

# === CONSTRAINT ===
read_sdc constraint/constraint.sdc

# === CHECK ===
report_design_area
report_checks -unconstrained
report_floating_nets
puts "========== INIT DESIGN DONE =========="

