##########################################################################################
# User-defined variables for logical library setup in dc_setup.tcl
##########################################################################################

set ADDITIONAL_SEARCH_PATH   "../ref/DBs ../ref/CLIBs ../ref/tech ./rtl ./scripts"                  ;#  Directories containing logic libraries,
                                                                                       #  logic design and script files.

set TARGET_LIBRARY_FILES     "saed32hvt_ss0p75v125c.db saed32lvt_ss0p75v125c.db"    ;#  Logic cell library files

##########################################################################################
# User-defined variables for physical library setup in dc_setup.tcl
##########################################################################################

set NDM_DESIGN_LIB           "syn_lab.dlib"                 ;#  User-defined NDM design library name

set NDM_REFERENCE_LIBS       "saed32_hvt.ndm saed32_lvt.ndm saed32_rvt.ndm"          ;#  NDM physical cell libraries

set TECH_FILE                "saed32nm_1p9m.tf"              ;#  Technology file

set TLUPLUS_MAX_FILE         "saed32nm_1p9m_Cmax.tluplus"    ;#  Max TLUPlus file

set MAP_FILE                 "saed32nm_tf_itf_tluplus.map"   ;#  Mapping file for TLUplus

######################################################################
# Logical Library Settings
######################################################################
set_app_var search_path    "$search_path $ADDITIONAL_SEARCH_PATH"
set_app_var target_library  $TARGET_LIBRARY_FILES
set_app_var link_library   "* $target_library"

######################################################################
# Physical Library Settings
######################################################################

if {![file isdirectory $NDM_DESIGN_LIB]} {
  create_lib \
    -technology $TECH_FILE \
    -ref_libs   $NDM_REFERENCE_LIBS \
    $NDM_DESIGN_LIB
} else {
  open_lib $NDM_DESIGN_LIB
}

check_library

set_tlu_plus_files \
    -max_tluplus  $TLUPLUS_MAX_FILE \
    -tech2itf_map $MAP_FILE

check_tlu_plus_files

######################################################################
# Read the Design
######################################################################

analyze -f verilog "TOP.v"

elaborate TOP

write_file -hier -f ddc -output ./unmapped/TOP.ddc

######################################################################
# Metal Routing Layer Direction Settings
######################################################################

set_preferred_routing_direction -layers {M1 M3 M5 M7} -direction horizontal
set_preferred_routing_direction -layers {M2 M4 M6 M8 MRDL} -direction vertical

######################################################################
# Compile the Design
######################################################################

source TOP.con

compile_ultra

######################################################################
# Analyze the timing, area and qor
######################################################################

report_timing

report_area

report_qor

######################################################################
# Write out data for ICC2
######################################################################

write -hierarchy -format ddc -output ./mapped/TOP.ddc

write_icc2_files -force -output ./mapped/Top_icc2


exit
