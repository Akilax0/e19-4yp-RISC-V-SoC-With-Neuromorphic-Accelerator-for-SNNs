# Source the setup file
source setup.tcl

# Create or open the technology library
if {![file exists $NDM_DESIGN_LIB]} { create_lib -technology $TECH_FILE -ref_libs $NDM_REFERENCE_LIBS $NDM_DESIGN_LIB
} else {
    open_lib $NDM_DESIGN_LIB
}

# Check for library issues
check_library

# Set the TLU Plus files
set_tlu_plus_files -max_tluplus $TLUPLUS_MAX_FILE -tech2itf_map $MAP_FILE

# Check correctness of TLU Plus files
check_tlu_plus_files

# Read the design
analyze -f verilog "neuron.v"

# Create the unmapped GTECH cell netlist
elaborate neuron

# Write out the elaborated netlist
write_file -hier -f ddc -output neuron_unmapped.ddc

# Set Metal Routing Directions
set_preferred_routing_direction -layers {M1 M3 M5 M7} -direction horizontal
set_preferred_routing_direction -layers {M2 M4 M6 M8 MRDL} -direction vertical

# Source timing and other constraints
source neuron.con

# Compile the design
compile_ultra

# Generate reports
report_timing
report_area
report_qor

# Write the mapped design
write -hierarchy -format ddc -output neuon_mapped.ddc 
write_icc2_files -force -output neuron_mapped_icc2
