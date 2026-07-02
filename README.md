# RISC-V 32I Physical Design with OpenROAD

This project contains a complete physical design flow for a RISC-V 32I core using OpenROAD.

## Project Structure

```
input/      # Netlist, LEF, LIB, SDC, and technology files
scripts/    # OpenROAD Tcl scripts for each design stage
rtl/        # RISC-V 32I RTL source
output/     # Generated reports and layout results
```

## Flow

The physical design flow includes:

1. Design initialization
2. Floorplanning
3. Placement
4. Clock Tree Synthesis (CTS)
5. Routing
6. Report generation

## Requirements

- OpenROAD
- Nangate45 PDK
- Tcl

## Output

The flow generates:

- DEF
- Timing reports

## Reference

- OpenROAD: https://github.com/The-OpenROAD-Project/OpenROAD
- Nangate45 Open Cell Library
