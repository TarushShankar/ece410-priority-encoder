## Zybo Z7 Constraint File - ECE 410 Lab 1
## Priority Encoder Pin Mappings
## Authors: Tarush Shankar, Paul Matichuk

##Switches - priority_in inputs
set_property -dict { PACKAGE_PIN G15   IOSTANDARD LVCMOS33 } [get_ports { priority_in[0] }]; #IO_L19N_T3_VREF_35 Sch=sw[0]
set_property -dict { PACKAGE_PIN P15   IOSTANDARD LVCMOS33 } [get_ports { priority_in[1] }]; #IO_L24P_T3_34 Sch=sw[1]
set_property -dict { PACKAGE_PIN W13   IOSTANDARD LVCMOS33 } [get_ports { priority_in[2] }]; #IO_L4N_T0_34 Sch=sw[2]
set_property -dict { PACKAGE_PIN T16   IOSTANDARD LVCMOS33 } [get_ports { priority_in[3] }]; #IO_L9P_T1_DQS_34 Sch=sw[3]

##Buttons - priority_in inputs (continued for 7:3 encoder)
set_property -dict { PACKAGE_PIN K18   IOSTANDARD LVCMOS33 } [get_ports { priority_in[4] }]; #IO_L12N_T1_MRCC_35 Sch=btn[0]
set_property -dict { PACKAGE_PIN P16   IOSTANDARD LVCMOS33 } [get_ports { priority_in[5] }]; #IO_L24N_T3_34 Sch=btn[1]
set_property -dict { PACKAGE_PIN K19   IOSTANDARD LVCMOS33 } [get_ports { priority_in[6] }]; #IO_L10P_T1_AD11P_35 Sch=btn[2]

##LEDs - priority_out outputs
set_property -dict { PACKAGE_PIN M14   IOSTANDARD LVCMOS33 } [get_ports { priority_out[0] }]; #IO_L23P_T3_35 Sch=led[0]
set_property -dict { PACKAGE_PIN M15   IOSTANDARD LVCMOS33 } [get_ports { priority_out[1] }]; #IO_L23N_T3_35 Sch=led[1]
set_property -dict { PACKAGE_PIN G14   IOSTANDARD LVCMOS33 } [get_ports { priority_out[2] }]; #IO_0_35 Sch=led[2]
