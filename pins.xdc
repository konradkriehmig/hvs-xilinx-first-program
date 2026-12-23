## LEDs on the HVS PCIe-OPT01 REV F, lit = 1
## (pins from github.com/gyokuo1007/OPT01-revF-NIC, constr/pcie_xip.xdc)
set_property PACKAGE_PIN E15 [get_ports {led[0]}]
set_property PACKAGE_PIN E16 [get_ports {led[1]}]
set_property PACKAGE_PIN E17 [get_ports {led[2]}]
set_property PACKAGE_PIN E18 [get_ports {led[3]}]
set_property IOSTANDARD LVCMOS33 [get_ports {led[0]}]
set_property IOSTANDARD LVCMOS33 [get_ports {led[1]}]
set_property IOSTANDARD LVCMOS33 [get_ports {led[2]}]
set_property IOSTANDARD LVCMOS33 [get_ports {led[3]}]
