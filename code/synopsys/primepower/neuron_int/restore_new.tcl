set_app_var power_enable_rtl_analysis true
set_app_var power_enable_analysis true
set_app_var power_enable_multi_rtl_to_gate_mapping true
set_app_var power_enable_advanced_fsdb_reader true

#set search_path "*  ./ ./INPUT//ndm /home/e19129/projects/e19-4yp-RISC-V-SoC-With Neuromorphic-Accelerator-for-SNNs/code/rtl/neuro_int/neuron"

#power_rtl_report_register_use_cg_logic_clustering
set_app_var power_rtl_report_register_use_cg_logic_clustering true

compute_metrics -reuse TZ_OUTDIR
read_name_mapping
update_power
update_metrics
