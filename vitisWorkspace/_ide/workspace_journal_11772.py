# 2026-11-30T09:25:47.193512900
import vitis

client = vitis.create_client()
client.set_workspace(path="vitisWorkspace")

platform = client.create_platform_component(name = "oscilloscope_platform",hw_design = "$COMPONENT_LOCATION/../../ADDLab6/ARMWithPWM_wrapper.xsa",os = "standalone",cpu = "ps7_cortexa9_0",domain_name = "standalone_ps7_cortexa9_0",no_boot_bsp = True,compiler = "gcc")

platform = client.get_component(name="oscilloscope_platform")
status = platform.build()

comp = client.create_app_component(name="oscilloscope_application",platform = "$COMPONENT_LOCATION/../oscilloscope_platform/export/oscilloscope_platform/oscilloscope_platform.xpfm",domain = "standalone_ps7_cortexa9_0",template = "hello_world")

comp = client.get_component(name="oscilloscope_application")
status = comp.import_files(from_loc="$COMPONENT_LOCATION/../ePWM_platform/ps7_cortexa9_0/standalone_ps7_cortexa9_0/bsp/hw_artifacts/drivers/enhancedPwm_AXI_v1_0/src", files=["enhancedPwm_AXI.c", "enhancedPwm_AXI.h"], dest_dir_in_cmp = "src", is_skip_copy_sources = False)

status = comp.import_files(from_loc="$COMPONENT_LOCATION/../oscilloscope_platform/ps7_cortexa9_0/standalone_ps7_cortexa9_0/bsp/hw_artifacts/drivers/acquireToHDMI_AXI_v1_0/src", files=["acquireToHDMI_AXI.c", "acquireToHDMI_AXI.h"], dest_dir_in_cmp = "src", is_skip_copy_sources = False)

status = platform.build()

comp = client.get_component(name="oscilloscope_application")
comp.build()

status = platform.build()

comp.build()

status = platform.build()

comp.build()

status = platform.build()

comp.build()

status = platform.build()

comp.build()

vitis.dispose()

