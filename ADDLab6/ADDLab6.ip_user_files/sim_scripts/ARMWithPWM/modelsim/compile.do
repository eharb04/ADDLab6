vlib modelsim_lib/work
vlib modelsim_lib/msim

vlib modelsim_lib/msim/xilinx_vip
vlib modelsim_lib/msim/xpm
vlib modelsim_lib/msim/xil_defaultlib
vlib modelsim_lib/msim/axi_infrastructure_v1_1_0
vlib modelsim_lib/msim/axi_vip_v1_1_23
vlib modelsim_lib/msim/processing_system7_vip_v1_0_25
vlib modelsim_lib/msim/smartconnect_v1_0
vlib modelsim_lib/msim/proc_sys_reset_v5_0_17
vlib modelsim_lib/msim/axi_register_slice_v2_1_37
vlib modelsim_lib/msim/blk_mem_gen_v8_4_13

vmap xilinx_vip modelsim_lib/msim/xilinx_vip
vmap xpm modelsim_lib/msim/xpm
vmap xil_defaultlib modelsim_lib/msim/xil_defaultlib
vmap axi_infrastructure_v1_1_0 modelsim_lib/msim/axi_infrastructure_v1_1_0
vmap axi_vip_v1_1_23 modelsim_lib/msim/axi_vip_v1_1_23
vmap processing_system7_vip_v1_0_25 modelsim_lib/msim/processing_system7_vip_v1_0_25
vmap smartconnect_v1_0 modelsim_lib/msim/smartconnect_v1_0
vmap proc_sys_reset_v5_0_17 modelsim_lib/msim/proc_sys_reset_v5_0_17
vmap axi_register_slice_v2_1_37 modelsim_lib/msim/axi_register_slice_v2_1_37
vmap blk_mem_gen_v8_4_13 modelsim_lib/msim/blk_mem_gen_v8_4_13

vlog -work xilinx_vip  -incr -mfcu  -sv -L smartconnect_v1_0 -L axi_vip_v1_1_23 -L processing_system7_vip_v1_0_25 -L xilinx_vip "+incdir+C:/AMDDesignTools/2026.1/Vivado/data/xilinx_vip/include" \
"C:/AMDDesignTools/2026.1/Vivado/data/xilinx_vip/hdl/axi4stream_vip_axi4streampc.sv" \
"C:/AMDDesignTools/2026.1/Vivado/data/xilinx_vip/hdl/axi_vip_axi4pc.sv" \
"C:/AMDDesignTools/2026.1/Vivado/data/xilinx_vip/hdl/xil_common_vip_pkg.sv" \
"C:/AMDDesignTools/2026.1/Vivado/data/xilinx_vip/hdl/axi4stream_vip_pkg.sv" \
"C:/AMDDesignTools/2026.1/Vivado/data/xilinx_vip/hdl/axi_vip_pkg.sv" \
"C:/AMDDesignTools/2026.1/Vivado/data/xilinx_vip/hdl/axi4stream_vip_if.sv" \
"C:/AMDDesignTools/2026.1/Vivado/data/xilinx_vip/hdl/axi_vip_if.sv" \
"C:/AMDDesignTools/2026.1/Vivado/data/xilinx_vip/hdl/clk_vip_if.sv" \
"C:/AMDDesignTools/2026.1/Vivado/data/xilinx_vip/hdl/rst_vip_if.sv" \

vlog -work xpm  -incr -mfcu  -sv -L smartconnect_v1_0 -L axi_vip_v1_1_23 -L processing_system7_vip_v1_0_25 -L xilinx_vip "+incdir+../../../../ADDLab5.gen/sources_1/bd/ARMWithPWM/ipshared/ec67/hdl" "+incdir+../../../../ADDLab5.gen/sources_1/bd/ARMWithPWM/ipshared/df05/hdl" "+incdir+../../../../ADDLab5.gen/sources_1/bd/ARMWithPWM/ipshared/f0b6/hdl/verilog" "+incdir+../../../../ADDLab5.gen/sources_1/bd/ARMWithPWM/ipshared/00fe/hdl/verilog" "+incdir+../../../../ADDLab5.gen/sources_1/bd/ARMWithPWM/ip/ARMWithPWM_acquireToHDMI_AXI_0_0/src/clk_wiz_0" "+incdir+../../../../../../../../../../../AMDDesignTools/2026.1/Vivado/data/rsb/busdef" "+incdir+C:/AMDDesignTools/2026.1/Vivado/data/xilinx_vip/include" \
"C:/AMDDesignTools/2026.1/Vivado/data/ip/xpm/xpm_cdc/hdl/xpm_cdc.sv" \
"C:/AMDDesignTools/2026.1/Vivado/data/ip/xpm/xpm_fifo/hdl/xpm_fifo.sv" \
"C:/AMDDesignTools/2026.1/Vivado/data/ip/xpm/xpm_memory/hdl/xpm_memory.sv" \

vcom -work xpm  -93  \
"C:/AMDDesignTools/2026.1/Vivado/data/ip/xpm/xpm_VCOMP.vhd" \

vcom -work xil_defaultlib  -93  \
"../../../bd/ARMWithPWM/ipshared/1828/hdl/enhancedPwm_AXI_slave_lite_v1_0_S00_AXI.vhd" \
"../../../bd/ARMWithPWM/ipshared/1828/src/basicBuildingBlocksVhdl_package.vhd" \
"../../../bd/ARMWithPWM/ipshared/1828/src/enhancedPwm.vhd" \
"../../../bd/ARMWithPWM/ipshared/1828/src/genericComparator.vhd" \
"../../../bd/ARMWithPWM/ipshared/1828/src/genericCounter.vhd" \
"../../../bd/ARMWithPWM/ipshared/1828/hdl/enhancedPwm_AXI.vhd" \
"../../../bd/ARMWithPWM/ip/ARMWithPWM_enhancedPwm_AXI_0_0/sim/ARMWithPWM_enhancedPwm_AXI_0_0.vhd" \

vlog -work axi_infrastructure_v1_1_0  -incr -mfcu  "+incdir+../../../../ADDLab5.gen/sources_1/bd/ARMWithPWM/ipshared/ec67/hdl" "+incdir+../../../../ADDLab5.gen/sources_1/bd/ARMWithPWM/ipshared/df05/hdl" "+incdir+../../../../ADDLab5.gen/sources_1/bd/ARMWithPWM/ipshared/f0b6/hdl/verilog" "+incdir+../../../../ADDLab5.gen/sources_1/bd/ARMWithPWM/ipshared/00fe/hdl/verilog" "+incdir+../../../../ADDLab5.gen/sources_1/bd/ARMWithPWM/ip/ARMWithPWM_acquireToHDMI_AXI_0_0/src/clk_wiz_0" "+incdir+../../../../../../../../../../../AMDDesignTools/2026.1/Vivado/data/rsb/busdef" "+incdir+C:/AMDDesignTools/2026.1/Vivado/data/xilinx_vip/include" \
"../../../../ADDLab5.gen/sources_1/bd/ARMWithPWM/ipshared/ec67/hdl/axi_infrastructure_v1_1_vl_rfs.v" \

vlog -work axi_vip_v1_1_23  -incr -mfcu  -sv -L smartconnect_v1_0 -L axi_vip_v1_1_23 -L processing_system7_vip_v1_0_25 -L xilinx_vip "+incdir+../../../../ADDLab5.gen/sources_1/bd/ARMWithPWM/ipshared/ec67/hdl" "+incdir+../../../../ADDLab5.gen/sources_1/bd/ARMWithPWM/ipshared/df05/hdl" "+incdir+../../../../ADDLab5.gen/sources_1/bd/ARMWithPWM/ipshared/f0b6/hdl/verilog" "+incdir+../../../../ADDLab5.gen/sources_1/bd/ARMWithPWM/ipshared/00fe/hdl/verilog" "+incdir+../../../../ADDLab5.gen/sources_1/bd/ARMWithPWM/ip/ARMWithPWM_acquireToHDMI_AXI_0_0/src/clk_wiz_0" "+incdir+../../../../../../../../../../../AMDDesignTools/2026.1/Vivado/data/rsb/busdef" "+incdir+C:/AMDDesignTools/2026.1/Vivado/data/xilinx_vip/include" \
"../../../../ADDLab5.gen/sources_1/bd/ARMWithPWM/ipshared/4d28/hdl/axi_vip_v1_1_vl_rfs.sv" \

vlog -work processing_system7_vip_v1_0_25  -incr -mfcu  -sv -L smartconnect_v1_0 -L axi_vip_v1_1_23 -L processing_system7_vip_v1_0_25 -L xilinx_vip "+incdir+../../../../ADDLab5.gen/sources_1/bd/ARMWithPWM/ipshared/ec67/hdl" "+incdir+../../../../ADDLab5.gen/sources_1/bd/ARMWithPWM/ipshared/df05/hdl" "+incdir+../../../../ADDLab5.gen/sources_1/bd/ARMWithPWM/ipshared/f0b6/hdl/verilog" "+incdir+../../../../ADDLab5.gen/sources_1/bd/ARMWithPWM/ipshared/00fe/hdl/verilog" "+incdir+../../../../ADDLab5.gen/sources_1/bd/ARMWithPWM/ip/ARMWithPWM_acquireToHDMI_AXI_0_0/src/clk_wiz_0" "+incdir+../../../../../../../../../../../AMDDesignTools/2026.1/Vivado/data/rsb/busdef" "+incdir+C:/AMDDesignTools/2026.1/Vivado/data/xilinx_vip/include" \
"../../../../ADDLab5.gen/sources_1/bd/ARMWithPWM/ipshared/df05/hdl/processing_system7_vip_v1_0_vl_rfs.sv" \

vlog -work xil_defaultlib  -incr -mfcu  "+incdir+../../../../ADDLab5.gen/sources_1/bd/ARMWithPWM/ipshared/ec67/hdl" "+incdir+../../../../ADDLab5.gen/sources_1/bd/ARMWithPWM/ipshared/df05/hdl" "+incdir+../../../../ADDLab5.gen/sources_1/bd/ARMWithPWM/ipshared/f0b6/hdl/verilog" "+incdir+../../../../ADDLab5.gen/sources_1/bd/ARMWithPWM/ipshared/00fe/hdl/verilog" "+incdir+../../../../ADDLab5.gen/sources_1/bd/ARMWithPWM/ip/ARMWithPWM_acquireToHDMI_AXI_0_0/src/clk_wiz_0" "+incdir+../../../../../../../../../../../AMDDesignTools/2026.1/Vivado/data/rsb/busdef" "+incdir+C:/AMDDesignTools/2026.1/Vivado/data/xilinx_vip/include" \
"../../../bd/ARMWithPWM/ip/ARMWithPWM_processing_system7_0_0/sim/ARMWithPWM_processing_system7_0_0.v" \

vlog -work smartconnect_v1_0  -incr -mfcu  -sv -L smartconnect_v1_0 -L axi_vip_v1_1_23 -L processing_system7_vip_v1_0_25 -L xilinx_vip "+incdir+../../../../ADDLab5.gen/sources_1/bd/ARMWithPWM/ipshared/ec67/hdl" "+incdir+../../../../ADDLab5.gen/sources_1/bd/ARMWithPWM/ipshared/df05/hdl" "+incdir+../../../../ADDLab5.gen/sources_1/bd/ARMWithPWM/ipshared/f0b6/hdl/verilog" "+incdir+../../../../ADDLab5.gen/sources_1/bd/ARMWithPWM/ipshared/00fe/hdl/verilog" "+incdir+../../../../ADDLab5.gen/sources_1/bd/ARMWithPWM/ip/ARMWithPWM_acquireToHDMI_AXI_0_0/src/clk_wiz_0" "+incdir+../../../../../../../../../../../AMDDesignTools/2026.1/Vivado/data/rsb/busdef" "+incdir+C:/AMDDesignTools/2026.1/Vivado/data/xilinx_vip/include" \
"../../../../ADDLab5.gen/sources_1/bd/ARMWithPWM/ipshared/f0b6/hdl/sc_util_v1_0_vl_rfs.sv" \

vcom -work proc_sys_reset_v5_0_17  -93  \
"../../../../ADDLab5.gen/sources_1/bd/ARMWithPWM/ipshared/9438/hdl/proc_sys_reset_v5_0_rfs.vhd" \

vcom -work smartconnect_v1_0  -93  \
"../../../../ADDLab5.gen/sources_1/bd/ARMWithPWM/ipshared/21d5/hdl/sc_ultralite_v1_0_rfs.vhd" \

vlog -work smartconnect_v1_0  -incr -mfcu  -sv -L smartconnect_v1_0 -L axi_vip_v1_1_23 -L processing_system7_vip_v1_0_25 -L xilinx_vip "+incdir+../../../../ADDLab5.gen/sources_1/bd/ARMWithPWM/ipshared/ec67/hdl" "+incdir+../../../../ADDLab5.gen/sources_1/bd/ARMWithPWM/ipshared/df05/hdl" "+incdir+../../../../ADDLab5.gen/sources_1/bd/ARMWithPWM/ipshared/f0b6/hdl/verilog" "+incdir+../../../../ADDLab5.gen/sources_1/bd/ARMWithPWM/ipshared/00fe/hdl/verilog" "+incdir+../../../../ADDLab5.gen/sources_1/bd/ARMWithPWM/ip/ARMWithPWM_acquireToHDMI_AXI_0_0/src/clk_wiz_0" "+incdir+../../../../../../../../../../../AMDDesignTools/2026.1/Vivado/data/rsb/busdef" "+incdir+C:/AMDDesignTools/2026.1/Vivado/data/xilinx_vip/include" \
"../../../../ADDLab5.gen/sources_1/bd/ARMWithPWM/ipshared/21d5/hdl/sc_ultralite_v1_0_rfs.sv" \

vlog -work xil_defaultlib  -incr -mfcu  -sv -L smartconnect_v1_0 -L axi_vip_v1_1_23 -L processing_system7_vip_v1_0_25 -L xilinx_vip "+incdir+../../../../ADDLab5.gen/sources_1/bd/ARMWithPWM/ipshared/ec67/hdl" "+incdir+../../../../ADDLab5.gen/sources_1/bd/ARMWithPWM/ipshared/df05/hdl" "+incdir+../../../../ADDLab5.gen/sources_1/bd/ARMWithPWM/ipshared/f0b6/hdl/verilog" "+incdir+../../../../ADDLab5.gen/sources_1/bd/ARMWithPWM/ipshared/00fe/hdl/verilog" "+incdir+../../../../ADDLab5.gen/sources_1/bd/ARMWithPWM/ip/ARMWithPWM_acquireToHDMI_AXI_0_0/src/clk_wiz_0" "+incdir+../../../../../../../../../../../AMDDesignTools/2026.1/Vivado/data/rsb/busdef" "+incdir+C:/AMDDesignTools/2026.1/Vivado/data/xilinx_vip/include" \
"../../../bd/ARMWithPWM/ip/ARMWithPWM_axi_smc_0/bd_0/ip/ip_0/sim/bd_634f_sc_ul_0.sv" \

vlog -work xil_defaultlib  -incr -mfcu  "+incdir+../../../../ADDLab5.gen/sources_1/bd/ARMWithPWM/ipshared/ec67/hdl" "+incdir+../../../../ADDLab5.gen/sources_1/bd/ARMWithPWM/ipshared/df05/hdl" "+incdir+../../../../ADDLab5.gen/sources_1/bd/ARMWithPWM/ipshared/f0b6/hdl/verilog" "+incdir+../../../../ADDLab5.gen/sources_1/bd/ARMWithPWM/ipshared/00fe/hdl/verilog" "+incdir+../../../../ADDLab5.gen/sources_1/bd/ARMWithPWM/ip/ARMWithPWM_acquireToHDMI_AXI_0_0/src/clk_wiz_0" "+incdir+../../../../../../../../../../../AMDDesignTools/2026.1/Vivado/data/rsb/busdef" "+incdir+C:/AMDDesignTools/2026.1/Vivado/data/xilinx_vip/include" \
"../../../bd/ARMWithPWM/ip/ARMWithPWM_axi_smc_0/bd_0/sim/bd_634f.v" \

vlog -work smartconnect_v1_0  -incr -mfcu  -sv -L smartconnect_v1_0 -L axi_vip_v1_1_23 -L processing_system7_vip_v1_0_25 -L xilinx_vip "+incdir+../../../../ADDLab5.gen/sources_1/bd/ARMWithPWM/ipshared/ec67/hdl" "+incdir+../../../../ADDLab5.gen/sources_1/bd/ARMWithPWM/ipshared/df05/hdl" "+incdir+../../../../ADDLab5.gen/sources_1/bd/ARMWithPWM/ipshared/f0b6/hdl/verilog" "+incdir+../../../../ADDLab5.gen/sources_1/bd/ARMWithPWM/ipshared/00fe/hdl/verilog" "+incdir+../../../../ADDLab5.gen/sources_1/bd/ARMWithPWM/ip/ARMWithPWM_acquireToHDMI_AXI_0_0/src/clk_wiz_0" "+incdir+../../../../../../../../../../../AMDDesignTools/2026.1/Vivado/data/rsb/busdef" "+incdir+C:/AMDDesignTools/2026.1/Vivado/data/xilinx_vip/include" \
"../../../../ADDLab5.gen/sources_1/bd/ARMWithPWM/ipshared/3d9a/hdl/sc_mmu_v1_0_vl_rfs.sv" \
"../../../../ADDLab5.gen/sources_1/bd/ARMWithPWM/ipshared/7785/hdl/sc_transaction_regulator_v1_0_vl_rfs.sv" \
"../../../../ADDLab5.gen/sources_1/bd/ARMWithPWM/ipshared/3051/hdl/sc_si_converter_v1_0_vl_rfs.sv" \
"../../../../ADDLab5.gen/sources_1/bd/ARMWithPWM/ipshared/00fe/hdl/sc_node_v1_0_vl_rfs.sv" \
"../../../../ADDLab5.gen/sources_1/bd/ARMWithPWM/ipshared/0848/hdl/sc_switchboard_v1_0_vl_rfs.sv" \
"../../../../ADDLab5.gen/sources_1/bd/ARMWithPWM/ipshared/852f/hdl/sc_axi2sc_v1_0_vl_rfs.sv" \
"../../../../ADDLab5.gen/sources_1/bd/ARMWithPWM/ipshared/fca9/hdl/sc_sc2axi_v1_0_vl_rfs.sv" \
"../../../../ADDLab5.gen/sources_1/bd/ARMWithPWM/ipshared/c7d2/hdl/sc_exit_v1_0_vl_rfs.sv" \

vlog -work axi_register_slice_v2_1_37  -incr -mfcu  "+incdir+../../../../ADDLab5.gen/sources_1/bd/ARMWithPWM/ipshared/ec67/hdl" "+incdir+../../../../ADDLab5.gen/sources_1/bd/ARMWithPWM/ipshared/df05/hdl" "+incdir+../../../../ADDLab5.gen/sources_1/bd/ARMWithPWM/ipshared/f0b6/hdl/verilog" "+incdir+../../../../ADDLab5.gen/sources_1/bd/ARMWithPWM/ipshared/00fe/hdl/verilog" "+incdir+../../../../ADDLab5.gen/sources_1/bd/ARMWithPWM/ip/ARMWithPWM_acquireToHDMI_AXI_0_0/src/clk_wiz_0" "+incdir+../../../../../../../../../../../AMDDesignTools/2026.1/Vivado/data/rsb/busdef" "+incdir+C:/AMDDesignTools/2026.1/Vivado/data/xilinx_vip/include" \
"../../../../ADDLab5.gen/sources_1/bd/ARMWithPWM/ipshared/8c55/hdl/axi_register_slice_v2_1_rfs.v" \

vlog -work xil_defaultlib  -incr -mfcu  -sv -L smartconnect_v1_0 -L axi_vip_v1_1_23 -L processing_system7_vip_v1_0_25 -L xilinx_vip "+incdir+../../../../ADDLab5.gen/sources_1/bd/ARMWithPWM/ipshared/ec67/hdl" "+incdir+../../../../ADDLab5.gen/sources_1/bd/ARMWithPWM/ipshared/df05/hdl" "+incdir+../../../../ADDLab5.gen/sources_1/bd/ARMWithPWM/ipshared/f0b6/hdl/verilog" "+incdir+../../../../ADDLab5.gen/sources_1/bd/ARMWithPWM/ipshared/00fe/hdl/verilog" "+incdir+../../../../ADDLab5.gen/sources_1/bd/ARMWithPWM/ip/ARMWithPWM_acquireToHDMI_AXI_0_0/src/clk_wiz_0" "+incdir+../../../../../../../../../../../AMDDesignTools/2026.1/Vivado/data/rsb/busdef" "+incdir+C:/AMDDesignTools/2026.1/Vivado/data/xilinx_vip/include" \
"../../../bd/ARMWithPWM/ip/ARMWithPWM_axi_smc_0/sim/ARMWithPWM_axi_smc_0.sv" \

vcom -work xil_defaultlib  -93  \
"../../../bd/ARMWithPWM/ip/ARMWithPWM_rst_ps7_0_50M_0/sim/ARMWithPWM_rst_ps7_0_50M_0.vhd" \

vlog -work xil_defaultlib  -incr -mfcu  "+incdir+../../../../ADDLab5.gen/sources_1/bd/ARMWithPWM/ipshared/ec67/hdl" "+incdir+../../../../ADDLab5.gen/sources_1/bd/ARMWithPWM/ipshared/df05/hdl" "+incdir+../../../../ADDLab5.gen/sources_1/bd/ARMWithPWM/ipshared/f0b6/hdl/verilog" "+incdir+../../../../ADDLab5.gen/sources_1/bd/ARMWithPWM/ipshared/00fe/hdl/verilog" "+incdir+../../../../ADDLab5.gen/sources_1/bd/ARMWithPWM/ip/ARMWithPWM_acquireToHDMI_AXI_0_0/src/clk_wiz_0" "+incdir+../../../../../../../../../../../AMDDesignTools/2026.1/Vivado/data/rsb/busdef" "+incdir+C:/AMDDesignTools/2026.1/Vivado/data/xilinx_vip/include" \
"../../../bd/ARMWithPWM/ip/ARMWithPWM_acquireToHDMI_AXI_0_0/src/clk_wiz_0/clk_wiz_0_clk_wiz.v" \
"../../../bd/ARMWithPWM/ip/ARMWithPWM_acquireToHDMI_AXI_0_0/src/clk_wiz_0/clk_wiz_0.v" \

vlog -work blk_mem_gen_v8_4_13  -incr -mfcu  "+incdir+../../../../ADDLab5.gen/sources_1/bd/ARMWithPWM/ipshared/ec67/hdl" "+incdir+../../../../ADDLab5.gen/sources_1/bd/ARMWithPWM/ipshared/df05/hdl" "+incdir+../../../../ADDLab5.gen/sources_1/bd/ARMWithPWM/ipshared/f0b6/hdl/verilog" "+incdir+../../../../ADDLab5.gen/sources_1/bd/ARMWithPWM/ipshared/00fe/hdl/verilog" "+incdir+../../../../ADDLab5.gen/sources_1/bd/ARMWithPWM/ip/ARMWithPWM_acquireToHDMI_AXI_0_0/src/clk_wiz_0" "+incdir+../../../../../../../../../../../AMDDesignTools/2026.1/Vivado/data/rsb/busdef" "+incdir+C:/AMDDesignTools/2026.1/Vivado/data/xilinx_vip/include" \
"../../../../ADDLab5.gen/sources_1/bd/ARMWithPWM/ip/ARMWithPWM_acquireToHDMI_AXI_0_0/src/blk_mem_gen_0/simulation/blk_mem_gen_v8_4.v" \

vlog -work xil_defaultlib  -incr -mfcu  "+incdir+../../../../ADDLab5.gen/sources_1/bd/ARMWithPWM/ipshared/ec67/hdl" "+incdir+../../../../ADDLab5.gen/sources_1/bd/ARMWithPWM/ipshared/df05/hdl" "+incdir+../../../../ADDLab5.gen/sources_1/bd/ARMWithPWM/ipshared/f0b6/hdl/verilog" "+incdir+../../../../ADDLab5.gen/sources_1/bd/ARMWithPWM/ipshared/00fe/hdl/verilog" "+incdir+../../../../ADDLab5.gen/sources_1/bd/ARMWithPWM/ip/ARMWithPWM_acquireToHDMI_AXI_0_0/src/clk_wiz_0" "+incdir+../../../../../../../../../../../AMDDesignTools/2026.1/Vivado/data/rsb/busdef" "+incdir+C:/AMDDesignTools/2026.1/Vivado/data/xilinx_vip/include" \
"../../../bd/ARMWithPWM/ip/ARMWithPWM_acquireToHDMI_AXI_0_0/src/blk_mem_gen_0/sim/blk_mem_gen_0.v" \
"../../../bd/ARMWithPWM/ip/ARMWithPWM_acquireToHDMI_AXI_0_0/src/hdmi_tx_0/hdl/encode.v" \
"../../../bd/ARMWithPWM/ip/ARMWithPWM_acquireToHDMI_AXI_0_0/src/hdmi_tx_0/hdl/serdes_10_to_1.v" \
"../../../bd/ARMWithPWM/ip/ARMWithPWM_acquireToHDMI_AXI_0_0/src/hdmi_tx_0/hdl/srldelay.v" \
"../../../bd/ARMWithPWM/ip/ARMWithPWM_acquireToHDMI_AXI_0_0/src/hdmi_tx_0/hdl/hdmi_tx_v1_0.v" \
"../../../bd/ARMWithPWM/ip/ARMWithPWM_acquireToHDMI_AXI_0_0/src/hdmi_tx_0/sim/hdmi_tx_0.v" \

vcom -work xil_defaultlib  -93  \
"../../../bd/ARMWithPWM/ipshared/16cc/hdl/acquireToHDMI_AXI_slave_lite_v1_0_S00_AXI.vhd" \
"../../../bd/ARMWithPWM/ipshared/16cc/hdl/acquireToHDMI_AXI.vhd" \
"../../../bd/ARMWithPWM/ipshared/16cc/src/scopeToHdmi_package.vhd" \
"../../../bd/ARMWithPWM/ipshared/16cc/src/acquireToHDMI_package.vhd" \
"../../../bd/ARMWithPWM/ipshared/16cc/src/acquireToHDMI.vhd" \
"../../../bd/ARMWithPWM/ipshared/16cc/src/acquireToHDMI_datapath.vhdl" \
"../../../bd/ARMWithPWM/ipshared/16cc/src/acquireToHDMI_fsm.vhdl" \
"../../../bd/ARMWithPWM/ipshared/16cc/src/genericMux4x1.vhd" \
"../../../bd/ARMWithPWM/ipshared/16cc/src/genericRegister.vhd" \
"../../../bd/ARMWithPWM/ipshared/16cc/src/scopeFace.vhd" \
"../../../bd/ARMWithPWM/ipshared/16cc/src/signedCompare.vhd" \
"../../../bd/ARMWithPWM/ipshared/16cc/src/twosToPixel.vhd" \
"../../../bd/ARMWithPWM/ipshared/16cc/src/videoSignalGenerator.vhdl" \
"../../../bd/ARMWithPWM/ip/ARMWithPWM_acquireToHDMI_AXI_0_0/sim/ARMWithPWM_acquireToHDMI_AXI_0_0.vhd" \
"../../../bd/ARMWithPWM/sim/ARMWithPWM.vhd" \

vlog -work xil_defaultlib \
"glbl.v"

