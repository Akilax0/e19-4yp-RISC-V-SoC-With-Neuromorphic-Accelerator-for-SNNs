set_current_mismatch_config auto_fix 
set_attribute [get_mismatch_types missing_logical_reference] current_repair(auto_fix) create_blackbox

set_app_options -list { plan.macro.allow_unmapped_design true}

set search_path "* ./ ./INPUT//ndm ../../../rtl/neuro_int/neuron"
create_lib neuron_LIB -ref_libs "ts16ncfllogl16hdh090f.ndm  ts16ncfllogl16hdl090f.ndm  ts16ncfslogl16hdh090f.ndm  ts16ncfslogl16hdl090f.ndm " -technology ./INPUT/ts16ncfslogl16hdl090f_m11f2f1f3f2f0f2_UTRDL.tf

analyze -f sv -vcs "-f src.f "
elaborate neuron
set_top_module neuron

source tz_setup.tcl

rtl_opt
save_lib neuron_LIB
save_block neuron_top_block

set_rtl_power_analysis_options -scenario func@cworst -design neuron -strip_path neuron_tb/neuron -fsdb "../../../rtl/neuro_int/neuron/novas.fsdb"  -output_dir TZ_OUTDIR
export_power_data
