##########################################################################################
# User-defined variables for logical library setup in dc_setup.tcl
##########################################################################################

set ADDITIONAL_SEARCH_PATH   "/home/e19129/projects/e19-4yp-RISC-V-SoC-With-Neuromorphic-Accelerator-for-SNNs/code/rtl/neuro_int/neuron ./alib-52  ./ref/DBs ./ref/CLIBs ./ref/tech ./scripts"    ;#  Directories containing logic libraries,
                                                                                       #  logic design and script files.

set TARGET_LIBRARY_FILES     "saed32hvt_ss0p75v125c.db saed32hvt_ss0p75vn40c.db saed32lvt_ss0p75v125c.db saed32lvt_ss0p75vn40c.db"                              ;#  Logic cell library files

##########################################################################################
# User-defined variables for physical library setup in dc_setup.tcl
##########################################################################################

set NDM_DESIGN_LIB           "syn_lab"                 ;#  User-defined NDM design library name

set NDM_REFERENCE_LIBS       "saed32_hvt.ndm saed32_lvt.ndm saed32_rvt.ndm"                 ;#  NDM physical cell libraries

set TECH_FILE                "saed32nm_1p9m.tf"              ;#  Technology file

set TLUPLUS_MAX_FILE         "saed32nm_1p9m_Cmax.tluplus"    ;#  Max TLUPlus file

set MAP_FILE                 "saed32nm_tf_itf_tluplus.map"   ;#  Mapping file for TLUplus

######################################################################
# Logical Library Settings
######################################################################
set_app_var search_path    "$search_path $ADDITIONAL_SEARCH_PATH"
set_app_var target_library  $TARGET_LIBRARY_FILES
set_app_var link_library   "* $target_library"


