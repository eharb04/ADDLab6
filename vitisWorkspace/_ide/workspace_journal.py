# 2026-12-02T11:58:46.584688400
import vitis

client = vitis.create_client()
client.set_workspace(path="vitisWorkspace")

platform = client.get_component(name="oscilloscope_platform")
status = platform.build()

comp = client.get_component(name="oscilloscope_application")
comp.build()

status = platform.build()

comp.build()

status = platform.build()

comp.build()

status = platform.build()

comp.build()

vitis.dispose()

platform = client.get_component(name="ePWM_platform")
status = platform.build()

comp = client.get_component(name="enhancedPWM_application")
comp.build()

platform = client.get_component(name="oscilloscope_platform")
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

status = platform.build()

comp.build()

status = platform.update_hw(hw_design = "$COMPONENT_LOCATION/../../ADDLab6/ARMWithPWM_wrapper.xsa")

status = platform.build()

status = platform.build()

comp.build()

status = platform.build()

comp.build()

status = platform.build()

comp.build()

status = platform.build()

comp.build()

status = platform.build()

comp.build()

status = platform.build()

comp.build()

status = platform.build()

comp.build()

status = platform.build()

comp.build()

status = platform.build()

comp.build()

status = platform.build()

comp.build()

status = platform.build()

comp.build()

status = platform.build()

comp.build()

status = platform.build()

comp.build()

