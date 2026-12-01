// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2026 Advanced Micro Devices, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2026.1 (win64) Build 6511674 Tue Jun 16 11:02:23 MDT 2026
// Date        : Mon Nov  9 13:44:17 2026
// Host        : Jimmy running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode funcsim
//               c:/Users/harba/Classes/DigitalDesign/lab_4/ADDLab4/ADDLab4.gen/sources_1/ip/blk_mem_gen_0/blk_mem_gen_0_sim_netlist.v
// Design      : blk_mem_gen_0
// Purpose     : This verilog netlist is a functional simulation representation of the design and should not be modified
//               or synthesized. This netlist cannot be used for SDF annotated simulation.
// Device      : xc7z010clg400-1
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CHECK_LICENSE_TYPE = "blk_mem_gen_0,blk_mem_gen_v8_4_13,{}" *) (* downgradeipidentifiedwarnings = "yes" *) (* x_core_info = "blk_mem_gen_v8_4_13,Vivado 2026.1" *) 
(* NotValidForBitStream *)
module blk_mem_gen_0
   (clka,
    ena,
    wea,
    addra,
    dina,
    clkb,
    enb,
    addrb,
    doutb);
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTA CLK" *) (* x_interface_mode = "slave BRAM_PORTA" *) (* x_interface_parameter = "XIL_INTERFACENAME BRAM_PORTA, MEM_ADDRESS_MODE BYTE_ADDRESS, MEM_SIZE 8192, MEM_WIDTH 32, MEM_ECC NONE, MASTER_TYPE OTHER, READ_LATENCY 1" *) input clka;
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTA EN" *) input ena;
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTA WE" *) input [0:0]wea;
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTA ADDR" *) input [9:0]addra;
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTA DIN" *) input [15:0]dina;
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTB CLK" *) (* x_interface_mode = "slave BRAM_PORTB" *) (* x_interface_parameter = "XIL_INTERFACENAME BRAM_PORTB, MEM_ADDRESS_MODE BYTE_ADDRESS, MEM_SIZE 8192, MEM_WIDTH 32, MEM_ECC NONE, MASTER_TYPE OTHER, READ_LATENCY 1" *) input clkb;
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTB EN" *) input enb;
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTB ADDR" *) input [9:0]addrb;
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTB DOUT" *) output [15:0]doutb;

  wire [9:0]addra;
  wire [9:0]addrb;
  wire clka;
  wire clkb;
  wire [15:0]dina;
  wire [15:0]doutb;
  wire ena;
  wire enb;
  wire [0:0]wea;
  wire NLW_U0_dbiterr_UNCONNECTED;
  wire NLW_U0_rsta_busy_UNCONNECTED;
  wire NLW_U0_rstb_busy_UNCONNECTED;
  wire NLW_U0_s_axi_arready_UNCONNECTED;
  wire NLW_U0_s_axi_awready_UNCONNECTED;
  wire NLW_U0_s_axi_bvalid_UNCONNECTED;
  wire NLW_U0_s_axi_dbiterr_UNCONNECTED;
  wire NLW_U0_s_axi_rlast_UNCONNECTED;
  wire NLW_U0_s_axi_rvalid_UNCONNECTED;
  wire NLW_U0_s_axi_sbiterr_UNCONNECTED;
  wire NLW_U0_s_axi_wready_UNCONNECTED;
  wire NLW_U0_sbiterr_UNCONNECTED;
  wire [15:0]NLW_U0_douta_UNCONNECTED;
  wire [9:0]NLW_U0_rdaddrecc_UNCONNECTED;
  wire [3:0]NLW_U0_s_axi_bid_UNCONNECTED;
  wire [1:0]NLW_U0_s_axi_bresp_UNCONNECTED;
  wire [9:0]NLW_U0_s_axi_rdaddrecc_UNCONNECTED;
  wire [15:0]NLW_U0_s_axi_rdata_UNCONNECTED;
  wire [3:0]NLW_U0_s_axi_rid_UNCONNECTED;
  wire [1:0]NLW_U0_s_axi_rresp_UNCONNECTED;

  (* C_ADDRA_WIDTH = "10" *) 
  (* C_ADDRB_WIDTH = "10" *) 
  (* C_ALGORITHM = "1" *) 
  (* C_AXI_ID_WIDTH = "4" *) 
  (* C_AXI_SLAVE_TYPE = "0" *) 
  (* C_AXI_TYPE = "1" *) 
  (* C_BYTE_SIZE = "9" *) 
  (* C_COMMON_CLK = "0" *) 
  (* C_COUNT_18K_BRAM = "1" *) 
  (* C_COUNT_36K_BRAM = "0" *) 
  (* C_CTRL_ECC_ALGO = "NONE" *) 
  (* C_DEFAULT_DATA = "0" *) 
  (* C_DISABLE_WARN_BHV_COLL = "0" *) 
  (* C_DISABLE_WARN_BHV_RANGE = "0" *) 
  (* C_ELABORATION_DIR = "./" *) 
  (* C_ENABLE_32BIT_ADDRESS = "0" *) 
  (* C_EN_DEEPSLEEP_PIN = "0" *) 
  (* C_EN_ECC_PIPE = "0" *) 
  (* C_EN_RDADDRA_CHG = "0" *) 
  (* C_EN_RDADDRB_CHG = "0" *) 
  (* C_EN_SAFETY_CKT = "0" *) 
  (* C_EN_SHUTDOWN_PIN = "0" *) 
  (* C_EN_SLEEP_PIN = "0" *) 
  (* C_EST_POWER_SUMMARY = "Estimated Power for IP     :     2.7261 mW" *) 
  (* C_FAMILY = "zynq" *) 
  (* C_HAS_AXI_ID = "0" *) 
  (* C_HAS_ENA = "1" *) 
  (* C_HAS_ENB = "1" *) 
  (* C_HAS_INJECTERR = "0" *) 
  (* C_HAS_MEM_OUTPUT_REGS_A = "0" *) 
  (* C_HAS_MEM_OUTPUT_REGS_B = "1" *) 
  (* C_HAS_MUX_OUTPUT_REGS_A = "0" *) 
  (* C_HAS_MUX_OUTPUT_REGS_B = "0" *) 
  (* C_HAS_REGCEA = "0" *) 
  (* C_HAS_REGCEB = "0" *) 
  (* C_HAS_RSTA = "0" *) 
  (* C_HAS_RSTB = "0" *) 
  (* C_HAS_SOFTECC_INPUT_REGS_A = "0" *) 
  (* C_HAS_SOFTECC_OUTPUT_REGS_B = "0" *) 
  (* C_INITA_VAL = "0" *) 
  (* C_INITB_VAL = "0" *) 
  (* C_INIT_FILE = "blk_mem_gen_0.mem" *) 
  (* C_INIT_FILE_NAME = "no_coe_file_loaded" *) 
  (* C_INTERFACE_TYPE = "0" *) 
  (* C_LOAD_INIT_FILE = "0" *) 
  (* C_MEMORY_OPTIMIZATION = "1" *) 
  (* C_MEM_TYPE = "1" *) 
  (* C_MUX_PIPELINE_STAGES = "0" *) 
  (* C_PRIM_TYPE = "1" *) 
  (* C_READ_DEPTH_A = "1000" *) 
  (* C_READ_DEPTH_B = "1000" *) 
  (* C_READ_LATENCY_A = "1" *) 
  (* C_READ_LATENCY_B = "1" *) 
  (* C_READ_WIDTH_A = "16" *) 
  (* C_READ_WIDTH_B = "16" *) 
  (* C_RSTRAM_A = "0" *) 
  (* C_RSTRAM_B = "0" *) 
  (* C_RST_PRIORITY_A = "CE" *) 
  (* C_RST_PRIORITY_B = "CE" *) 
  (* C_SIM_COLLISION_CHECK = "ALL" *) 
  (* C_USE_BRAM_BLOCK = "0" *) 
  (* C_USE_BYTE_WEA = "0" *) 
  (* C_USE_BYTE_WEB = "0" *) 
  (* C_USE_DEFAULT_DATA = "0" *) 
  (* C_USE_ECC = "0" *) 
  (* C_USE_SOFTECC = "0" *) 
  (* C_USE_URAM = "0" *) 
  (* C_WEA_WIDTH = "1" *) 
  (* C_WEB_WIDTH = "1" *) 
  (* C_WRITE_DEPTH_A = "1000" *) 
  (* C_WRITE_DEPTH_B = "1000" *) 
  (* C_WRITE_MODE_A = "NO_CHANGE" *) 
  (* C_WRITE_MODE_B = "WRITE_FIRST" *) 
  (* C_WRITE_WIDTH_A = "16" *) 
  (* C_WRITE_WIDTH_B = "16" *) 
  (* C_XDEVICEFAMILY = "zynq" *) 
  (* downgradeipidentifiedwarnings = "yes" *) 
  (* is_du_within_envelope = "true" *) 
  blk_mem_gen_0_blk_mem_gen_v8_4_13 U0
       (.addra(addra),
        .addrb(addrb),
        .clka(clka),
        .clkb(clkb),
        .dbiterr(NLW_U0_dbiterr_UNCONNECTED),
        .deepsleep(1'b0),
        .dina(dina),
        .dinb({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .douta(NLW_U0_douta_UNCONNECTED[15:0]),
        .doutb(doutb),
        .eccpipece(1'b0),
        .ena(ena),
        .enb(enb),
        .injectdbiterr(1'b0),
        .injectsbiterr(1'b0),
        .rdaddrecc(NLW_U0_rdaddrecc_UNCONNECTED[9:0]),
        .regcea(1'b1),
        .regceb(1'b1),
        .rsta(1'b0),
        .rsta_busy(NLW_U0_rsta_busy_UNCONNECTED),
        .rstb(1'b0),
        .rstb_busy(NLW_U0_rstb_busy_UNCONNECTED),
        .s_aclk(1'b0),
        .s_aresetn(1'b0),
        .s_axi_araddr({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .s_axi_arburst({1'b0,1'b0}),
        .s_axi_arid({1'b0,1'b0,1'b0,1'b0}),
        .s_axi_arlen({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .s_axi_arready(NLW_U0_s_axi_arready_UNCONNECTED),
        .s_axi_arsize({1'b0,1'b0,1'b0}),
        .s_axi_arvalid(1'b0),
        .s_axi_awaddr({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .s_axi_awburst({1'b0,1'b0}),
        .s_axi_awid({1'b0,1'b0,1'b0,1'b0}),
        .s_axi_awlen({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .s_axi_awready(NLW_U0_s_axi_awready_UNCONNECTED),
        .s_axi_awsize({1'b0,1'b0,1'b0}),
        .s_axi_awvalid(1'b0),
        .s_axi_bid(NLW_U0_s_axi_bid_UNCONNECTED[3:0]),
        .s_axi_bready(1'b0),
        .s_axi_bresp(NLW_U0_s_axi_bresp_UNCONNECTED[1:0]),
        .s_axi_bvalid(NLW_U0_s_axi_bvalid_UNCONNECTED),
        .s_axi_dbiterr(NLW_U0_s_axi_dbiterr_UNCONNECTED),
        .s_axi_injectdbiterr(1'b0),
        .s_axi_injectsbiterr(1'b0),
        .s_axi_rdaddrecc(NLW_U0_s_axi_rdaddrecc_UNCONNECTED[9:0]),
        .s_axi_rdata(NLW_U0_s_axi_rdata_UNCONNECTED[15:0]),
        .s_axi_rid(NLW_U0_s_axi_rid_UNCONNECTED[3:0]),
        .s_axi_rlast(NLW_U0_s_axi_rlast_UNCONNECTED),
        .s_axi_rready(1'b0),
        .s_axi_rresp(NLW_U0_s_axi_rresp_UNCONNECTED[1:0]),
        .s_axi_rvalid(NLW_U0_s_axi_rvalid_UNCONNECTED),
        .s_axi_sbiterr(NLW_U0_s_axi_sbiterr_UNCONNECTED),
        .s_axi_wdata({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .s_axi_wlast(1'b0),
        .s_axi_wready(NLW_U0_s_axi_wready_UNCONNECTED),
        .s_axi_wstrb(1'b0),
        .s_axi_wvalid(1'b0),
        .sbiterr(NLW_U0_sbiterr_UNCONNECTED),
        .shutdown(1'b0),
        .sleep(1'b0),
        .wea(wea),
        .web(1'b0));
endmodule
`pragma protect begin_protected
`pragma protect version = 1
`pragma protect encrypt_agent = "XILINX"
`pragma protect encrypt_agent_info = "Xilinx Encryption Tool 2026.1"
`pragma protect key_keyowner="Synopsys", key_keyname="SNPS-VCS-RSA-2", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=128)
`pragma protect key_block
kZgFhM2d/jlaPzxpf6XHBAvY3udA2n90sVrL5ios3dCU6DHMG01BptGv7AEkMGv1nBWc9wOv8Ao5
MO+RYUWfJloAgvE9oz3EJHrmhQHk1oDdQ/EpnejIRbEZCjmfHUEI21gyKS6oLdkyx2gHs3HX+wks
75MnE8jDP5XEe0wRk70=

`pragma protect key_keyowner="Aldec", key_keyname="ALDEC15_001", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
CotVlRfEkpF8whBUKgocdcjhKyrcMEGPZvHkGVHISj+GCXwa3Gdeme07eFJpz/ZotBRm0H+nvk9U
c+cu76zAYcGZA4BB8k5S5CN9te+cdcMud4cLzxM3NWHdGuMLRnzIf+YH7ADhhyN/3GRT3GlBC9un
8gg46/rnawNHyJnmhY8sUwhYJFSC6Zp+YpCreJEMMsSSR0D4CM0VZx3eT8IWhFsOz6ekLOhifcRk
JdWdOdywGnTqpOq97/LmRPbfEGBiYB5YDEex+rP8S+WkdfZSRXRcMfIMDifCL2F9vyvALaXXU/HK
kczWE+R+OoMRMGX7ipHLpx7Q08Lk2uu9pJiE9Q==

`pragma protect key_keyowner="Mentor Graphics Corporation", key_keyname="MGC-VELOCE-RSA", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=128)
`pragma protect key_block
tZnJNN2Qmv8npxJcsUh1oNo5AcwWv4Go3b6+WqtB8cYERd3tAiuYpzM9E8x0/NSOgU2lO+XGGWqL
PXOFRGE6+vT9Uw+MMZ7IhiFhNUxakIUv/kmA/Kpo9+5Y8aWN581krtWN9KT8/ccdMg7//qZ5aT8D
c323EB+407vCn2c62Ug=

`pragma protect key_keyowner="Mentor Graphics Corporation", key_keyname="MGC-VERIF-SIM-RSA-2", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
KKZGVVr56cxydgpa10+BIppw9vsPylE78OMiTW7WTk1ML6QnGGk6Ufm83Q5BYCGjf79wKt+EDVr2
Faz5O4p7NqDjYc+6UH+r3tYhzg8ax3QQ/lL0h4ROXjjznYZN4GT3jpmEVd5M9uz0VZRUklNggvzs
aHgFve9gt7F5cG1cwxr+CFWUfKcsH6XCTrNM3UP1/Ye33LxT6qzhZVuCb4w1zybXO9K1HZRARNeE
XmaMeB1MHLiswqCVSWCi3ahqMoTIL8Nkwb7LISvYxN88qxMca/sR/Y59W48DrGDRBBzZ48hIpVXK
9wpPb6wF5zA03FsVqRSc5JxQzfKhTSxAnXSVMA==

`pragma protect key_keyowner="Real Intent", key_keyname="RI-RSA-KEY-1", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
ywVnQUL8hRlFZUGP9Kpsx7UfX2m6K2oMp1dIrzsl1e7ahG0jDMr0uZjciYiQvVpl++f7jBR3qTGo
/E63+MEs3aH3oSmrd0H/Etz+j2FU3ASZNwvS98uACXUBPzAeEwFUuJ9/8jqLJsiNybXigf8spDDy
xB/JnUfJl4/mmyClxySXyscK3aOnErzAZ9B9i8PeHPttmRn6onzR+wukt29Z0ETtVcyKKb9JQeO5
4ipDn79/o1IPYLzFyyiP5/oKUP/4zmX/6pbiO6bdzi2kdrhBtRE6ztlUGTI0WBHPOO+nZcIlF5S4
jckQo17l4fcqBJC8p6S7fb4eyfp+IU8PFj6wDQ==

`pragma protect key_keyowner="Xilinx", key_keyname="xilinxt_2026.1-2030.x", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
GUQu/hEzrCx6whrKX9cnRKGYwu/EkGwKC+5ZIAahvY/upngQfvNVWyz4hLS5Q+jQdoupTTPWruY8
5QnccTfRLO/UNkPmbg8atB4asCjrKgLIhzPG1pqhoH9BtKKby74jLu4vyRH0Hk9XOXkAXLos7eBX
Nudw/vzxy74RzWXjstE5NRhMqfXi+jrP7VLV+NT9AN7PZQ8SsVifNwD2P2HwGzqQT/beYW8LvNbr
bRbtDAwcCcJomfkUvNb4pYE7MuJK22aox2ar8nUAviLnxnmy/ASVSGou0mCxgkZKW88UP70HDIhl
aueFj0IyK2H6IPJM9GCgGAwEeA0w0rzI7faPlg==

`pragma protect key_keyowner="Metrics Technologies Inc.", key_keyname="DSim", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
YHSFaIRKyhIVU+ZO/EyZESP/nTM928AcWJGbKx6Nxkm8PEl7yBr3z8S8G0MbToKUpAO14Ei843y2
QSES26grec+g5bQHTjG1w5mR0gi3IRbGAT8ctIbI6qe8HxLmMViuDiYNb2JRHPBhpGjx1o9s0K53
1FVtSLcIMPdvZ6vGzYYlswxXiOA7D0qdnIFeJXb/6BzeYM/ZSO3kXFNYZVuhaNU0AcFxQzxAe/sK
lx5QdNGpyfexd+UnTCdHIul+eFr91+gTUaOVHDR7qvAiX+c3k+nbn4d1gBOExbPG5xXxO9QzpWZH
pkGcv5/2mmPVGGa6bx1rd+/wxxqJYs2r4GBQhQ==

`pragma protect key_keyowner="Atrenta", key_keyname="ATR-SG-RSA-1", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=384)
`pragma protect key_block
SuOFRD2tIt83R5vOz6fwY9Uj1WJom9jlw00FrgpAa9zzHh8NDaN1pvHliEpw0RI/EXGai+RqFTtv
ODI2Qchq2R+Ohalo8v9B//WzHrQEoZOqY8ExEpKNbhp2IJiwsZKz4enjUze+QgFiZFFBQSuEtvRx
6PvI0tTjXp4d4nJZP6HbKHFzj2SEggoTEvkYm2QqrEIRu3HQ9cXOaM9B77eWbQvHHj8yGYRw4A5u
Grwq5j0VzH8/eaysSLlB32jy65hpz1XiigFMnu01jNTA/Fh2qkMYpJeiiityiftiHDGBeEi78AUU
DCNlSbHo0NgXbyxwgV82OqxM0bTJUXK6Gh6/8xgla6TEAub1vTzQH5Uche+S6QnV24o6ll5HwYyV
RoBr27Aj0mceN3MNqSTnsoEMthFh1MLmp0imxgG/6NjNFKABJTDuaGPLE9XjU59knvKP1VKk9Fp5
rI7Y3IvGFhu0bHKEhV60LLTosXWr9gzS3uKCMCb0T38cAx5GX6FcChb0

`pragma protect key_keyowner="Cadence Design Systems.", key_keyname="CDS_RSA_KEY_VER_1", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
WC3gV9hDsJlJGDWXD9/OXXBzEn6vsr7+oOdKz7gm4Rk/FFR50y93jhYmcWd1K2InGg42AOhIHo2Z
TvhSjky9Smc6kaftDv0qbAD/y3awUgVWMhvanfJnlEuAZfoFEJGwGr9jYg55AvfvuX1rQTtKoUFi
ACZ7pJVaLnkCKFVPNuhRAQxCs7KLW7cG1ALcdtOdnRrcG3bh4dHzct2JzL2/VK03C8gPKr3uM6DE
9O0lltoTf/AzP3jfV2LZekZChJx+UY4WWMhnVCiQKoa9voReSAKbrxHl/hqJvWQiYa6CFpABdUpX
fjEHVkVIdpnVpslTz0sOxXMvpxX7F8T6O5KvOA==

`pragma protect key_keyowner="Synplicity", key_keyname="SYNP15_1", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
Iqc6J3NDm5J0Ukvjev1H/S4Q4RmJahnBq0A8nClyXeu33t4xanh+aGq3+WcR0KQRtSZvQDrbXWvy
VpRaHzQu/lgwraB5780gv5qhqt1D3uYyerl5fx6fl2ozWlr8yZKs/qaDlktEWGF0MPUsJuYE6ZcM
72yOpO5/ynMUgwJs9FVcK5pRasgkXgOUeN1tA6mmLAiYCor4CtxoB2CGVa0z1Xsrai6cNrXCDd8I
D1f10kYi4ICIsU7uhC3hLMQ66OSpgzGDdHUq52hVB7ESc7B/fk4nrcm0mSK0cPc0un7O8vvvykdb
kA7qDovHJqWd0VWle0m3J0DvA2pKJUU4AmG51A==

`pragma protect key_keyowner="Mentor Graphics Corporation", key_keyname="MGC-PREC-RSA", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
Y+N5GKAwdOuN9nS/lU52Y4ZNhFpP5Eg6jiLvP1rQk7jt7v332HLd3dDgIcKOvTZ+cT2qc/fEH3km
qRW6R6MDwiTEv5NDgR96180FbWhHKmyQ/AZmvgAhcSnKARj27eDEkTFcUfN+RgRNycooCPjQ2LvE
RAHSYS+ob7G8GxymUfgoG2pJ1BZF8n98Yv+Aj+fx3pPWyFx63XYQu0VIla5KV1WkhDxakW9v4pJh
kWzHMGwdhrs9q2KAQjFgZaDXVv5oFd/wcJWXkvkbsRdm3Ok9s3OwuaW9LsKnBGReVg6ii5BR+7Za
9w0kFZHcWjmf5ns8L/rFEzHcIGqE15ZlLKYekg==

`pragma protect data_method = "AES128-CBC"
`pragma protect encoding = (enctype = "BASE64", line_length = 76, bytes = 19920)
`pragma protect data_block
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
fDNmg1b0uK9nuvAP4gt5L+3JMKZePUe1oWuZ
`pragma protect end_protected
`ifndef GLBL
`define GLBL
`timescale  1 ps / 1 ps

module glbl ();

    parameter ROC_WIDTH = 100000;
    parameter TOC_WIDTH = 0;
    parameter GRES_WIDTH = 10000;
    parameter GRES_START = 10000;

//--------   STARTUP Globals --------------
    wire GSR;
    wire GTS;
    wire GWE;
    wire PRLD;
    wire GRESTORE;
    tri1 p_up_tmp;
    tri (weak1, strong0) PLL_LOCKG = p_up_tmp;

    wire PROGB_GLBL;
    wire CCLKO_GLBL;
    wire FCSBO_GLBL;
    wire [3:0] DO_GLBL;
    wire [3:0] DI_GLBL;
   
    reg GSR_int;
    reg GTS_int;
    reg PRLD_int;
    reg GRESTORE_int;

//--------   JTAG Globals --------------
    wire JTAG_TDO_GLBL;
    wire JTAG_TCK_GLBL;
    wire JTAG_TDI_GLBL;
    wire JTAG_TMS_GLBL;
    wire JTAG_TRST_GLBL;

    reg JTAG_CAPTURE_GLBL;
    reg JTAG_RESET_GLBL;
    reg JTAG_SHIFT_GLBL;
    reg JTAG_UPDATE_GLBL;
    reg JTAG_RUNTEST_GLBL;

    reg JTAG_SEL1_GLBL = 0;
    reg JTAG_SEL2_GLBL = 0 ;
    reg JTAG_SEL3_GLBL = 0;
    reg JTAG_SEL4_GLBL = 0;

    reg JTAG_USER_TDO1_GLBL = 1'bz;
    reg JTAG_USER_TDO2_GLBL = 1'bz;
    reg JTAG_USER_TDO3_GLBL = 1'bz;
    reg JTAG_USER_TDO4_GLBL = 1'bz;

    assign (strong1, weak0) GSR = GSR_int;
    assign (strong1, weak0) GTS = GTS_int;
    assign (weak1, weak0) PRLD = PRLD_int;
    assign (strong1, weak0) GRESTORE = GRESTORE_int;

    initial begin
	GSR_int = 1'b1;
	PRLD_int = 1'b1;
	#(ROC_WIDTH)
	GSR_int = 1'b0;
	PRLD_int = 1'b0;
    end

    initial begin
	GTS_int = 1'b1;
	#(TOC_WIDTH)
	GTS_int = 1'b0;
    end

    initial begin 
	GRESTORE_int = 1'b0;
	#(GRES_START);
	GRESTORE_int = 1'b1;
	#(GRES_WIDTH);
	GRESTORE_int = 1'b0;
    end

endmodule
`endif
