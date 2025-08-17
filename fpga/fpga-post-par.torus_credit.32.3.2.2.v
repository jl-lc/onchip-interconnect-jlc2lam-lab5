// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2024 Advanced Micro Devices, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2024.2 (lin64) Build 5239630 Fri Nov 08 22:34:34 MST 2024
// Date        : Fri Aug 15 05:00:55 2025
// Host        : haulcraft running 64-bit AlmaLinux release 8.10 (Cerulean Leopard)
// Command     : write_verilog -force -mode timesim -sdf_anno true -sdf_file fpga-post-par.torus_credit.32.3.2.2.sdf
//               fpga-post-par.torus_credit.32.3.2.2.v
// Design      : torus_credit
// Purpose     : This verilog netlist is a timing simulation representation of the design and should not be modified or
//               synthesized. Please ensure that this netlist is used with the corresponding SDF file.
// Device      : xc7z020clg400-1
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps
`define XIL_TIMING

module RAM32M_UNIQ_BASE_
   (DOA,
    DOB,
    DOC,
    DOD,
    ADDRA,
    ADDRB,
    ADDRC,
    ADDRD,
    DIA,
    DIB,
    DIC,
    DID,
    WCLK,
    WE);
  output [1:0]DOA;
  output [1:0]DOB;
  output [1:0]DOC;
  output [1:0]DOD;
  input [4:0]ADDRA;
  input [4:0]ADDRB;
  input [4:0]ADDRC;
  input [4:0]ADDRD;
  input [1:0]DIA;
  input [1:0]DIB;
  input [1:0]DIC;
  input [1:0]DID;
  input WCLK;
  input WE;

  wire ADDRA0;
  wire ADDRA1;
  wire ADDRA2;
  wire ADDRA3;
  wire ADDRA4;
  wire ADDRB0;
  wire ADDRB1;
  wire ADDRB2;
  wire ADDRB3;
  wire ADDRB4;
  wire ADDRC0;
  wire ADDRC1;
  wire ADDRC2;
  wire ADDRC3;
  wire ADDRC4;
  wire ADDRD0;
  wire ADDRD1;
  wire ADDRD2;
  wire ADDRD3;
  wire ADDRD4;
  wire DIA0;
  wire DIA1;
  wire DIB0;
  wire DIB1;
  wire DIC0;
  wire DIC1;
  wire DID0;
  wire DID1;
  wire DOA0;
  wire DOA1;
  wire DOB0;
  wire DOB1;
  wire DOC0;
  wire DOC1;
  wire DOD0;
  wire DOD1;
  wire WCLK;
  wire WE;

  assign ADDRA0 = ADDRA[0];
  assign ADDRA1 = ADDRA[1];
  assign ADDRA2 = ADDRA[2];
  assign ADDRA3 = ADDRA[3];
  assign ADDRA4 = ADDRA[4];
  assign ADDRB0 = ADDRB[0];
  assign ADDRB1 = ADDRB[1];
  assign ADDRB2 = ADDRB[2];
  assign ADDRB3 = ADDRB[3];
  assign ADDRB4 = ADDRB[4];
  assign ADDRC0 = ADDRC[0];
  assign ADDRC1 = ADDRC[1];
  assign ADDRC2 = ADDRC[2];
  assign ADDRC3 = ADDRC[3];
  assign ADDRC4 = ADDRC[4];
  assign ADDRD0 = ADDRD[0];
  assign ADDRD1 = ADDRD[1];
  assign ADDRD2 = ADDRD[2];
  assign ADDRD3 = ADDRD[3];
  assign ADDRD4 = ADDRD[4];
  assign DIA0 = DIA[0];
  assign DIA1 = DIA[1];
  assign DIB0 = DIB[0];
  assign DIB1 = DIB[1];
  assign DIC0 = DIC[0];
  assign DIC1 = DIC[1];
  assign DID0 = DID[0];
  assign DID1 = DID[1];
  assign DOA[1] = DOA1;
  assign DOA[0] = DOA0;
  assign DOB[1] = DOB1;
  assign DOB[0] = DOB0;
  assign DOC[1] = DOC1;
  assign DOC[0] = DOC0;
  assign DOD[1] = DOD1;
  assign DOD[0] = DOD0;
  RAMD32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMA
       (.CLK(WCLK),
        .I(DIA0),
        .O(DOA0),
        .RADR0(ADDRA0),
        .RADR1(ADDRA1),
        .RADR2(ADDRA2),
        .RADR3(ADDRA3),
        .RADR4(ADDRA4),
        .WADR0(ADDRD0),
        .WADR1(ADDRD1),
        .WADR2(ADDRD2),
        .WADR3(ADDRD3),
        .WADR4(ADDRD4),
        .WE(WE));
  RAMD32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMA_D1
       (.CLK(WCLK),
        .I(DIA1),
        .O(DOA1),
        .RADR0(ADDRA0),
        .RADR1(ADDRA1),
        .RADR2(ADDRA2),
        .RADR3(ADDRA3),
        .RADR4(ADDRA4),
        .WADR0(ADDRD0),
        .WADR1(ADDRD1),
        .WADR2(ADDRD2),
        .WADR3(ADDRD3),
        .WADR4(ADDRD4),
        .WE(WE));
  RAMD32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMB
       (.CLK(WCLK),
        .I(DIB0),
        .O(DOB0),
        .RADR0(ADDRB0),
        .RADR1(ADDRB1),
        .RADR2(ADDRB2),
        .RADR3(ADDRB3),
        .RADR4(ADDRB4),
        .WADR0(ADDRD0),
        .WADR1(ADDRD1),
        .WADR2(ADDRD2),
        .WADR3(ADDRD3),
        .WADR4(ADDRD4),
        .WE(WE));
  RAMD32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMB_D1
       (.CLK(WCLK),
        .I(DIB1),
        .O(DOB1),
        .RADR0(ADDRB0),
        .RADR1(ADDRB1),
        .RADR2(ADDRB2),
        .RADR3(ADDRB3),
        .RADR4(ADDRB4),
        .WADR0(ADDRD0),
        .WADR1(ADDRD1),
        .WADR2(ADDRD2),
        .WADR3(ADDRD3),
        .WADR4(ADDRD4),
        .WE(WE));
  RAMD32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMC
       (.CLK(WCLK),
        .I(DIC0),
        .O(DOC0),
        .RADR0(ADDRC0),
        .RADR1(ADDRC1),
        .RADR2(ADDRC2),
        .RADR3(ADDRC3),
        .RADR4(ADDRC4),
        .WADR0(ADDRD0),
        .WADR1(ADDRD1),
        .WADR2(ADDRD2),
        .WADR3(ADDRD3),
        .WADR4(ADDRD4),
        .WE(WE));
  RAMD32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMC_D1
       (.CLK(WCLK),
        .I(DIC1),
        .O(DOC1),
        .RADR0(ADDRC0),
        .RADR1(ADDRC1),
        .RADR2(ADDRC2),
        .RADR3(ADDRC3),
        .RADR4(ADDRC4),
        .WADR0(ADDRD0),
        .WADR1(ADDRD1),
        .WADR2(ADDRD2),
        .WADR3(ADDRD3),
        .WADR4(ADDRD4),
        .WE(WE));
  RAMS32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMD
       (.ADR0(ADDRD0),
        .ADR1(ADDRD1),
        .ADR2(ADDRD2),
        .ADR3(ADDRD3),
        .ADR4(ADDRD4),
        .CLK(WCLK),
        .I(DID0),
        .O(DOD0),
        .WE(WE));
  RAMS32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMD_D1
       (.ADR0(ADDRD0),
        .ADR1(ADDRD1),
        .ADR2(ADDRD2),
        .ADR3(ADDRD3),
        .ADR4(ADDRD4),
        .CLK(WCLK),
        .I(DID1),
        .O(DOD1),
        .WE(WE));
endmodule

module RAM32M_HD576
   (DOA,
    DOB,
    DOC,
    DOD,
    ADDRA,
    ADDRB,
    ADDRC,
    ADDRD,
    DIA,
    DIB,
    DIC,
    DID,
    WCLK,
    WE);
  output [1:0]DOA;
  output [1:0]DOB;
  output [1:0]DOC;
  output [1:0]DOD;
  input [4:0]ADDRA;
  input [4:0]ADDRB;
  input [4:0]ADDRC;
  input [4:0]ADDRD;
  input [1:0]DIA;
  input [1:0]DIB;
  input [1:0]DIC;
  input [1:0]DID;
  input WCLK;
  input WE;

  wire ADDRA0;
  wire ADDRA1;
  wire ADDRA2;
  wire ADDRA3;
  wire ADDRA4;
  wire ADDRB0;
  wire ADDRB1;
  wire ADDRB2;
  wire ADDRB3;
  wire ADDRB4;
  wire ADDRC0;
  wire ADDRC1;
  wire ADDRC2;
  wire ADDRC3;
  wire ADDRC4;
  wire ADDRD0;
  wire ADDRD1;
  wire ADDRD2;
  wire ADDRD3;
  wire ADDRD4;
  wire DIA0;
  wire DIA1;
  wire DIB0;
  wire DIB1;
  wire DIC0;
  wire DIC1;
  wire DID0;
  wire DID1;
  wire DOA0;
  wire DOA1;
  wire DOB0;
  wire DOB1;
  wire DOC0;
  wire DOC1;
  wire DOD0;
  wire DOD1;
  wire WCLK;
  wire WE;

  assign ADDRA0 = ADDRA[0];
  assign ADDRA1 = ADDRA[1];
  assign ADDRA2 = ADDRA[2];
  assign ADDRA3 = ADDRA[3];
  assign ADDRA4 = ADDRA[4];
  assign ADDRB0 = ADDRB[0];
  assign ADDRB1 = ADDRB[1];
  assign ADDRB2 = ADDRB[2];
  assign ADDRB3 = ADDRB[3];
  assign ADDRB4 = ADDRB[4];
  assign ADDRC0 = ADDRC[0];
  assign ADDRC1 = ADDRC[1];
  assign ADDRC2 = ADDRC[2];
  assign ADDRC3 = ADDRC[3];
  assign ADDRC4 = ADDRC[4];
  assign ADDRD0 = ADDRD[0];
  assign ADDRD1 = ADDRD[1];
  assign ADDRD2 = ADDRD[2];
  assign ADDRD3 = ADDRD[3];
  assign ADDRD4 = ADDRD[4];
  assign DIA0 = DIA[0];
  assign DIA1 = DIA[1];
  assign DIB0 = DIB[0];
  assign DIB1 = DIB[1];
  assign DIC0 = DIC[0];
  assign DIC1 = DIC[1];
  assign DID0 = DID[0];
  assign DID1 = DID[1];
  assign DOA[1] = DOA1;
  assign DOA[0] = DOA0;
  assign DOB[1] = DOB1;
  assign DOB[0] = DOB0;
  assign DOC[1] = DOC1;
  assign DOC[0] = DOC0;
  assign DOD[1] = DOD1;
  assign DOD[0] = DOD0;
  RAMD32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMA
       (.CLK(WCLK),
        .I(DIA0),
        .O(DOA0),
        .RADR0(ADDRA0),
        .RADR1(ADDRA1),
        .RADR2(ADDRA2),
        .RADR3(ADDRA3),
        .RADR4(ADDRA4),
        .WADR0(ADDRD0),
        .WADR1(ADDRD1),
        .WADR2(ADDRD2),
        .WADR3(ADDRD3),
        .WADR4(ADDRD4),
        .WE(WE));
  RAMD32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMA_D1
       (.CLK(WCLK),
        .I(DIA1),
        .O(DOA1),
        .RADR0(ADDRA0),
        .RADR1(ADDRA1),
        .RADR2(ADDRA2),
        .RADR3(ADDRA3),
        .RADR4(ADDRA4),
        .WADR0(ADDRD0),
        .WADR1(ADDRD1),
        .WADR2(ADDRD2),
        .WADR3(ADDRD3),
        .WADR4(ADDRD4),
        .WE(WE));
  RAMD32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMB
       (.CLK(WCLK),
        .I(DIB0),
        .O(DOB0),
        .RADR0(ADDRB0),
        .RADR1(ADDRB1),
        .RADR2(ADDRB2),
        .RADR3(ADDRB3),
        .RADR4(ADDRB4),
        .WADR0(ADDRD0),
        .WADR1(ADDRD1),
        .WADR2(ADDRD2),
        .WADR3(ADDRD3),
        .WADR4(ADDRD4),
        .WE(WE));
  RAMD32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMB_D1
       (.CLK(WCLK),
        .I(DIB1),
        .O(DOB1),
        .RADR0(ADDRB0),
        .RADR1(ADDRB1),
        .RADR2(ADDRB2),
        .RADR3(ADDRB3),
        .RADR4(ADDRB4),
        .WADR0(ADDRD0),
        .WADR1(ADDRD1),
        .WADR2(ADDRD2),
        .WADR3(ADDRD3),
        .WADR4(ADDRD4),
        .WE(WE));
  RAMD32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMC
       (.CLK(WCLK),
        .I(DIC0),
        .O(DOC0),
        .RADR0(ADDRC0),
        .RADR1(ADDRC1),
        .RADR2(ADDRC2),
        .RADR3(ADDRC3),
        .RADR4(ADDRC4),
        .WADR0(ADDRD0),
        .WADR1(ADDRD1),
        .WADR2(ADDRD2),
        .WADR3(ADDRD3),
        .WADR4(ADDRD4),
        .WE(WE));
  RAMD32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMC_D1
       (.CLK(WCLK),
        .I(DIC1),
        .O(DOC1),
        .RADR0(ADDRC0),
        .RADR1(ADDRC1),
        .RADR2(ADDRC2),
        .RADR3(ADDRC3),
        .RADR4(ADDRC4),
        .WADR0(ADDRD0),
        .WADR1(ADDRD1),
        .WADR2(ADDRD2),
        .WADR3(ADDRD3),
        .WADR4(ADDRD4),
        .WE(WE));
  RAMS32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMD
       (.ADR0(ADDRD0),
        .ADR1(ADDRD1),
        .ADR2(ADDRD2),
        .ADR3(ADDRD3),
        .ADR4(ADDRD4),
        .CLK(WCLK),
        .I(DID0),
        .O(DOD0),
        .WE(WE));
  RAMS32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMD_D1
       (.ADR0(ADDRD0),
        .ADR1(ADDRD1),
        .ADR2(ADDRD2),
        .ADR3(ADDRD3),
        .ADR4(ADDRD4),
        .CLK(WCLK),
        .I(DID1),
        .O(DOD1),
        .WE(WE));
endmodule

module RAM32M_HD577
   (DOA,
    DOB,
    DOC,
    DOD,
    ADDRA,
    ADDRB,
    ADDRC,
    ADDRD,
    DIA,
    DIB,
    DIC,
    DID,
    WCLK,
    WE);
  output [1:0]DOA;
  output [1:0]DOB;
  output [1:0]DOC;
  output [1:0]DOD;
  input [4:0]ADDRA;
  input [4:0]ADDRB;
  input [4:0]ADDRC;
  input [4:0]ADDRD;
  input [1:0]DIA;
  input [1:0]DIB;
  input [1:0]DIC;
  input [1:0]DID;
  input WCLK;
  input WE;

  wire ADDRA0;
  wire ADDRA1;
  wire ADDRA2;
  wire ADDRA3;
  wire ADDRA4;
  wire ADDRB0;
  wire ADDRB1;
  wire ADDRB2;
  wire ADDRB3;
  wire ADDRB4;
  wire ADDRC0;
  wire ADDRC1;
  wire ADDRC2;
  wire ADDRC3;
  wire ADDRC4;
  wire ADDRD0;
  wire ADDRD1;
  wire ADDRD2;
  wire ADDRD3;
  wire ADDRD4;
  wire DIA0;
  wire DIA1;
  wire DIB0;
  wire DIB1;
  wire DIC0;
  wire DIC1;
  wire DID0;
  wire DID1;
  wire DOA0;
  wire DOA1;
  wire DOB0;
  wire DOB1;
  wire DOC0;
  wire DOC1;
  wire DOD0;
  wire DOD1;
  wire WCLK;
  wire WE;

  assign ADDRA0 = ADDRA[0];
  assign ADDRA1 = ADDRA[1];
  assign ADDRA2 = ADDRA[2];
  assign ADDRA3 = ADDRA[3];
  assign ADDRA4 = ADDRA[4];
  assign ADDRB0 = ADDRB[0];
  assign ADDRB1 = ADDRB[1];
  assign ADDRB2 = ADDRB[2];
  assign ADDRB3 = ADDRB[3];
  assign ADDRB4 = ADDRB[4];
  assign ADDRC0 = ADDRC[0];
  assign ADDRC1 = ADDRC[1];
  assign ADDRC2 = ADDRC[2];
  assign ADDRC3 = ADDRC[3];
  assign ADDRC4 = ADDRC[4];
  assign ADDRD0 = ADDRD[0];
  assign ADDRD1 = ADDRD[1];
  assign ADDRD2 = ADDRD[2];
  assign ADDRD3 = ADDRD[3];
  assign ADDRD4 = ADDRD[4];
  assign DIA0 = DIA[0];
  assign DIA1 = DIA[1];
  assign DIB0 = DIB[0];
  assign DIB1 = DIB[1];
  assign DIC0 = DIC[0];
  assign DIC1 = DIC[1];
  assign DID0 = DID[0];
  assign DID1 = DID[1];
  assign DOA[1] = DOA1;
  assign DOA[0] = DOA0;
  assign DOB[1] = DOB1;
  assign DOB[0] = DOB0;
  assign DOC[1] = DOC1;
  assign DOC[0] = DOC0;
  assign DOD[1] = DOD1;
  assign DOD[0] = DOD0;
  RAMD32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMA
       (.CLK(WCLK),
        .I(DIA0),
        .O(DOA0),
        .RADR0(ADDRA0),
        .RADR1(ADDRA1),
        .RADR2(ADDRA2),
        .RADR3(ADDRA3),
        .RADR4(ADDRA4),
        .WADR0(ADDRD0),
        .WADR1(ADDRD1),
        .WADR2(ADDRD2),
        .WADR3(ADDRD3),
        .WADR4(ADDRD4),
        .WE(WE));
  RAMD32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMA_D1
       (.CLK(WCLK),
        .I(DIA1),
        .O(DOA1),
        .RADR0(ADDRA0),
        .RADR1(ADDRA1),
        .RADR2(ADDRA2),
        .RADR3(ADDRA3),
        .RADR4(ADDRA4),
        .WADR0(ADDRD0),
        .WADR1(ADDRD1),
        .WADR2(ADDRD2),
        .WADR3(ADDRD3),
        .WADR4(ADDRD4),
        .WE(WE));
  RAMD32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMB
       (.CLK(WCLK),
        .I(DIB0),
        .O(DOB0),
        .RADR0(ADDRB0),
        .RADR1(ADDRB1),
        .RADR2(ADDRB2),
        .RADR3(ADDRB3),
        .RADR4(ADDRB4),
        .WADR0(ADDRD0),
        .WADR1(ADDRD1),
        .WADR2(ADDRD2),
        .WADR3(ADDRD3),
        .WADR4(ADDRD4),
        .WE(WE));
  RAMD32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMB_D1
       (.CLK(WCLK),
        .I(DIB1),
        .O(DOB1),
        .RADR0(ADDRB0),
        .RADR1(ADDRB1),
        .RADR2(ADDRB2),
        .RADR3(ADDRB3),
        .RADR4(ADDRB4),
        .WADR0(ADDRD0),
        .WADR1(ADDRD1),
        .WADR2(ADDRD2),
        .WADR3(ADDRD3),
        .WADR4(ADDRD4),
        .WE(WE));
  RAMD32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMC
       (.CLK(WCLK),
        .I(DIC0),
        .O(DOC0),
        .RADR0(ADDRC0),
        .RADR1(ADDRC1),
        .RADR2(ADDRC2),
        .RADR3(ADDRC3),
        .RADR4(ADDRC4),
        .WADR0(ADDRD0),
        .WADR1(ADDRD1),
        .WADR2(ADDRD2),
        .WADR3(ADDRD3),
        .WADR4(ADDRD4),
        .WE(WE));
  RAMD32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMC_D1
       (.CLK(WCLK),
        .I(DIC1),
        .O(DOC1),
        .RADR0(ADDRC0),
        .RADR1(ADDRC1),
        .RADR2(ADDRC2),
        .RADR3(ADDRC3),
        .RADR4(ADDRC4),
        .WADR0(ADDRD0),
        .WADR1(ADDRD1),
        .WADR2(ADDRD2),
        .WADR3(ADDRD3),
        .WADR4(ADDRD4),
        .WE(WE));
  RAMS32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMD
       (.ADR0(ADDRD0),
        .ADR1(ADDRD1),
        .ADR2(ADDRD2),
        .ADR3(ADDRD3),
        .ADR4(ADDRD4),
        .CLK(WCLK),
        .I(DID0),
        .O(DOD0),
        .WE(WE));
  RAMS32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMD_D1
       (.ADR0(ADDRD0),
        .ADR1(ADDRD1),
        .ADR2(ADDRD2),
        .ADR3(ADDRD3),
        .ADR4(ADDRD4),
        .CLK(WCLK),
        .I(DID1),
        .O(DOD1),
        .WE(WE));
endmodule

module RAM32M_HD578
   (DOA,
    DOB,
    DOC,
    DOD,
    ADDRA,
    ADDRB,
    ADDRC,
    ADDRD,
    DIA,
    DIB,
    DIC,
    DID,
    WCLK,
    WE);
  output [1:0]DOA;
  output [1:0]DOB;
  output [1:0]DOC;
  output [1:0]DOD;
  input [4:0]ADDRA;
  input [4:0]ADDRB;
  input [4:0]ADDRC;
  input [4:0]ADDRD;
  input [1:0]DIA;
  input [1:0]DIB;
  input [1:0]DIC;
  input [1:0]DID;
  input WCLK;
  input WE;

  wire ADDRA0;
  wire ADDRA1;
  wire ADDRA2;
  wire ADDRA3;
  wire ADDRA4;
  wire ADDRB0;
  wire ADDRB1;
  wire ADDRB2;
  wire ADDRB3;
  wire ADDRB4;
  wire ADDRC0;
  wire ADDRC1;
  wire ADDRC2;
  wire ADDRC3;
  wire ADDRC4;
  wire ADDRD0;
  wire ADDRD1;
  wire ADDRD2;
  wire ADDRD3;
  wire ADDRD4;
  wire DIA0;
  wire DIA1;
  wire DIB0;
  wire DIB1;
  wire DIC0;
  wire DIC1;
  wire DID0;
  wire DID1;
  wire DOA0;
  wire DOA1;
  wire DOB0;
  wire DOB1;
  wire DOC0;
  wire DOC1;
  wire DOD0;
  wire DOD1;
  wire WCLK;
  wire WE;

  assign ADDRA0 = ADDRA[0];
  assign ADDRA1 = ADDRA[1];
  assign ADDRA2 = ADDRA[2];
  assign ADDRA3 = ADDRA[3];
  assign ADDRA4 = ADDRA[4];
  assign ADDRB0 = ADDRB[0];
  assign ADDRB1 = ADDRB[1];
  assign ADDRB2 = ADDRB[2];
  assign ADDRB3 = ADDRB[3];
  assign ADDRB4 = ADDRB[4];
  assign ADDRC0 = ADDRC[0];
  assign ADDRC1 = ADDRC[1];
  assign ADDRC2 = ADDRC[2];
  assign ADDRC3 = ADDRC[3];
  assign ADDRC4 = ADDRC[4];
  assign ADDRD0 = ADDRD[0];
  assign ADDRD1 = ADDRD[1];
  assign ADDRD2 = ADDRD[2];
  assign ADDRD3 = ADDRD[3];
  assign ADDRD4 = ADDRD[4];
  assign DIA0 = DIA[0];
  assign DIA1 = DIA[1];
  assign DIB0 = DIB[0];
  assign DIB1 = DIB[1];
  assign DIC0 = DIC[0];
  assign DIC1 = DIC[1];
  assign DID0 = DID[0];
  assign DID1 = DID[1];
  assign DOA[1] = DOA1;
  assign DOA[0] = DOA0;
  assign DOB[1] = DOB1;
  assign DOB[0] = DOB0;
  assign DOC[1] = DOC1;
  assign DOC[0] = DOC0;
  assign DOD[1] = DOD1;
  assign DOD[0] = DOD0;
  RAMD32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMA
       (.CLK(WCLK),
        .I(DIA0),
        .O(DOA0),
        .RADR0(ADDRA0),
        .RADR1(ADDRA1),
        .RADR2(ADDRA2),
        .RADR3(ADDRA3),
        .RADR4(ADDRA4),
        .WADR0(ADDRD0),
        .WADR1(ADDRD1),
        .WADR2(ADDRD2),
        .WADR3(ADDRD3),
        .WADR4(ADDRD4),
        .WE(WE));
  RAMD32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMA_D1
       (.CLK(WCLK),
        .I(DIA1),
        .O(DOA1),
        .RADR0(ADDRA0),
        .RADR1(ADDRA1),
        .RADR2(ADDRA2),
        .RADR3(ADDRA3),
        .RADR4(ADDRA4),
        .WADR0(ADDRD0),
        .WADR1(ADDRD1),
        .WADR2(ADDRD2),
        .WADR3(ADDRD3),
        .WADR4(ADDRD4),
        .WE(WE));
  RAMD32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMB
       (.CLK(WCLK),
        .I(DIB0),
        .O(DOB0),
        .RADR0(ADDRB0),
        .RADR1(ADDRB1),
        .RADR2(ADDRB2),
        .RADR3(ADDRB3),
        .RADR4(ADDRB4),
        .WADR0(ADDRD0),
        .WADR1(ADDRD1),
        .WADR2(ADDRD2),
        .WADR3(ADDRD3),
        .WADR4(ADDRD4),
        .WE(WE));
  RAMD32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMB_D1
       (.CLK(WCLK),
        .I(DIB1),
        .O(DOB1),
        .RADR0(ADDRB0),
        .RADR1(ADDRB1),
        .RADR2(ADDRB2),
        .RADR3(ADDRB3),
        .RADR4(ADDRB4),
        .WADR0(ADDRD0),
        .WADR1(ADDRD1),
        .WADR2(ADDRD2),
        .WADR3(ADDRD3),
        .WADR4(ADDRD4),
        .WE(WE));
  RAMD32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMC
       (.CLK(WCLK),
        .I(DIC0),
        .O(DOC0),
        .RADR0(ADDRC0),
        .RADR1(ADDRC1),
        .RADR2(ADDRC2),
        .RADR3(ADDRC3),
        .RADR4(ADDRC4),
        .WADR0(ADDRD0),
        .WADR1(ADDRD1),
        .WADR2(ADDRD2),
        .WADR3(ADDRD3),
        .WADR4(ADDRD4),
        .WE(WE));
  RAMD32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMC_D1
       (.CLK(WCLK),
        .I(DIC1),
        .O(DOC1),
        .RADR0(ADDRC0),
        .RADR1(ADDRC1),
        .RADR2(ADDRC2),
        .RADR3(ADDRC3),
        .RADR4(ADDRC4),
        .WADR0(ADDRD0),
        .WADR1(ADDRD1),
        .WADR2(ADDRD2),
        .WADR3(ADDRD3),
        .WADR4(ADDRD4),
        .WE(WE));
  RAMS32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMD
       (.ADR0(ADDRD0),
        .ADR1(ADDRD1),
        .ADR2(ADDRD2),
        .ADR3(ADDRD3),
        .ADR4(ADDRD4),
        .CLK(WCLK),
        .I(DID0),
        .O(DOD0),
        .WE(WE));
  RAMS32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMD_D1
       (.ADR0(ADDRD0),
        .ADR1(ADDRD1),
        .ADR2(ADDRD2),
        .ADR3(ADDRD3),
        .ADR4(ADDRD4),
        .CLK(WCLK),
        .I(DID1),
        .O(DOD1),
        .WE(WE));
endmodule

module RAM32M_HD579
   (DOA,
    DOB,
    DOC,
    DOD,
    ADDRA,
    ADDRB,
    ADDRC,
    ADDRD,
    DIA,
    DIB,
    DIC,
    DID,
    WCLK,
    WE);
  output [1:0]DOA;
  output [1:0]DOB;
  output [1:0]DOC;
  output [1:0]DOD;
  input [4:0]ADDRA;
  input [4:0]ADDRB;
  input [4:0]ADDRC;
  input [4:0]ADDRD;
  input [1:0]DIA;
  input [1:0]DIB;
  input [1:0]DIC;
  input [1:0]DID;
  input WCLK;
  input WE;

  wire ADDRA0;
  wire ADDRA1;
  wire ADDRA2;
  wire ADDRA3;
  wire ADDRA4;
  wire ADDRB0;
  wire ADDRB1;
  wire ADDRB2;
  wire ADDRB3;
  wire ADDRB4;
  wire ADDRC0;
  wire ADDRC1;
  wire ADDRC2;
  wire ADDRC3;
  wire ADDRC4;
  wire ADDRD0;
  wire ADDRD1;
  wire ADDRD2;
  wire ADDRD3;
  wire ADDRD4;
  wire DIA0;
  wire DIA1;
  wire DIB0;
  wire DIB1;
  wire DIC0;
  wire DIC1;
  wire DID0;
  wire DID1;
  wire DOA0;
  wire DOA1;
  wire DOB0;
  wire DOB1;
  wire DOC0;
  wire DOC1;
  wire DOD0;
  wire DOD1;
  wire WCLK;
  wire WE;

  assign ADDRA0 = ADDRA[0];
  assign ADDRA1 = ADDRA[1];
  assign ADDRA2 = ADDRA[2];
  assign ADDRA3 = ADDRA[3];
  assign ADDRA4 = ADDRA[4];
  assign ADDRB0 = ADDRB[0];
  assign ADDRB1 = ADDRB[1];
  assign ADDRB2 = ADDRB[2];
  assign ADDRB3 = ADDRB[3];
  assign ADDRB4 = ADDRB[4];
  assign ADDRC0 = ADDRC[0];
  assign ADDRC1 = ADDRC[1];
  assign ADDRC2 = ADDRC[2];
  assign ADDRC3 = ADDRC[3];
  assign ADDRC4 = ADDRC[4];
  assign ADDRD0 = ADDRD[0];
  assign ADDRD1 = ADDRD[1];
  assign ADDRD2 = ADDRD[2];
  assign ADDRD3 = ADDRD[3];
  assign ADDRD4 = ADDRD[4];
  assign DIA0 = DIA[0];
  assign DIA1 = DIA[1];
  assign DIB0 = DIB[0];
  assign DIB1 = DIB[1];
  assign DIC0 = DIC[0];
  assign DIC1 = DIC[1];
  assign DID0 = DID[0];
  assign DID1 = DID[1];
  assign DOA[1] = DOA1;
  assign DOA[0] = DOA0;
  assign DOB[1] = DOB1;
  assign DOB[0] = DOB0;
  assign DOC[1] = DOC1;
  assign DOC[0] = DOC0;
  assign DOD[1] = DOD1;
  assign DOD[0] = DOD0;
  RAMD32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMA
       (.CLK(WCLK),
        .I(DIA0),
        .O(DOA0),
        .RADR0(ADDRA0),
        .RADR1(ADDRA1),
        .RADR2(ADDRA2),
        .RADR3(ADDRA3),
        .RADR4(ADDRA4),
        .WADR0(ADDRD0),
        .WADR1(ADDRD1),
        .WADR2(ADDRD2),
        .WADR3(ADDRD3),
        .WADR4(ADDRD4),
        .WE(WE));
  RAMD32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMA_D1
       (.CLK(WCLK),
        .I(DIA1),
        .O(DOA1),
        .RADR0(ADDRA0),
        .RADR1(ADDRA1),
        .RADR2(ADDRA2),
        .RADR3(ADDRA3),
        .RADR4(ADDRA4),
        .WADR0(ADDRD0),
        .WADR1(ADDRD1),
        .WADR2(ADDRD2),
        .WADR3(ADDRD3),
        .WADR4(ADDRD4),
        .WE(WE));
  RAMD32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMB
       (.CLK(WCLK),
        .I(DIB0),
        .O(DOB0),
        .RADR0(ADDRB0),
        .RADR1(ADDRB1),
        .RADR2(ADDRB2),
        .RADR3(ADDRB3),
        .RADR4(ADDRB4),
        .WADR0(ADDRD0),
        .WADR1(ADDRD1),
        .WADR2(ADDRD2),
        .WADR3(ADDRD3),
        .WADR4(ADDRD4),
        .WE(WE));
  RAMD32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMB_D1
       (.CLK(WCLK),
        .I(DIB1),
        .O(DOB1),
        .RADR0(ADDRB0),
        .RADR1(ADDRB1),
        .RADR2(ADDRB2),
        .RADR3(ADDRB3),
        .RADR4(ADDRB4),
        .WADR0(ADDRD0),
        .WADR1(ADDRD1),
        .WADR2(ADDRD2),
        .WADR3(ADDRD3),
        .WADR4(ADDRD4),
        .WE(WE));
  RAMD32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMC
       (.CLK(WCLK),
        .I(DIC0),
        .O(DOC0),
        .RADR0(ADDRC0),
        .RADR1(ADDRC1),
        .RADR2(ADDRC2),
        .RADR3(ADDRC3),
        .RADR4(ADDRC4),
        .WADR0(ADDRD0),
        .WADR1(ADDRD1),
        .WADR2(ADDRD2),
        .WADR3(ADDRD3),
        .WADR4(ADDRD4),
        .WE(WE));
  RAMD32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMC_D1
       (.CLK(WCLK),
        .I(DIC1),
        .O(DOC1),
        .RADR0(ADDRC0),
        .RADR1(ADDRC1),
        .RADR2(ADDRC2),
        .RADR3(ADDRC3),
        .RADR4(ADDRC4),
        .WADR0(ADDRD0),
        .WADR1(ADDRD1),
        .WADR2(ADDRD2),
        .WADR3(ADDRD3),
        .WADR4(ADDRD4),
        .WE(WE));
  RAMS32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMD
       (.ADR0(ADDRD0),
        .ADR1(ADDRD1),
        .ADR2(ADDRD2),
        .ADR3(ADDRD3),
        .ADR4(ADDRD4),
        .CLK(WCLK),
        .I(DID0),
        .O(DOD0),
        .WE(WE));
  RAMS32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMD_D1
       (.ADR0(ADDRD0),
        .ADR1(ADDRD1),
        .ADR2(ADDRD2),
        .ADR3(ADDRD3),
        .ADR4(ADDRD4),
        .CLK(WCLK),
        .I(DID1),
        .O(DOD1),
        .WE(WE));
endmodule

module RAM32M_HD580
   (DOA,
    DOB,
    DOC,
    DOD,
    ADDRA,
    ADDRB,
    ADDRC,
    ADDRD,
    DIA,
    DIB,
    DIC,
    DID,
    WCLK,
    WE);
  output [1:0]DOA;
  output [1:0]DOB;
  output [1:0]DOC;
  output [1:0]DOD;
  input [4:0]ADDRA;
  input [4:0]ADDRB;
  input [4:0]ADDRC;
  input [4:0]ADDRD;
  input [1:0]DIA;
  input [1:0]DIB;
  input [1:0]DIC;
  input [1:0]DID;
  input WCLK;
  input WE;

  wire ADDRA0;
  wire ADDRA1;
  wire ADDRA2;
  wire ADDRA3;
  wire ADDRA4;
  wire ADDRB0;
  wire ADDRB1;
  wire ADDRB2;
  wire ADDRB3;
  wire ADDRB4;
  wire ADDRC0;
  wire ADDRC1;
  wire ADDRC2;
  wire ADDRC3;
  wire ADDRC4;
  wire ADDRD0;
  wire ADDRD1;
  wire ADDRD2;
  wire ADDRD3;
  wire ADDRD4;
  wire DIA0;
  wire DIA1;
  wire DIB0;
  wire DIB1;
  wire DIC0;
  wire DIC1;
  wire DID0;
  wire DID1;
  wire DOA0;
  wire DOA1;
  wire DOB0;
  wire DOB1;
  wire DOC0;
  wire DOC1;
  wire DOD0;
  wire DOD1;
  wire WCLK;
  wire WE;

  assign ADDRA0 = ADDRA[0];
  assign ADDRA1 = ADDRA[1];
  assign ADDRA2 = ADDRA[2];
  assign ADDRA3 = ADDRA[3];
  assign ADDRA4 = ADDRA[4];
  assign ADDRB0 = ADDRB[0];
  assign ADDRB1 = ADDRB[1];
  assign ADDRB2 = ADDRB[2];
  assign ADDRB3 = ADDRB[3];
  assign ADDRB4 = ADDRB[4];
  assign ADDRC0 = ADDRC[0];
  assign ADDRC1 = ADDRC[1];
  assign ADDRC2 = ADDRC[2];
  assign ADDRC3 = ADDRC[3];
  assign ADDRC4 = ADDRC[4];
  assign ADDRD0 = ADDRD[0];
  assign ADDRD1 = ADDRD[1];
  assign ADDRD2 = ADDRD[2];
  assign ADDRD3 = ADDRD[3];
  assign ADDRD4 = ADDRD[4];
  assign DIA0 = DIA[0];
  assign DIA1 = DIA[1];
  assign DIB0 = DIB[0];
  assign DIB1 = DIB[1];
  assign DIC0 = DIC[0];
  assign DIC1 = DIC[1];
  assign DID0 = DID[0];
  assign DID1 = DID[1];
  assign DOA[1] = DOA1;
  assign DOA[0] = DOA0;
  assign DOB[1] = DOB1;
  assign DOB[0] = DOB0;
  assign DOC[1] = DOC1;
  assign DOC[0] = DOC0;
  assign DOD[1] = DOD1;
  assign DOD[0] = DOD0;
  RAMD32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMA
       (.CLK(WCLK),
        .I(DIA0),
        .O(DOA0),
        .RADR0(ADDRA0),
        .RADR1(ADDRA1),
        .RADR2(ADDRA2),
        .RADR3(ADDRA3),
        .RADR4(ADDRA4),
        .WADR0(ADDRD0),
        .WADR1(ADDRD1),
        .WADR2(ADDRD2),
        .WADR3(ADDRD3),
        .WADR4(ADDRD4),
        .WE(WE));
  RAMD32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMA_D1
       (.CLK(WCLK),
        .I(DIA1),
        .O(DOA1),
        .RADR0(ADDRA0),
        .RADR1(ADDRA1),
        .RADR2(ADDRA2),
        .RADR3(ADDRA3),
        .RADR4(ADDRA4),
        .WADR0(ADDRD0),
        .WADR1(ADDRD1),
        .WADR2(ADDRD2),
        .WADR3(ADDRD3),
        .WADR4(ADDRD4),
        .WE(WE));
  RAMD32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMB
       (.CLK(WCLK),
        .I(DIB0),
        .O(DOB0),
        .RADR0(ADDRB0),
        .RADR1(ADDRB1),
        .RADR2(ADDRB2),
        .RADR3(ADDRB3),
        .RADR4(ADDRB4),
        .WADR0(ADDRD0),
        .WADR1(ADDRD1),
        .WADR2(ADDRD2),
        .WADR3(ADDRD3),
        .WADR4(ADDRD4),
        .WE(WE));
  RAMD32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMB_D1
       (.CLK(WCLK),
        .I(DIB1),
        .O(DOB1),
        .RADR0(ADDRB0),
        .RADR1(ADDRB1),
        .RADR2(ADDRB2),
        .RADR3(ADDRB3),
        .RADR4(ADDRB4),
        .WADR0(ADDRD0),
        .WADR1(ADDRD1),
        .WADR2(ADDRD2),
        .WADR3(ADDRD3),
        .WADR4(ADDRD4),
        .WE(WE));
  RAMD32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMC
       (.CLK(WCLK),
        .I(DIC0),
        .O(DOC0),
        .RADR0(ADDRC0),
        .RADR1(ADDRC1),
        .RADR2(ADDRC2),
        .RADR3(ADDRC3),
        .RADR4(ADDRC4),
        .WADR0(ADDRD0),
        .WADR1(ADDRD1),
        .WADR2(ADDRD2),
        .WADR3(ADDRD3),
        .WADR4(ADDRD4),
        .WE(WE));
  RAMD32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMC_D1
       (.CLK(WCLK),
        .I(DIC1),
        .O(DOC1),
        .RADR0(ADDRC0),
        .RADR1(ADDRC1),
        .RADR2(ADDRC2),
        .RADR3(ADDRC3),
        .RADR4(ADDRC4),
        .WADR0(ADDRD0),
        .WADR1(ADDRD1),
        .WADR2(ADDRD2),
        .WADR3(ADDRD3),
        .WADR4(ADDRD4),
        .WE(WE));
  RAMS32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMD
       (.ADR0(ADDRD0),
        .ADR1(ADDRD1),
        .ADR2(ADDRD2),
        .ADR3(ADDRD3),
        .ADR4(ADDRD4),
        .CLK(WCLK),
        .I(DID0),
        .O(DOD0),
        .WE(WE));
  RAMS32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMD_D1
       (.ADR0(ADDRD0),
        .ADR1(ADDRD1),
        .ADR2(ADDRD2),
        .ADR3(ADDRD3),
        .ADR4(ADDRD4),
        .CLK(WCLK),
        .I(DID1),
        .O(DOD1),
        .WE(WE));
endmodule

module RAM32M_HD581
   (DOA,
    DOB,
    DOC,
    DOD,
    ADDRA,
    ADDRB,
    ADDRC,
    ADDRD,
    DIA,
    DIB,
    DIC,
    DID,
    WCLK,
    WE);
  output [1:0]DOA;
  output [1:0]DOB;
  output [1:0]DOC;
  output [1:0]DOD;
  input [4:0]ADDRA;
  input [4:0]ADDRB;
  input [4:0]ADDRC;
  input [4:0]ADDRD;
  input [1:0]DIA;
  input [1:0]DIB;
  input [1:0]DIC;
  input [1:0]DID;
  input WCLK;
  input WE;

  wire ADDRA0;
  wire ADDRA1;
  wire ADDRA2;
  wire ADDRA3;
  wire ADDRA4;
  wire ADDRB0;
  wire ADDRB1;
  wire ADDRB2;
  wire ADDRB3;
  wire ADDRB4;
  wire ADDRC0;
  wire ADDRC1;
  wire ADDRC2;
  wire ADDRC3;
  wire ADDRC4;
  wire ADDRD0;
  wire ADDRD1;
  wire ADDRD2;
  wire ADDRD3;
  wire ADDRD4;
  wire DIA0;
  wire DIA1;
  wire DIB0;
  wire DIB1;
  wire DIC0;
  wire DIC1;
  wire DID0;
  wire DID1;
  wire DOA0;
  wire DOA1;
  wire DOB0;
  wire DOB1;
  wire DOC0;
  wire DOC1;
  wire DOD0;
  wire DOD1;
  wire WCLK;
  wire WE;

  assign ADDRA0 = ADDRA[0];
  assign ADDRA1 = ADDRA[1];
  assign ADDRA2 = ADDRA[2];
  assign ADDRA3 = ADDRA[3];
  assign ADDRA4 = ADDRA[4];
  assign ADDRB0 = ADDRB[0];
  assign ADDRB1 = ADDRB[1];
  assign ADDRB2 = ADDRB[2];
  assign ADDRB3 = ADDRB[3];
  assign ADDRB4 = ADDRB[4];
  assign ADDRC0 = ADDRC[0];
  assign ADDRC1 = ADDRC[1];
  assign ADDRC2 = ADDRC[2];
  assign ADDRC3 = ADDRC[3];
  assign ADDRC4 = ADDRC[4];
  assign ADDRD0 = ADDRD[0];
  assign ADDRD1 = ADDRD[1];
  assign ADDRD2 = ADDRD[2];
  assign ADDRD3 = ADDRD[3];
  assign ADDRD4 = ADDRD[4];
  assign DIA0 = DIA[0];
  assign DIA1 = DIA[1];
  assign DIB0 = DIB[0];
  assign DIB1 = DIB[1];
  assign DIC0 = DIC[0];
  assign DIC1 = DIC[1];
  assign DID0 = DID[0];
  assign DID1 = DID[1];
  assign DOA[1] = DOA1;
  assign DOA[0] = DOA0;
  assign DOB[1] = DOB1;
  assign DOB[0] = DOB0;
  assign DOC[1] = DOC1;
  assign DOC[0] = DOC0;
  assign DOD[1] = DOD1;
  assign DOD[0] = DOD0;
  RAMD32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMA
       (.CLK(WCLK),
        .I(DIA0),
        .O(DOA0),
        .RADR0(ADDRA0),
        .RADR1(ADDRA1),
        .RADR2(ADDRA2),
        .RADR3(ADDRA3),
        .RADR4(ADDRA4),
        .WADR0(ADDRD0),
        .WADR1(ADDRD1),
        .WADR2(ADDRD2),
        .WADR3(ADDRD3),
        .WADR4(ADDRD4),
        .WE(WE));
  RAMD32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMA_D1
       (.CLK(WCLK),
        .I(DIA1),
        .O(DOA1),
        .RADR0(ADDRA0),
        .RADR1(ADDRA1),
        .RADR2(ADDRA2),
        .RADR3(ADDRA3),
        .RADR4(ADDRA4),
        .WADR0(ADDRD0),
        .WADR1(ADDRD1),
        .WADR2(ADDRD2),
        .WADR3(ADDRD3),
        .WADR4(ADDRD4),
        .WE(WE));
  RAMD32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMB
       (.CLK(WCLK),
        .I(DIB0),
        .O(DOB0),
        .RADR0(ADDRB0),
        .RADR1(ADDRB1),
        .RADR2(ADDRB2),
        .RADR3(ADDRB3),
        .RADR4(ADDRB4),
        .WADR0(ADDRD0),
        .WADR1(ADDRD1),
        .WADR2(ADDRD2),
        .WADR3(ADDRD3),
        .WADR4(ADDRD4),
        .WE(WE));
  RAMD32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMB_D1
       (.CLK(WCLK),
        .I(DIB1),
        .O(DOB1),
        .RADR0(ADDRB0),
        .RADR1(ADDRB1),
        .RADR2(ADDRB2),
        .RADR3(ADDRB3),
        .RADR4(ADDRB4),
        .WADR0(ADDRD0),
        .WADR1(ADDRD1),
        .WADR2(ADDRD2),
        .WADR3(ADDRD3),
        .WADR4(ADDRD4),
        .WE(WE));
  RAMD32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMC
       (.CLK(WCLK),
        .I(DIC0),
        .O(DOC0),
        .RADR0(ADDRC0),
        .RADR1(ADDRC1),
        .RADR2(ADDRC2),
        .RADR3(ADDRC3),
        .RADR4(ADDRC4),
        .WADR0(ADDRD0),
        .WADR1(ADDRD1),
        .WADR2(ADDRD2),
        .WADR3(ADDRD3),
        .WADR4(ADDRD4),
        .WE(WE));
  RAMD32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMC_D1
       (.CLK(WCLK),
        .I(DIC1),
        .O(DOC1),
        .RADR0(ADDRC0),
        .RADR1(ADDRC1),
        .RADR2(ADDRC2),
        .RADR3(ADDRC3),
        .RADR4(ADDRC4),
        .WADR0(ADDRD0),
        .WADR1(ADDRD1),
        .WADR2(ADDRD2),
        .WADR3(ADDRD3),
        .WADR4(ADDRD4),
        .WE(WE));
  RAMS32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMD
       (.ADR0(ADDRD0),
        .ADR1(ADDRD1),
        .ADR2(ADDRD2),
        .ADR3(ADDRD3),
        .ADR4(ADDRD4),
        .CLK(WCLK),
        .I(DID0),
        .O(DOD0),
        .WE(WE));
  RAMS32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMD_D1
       (.ADR0(ADDRD0),
        .ADR1(ADDRD1),
        .ADR2(ADDRD2),
        .ADR3(ADDRD3),
        .ADR4(ADDRD4),
        .CLK(WCLK),
        .I(DID1),
        .O(DOD1),
        .WE(WE));
endmodule

module RAM32M_HD582
   (DOA,
    DOB,
    DOC,
    DOD,
    ADDRA,
    ADDRB,
    ADDRC,
    ADDRD,
    DIA,
    DIB,
    DIC,
    DID,
    WCLK,
    WE);
  output [1:0]DOA;
  output [1:0]DOB;
  output [1:0]DOC;
  output [1:0]DOD;
  input [4:0]ADDRA;
  input [4:0]ADDRB;
  input [4:0]ADDRC;
  input [4:0]ADDRD;
  input [1:0]DIA;
  input [1:0]DIB;
  input [1:0]DIC;
  input [1:0]DID;
  input WCLK;
  input WE;

  wire ADDRA0;
  wire ADDRA1;
  wire ADDRA2;
  wire ADDRA3;
  wire ADDRA4;
  wire ADDRB0;
  wire ADDRB1;
  wire ADDRB2;
  wire ADDRB3;
  wire ADDRB4;
  wire ADDRC0;
  wire ADDRC1;
  wire ADDRC2;
  wire ADDRC3;
  wire ADDRC4;
  wire ADDRD0;
  wire ADDRD1;
  wire ADDRD2;
  wire ADDRD3;
  wire ADDRD4;
  wire DIA0;
  wire DIA1;
  wire DIB0;
  wire DIB1;
  wire DIC0;
  wire DIC1;
  wire DID0;
  wire DID1;
  wire DOA0;
  wire DOA1;
  wire DOB0;
  wire DOB1;
  wire DOC0;
  wire DOC1;
  wire DOD0;
  wire DOD1;
  wire WCLK;
  wire WE;

  assign ADDRA0 = ADDRA[0];
  assign ADDRA1 = ADDRA[1];
  assign ADDRA2 = ADDRA[2];
  assign ADDRA3 = ADDRA[3];
  assign ADDRA4 = ADDRA[4];
  assign ADDRB0 = ADDRB[0];
  assign ADDRB1 = ADDRB[1];
  assign ADDRB2 = ADDRB[2];
  assign ADDRB3 = ADDRB[3];
  assign ADDRB4 = ADDRB[4];
  assign ADDRC0 = ADDRC[0];
  assign ADDRC1 = ADDRC[1];
  assign ADDRC2 = ADDRC[2];
  assign ADDRC3 = ADDRC[3];
  assign ADDRC4 = ADDRC[4];
  assign ADDRD0 = ADDRD[0];
  assign ADDRD1 = ADDRD[1];
  assign ADDRD2 = ADDRD[2];
  assign ADDRD3 = ADDRD[3];
  assign ADDRD4 = ADDRD[4];
  assign DIA0 = DIA[0];
  assign DIA1 = DIA[1];
  assign DIB0 = DIB[0];
  assign DIB1 = DIB[1];
  assign DIC0 = DIC[0];
  assign DIC1 = DIC[1];
  assign DID0 = DID[0];
  assign DID1 = DID[1];
  assign DOA[1] = DOA1;
  assign DOA[0] = DOA0;
  assign DOB[1] = DOB1;
  assign DOB[0] = DOB0;
  assign DOC[1] = DOC1;
  assign DOC[0] = DOC0;
  assign DOD[1] = DOD1;
  assign DOD[0] = DOD0;
  RAMD32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMA
       (.CLK(WCLK),
        .I(DIA0),
        .O(DOA0),
        .RADR0(ADDRA0),
        .RADR1(ADDRA1),
        .RADR2(ADDRA2),
        .RADR3(ADDRA3),
        .RADR4(ADDRA4),
        .WADR0(ADDRD0),
        .WADR1(ADDRD1),
        .WADR2(ADDRD2),
        .WADR3(ADDRD3),
        .WADR4(ADDRD4),
        .WE(WE));
  RAMD32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMA_D1
       (.CLK(WCLK),
        .I(DIA1),
        .O(DOA1),
        .RADR0(ADDRA0),
        .RADR1(ADDRA1),
        .RADR2(ADDRA2),
        .RADR3(ADDRA3),
        .RADR4(ADDRA4),
        .WADR0(ADDRD0),
        .WADR1(ADDRD1),
        .WADR2(ADDRD2),
        .WADR3(ADDRD3),
        .WADR4(ADDRD4),
        .WE(WE));
  RAMD32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMB
       (.CLK(WCLK),
        .I(DIB0),
        .O(DOB0),
        .RADR0(ADDRB0),
        .RADR1(ADDRB1),
        .RADR2(ADDRB2),
        .RADR3(ADDRB3),
        .RADR4(ADDRB4),
        .WADR0(ADDRD0),
        .WADR1(ADDRD1),
        .WADR2(ADDRD2),
        .WADR3(ADDRD3),
        .WADR4(ADDRD4),
        .WE(WE));
  RAMD32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMB_D1
       (.CLK(WCLK),
        .I(DIB1),
        .O(DOB1),
        .RADR0(ADDRB0),
        .RADR1(ADDRB1),
        .RADR2(ADDRB2),
        .RADR3(ADDRB3),
        .RADR4(ADDRB4),
        .WADR0(ADDRD0),
        .WADR1(ADDRD1),
        .WADR2(ADDRD2),
        .WADR3(ADDRD3),
        .WADR4(ADDRD4),
        .WE(WE));
  RAMD32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMC
       (.CLK(WCLK),
        .I(DIC0),
        .O(DOC0),
        .RADR0(ADDRC0),
        .RADR1(ADDRC1),
        .RADR2(ADDRC2),
        .RADR3(ADDRC3),
        .RADR4(ADDRC4),
        .WADR0(ADDRD0),
        .WADR1(ADDRD1),
        .WADR2(ADDRD2),
        .WADR3(ADDRD3),
        .WADR4(ADDRD4),
        .WE(WE));
  RAMD32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMC_D1
       (.CLK(WCLK),
        .I(DIC1),
        .O(DOC1),
        .RADR0(ADDRC0),
        .RADR1(ADDRC1),
        .RADR2(ADDRC2),
        .RADR3(ADDRC3),
        .RADR4(ADDRC4),
        .WADR0(ADDRD0),
        .WADR1(ADDRD1),
        .WADR2(ADDRD2),
        .WADR3(ADDRD3),
        .WADR4(ADDRD4),
        .WE(WE));
  RAMS32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMD
       (.ADR0(ADDRD0),
        .ADR1(ADDRD1),
        .ADR2(ADDRD2),
        .ADR3(ADDRD3),
        .ADR4(ADDRD4),
        .CLK(WCLK),
        .I(DID0),
        .O(DOD0),
        .WE(WE));
  RAMS32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMD_D1
       (.ADR0(ADDRD0),
        .ADR1(ADDRD1),
        .ADR2(ADDRD2),
        .ADR3(ADDRD3),
        .ADR4(ADDRD4),
        .CLK(WCLK),
        .I(DID1),
        .O(DOD1),
        .WE(WE));
endmodule

module RAM32M_HD583
   (DOA,
    DOB,
    DOC,
    DOD,
    ADDRA,
    ADDRB,
    ADDRC,
    ADDRD,
    DIA,
    DIB,
    DIC,
    DID,
    WCLK,
    WE);
  output [1:0]DOA;
  output [1:0]DOB;
  output [1:0]DOC;
  output [1:0]DOD;
  input [4:0]ADDRA;
  input [4:0]ADDRB;
  input [4:0]ADDRC;
  input [4:0]ADDRD;
  input [1:0]DIA;
  input [1:0]DIB;
  input [1:0]DIC;
  input [1:0]DID;
  input WCLK;
  input WE;

  wire ADDRA0;
  wire ADDRA1;
  wire ADDRA2;
  wire ADDRA3;
  wire ADDRA4;
  wire ADDRB0;
  wire ADDRB1;
  wire ADDRB2;
  wire ADDRB3;
  wire ADDRB4;
  wire ADDRC0;
  wire ADDRC1;
  wire ADDRC2;
  wire ADDRC3;
  wire ADDRC4;
  wire ADDRD0;
  wire ADDRD1;
  wire ADDRD2;
  wire ADDRD3;
  wire ADDRD4;
  wire DIA0;
  wire DIA1;
  wire DIB0;
  wire DIB1;
  wire DIC0;
  wire DIC1;
  wire DID0;
  wire DID1;
  wire DOA0;
  wire DOA1;
  wire DOB0;
  wire DOB1;
  wire DOC0;
  wire DOC1;
  wire DOD0;
  wire DOD1;
  wire WCLK;
  wire WE;

  assign ADDRA0 = ADDRA[0];
  assign ADDRA1 = ADDRA[1];
  assign ADDRA2 = ADDRA[2];
  assign ADDRA3 = ADDRA[3];
  assign ADDRA4 = ADDRA[4];
  assign ADDRB0 = ADDRB[0];
  assign ADDRB1 = ADDRB[1];
  assign ADDRB2 = ADDRB[2];
  assign ADDRB3 = ADDRB[3];
  assign ADDRB4 = ADDRB[4];
  assign ADDRC0 = ADDRC[0];
  assign ADDRC1 = ADDRC[1];
  assign ADDRC2 = ADDRC[2];
  assign ADDRC3 = ADDRC[3];
  assign ADDRC4 = ADDRC[4];
  assign ADDRD0 = ADDRD[0];
  assign ADDRD1 = ADDRD[1];
  assign ADDRD2 = ADDRD[2];
  assign ADDRD3 = ADDRD[3];
  assign ADDRD4 = ADDRD[4];
  assign DIA0 = DIA[0];
  assign DIA1 = DIA[1];
  assign DIB0 = DIB[0];
  assign DIB1 = DIB[1];
  assign DIC0 = DIC[0];
  assign DIC1 = DIC[1];
  assign DID0 = DID[0];
  assign DID1 = DID[1];
  assign DOA[1] = DOA1;
  assign DOA[0] = DOA0;
  assign DOB[1] = DOB1;
  assign DOB[0] = DOB0;
  assign DOC[1] = DOC1;
  assign DOC[0] = DOC0;
  assign DOD[1] = DOD1;
  assign DOD[0] = DOD0;
  RAMD32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMA
       (.CLK(WCLK),
        .I(DIA0),
        .O(DOA0),
        .RADR0(ADDRA0),
        .RADR1(ADDRA1),
        .RADR2(ADDRA2),
        .RADR3(ADDRA3),
        .RADR4(ADDRA4),
        .WADR0(ADDRD0),
        .WADR1(ADDRD1),
        .WADR2(ADDRD2),
        .WADR3(ADDRD3),
        .WADR4(ADDRD4),
        .WE(WE));
  RAMD32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMA_D1
       (.CLK(WCLK),
        .I(DIA1),
        .O(DOA1),
        .RADR0(ADDRA0),
        .RADR1(ADDRA1),
        .RADR2(ADDRA2),
        .RADR3(ADDRA3),
        .RADR4(ADDRA4),
        .WADR0(ADDRD0),
        .WADR1(ADDRD1),
        .WADR2(ADDRD2),
        .WADR3(ADDRD3),
        .WADR4(ADDRD4),
        .WE(WE));
  RAMD32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMB
       (.CLK(WCLK),
        .I(DIB0),
        .O(DOB0),
        .RADR0(ADDRB0),
        .RADR1(ADDRB1),
        .RADR2(ADDRB2),
        .RADR3(ADDRB3),
        .RADR4(ADDRB4),
        .WADR0(ADDRD0),
        .WADR1(ADDRD1),
        .WADR2(ADDRD2),
        .WADR3(ADDRD3),
        .WADR4(ADDRD4),
        .WE(WE));
  RAMD32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMB_D1
       (.CLK(WCLK),
        .I(DIB1),
        .O(DOB1),
        .RADR0(ADDRB0),
        .RADR1(ADDRB1),
        .RADR2(ADDRB2),
        .RADR3(ADDRB3),
        .RADR4(ADDRB4),
        .WADR0(ADDRD0),
        .WADR1(ADDRD1),
        .WADR2(ADDRD2),
        .WADR3(ADDRD3),
        .WADR4(ADDRD4),
        .WE(WE));
  RAMD32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMC
       (.CLK(WCLK),
        .I(DIC0),
        .O(DOC0),
        .RADR0(ADDRC0),
        .RADR1(ADDRC1),
        .RADR2(ADDRC2),
        .RADR3(ADDRC3),
        .RADR4(ADDRC4),
        .WADR0(ADDRD0),
        .WADR1(ADDRD1),
        .WADR2(ADDRD2),
        .WADR3(ADDRD3),
        .WADR4(ADDRD4),
        .WE(WE));
  RAMD32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMC_D1
       (.CLK(WCLK),
        .I(DIC1),
        .O(DOC1),
        .RADR0(ADDRC0),
        .RADR1(ADDRC1),
        .RADR2(ADDRC2),
        .RADR3(ADDRC3),
        .RADR4(ADDRC4),
        .WADR0(ADDRD0),
        .WADR1(ADDRD1),
        .WADR2(ADDRD2),
        .WADR3(ADDRD3),
        .WADR4(ADDRD4),
        .WE(WE));
  RAMS32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMD
       (.ADR0(ADDRD0),
        .ADR1(ADDRD1),
        .ADR2(ADDRD2),
        .ADR3(ADDRD3),
        .ADR4(ADDRD4),
        .CLK(WCLK),
        .I(DID0),
        .O(DOD0),
        .WE(WE));
  RAMS32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMD_D1
       (.ADR0(ADDRD0),
        .ADR1(ADDRD1),
        .ADR2(ADDRD2),
        .ADR3(ADDRD3),
        .ADR4(ADDRD4),
        .CLK(WCLK),
        .I(DID1),
        .O(DOD1),
        .WE(WE));
endmodule

module RAM32M_HD584
   (DOA,
    DOB,
    DOC,
    DOD,
    ADDRA,
    ADDRB,
    ADDRC,
    ADDRD,
    DIA,
    DIB,
    DIC,
    DID,
    WCLK,
    WE);
  output [1:0]DOA;
  output [1:0]DOB;
  output [1:0]DOC;
  output [1:0]DOD;
  input [4:0]ADDRA;
  input [4:0]ADDRB;
  input [4:0]ADDRC;
  input [4:0]ADDRD;
  input [1:0]DIA;
  input [1:0]DIB;
  input [1:0]DIC;
  input [1:0]DID;
  input WCLK;
  input WE;

  wire ADDRA0;
  wire ADDRA1;
  wire ADDRA2;
  wire ADDRA3;
  wire ADDRA4;
  wire ADDRB0;
  wire ADDRB1;
  wire ADDRB2;
  wire ADDRB3;
  wire ADDRB4;
  wire ADDRC0;
  wire ADDRC1;
  wire ADDRC2;
  wire ADDRC3;
  wire ADDRC4;
  wire ADDRD0;
  wire ADDRD1;
  wire ADDRD2;
  wire ADDRD3;
  wire ADDRD4;
  wire DIA0;
  wire DIA1;
  wire DIB0;
  wire DIB1;
  wire DIC0;
  wire DIC1;
  wire DID0;
  wire DID1;
  wire DOA0;
  wire DOA1;
  wire DOB0;
  wire DOB1;
  wire DOC0;
  wire DOC1;
  wire DOD0;
  wire DOD1;
  wire WCLK;
  wire WE;

  assign ADDRA0 = ADDRA[0];
  assign ADDRA1 = ADDRA[1];
  assign ADDRA2 = ADDRA[2];
  assign ADDRA3 = ADDRA[3];
  assign ADDRA4 = ADDRA[4];
  assign ADDRB0 = ADDRB[0];
  assign ADDRB1 = ADDRB[1];
  assign ADDRB2 = ADDRB[2];
  assign ADDRB3 = ADDRB[3];
  assign ADDRB4 = ADDRB[4];
  assign ADDRC0 = ADDRC[0];
  assign ADDRC1 = ADDRC[1];
  assign ADDRC2 = ADDRC[2];
  assign ADDRC3 = ADDRC[3];
  assign ADDRC4 = ADDRC[4];
  assign ADDRD0 = ADDRD[0];
  assign ADDRD1 = ADDRD[1];
  assign ADDRD2 = ADDRD[2];
  assign ADDRD3 = ADDRD[3];
  assign ADDRD4 = ADDRD[4];
  assign DIA0 = DIA[0];
  assign DIA1 = DIA[1];
  assign DIB0 = DIB[0];
  assign DIB1 = DIB[1];
  assign DIC0 = DIC[0];
  assign DIC1 = DIC[1];
  assign DID0 = DID[0];
  assign DID1 = DID[1];
  assign DOA[1] = DOA1;
  assign DOA[0] = DOA0;
  assign DOB[1] = DOB1;
  assign DOB[0] = DOB0;
  assign DOC[1] = DOC1;
  assign DOC[0] = DOC0;
  assign DOD[1] = DOD1;
  assign DOD[0] = DOD0;
  RAMD32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMA
       (.CLK(WCLK),
        .I(DIA0),
        .O(DOA0),
        .RADR0(ADDRA0),
        .RADR1(ADDRA1),
        .RADR2(ADDRA2),
        .RADR3(ADDRA3),
        .RADR4(ADDRA4),
        .WADR0(ADDRD0),
        .WADR1(ADDRD1),
        .WADR2(ADDRD2),
        .WADR3(ADDRD3),
        .WADR4(ADDRD4),
        .WE(WE));
  RAMD32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMA_D1
       (.CLK(WCLK),
        .I(DIA1),
        .O(DOA1),
        .RADR0(ADDRA0),
        .RADR1(ADDRA1),
        .RADR2(ADDRA2),
        .RADR3(ADDRA3),
        .RADR4(ADDRA4),
        .WADR0(ADDRD0),
        .WADR1(ADDRD1),
        .WADR2(ADDRD2),
        .WADR3(ADDRD3),
        .WADR4(ADDRD4),
        .WE(WE));
  RAMD32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMB
       (.CLK(WCLK),
        .I(DIB0),
        .O(DOB0),
        .RADR0(ADDRB0),
        .RADR1(ADDRB1),
        .RADR2(ADDRB2),
        .RADR3(ADDRB3),
        .RADR4(ADDRB4),
        .WADR0(ADDRD0),
        .WADR1(ADDRD1),
        .WADR2(ADDRD2),
        .WADR3(ADDRD3),
        .WADR4(ADDRD4),
        .WE(WE));
  RAMD32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMB_D1
       (.CLK(WCLK),
        .I(DIB1),
        .O(DOB1),
        .RADR0(ADDRB0),
        .RADR1(ADDRB1),
        .RADR2(ADDRB2),
        .RADR3(ADDRB3),
        .RADR4(ADDRB4),
        .WADR0(ADDRD0),
        .WADR1(ADDRD1),
        .WADR2(ADDRD2),
        .WADR3(ADDRD3),
        .WADR4(ADDRD4),
        .WE(WE));
  RAMD32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMC
       (.CLK(WCLK),
        .I(DIC0),
        .O(DOC0),
        .RADR0(ADDRC0),
        .RADR1(ADDRC1),
        .RADR2(ADDRC2),
        .RADR3(ADDRC3),
        .RADR4(ADDRC4),
        .WADR0(ADDRD0),
        .WADR1(ADDRD1),
        .WADR2(ADDRD2),
        .WADR3(ADDRD3),
        .WADR4(ADDRD4),
        .WE(WE));
  RAMD32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMC_D1
       (.CLK(WCLK),
        .I(DIC1),
        .O(DOC1),
        .RADR0(ADDRC0),
        .RADR1(ADDRC1),
        .RADR2(ADDRC2),
        .RADR3(ADDRC3),
        .RADR4(ADDRC4),
        .WADR0(ADDRD0),
        .WADR1(ADDRD1),
        .WADR2(ADDRD2),
        .WADR3(ADDRD3),
        .WADR4(ADDRD4),
        .WE(WE));
  RAMS32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMD
       (.ADR0(ADDRD0),
        .ADR1(ADDRD1),
        .ADR2(ADDRD2),
        .ADR3(ADDRD3),
        .ADR4(ADDRD4),
        .CLK(WCLK),
        .I(DID0),
        .O(DOD0),
        .WE(WE));
  RAMS32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMD_D1
       (.ADR0(ADDRD0),
        .ADR1(ADDRD1),
        .ADR2(ADDRD2),
        .ADR3(ADDRD3),
        .ADR4(ADDRD4),
        .CLK(WCLK),
        .I(DID1),
        .O(DOD1),
        .WE(WE));
endmodule

module RAM32M_HD585
   (DOA,
    DOB,
    DOC,
    DOD,
    ADDRA,
    ADDRB,
    ADDRC,
    ADDRD,
    DIA,
    DIB,
    DIC,
    DID,
    WCLK,
    WE);
  output [1:0]DOA;
  output [1:0]DOB;
  output [1:0]DOC;
  output [1:0]DOD;
  input [4:0]ADDRA;
  input [4:0]ADDRB;
  input [4:0]ADDRC;
  input [4:0]ADDRD;
  input [1:0]DIA;
  input [1:0]DIB;
  input [1:0]DIC;
  input [1:0]DID;
  input WCLK;
  input WE;

  wire ADDRA0;
  wire ADDRA1;
  wire ADDRA2;
  wire ADDRA3;
  wire ADDRA4;
  wire ADDRB0;
  wire ADDRB1;
  wire ADDRB2;
  wire ADDRB3;
  wire ADDRB4;
  wire ADDRC0;
  wire ADDRC1;
  wire ADDRC2;
  wire ADDRC3;
  wire ADDRC4;
  wire ADDRD0;
  wire ADDRD1;
  wire ADDRD2;
  wire ADDRD3;
  wire ADDRD4;
  wire DIA0;
  wire DIA1;
  wire DIB0;
  wire DIB1;
  wire DIC0;
  wire DIC1;
  wire DID0;
  wire DID1;
  wire DOA0;
  wire DOA1;
  wire DOB0;
  wire DOB1;
  wire DOC0;
  wire DOC1;
  wire DOD0;
  wire DOD1;
  wire WCLK;
  wire WE;

  assign ADDRA0 = ADDRA[0];
  assign ADDRA1 = ADDRA[1];
  assign ADDRA2 = ADDRA[2];
  assign ADDRA3 = ADDRA[3];
  assign ADDRA4 = ADDRA[4];
  assign ADDRB0 = ADDRB[0];
  assign ADDRB1 = ADDRB[1];
  assign ADDRB2 = ADDRB[2];
  assign ADDRB3 = ADDRB[3];
  assign ADDRB4 = ADDRB[4];
  assign ADDRC0 = ADDRC[0];
  assign ADDRC1 = ADDRC[1];
  assign ADDRC2 = ADDRC[2];
  assign ADDRC3 = ADDRC[3];
  assign ADDRC4 = ADDRC[4];
  assign ADDRD0 = ADDRD[0];
  assign ADDRD1 = ADDRD[1];
  assign ADDRD2 = ADDRD[2];
  assign ADDRD3 = ADDRD[3];
  assign ADDRD4 = ADDRD[4];
  assign DIA0 = DIA[0];
  assign DIA1 = DIA[1];
  assign DIB0 = DIB[0];
  assign DIB1 = DIB[1];
  assign DIC0 = DIC[0];
  assign DIC1 = DIC[1];
  assign DID0 = DID[0];
  assign DID1 = DID[1];
  assign DOA[1] = DOA1;
  assign DOA[0] = DOA0;
  assign DOB[1] = DOB1;
  assign DOB[0] = DOB0;
  assign DOC[1] = DOC1;
  assign DOC[0] = DOC0;
  assign DOD[1] = DOD1;
  assign DOD[0] = DOD0;
  RAMD32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMA
       (.CLK(WCLK),
        .I(DIA0),
        .O(DOA0),
        .RADR0(ADDRA0),
        .RADR1(ADDRA1),
        .RADR2(ADDRA2),
        .RADR3(ADDRA3),
        .RADR4(ADDRA4),
        .WADR0(ADDRD0),
        .WADR1(ADDRD1),
        .WADR2(ADDRD2),
        .WADR3(ADDRD3),
        .WADR4(ADDRD4),
        .WE(WE));
  RAMD32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMA_D1
       (.CLK(WCLK),
        .I(DIA1),
        .O(DOA1),
        .RADR0(ADDRA0),
        .RADR1(ADDRA1),
        .RADR2(ADDRA2),
        .RADR3(ADDRA3),
        .RADR4(ADDRA4),
        .WADR0(ADDRD0),
        .WADR1(ADDRD1),
        .WADR2(ADDRD2),
        .WADR3(ADDRD3),
        .WADR4(ADDRD4),
        .WE(WE));
  RAMD32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMB
       (.CLK(WCLK),
        .I(DIB0),
        .O(DOB0),
        .RADR0(ADDRB0),
        .RADR1(ADDRB1),
        .RADR2(ADDRB2),
        .RADR3(ADDRB3),
        .RADR4(ADDRB4),
        .WADR0(ADDRD0),
        .WADR1(ADDRD1),
        .WADR2(ADDRD2),
        .WADR3(ADDRD3),
        .WADR4(ADDRD4),
        .WE(WE));
  RAMD32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMB_D1
       (.CLK(WCLK),
        .I(DIB1),
        .O(DOB1),
        .RADR0(ADDRB0),
        .RADR1(ADDRB1),
        .RADR2(ADDRB2),
        .RADR3(ADDRB3),
        .RADR4(ADDRB4),
        .WADR0(ADDRD0),
        .WADR1(ADDRD1),
        .WADR2(ADDRD2),
        .WADR3(ADDRD3),
        .WADR4(ADDRD4),
        .WE(WE));
  RAMD32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMC
       (.CLK(WCLK),
        .I(DIC0),
        .O(DOC0),
        .RADR0(ADDRC0),
        .RADR1(ADDRC1),
        .RADR2(ADDRC2),
        .RADR3(ADDRC3),
        .RADR4(ADDRC4),
        .WADR0(ADDRD0),
        .WADR1(ADDRD1),
        .WADR2(ADDRD2),
        .WADR3(ADDRD3),
        .WADR4(ADDRD4),
        .WE(WE));
  RAMD32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMC_D1
       (.CLK(WCLK),
        .I(DIC1),
        .O(DOC1),
        .RADR0(ADDRC0),
        .RADR1(ADDRC1),
        .RADR2(ADDRC2),
        .RADR3(ADDRC3),
        .RADR4(ADDRC4),
        .WADR0(ADDRD0),
        .WADR1(ADDRD1),
        .WADR2(ADDRD2),
        .WADR3(ADDRD3),
        .WADR4(ADDRD4),
        .WE(WE));
  RAMS32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMD
       (.ADR0(ADDRD0),
        .ADR1(ADDRD1),
        .ADR2(ADDRD2),
        .ADR3(ADDRD3),
        .ADR4(ADDRD4),
        .CLK(WCLK),
        .I(DID0),
        .O(DOD0),
        .WE(WE));
  RAMS32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMD_D1
       (.ADR0(ADDRD0),
        .ADR1(ADDRD1),
        .ADR2(ADDRD2),
        .ADR3(ADDRD3),
        .ADR4(ADDRD4),
        .CLK(WCLK),
        .I(DID1),
        .O(DOD1),
        .WE(WE));
endmodule

module RAM32M_HD586
   (DOA,
    DOB,
    DOC,
    DOD,
    ADDRA,
    ADDRB,
    ADDRC,
    ADDRD,
    DIA,
    DIB,
    DIC,
    DID,
    WCLK,
    WE);
  output [1:0]DOA;
  output [1:0]DOB;
  output [1:0]DOC;
  output [1:0]DOD;
  input [4:0]ADDRA;
  input [4:0]ADDRB;
  input [4:0]ADDRC;
  input [4:0]ADDRD;
  input [1:0]DIA;
  input [1:0]DIB;
  input [1:0]DIC;
  input [1:0]DID;
  input WCLK;
  input WE;

  wire ADDRA0;
  wire ADDRA1;
  wire ADDRA2;
  wire ADDRA3;
  wire ADDRA4;
  wire ADDRB0;
  wire ADDRB1;
  wire ADDRB2;
  wire ADDRB3;
  wire ADDRB4;
  wire ADDRC0;
  wire ADDRC1;
  wire ADDRC2;
  wire ADDRC3;
  wire ADDRC4;
  wire ADDRD0;
  wire ADDRD1;
  wire ADDRD2;
  wire ADDRD3;
  wire ADDRD4;
  wire DIA0;
  wire DIA1;
  wire DIB0;
  wire DIB1;
  wire DIC0;
  wire DIC1;
  wire DID0;
  wire DID1;
  wire DOA0;
  wire DOA1;
  wire DOB0;
  wire DOB1;
  wire DOC0;
  wire DOC1;
  wire DOD0;
  wire DOD1;
  wire WCLK;
  wire WE;

  assign ADDRA0 = ADDRA[0];
  assign ADDRA1 = ADDRA[1];
  assign ADDRA2 = ADDRA[2];
  assign ADDRA3 = ADDRA[3];
  assign ADDRA4 = ADDRA[4];
  assign ADDRB0 = ADDRB[0];
  assign ADDRB1 = ADDRB[1];
  assign ADDRB2 = ADDRB[2];
  assign ADDRB3 = ADDRB[3];
  assign ADDRB4 = ADDRB[4];
  assign ADDRC0 = ADDRC[0];
  assign ADDRC1 = ADDRC[1];
  assign ADDRC2 = ADDRC[2];
  assign ADDRC3 = ADDRC[3];
  assign ADDRC4 = ADDRC[4];
  assign ADDRD0 = ADDRD[0];
  assign ADDRD1 = ADDRD[1];
  assign ADDRD2 = ADDRD[2];
  assign ADDRD3 = ADDRD[3];
  assign ADDRD4 = ADDRD[4];
  assign DIA0 = DIA[0];
  assign DIA1 = DIA[1];
  assign DIB0 = DIB[0];
  assign DIB1 = DIB[1];
  assign DIC0 = DIC[0];
  assign DIC1 = DIC[1];
  assign DID0 = DID[0];
  assign DID1 = DID[1];
  assign DOA[1] = DOA1;
  assign DOA[0] = DOA0;
  assign DOB[1] = DOB1;
  assign DOB[0] = DOB0;
  assign DOC[1] = DOC1;
  assign DOC[0] = DOC0;
  assign DOD[1] = DOD1;
  assign DOD[0] = DOD0;
  RAMD32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMA
       (.CLK(WCLK),
        .I(DIA0),
        .O(DOA0),
        .RADR0(ADDRA0),
        .RADR1(ADDRA1),
        .RADR2(ADDRA2),
        .RADR3(ADDRA3),
        .RADR4(ADDRA4),
        .WADR0(ADDRD0),
        .WADR1(ADDRD1),
        .WADR2(ADDRD2),
        .WADR3(ADDRD3),
        .WADR4(ADDRD4),
        .WE(WE));
  RAMD32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMA_D1
       (.CLK(WCLK),
        .I(DIA1),
        .O(DOA1),
        .RADR0(ADDRA0),
        .RADR1(ADDRA1),
        .RADR2(ADDRA2),
        .RADR3(ADDRA3),
        .RADR4(ADDRA4),
        .WADR0(ADDRD0),
        .WADR1(ADDRD1),
        .WADR2(ADDRD2),
        .WADR3(ADDRD3),
        .WADR4(ADDRD4),
        .WE(WE));
  RAMD32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMB
       (.CLK(WCLK),
        .I(DIB0),
        .O(DOB0),
        .RADR0(ADDRB0),
        .RADR1(ADDRB1),
        .RADR2(ADDRB2),
        .RADR3(ADDRB3),
        .RADR4(ADDRB4),
        .WADR0(ADDRD0),
        .WADR1(ADDRD1),
        .WADR2(ADDRD2),
        .WADR3(ADDRD3),
        .WADR4(ADDRD4),
        .WE(WE));
  RAMD32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMB_D1
       (.CLK(WCLK),
        .I(DIB1),
        .O(DOB1),
        .RADR0(ADDRB0),
        .RADR1(ADDRB1),
        .RADR2(ADDRB2),
        .RADR3(ADDRB3),
        .RADR4(ADDRB4),
        .WADR0(ADDRD0),
        .WADR1(ADDRD1),
        .WADR2(ADDRD2),
        .WADR3(ADDRD3),
        .WADR4(ADDRD4),
        .WE(WE));
  RAMD32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMC
       (.CLK(WCLK),
        .I(DIC0),
        .O(DOC0),
        .RADR0(ADDRC0),
        .RADR1(ADDRC1),
        .RADR2(ADDRC2),
        .RADR3(ADDRC3),
        .RADR4(ADDRC4),
        .WADR0(ADDRD0),
        .WADR1(ADDRD1),
        .WADR2(ADDRD2),
        .WADR3(ADDRD3),
        .WADR4(ADDRD4),
        .WE(WE));
  RAMD32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMC_D1
       (.CLK(WCLK),
        .I(DIC1),
        .O(DOC1),
        .RADR0(ADDRC0),
        .RADR1(ADDRC1),
        .RADR2(ADDRC2),
        .RADR3(ADDRC3),
        .RADR4(ADDRC4),
        .WADR0(ADDRD0),
        .WADR1(ADDRD1),
        .WADR2(ADDRD2),
        .WADR3(ADDRD3),
        .WADR4(ADDRD4),
        .WE(WE));
  RAMS32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMD
       (.ADR0(ADDRD0),
        .ADR1(ADDRD1),
        .ADR2(ADDRD2),
        .ADR3(ADDRD3),
        .ADR4(ADDRD4),
        .CLK(WCLK),
        .I(DID0),
        .O(DOD0),
        .WE(WE));
  RAMS32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMD_D1
       (.ADR0(ADDRD0),
        .ADR1(ADDRD1),
        .ADR2(ADDRD2),
        .ADR3(ADDRD3),
        .ADR4(ADDRD4),
        .CLK(WCLK),
        .I(DID1),
        .O(DOD1),
        .WE(WE));
endmodule

module RAM32M_HD587
   (DOA,
    DOB,
    DOC,
    DOD,
    ADDRA,
    ADDRB,
    ADDRC,
    ADDRD,
    DIA,
    DIB,
    DIC,
    DID,
    WCLK,
    WE);
  output [1:0]DOA;
  output [1:0]DOB;
  output [1:0]DOC;
  output [1:0]DOD;
  input [4:0]ADDRA;
  input [4:0]ADDRB;
  input [4:0]ADDRC;
  input [4:0]ADDRD;
  input [1:0]DIA;
  input [1:0]DIB;
  input [1:0]DIC;
  input [1:0]DID;
  input WCLK;
  input WE;

  wire ADDRA0;
  wire ADDRA1;
  wire ADDRA2;
  wire ADDRA3;
  wire ADDRA4;
  wire ADDRB0;
  wire ADDRB1;
  wire ADDRB2;
  wire ADDRB3;
  wire ADDRB4;
  wire ADDRC0;
  wire ADDRC1;
  wire ADDRC2;
  wire ADDRC3;
  wire ADDRC4;
  wire ADDRD0;
  wire ADDRD1;
  wire ADDRD2;
  wire ADDRD3;
  wire ADDRD4;
  wire DIA0;
  wire DIA1;
  wire DIB0;
  wire DIB1;
  wire DIC0;
  wire DIC1;
  wire DID0;
  wire DID1;
  wire DOA0;
  wire DOA1;
  wire DOB0;
  wire DOB1;
  wire DOC0;
  wire DOC1;
  wire DOD0;
  wire DOD1;
  wire WCLK;
  wire WE;

  assign ADDRA0 = ADDRA[0];
  assign ADDRA1 = ADDRA[1];
  assign ADDRA2 = ADDRA[2];
  assign ADDRA3 = ADDRA[3];
  assign ADDRA4 = ADDRA[4];
  assign ADDRB0 = ADDRB[0];
  assign ADDRB1 = ADDRB[1];
  assign ADDRB2 = ADDRB[2];
  assign ADDRB3 = ADDRB[3];
  assign ADDRB4 = ADDRB[4];
  assign ADDRC0 = ADDRC[0];
  assign ADDRC1 = ADDRC[1];
  assign ADDRC2 = ADDRC[2];
  assign ADDRC3 = ADDRC[3];
  assign ADDRC4 = ADDRC[4];
  assign ADDRD0 = ADDRD[0];
  assign ADDRD1 = ADDRD[1];
  assign ADDRD2 = ADDRD[2];
  assign ADDRD3 = ADDRD[3];
  assign ADDRD4 = ADDRD[4];
  assign DIA0 = DIA[0];
  assign DIA1 = DIA[1];
  assign DIB0 = DIB[0];
  assign DIB1 = DIB[1];
  assign DIC0 = DIC[0];
  assign DIC1 = DIC[1];
  assign DID0 = DID[0];
  assign DID1 = DID[1];
  assign DOA[1] = DOA1;
  assign DOA[0] = DOA0;
  assign DOB[1] = DOB1;
  assign DOB[0] = DOB0;
  assign DOC[1] = DOC1;
  assign DOC[0] = DOC0;
  assign DOD[1] = DOD1;
  assign DOD[0] = DOD0;
  RAMD32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMA
       (.CLK(WCLK),
        .I(DIA0),
        .O(DOA0),
        .RADR0(ADDRA0),
        .RADR1(ADDRA1),
        .RADR2(ADDRA2),
        .RADR3(ADDRA3),
        .RADR4(ADDRA4),
        .WADR0(ADDRD0),
        .WADR1(ADDRD1),
        .WADR2(ADDRD2),
        .WADR3(ADDRD3),
        .WADR4(ADDRD4),
        .WE(WE));
  RAMD32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMA_D1
       (.CLK(WCLK),
        .I(DIA1),
        .O(DOA1),
        .RADR0(ADDRA0),
        .RADR1(ADDRA1),
        .RADR2(ADDRA2),
        .RADR3(ADDRA3),
        .RADR4(ADDRA4),
        .WADR0(ADDRD0),
        .WADR1(ADDRD1),
        .WADR2(ADDRD2),
        .WADR3(ADDRD3),
        .WADR4(ADDRD4),
        .WE(WE));
  RAMD32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMB
       (.CLK(WCLK),
        .I(DIB0),
        .O(DOB0),
        .RADR0(ADDRB0),
        .RADR1(ADDRB1),
        .RADR2(ADDRB2),
        .RADR3(ADDRB3),
        .RADR4(ADDRB4),
        .WADR0(ADDRD0),
        .WADR1(ADDRD1),
        .WADR2(ADDRD2),
        .WADR3(ADDRD3),
        .WADR4(ADDRD4),
        .WE(WE));
  RAMD32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMB_D1
       (.CLK(WCLK),
        .I(DIB1),
        .O(DOB1),
        .RADR0(ADDRB0),
        .RADR1(ADDRB1),
        .RADR2(ADDRB2),
        .RADR3(ADDRB3),
        .RADR4(ADDRB4),
        .WADR0(ADDRD0),
        .WADR1(ADDRD1),
        .WADR2(ADDRD2),
        .WADR3(ADDRD3),
        .WADR4(ADDRD4),
        .WE(WE));
  RAMD32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMC
       (.CLK(WCLK),
        .I(DIC0),
        .O(DOC0),
        .RADR0(ADDRC0),
        .RADR1(ADDRC1),
        .RADR2(ADDRC2),
        .RADR3(ADDRC3),
        .RADR4(ADDRC4),
        .WADR0(ADDRD0),
        .WADR1(ADDRD1),
        .WADR2(ADDRD2),
        .WADR3(ADDRD3),
        .WADR4(ADDRD4),
        .WE(WE));
  RAMD32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMC_D1
       (.CLK(WCLK),
        .I(DIC1),
        .O(DOC1),
        .RADR0(ADDRC0),
        .RADR1(ADDRC1),
        .RADR2(ADDRC2),
        .RADR3(ADDRC3),
        .RADR4(ADDRC4),
        .WADR0(ADDRD0),
        .WADR1(ADDRD1),
        .WADR2(ADDRD2),
        .WADR3(ADDRD3),
        .WADR4(ADDRD4),
        .WE(WE));
  RAMS32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMD
       (.ADR0(ADDRD0),
        .ADR1(ADDRD1),
        .ADR2(ADDRD2),
        .ADR3(ADDRD3),
        .ADR4(ADDRD4),
        .CLK(WCLK),
        .I(DID0),
        .O(DOD0),
        .WE(WE));
  RAMS32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMD_D1
       (.ADR0(ADDRD0),
        .ADR1(ADDRD1),
        .ADR2(ADDRD2),
        .ADR3(ADDRD3),
        .ADR4(ADDRD4),
        .CLK(WCLK),
        .I(DID1),
        .O(DOD1),
        .WE(WE));
endmodule

module RAM32M_HD588
   (DOA,
    DOB,
    DOC,
    DOD,
    ADDRA,
    ADDRB,
    ADDRC,
    ADDRD,
    DIA,
    DIB,
    DIC,
    DID,
    WCLK,
    WE);
  output [1:0]DOA;
  output [1:0]DOB;
  output [1:0]DOC;
  output [1:0]DOD;
  input [4:0]ADDRA;
  input [4:0]ADDRB;
  input [4:0]ADDRC;
  input [4:0]ADDRD;
  input [1:0]DIA;
  input [1:0]DIB;
  input [1:0]DIC;
  input [1:0]DID;
  input WCLK;
  input WE;

  wire ADDRA0;
  wire ADDRA1;
  wire ADDRA2;
  wire ADDRA3;
  wire ADDRA4;
  wire ADDRB0;
  wire ADDRB1;
  wire ADDRB2;
  wire ADDRB3;
  wire ADDRB4;
  wire ADDRC0;
  wire ADDRC1;
  wire ADDRC2;
  wire ADDRC3;
  wire ADDRC4;
  wire ADDRD0;
  wire ADDRD1;
  wire ADDRD2;
  wire ADDRD3;
  wire ADDRD4;
  wire DIA0;
  wire DIA1;
  wire DIB0;
  wire DIB1;
  wire DIC0;
  wire DIC1;
  wire DID0;
  wire DID1;
  wire DOA0;
  wire DOA1;
  wire DOB0;
  wire DOB1;
  wire DOC0;
  wire DOC1;
  wire DOD0;
  wire DOD1;
  wire WCLK;
  wire WE;

  assign ADDRA0 = ADDRA[0];
  assign ADDRA1 = ADDRA[1];
  assign ADDRA2 = ADDRA[2];
  assign ADDRA3 = ADDRA[3];
  assign ADDRA4 = ADDRA[4];
  assign ADDRB0 = ADDRB[0];
  assign ADDRB1 = ADDRB[1];
  assign ADDRB2 = ADDRB[2];
  assign ADDRB3 = ADDRB[3];
  assign ADDRB4 = ADDRB[4];
  assign ADDRC0 = ADDRC[0];
  assign ADDRC1 = ADDRC[1];
  assign ADDRC2 = ADDRC[2];
  assign ADDRC3 = ADDRC[3];
  assign ADDRC4 = ADDRC[4];
  assign ADDRD0 = ADDRD[0];
  assign ADDRD1 = ADDRD[1];
  assign ADDRD2 = ADDRD[2];
  assign ADDRD3 = ADDRD[3];
  assign ADDRD4 = ADDRD[4];
  assign DIA0 = DIA[0];
  assign DIA1 = DIA[1];
  assign DIB0 = DIB[0];
  assign DIB1 = DIB[1];
  assign DIC0 = DIC[0];
  assign DIC1 = DIC[1];
  assign DID0 = DID[0];
  assign DID1 = DID[1];
  assign DOA[1] = DOA1;
  assign DOA[0] = DOA0;
  assign DOB[1] = DOB1;
  assign DOB[0] = DOB0;
  assign DOC[1] = DOC1;
  assign DOC[0] = DOC0;
  assign DOD[1] = DOD1;
  assign DOD[0] = DOD0;
  RAMD32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMA
       (.CLK(WCLK),
        .I(DIA0),
        .O(DOA0),
        .RADR0(ADDRA0),
        .RADR1(ADDRA1),
        .RADR2(ADDRA2),
        .RADR3(ADDRA3),
        .RADR4(ADDRA4),
        .WADR0(ADDRD0),
        .WADR1(ADDRD1),
        .WADR2(ADDRD2),
        .WADR3(ADDRD3),
        .WADR4(ADDRD4),
        .WE(WE));
  RAMD32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMA_D1
       (.CLK(WCLK),
        .I(DIA1),
        .O(DOA1),
        .RADR0(ADDRA0),
        .RADR1(ADDRA1),
        .RADR2(ADDRA2),
        .RADR3(ADDRA3),
        .RADR4(ADDRA4),
        .WADR0(ADDRD0),
        .WADR1(ADDRD1),
        .WADR2(ADDRD2),
        .WADR3(ADDRD3),
        .WADR4(ADDRD4),
        .WE(WE));
  RAMD32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMB
       (.CLK(WCLK),
        .I(DIB0),
        .O(DOB0),
        .RADR0(ADDRB0),
        .RADR1(ADDRB1),
        .RADR2(ADDRB2),
        .RADR3(ADDRB3),
        .RADR4(ADDRB4),
        .WADR0(ADDRD0),
        .WADR1(ADDRD1),
        .WADR2(ADDRD2),
        .WADR3(ADDRD3),
        .WADR4(ADDRD4),
        .WE(WE));
  RAMD32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMB_D1
       (.CLK(WCLK),
        .I(DIB1),
        .O(DOB1),
        .RADR0(ADDRB0),
        .RADR1(ADDRB1),
        .RADR2(ADDRB2),
        .RADR3(ADDRB3),
        .RADR4(ADDRB4),
        .WADR0(ADDRD0),
        .WADR1(ADDRD1),
        .WADR2(ADDRD2),
        .WADR3(ADDRD3),
        .WADR4(ADDRD4),
        .WE(WE));
  RAMD32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMC
       (.CLK(WCLK),
        .I(DIC0),
        .O(DOC0),
        .RADR0(ADDRC0),
        .RADR1(ADDRC1),
        .RADR2(ADDRC2),
        .RADR3(ADDRC3),
        .RADR4(ADDRC4),
        .WADR0(ADDRD0),
        .WADR1(ADDRD1),
        .WADR2(ADDRD2),
        .WADR3(ADDRD3),
        .WADR4(ADDRD4),
        .WE(WE));
  RAMD32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMC_D1
       (.CLK(WCLK),
        .I(DIC1),
        .O(DOC1),
        .RADR0(ADDRC0),
        .RADR1(ADDRC1),
        .RADR2(ADDRC2),
        .RADR3(ADDRC3),
        .RADR4(ADDRC4),
        .WADR0(ADDRD0),
        .WADR1(ADDRD1),
        .WADR2(ADDRD2),
        .WADR3(ADDRD3),
        .WADR4(ADDRD4),
        .WE(WE));
  RAMS32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMD
       (.ADR0(ADDRD0),
        .ADR1(ADDRD1),
        .ADR2(ADDRD2),
        .ADR3(ADDRD3),
        .ADR4(ADDRD4),
        .CLK(WCLK),
        .I(DID0),
        .O(DOD0),
        .WE(WE));
  RAMS32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMD_D1
       (.ADR0(ADDRD0),
        .ADR1(ADDRD1),
        .ADR2(ADDRD2),
        .ADR3(ADDRD3),
        .ADR4(ADDRD4),
        .CLK(WCLK),
        .I(DID1),
        .O(DOD1),
        .WE(WE));
endmodule

module RAM32M_HD589
   (DOA,
    DOB,
    DOC,
    DOD,
    ADDRA,
    ADDRB,
    ADDRC,
    ADDRD,
    DIA,
    DIB,
    DIC,
    DID,
    WCLK,
    WE);
  output [1:0]DOA;
  output [1:0]DOB;
  output [1:0]DOC;
  output [1:0]DOD;
  input [4:0]ADDRA;
  input [4:0]ADDRB;
  input [4:0]ADDRC;
  input [4:0]ADDRD;
  input [1:0]DIA;
  input [1:0]DIB;
  input [1:0]DIC;
  input [1:0]DID;
  input WCLK;
  input WE;

  wire ADDRA0;
  wire ADDRA1;
  wire ADDRA2;
  wire ADDRA3;
  wire ADDRA4;
  wire ADDRB0;
  wire ADDRB1;
  wire ADDRB2;
  wire ADDRB3;
  wire ADDRB4;
  wire ADDRC0;
  wire ADDRC1;
  wire ADDRC2;
  wire ADDRC3;
  wire ADDRC4;
  wire ADDRD0;
  wire ADDRD1;
  wire ADDRD2;
  wire ADDRD3;
  wire ADDRD4;
  wire DIA0;
  wire DIA1;
  wire DIB0;
  wire DIB1;
  wire DIC0;
  wire DIC1;
  wire DID0;
  wire DID1;
  wire DOA0;
  wire DOA1;
  wire DOB0;
  wire DOB1;
  wire DOC0;
  wire DOC1;
  wire DOD0;
  wire DOD1;
  wire WCLK;
  wire WE;

  assign ADDRA0 = ADDRA[0];
  assign ADDRA1 = ADDRA[1];
  assign ADDRA2 = ADDRA[2];
  assign ADDRA3 = ADDRA[3];
  assign ADDRA4 = ADDRA[4];
  assign ADDRB0 = ADDRB[0];
  assign ADDRB1 = ADDRB[1];
  assign ADDRB2 = ADDRB[2];
  assign ADDRB3 = ADDRB[3];
  assign ADDRB4 = ADDRB[4];
  assign ADDRC0 = ADDRC[0];
  assign ADDRC1 = ADDRC[1];
  assign ADDRC2 = ADDRC[2];
  assign ADDRC3 = ADDRC[3];
  assign ADDRC4 = ADDRC[4];
  assign ADDRD0 = ADDRD[0];
  assign ADDRD1 = ADDRD[1];
  assign ADDRD2 = ADDRD[2];
  assign ADDRD3 = ADDRD[3];
  assign ADDRD4 = ADDRD[4];
  assign DIA0 = DIA[0];
  assign DIA1 = DIA[1];
  assign DIB0 = DIB[0];
  assign DIB1 = DIB[1];
  assign DIC0 = DIC[0];
  assign DIC1 = DIC[1];
  assign DID0 = DID[0];
  assign DID1 = DID[1];
  assign DOA[1] = DOA1;
  assign DOA[0] = DOA0;
  assign DOB[1] = DOB1;
  assign DOB[0] = DOB0;
  assign DOC[1] = DOC1;
  assign DOC[0] = DOC0;
  assign DOD[1] = DOD1;
  assign DOD[0] = DOD0;
  RAMD32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMA
       (.CLK(WCLK),
        .I(DIA0),
        .O(DOA0),
        .RADR0(ADDRA0),
        .RADR1(ADDRA1),
        .RADR2(ADDRA2),
        .RADR3(ADDRA3),
        .RADR4(ADDRA4),
        .WADR0(ADDRD0),
        .WADR1(ADDRD1),
        .WADR2(ADDRD2),
        .WADR3(ADDRD3),
        .WADR4(ADDRD4),
        .WE(WE));
  RAMD32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMA_D1
       (.CLK(WCLK),
        .I(DIA1),
        .O(DOA1),
        .RADR0(ADDRA0),
        .RADR1(ADDRA1),
        .RADR2(ADDRA2),
        .RADR3(ADDRA3),
        .RADR4(ADDRA4),
        .WADR0(ADDRD0),
        .WADR1(ADDRD1),
        .WADR2(ADDRD2),
        .WADR3(ADDRD3),
        .WADR4(ADDRD4),
        .WE(WE));
  RAMD32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMB
       (.CLK(WCLK),
        .I(DIB0),
        .O(DOB0),
        .RADR0(ADDRB0),
        .RADR1(ADDRB1),
        .RADR2(ADDRB2),
        .RADR3(ADDRB3),
        .RADR4(ADDRB4),
        .WADR0(ADDRD0),
        .WADR1(ADDRD1),
        .WADR2(ADDRD2),
        .WADR3(ADDRD3),
        .WADR4(ADDRD4),
        .WE(WE));
  RAMD32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMB_D1
       (.CLK(WCLK),
        .I(DIB1),
        .O(DOB1),
        .RADR0(ADDRB0),
        .RADR1(ADDRB1),
        .RADR2(ADDRB2),
        .RADR3(ADDRB3),
        .RADR4(ADDRB4),
        .WADR0(ADDRD0),
        .WADR1(ADDRD1),
        .WADR2(ADDRD2),
        .WADR3(ADDRD3),
        .WADR4(ADDRD4),
        .WE(WE));
  RAMD32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMC
       (.CLK(WCLK),
        .I(DIC0),
        .O(DOC0),
        .RADR0(ADDRC0),
        .RADR1(ADDRC1),
        .RADR2(ADDRC2),
        .RADR3(ADDRC3),
        .RADR4(ADDRC4),
        .WADR0(ADDRD0),
        .WADR1(ADDRD1),
        .WADR2(ADDRD2),
        .WADR3(ADDRD3),
        .WADR4(ADDRD4),
        .WE(WE));
  RAMD32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMC_D1
       (.CLK(WCLK),
        .I(DIC1),
        .O(DOC1),
        .RADR0(ADDRC0),
        .RADR1(ADDRC1),
        .RADR2(ADDRC2),
        .RADR3(ADDRC3),
        .RADR4(ADDRC4),
        .WADR0(ADDRD0),
        .WADR1(ADDRD1),
        .WADR2(ADDRD2),
        .WADR3(ADDRD3),
        .WADR4(ADDRD4),
        .WE(WE));
  RAMS32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMD
       (.ADR0(ADDRD0),
        .ADR1(ADDRD1),
        .ADR2(ADDRD2),
        .ADR3(ADDRD3),
        .ADR4(ADDRD4),
        .CLK(WCLK),
        .I(DID0),
        .O(DOD0),
        .WE(WE));
  RAMS32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMD_D1
       (.ADR0(ADDRD0),
        .ADR1(ADDRD1),
        .ADR2(ADDRD2),
        .ADR3(ADDRD3),
        .ADR4(ADDRD4),
        .CLK(WCLK),
        .I(DID1),
        .O(DOD1),
        .WE(WE));
endmodule

module RAM32M_HD590
   (DOA,
    DOB,
    DOC,
    DOD,
    ADDRA,
    ADDRB,
    ADDRC,
    ADDRD,
    DIA,
    DIB,
    DIC,
    DID,
    WCLK,
    WE);
  output [1:0]DOA;
  output [1:0]DOB;
  output [1:0]DOC;
  output [1:0]DOD;
  input [4:0]ADDRA;
  input [4:0]ADDRB;
  input [4:0]ADDRC;
  input [4:0]ADDRD;
  input [1:0]DIA;
  input [1:0]DIB;
  input [1:0]DIC;
  input [1:0]DID;
  input WCLK;
  input WE;

  wire ADDRA0;
  wire ADDRA1;
  wire ADDRA2;
  wire ADDRA3;
  wire ADDRA4;
  wire ADDRB0;
  wire ADDRB1;
  wire ADDRB2;
  wire ADDRB3;
  wire ADDRB4;
  wire ADDRC0;
  wire ADDRC1;
  wire ADDRC2;
  wire ADDRC3;
  wire ADDRC4;
  wire ADDRD0;
  wire ADDRD1;
  wire ADDRD2;
  wire ADDRD3;
  wire ADDRD4;
  wire DIA0;
  wire DIA1;
  wire DIB0;
  wire DIB1;
  wire DIC0;
  wire DIC1;
  wire DID0;
  wire DID1;
  wire DOA0;
  wire DOA1;
  wire DOB0;
  wire DOB1;
  wire DOC0;
  wire DOC1;
  wire DOD0;
  wire DOD1;
  wire WCLK;
  wire WE;

  assign ADDRA0 = ADDRA[0];
  assign ADDRA1 = ADDRA[1];
  assign ADDRA2 = ADDRA[2];
  assign ADDRA3 = ADDRA[3];
  assign ADDRA4 = ADDRA[4];
  assign ADDRB0 = ADDRB[0];
  assign ADDRB1 = ADDRB[1];
  assign ADDRB2 = ADDRB[2];
  assign ADDRB3 = ADDRB[3];
  assign ADDRB4 = ADDRB[4];
  assign ADDRC0 = ADDRC[0];
  assign ADDRC1 = ADDRC[1];
  assign ADDRC2 = ADDRC[2];
  assign ADDRC3 = ADDRC[3];
  assign ADDRC4 = ADDRC[4];
  assign ADDRD0 = ADDRD[0];
  assign ADDRD1 = ADDRD[1];
  assign ADDRD2 = ADDRD[2];
  assign ADDRD3 = ADDRD[3];
  assign ADDRD4 = ADDRD[4];
  assign DIA0 = DIA[0];
  assign DIA1 = DIA[1];
  assign DIB0 = DIB[0];
  assign DIB1 = DIB[1];
  assign DIC0 = DIC[0];
  assign DIC1 = DIC[1];
  assign DID0 = DID[0];
  assign DID1 = DID[1];
  assign DOA[1] = DOA1;
  assign DOA[0] = DOA0;
  assign DOB[1] = DOB1;
  assign DOB[0] = DOB0;
  assign DOC[1] = DOC1;
  assign DOC[0] = DOC0;
  assign DOD[1] = DOD1;
  assign DOD[0] = DOD0;
  RAMD32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMA
       (.CLK(WCLK),
        .I(DIA0),
        .O(DOA0),
        .RADR0(ADDRA0),
        .RADR1(ADDRA1),
        .RADR2(ADDRA2),
        .RADR3(ADDRA3),
        .RADR4(ADDRA4),
        .WADR0(ADDRD0),
        .WADR1(ADDRD1),
        .WADR2(ADDRD2),
        .WADR3(ADDRD3),
        .WADR4(ADDRD4),
        .WE(WE));
  RAMD32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMA_D1
       (.CLK(WCLK),
        .I(DIA1),
        .O(DOA1),
        .RADR0(ADDRA0),
        .RADR1(ADDRA1),
        .RADR2(ADDRA2),
        .RADR3(ADDRA3),
        .RADR4(ADDRA4),
        .WADR0(ADDRD0),
        .WADR1(ADDRD1),
        .WADR2(ADDRD2),
        .WADR3(ADDRD3),
        .WADR4(ADDRD4),
        .WE(WE));
  RAMD32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMB
       (.CLK(WCLK),
        .I(DIB0),
        .O(DOB0),
        .RADR0(ADDRB0),
        .RADR1(ADDRB1),
        .RADR2(ADDRB2),
        .RADR3(ADDRB3),
        .RADR4(ADDRB4),
        .WADR0(ADDRD0),
        .WADR1(ADDRD1),
        .WADR2(ADDRD2),
        .WADR3(ADDRD3),
        .WADR4(ADDRD4),
        .WE(WE));
  RAMD32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMB_D1
       (.CLK(WCLK),
        .I(DIB1),
        .O(DOB1),
        .RADR0(ADDRB0),
        .RADR1(ADDRB1),
        .RADR2(ADDRB2),
        .RADR3(ADDRB3),
        .RADR4(ADDRB4),
        .WADR0(ADDRD0),
        .WADR1(ADDRD1),
        .WADR2(ADDRD2),
        .WADR3(ADDRD3),
        .WADR4(ADDRD4),
        .WE(WE));
  RAMD32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMC
       (.CLK(WCLK),
        .I(DIC0),
        .O(DOC0),
        .RADR0(ADDRC0),
        .RADR1(ADDRC1),
        .RADR2(ADDRC2),
        .RADR3(ADDRC3),
        .RADR4(ADDRC4),
        .WADR0(ADDRD0),
        .WADR1(ADDRD1),
        .WADR2(ADDRD2),
        .WADR3(ADDRD3),
        .WADR4(ADDRD4),
        .WE(WE));
  RAMD32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMC_D1
       (.CLK(WCLK),
        .I(DIC1),
        .O(DOC1),
        .RADR0(ADDRC0),
        .RADR1(ADDRC1),
        .RADR2(ADDRC2),
        .RADR3(ADDRC3),
        .RADR4(ADDRC4),
        .WADR0(ADDRD0),
        .WADR1(ADDRD1),
        .WADR2(ADDRD2),
        .WADR3(ADDRD3),
        .WADR4(ADDRD4),
        .WE(WE));
  RAMS32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMD
       (.ADR0(ADDRD0),
        .ADR1(ADDRD1),
        .ADR2(ADDRD2),
        .ADR3(ADDRD3),
        .ADR4(ADDRD4),
        .CLK(WCLK),
        .I(DID0),
        .O(DOD0),
        .WE(WE));
  RAMS32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMD_D1
       (.ADR0(ADDRD0),
        .ADR1(ADDRD1),
        .ADR2(ADDRD2),
        .ADR3(ADDRD3),
        .ADR4(ADDRD4),
        .CLK(WCLK),
        .I(DID1),
        .O(DOD1),
        .WE(WE));
endmodule

module RAM32M_HD591
   (DOA,
    DOB,
    DOC,
    DOD,
    ADDRA,
    ADDRB,
    ADDRC,
    ADDRD,
    DIA,
    DIB,
    DIC,
    DID,
    WCLK,
    WE);
  output [1:0]DOA;
  output [1:0]DOB;
  output [1:0]DOC;
  output [1:0]DOD;
  input [4:0]ADDRA;
  input [4:0]ADDRB;
  input [4:0]ADDRC;
  input [4:0]ADDRD;
  input [1:0]DIA;
  input [1:0]DIB;
  input [1:0]DIC;
  input [1:0]DID;
  input WCLK;
  input WE;

  wire ADDRA0;
  wire ADDRA1;
  wire ADDRA2;
  wire ADDRA3;
  wire ADDRA4;
  wire ADDRB0;
  wire ADDRB1;
  wire ADDRB2;
  wire ADDRB3;
  wire ADDRB4;
  wire ADDRC0;
  wire ADDRC1;
  wire ADDRC2;
  wire ADDRC3;
  wire ADDRC4;
  wire ADDRD0;
  wire ADDRD1;
  wire ADDRD2;
  wire ADDRD3;
  wire ADDRD4;
  wire DIA0;
  wire DIA1;
  wire DIB0;
  wire DIB1;
  wire DIC0;
  wire DIC1;
  wire DID0;
  wire DID1;
  wire DOA0;
  wire DOA1;
  wire DOB0;
  wire DOB1;
  wire DOC0;
  wire DOC1;
  wire DOD0;
  wire DOD1;
  wire WCLK;
  wire WE;

  assign ADDRA0 = ADDRA[0];
  assign ADDRA1 = ADDRA[1];
  assign ADDRA2 = ADDRA[2];
  assign ADDRA3 = ADDRA[3];
  assign ADDRA4 = ADDRA[4];
  assign ADDRB0 = ADDRB[0];
  assign ADDRB1 = ADDRB[1];
  assign ADDRB2 = ADDRB[2];
  assign ADDRB3 = ADDRB[3];
  assign ADDRB4 = ADDRB[4];
  assign ADDRC0 = ADDRC[0];
  assign ADDRC1 = ADDRC[1];
  assign ADDRC2 = ADDRC[2];
  assign ADDRC3 = ADDRC[3];
  assign ADDRC4 = ADDRC[4];
  assign ADDRD0 = ADDRD[0];
  assign ADDRD1 = ADDRD[1];
  assign ADDRD2 = ADDRD[2];
  assign ADDRD3 = ADDRD[3];
  assign ADDRD4 = ADDRD[4];
  assign DIA0 = DIA[0];
  assign DIA1 = DIA[1];
  assign DIB0 = DIB[0];
  assign DIB1 = DIB[1];
  assign DIC0 = DIC[0];
  assign DIC1 = DIC[1];
  assign DID0 = DID[0];
  assign DID1 = DID[1];
  assign DOA[1] = DOA1;
  assign DOA[0] = DOA0;
  assign DOB[1] = DOB1;
  assign DOB[0] = DOB0;
  assign DOC[1] = DOC1;
  assign DOC[0] = DOC0;
  assign DOD[1] = DOD1;
  assign DOD[0] = DOD0;
  RAMD32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMA
       (.CLK(WCLK),
        .I(DIA0),
        .O(DOA0),
        .RADR0(ADDRA0),
        .RADR1(ADDRA1),
        .RADR2(ADDRA2),
        .RADR3(ADDRA3),
        .RADR4(ADDRA4),
        .WADR0(ADDRD0),
        .WADR1(ADDRD1),
        .WADR2(ADDRD2),
        .WADR3(ADDRD3),
        .WADR4(ADDRD4),
        .WE(WE));
  RAMD32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMA_D1
       (.CLK(WCLK),
        .I(DIA1),
        .O(DOA1),
        .RADR0(ADDRA0),
        .RADR1(ADDRA1),
        .RADR2(ADDRA2),
        .RADR3(ADDRA3),
        .RADR4(ADDRA4),
        .WADR0(ADDRD0),
        .WADR1(ADDRD1),
        .WADR2(ADDRD2),
        .WADR3(ADDRD3),
        .WADR4(ADDRD4),
        .WE(WE));
  RAMD32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMB
       (.CLK(WCLK),
        .I(DIB0),
        .O(DOB0),
        .RADR0(ADDRB0),
        .RADR1(ADDRB1),
        .RADR2(ADDRB2),
        .RADR3(ADDRB3),
        .RADR4(ADDRB4),
        .WADR0(ADDRD0),
        .WADR1(ADDRD1),
        .WADR2(ADDRD2),
        .WADR3(ADDRD3),
        .WADR4(ADDRD4),
        .WE(WE));
  RAMD32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMB_D1
       (.CLK(WCLK),
        .I(DIB1),
        .O(DOB1),
        .RADR0(ADDRB0),
        .RADR1(ADDRB1),
        .RADR2(ADDRB2),
        .RADR3(ADDRB3),
        .RADR4(ADDRB4),
        .WADR0(ADDRD0),
        .WADR1(ADDRD1),
        .WADR2(ADDRD2),
        .WADR3(ADDRD3),
        .WADR4(ADDRD4),
        .WE(WE));
  RAMD32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMC
       (.CLK(WCLK),
        .I(DIC0),
        .O(DOC0),
        .RADR0(ADDRC0),
        .RADR1(ADDRC1),
        .RADR2(ADDRC2),
        .RADR3(ADDRC3),
        .RADR4(ADDRC4),
        .WADR0(ADDRD0),
        .WADR1(ADDRD1),
        .WADR2(ADDRD2),
        .WADR3(ADDRD3),
        .WADR4(ADDRD4),
        .WE(WE));
  RAMD32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMC_D1
       (.CLK(WCLK),
        .I(DIC1),
        .O(DOC1),
        .RADR0(ADDRC0),
        .RADR1(ADDRC1),
        .RADR2(ADDRC2),
        .RADR3(ADDRC3),
        .RADR4(ADDRC4),
        .WADR0(ADDRD0),
        .WADR1(ADDRD1),
        .WADR2(ADDRD2),
        .WADR3(ADDRD3),
        .WADR4(ADDRD4),
        .WE(WE));
  RAMS32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMD
       (.ADR0(ADDRD0),
        .ADR1(ADDRD1),
        .ADR2(ADDRD2),
        .ADR3(ADDRD3),
        .ADR4(ADDRD4),
        .CLK(WCLK),
        .I(DID0),
        .O(DOD0),
        .WE(WE));
  RAMS32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMD_D1
       (.ADR0(ADDRD0),
        .ADR1(ADDRD1),
        .ADR2(ADDRD2),
        .ADR3(ADDRD3),
        .ADR4(ADDRD4),
        .CLK(WCLK),
        .I(DID1),
        .O(DOD1),
        .WE(WE));
endmodule

module RAM32M_HD592
   (DOA,
    DOB,
    DOC,
    DOD,
    ADDRA,
    ADDRB,
    ADDRC,
    ADDRD,
    DIA,
    DIB,
    DIC,
    DID,
    WCLK,
    WE);
  output [1:0]DOA;
  output [1:0]DOB;
  output [1:0]DOC;
  output [1:0]DOD;
  input [4:0]ADDRA;
  input [4:0]ADDRB;
  input [4:0]ADDRC;
  input [4:0]ADDRD;
  input [1:0]DIA;
  input [1:0]DIB;
  input [1:0]DIC;
  input [1:0]DID;
  input WCLK;
  input WE;

  wire ADDRA0;
  wire ADDRA1;
  wire ADDRA2;
  wire ADDRA3;
  wire ADDRA4;
  wire ADDRB0;
  wire ADDRB1;
  wire ADDRB2;
  wire ADDRB3;
  wire ADDRB4;
  wire ADDRC0;
  wire ADDRC1;
  wire ADDRC2;
  wire ADDRC3;
  wire ADDRC4;
  wire ADDRD0;
  wire ADDRD1;
  wire ADDRD2;
  wire ADDRD3;
  wire ADDRD4;
  wire DIA0;
  wire DIA1;
  wire DIB0;
  wire DIB1;
  wire DIC0;
  wire DIC1;
  wire DID0;
  wire DID1;
  wire DOA0;
  wire DOA1;
  wire DOB0;
  wire DOB1;
  wire DOC0;
  wire DOC1;
  wire DOD0;
  wire DOD1;
  wire WCLK;
  wire WE;

  assign ADDRA0 = ADDRA[0];
  assign ADDRA1 = ADDRA[1];
  assign ADDRA2 = ADDRA[2];
  assign ADDRA3 = ADDRA[3];
  assign ADDRA4 = ADDRA[4];
  assign ADDRB0 = ADDRB[0];
  assign ADDRB1 = ADDRB[1];
  assign ADDRB2 = ADDRB[2];
  assign ADDRB3 = ADDRB[3];
  assign ADDRB4 = ADDRB[4];
  assign ADDRC0 = ADDRC[0];
  assign ADDRC1 = ADDRC[1];
  assign ADDRC2 = ADDRC[2];
  assign ADDRC3 = ADDRC[3];
  assign ADDRC4 = ADDRC[4];
  assign ADDRD0 = ADDRD[0];
  assign ADDRD1 = ADDRD[1];
  assign ADDRD2 = ADDRD[2];
  assign ADDRD3 = ADDRD[3];
  assign ADDRD4 = ADDRD[4];
  assign DIA0 = DIA[0];
  assign DIA1 = DIA[1];
  assign DIB0 = DIB[0];
  assign DIB1 = DIB[1];
  assign DIC0 = DIC[0];
  assign DIC1 = DIC[1];
  assign DID0 = DID[0];
  assign DID1 = DID[1];
  assign DOA[1] = DOA1;
  assign DOA[0] = DOA0;
  assign DOB[1] = DOB1;
  assign DOB[0] = DOB0;
  assign DOC[1] = DOC1;
  assign DOC[0] = DOC0;
  assign DOD[1] = DOD1;
  assign DOD[0] = DOD0;
  RAMD32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMA
       (.CLK(WCLK),
        .I(DIA0),
        .O(DOA0),
        .RADR0(ADDRA0),
        .RADR1(ADDRA1),
        .RADR2(ADDRA2),
        .RADR3(ADDRA3),
        .RADR4(ADDRA4),
        .WADR0(ADDRD0),
        .WADR1(ADDRD1),
        .WADR2(ADDRD2),
        .WADR3(ADDRD3),
        .WADR4(ADDRD4),
        .WE(WE));
  RAMD32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMA_D1
       (.CLK(WCLK),
        .I(DIA1),
        .O(DOA1),
        .RADR0(ADDRA0),
        .RADR1(ADDRA1),
        .RADR2(ADDRA2),
        .RADR3(ADDRA3),
        .RADR4(ADDRA4),
        .WADR0(ADDRD0),
        .WADR1(ADDRD1),
        .WADR2(ADDRD2),
        .WADR3(ADDRD3),
        .WADR4(ADDRD4),
        .WE(WE));
  RAMD32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMB
       (.CLK(WCLK),
        .I(DIB0),
        .O(DOB0),
        .RADR0(ADDRB0),
        .RADR1(ADDRB1),
        .RADR2(ADDRB2),
        .RADR3(ADDRB3),
        .RADR4(ADDRB4),
        .WADR0(ADDRD0),
        .WADR1(ADDRD1),
        .WADR2(ADDRD2),
        .WADR3(ADDRD3),
        .WADR4(ADDRD4),
        .WE(WE));
  RAMD32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMB_D1
       (.CLK(WCLK),
        .I(DIB1),
        .O(DOB1),
        .RADR0(ADDRB0),
        .RADR1(ADDRB1),
        .RADR2(ADDRB2),
        .RADR3(ADDRB3),
        .RADR4(ADDRB4),
        .WADR0(ADDRD0),
        .WADR1(ADDRD1),
        .WADR2(ADDRD2),
        .WADR3(ADDRD3),
        .WADR4(ADDRD4),
        .WE(WE));
  RAMD32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMC
       (.CLK(WCLK),
        .I(DIC0),
        .O(DOC0),
        .RADR0(ADDRC0),
        .RADR1(ADDRC1),
        .RADR2(ADDRC2),
        .RADR3(ADDRC3),
        .RADR4(ADDRC4),
        .WADR0(ADDRD0),
        .WADR1(ADDRD1),
        .WADR2(ADDRD2),
        .WADR3(ADDRD3),
        .WADR4(ADDRD4),
        .WE(WE));
  RAMD32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMC_D1
       (.CLK(WCLK),
        .I(DIC1),
        .O(DOC1),
        .RADR0(ADDRC0),
        .RADR1(ADDRC1),
        .RADR2(ADDRC2),
        .RADR3(ADDRC3),
        .RADR4(ADDRC4),
        .WADR0(ADDRD0),
        .WADR1(ADDRD1),
        .WADR2(ADDRD2),
        .WADR3(ADDRD3),
        .WADR4(ADDRD4),
        .WE(WE));
  RAMS32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMD
       (.ADR0(ADDRD0),
        .ADR1(ADDRD1),
        .ADR2(ADDRD2),
        .ADR3(ADDRD3),
        .ADR4(ADDRD4),
        .CLK(WCLK),
        .I(DID0),
        .O(DOD0),
        .WE(WE));
  RAMS32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMD_D1
       (.ADR0(ADDRD0),
        .ADR1(ADDRD1),
        .ADR2(ADDRD2),
        .ADR3(ADDRD3),
        .ADR4(ADDRD4),
        .CLK(WCLK),
        .I(DID1),
        .O(DOD1),
        .WE(WE));
endmodule

module RAM32M_HD593
   (DOA,
    DOB,
    DOC,
    DOD,
    ADDRA,
    ADDRB,
    ADDRC,
    ADDRD,
    DIA,
    DIB,
    DIC,
    DID,
    WCLK,
    WE);
  output [1:0]DOA;
  output [1:0]DOB;
  output [1:0]DOC;
  output [1:0]DOD;
  input [4:0]ADDRA;
  input [4:0]ADDRB;
  input [4:0]ADDRC;
  input [4:0]ADDRD;
  input [1:0]DIA;
  input [1:0]DIB;
  input [1:0]DIC;
  input [1:0]DID;
  input WCLK;
  input WE;

  wire ADDRA0;
  wire ADDRA1;
  wire ADDRA2;
  wire ADDRA3;
  wire ADDRA4;
  wire ADDRB0;
  wire ADDRB1;
  wire ADDRB2;
  wire ADDRB3;
  wire ADDRB4;
  wire ADDRC0;
  wire ADDRC1;
  wire ADDRC2;
  wire ADDRC3;
  wire ADDRC4;
  wire ADDRD0;
  wire ADDRD1;
  wire ADDRD2;
  wire ADDRD3;
  wire ADDRD4;
  wire DIA0;
  wire DIA1;
  wire DIB0;
  wire DIB1;
  wire DIC0;
  wire DIC1;
  wire DID0;
  wire DID1;
  wire DOA0;
  wire DOA1;
  wire DOB0;
  wire DOB1;
  wire DOC0;
  wire DOC1;
  wire DOD0;
  wire DOD1;
  wire WCLK;
  wire WE;

  assign ADDRA0 = ADDRA[0];
  assign ADDRA1 = ADDRA[1];
  assign ADDRA2 = ADDRA[2];
  assign ADDRA3 = ADDRA[3];
  assign ADDRA4 = ADDRA[4];
  assign ADDRB0 = ADDRB[0];
  assign ADDRB1 = ADDRB[1];
  assign ADDRB2 = ADDRB[2];
  assign ADDRB3 = ADDRB[3];
  assign ADDRB4 = ADDRB[4];
  assign ADDRC0 = ADDRC[0];
  assign ADDRC1 = ADDRC[1];
  assign ADDRC2 = ADDRC[2];
  assign ADDRC3 = ADDRC[3];
  assign ADDRC4 = ADDRC[4];
  assign ADDRD0 = ADDRD[0];
  assign ADDRD1 = ADDRD[1];
  assign ADDRD2 = ADDRD[2];
  assign ADDRD3 = ADDRD[3];
  assign ADDRD4 = ADDRD[4];
  assign DIA0 = DIA[0];
  assign DIA1 = DIA[1];
  assign DIB0 = DIB[0];
  assign DIB1 = DIB[1];
  assign DIC0 = DIC[0];
  assign DIC1 = DIC[1];
  assign DID0 = DID[0];
  assign DID1 = DID[1];
  assign DOA[1] = DOA1;
  assign DOA[0] = DOA0;
  assign DOB[1] = DOB1;
  assign DOB[0] = DOB0;
  assign DOC[1] = DOC1;
  assign DOC[0] = DOC0;
  assign DOD[1] = DOD1;
  assign DOD[0] = DOD0;
  RAMD32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMA
       (.CLK(WCLK),
        .I(DIA0),
        .O(DOA0),
        .RADR0(ADDRA0),
        .RADR1(ADDRA1),
        .RADR2(ADDRA2),
        .RADR3(ADDRA3),
        .RADR4(ADDRA4),
        .WADR0(ADDRD0),
        .WADR1(ADDRD1),
        .WADR2(ADDRD2),
        .WADR3(ADDRD3),
        .WADR4(ADDRD4),
        .WE(WE));
  RAMD32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMA_D1
       (.CLK(WCLK),
        .I(DIA1),
        .O(DOA1),
        .RADR0(ADDRA0),
        .RADR1(ADDRA1),
        .RADR2(ADDRA2),
        .RADR3(ADDRA3),
        .RADR4(ADDRA4),
        .WADR0(ADDRD0),
        .WADR1(ADDRD1),
        .WADR2(ADDRD2),
        .WADR3(ADDRD3),
        .WADR4(ADDRD4),
        .WE(WE));
  RAMD32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMB
       (.CLK(WCLK),
        .I(DIB0),
        .O(DOB0),
        .RADR0(ADDRB0),
        .RADR1(ADDRB1),
        .RADR2(ADDRB2),
        .RADR3(ADDRB3),
        .RADR4(ADDRB4),
        .WADR0(ADDRD0),
        .WADR1(ADDRD1),
        .WADR2(ADDRD2),
        .WADR3(ADDRD3),
        .WADR4(ADDRD4),
        .WE(WE));
  RAMD32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMB_D1
       (.CLK(WCLK),
        .I(DIB1),
        .O(DOB1),
        .RADR0(ADDRB0),
        .RADR1(ADDRB1),
        .RADR2(ADDRB2),
        .RADR3(ADDRB3),
        .RADR4(ADDRB4),
        .WADR0(ADDRD0),
        .WADR1(ADDRD1),
        .WADR2(ADDRD2),
        .WADR3(ADDRD3),
        .WADR4(ADDRD4),
        .WE(WE));
  RAMD32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMC
       (.CLK(WCLK),
        .I(DIC0),
        .O(DOC0),
        .RADR0(ADDRC0),
        .RADR1(ADDRC1),
        .RADR2(ADDRC2),
        .RADR3(ADDRC3),
        .RADR4(ADDRC4),
        .WADR0(ADDRD0),
        .WADR1(ADDRD1),
        .WADR2(ADDRD2),
        .WADR3(ADDRD3),
        .WADR4(ADDRD4),
        .WE(WE));
  RAMD32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMC_D1
       (.CLK(WCLK),
        .I(DIC1),
        .O(DOC1),
        .RADR0(ADDRC0),
        .RADR1(ADDRC1),
        .RADR2(ADDRC2),
        .RADR3(ADDRC3),
        .RADR4(ADDRC4),
        .WADR0(ADDRD0),
        .WADR1(ADDRD1),
        .WADR2(ADDRD2),
        .WADR3(ADDRD3),
        .WADR4(ADDRD4),
        .WE(WE));
  RAMS32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMD
       (.ADR0(ADDRD0),
        .ADR1(ADDRD1),
        .ADR2(ADDRD2),
        .ADR3(ADDRD3),
        .ADR4(ADDRD4),
        .CLK(WCLK),
        .I(DID0),
        .O(DOD0),
        .WE(WE));
  RAMS32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMD_D1
       (.ADR0(ADDRD0),
        .ADR1(ADDRD1),
        .ADR2(ADDRD2),
        .ADR3(ADDRD3),
        .ADR4(ADDRD4),
        .CLK(WCLK),
        .I(DID1),
        .O(DOD1),
        .WE(WE));
endmodule

module RAM32M_HD594
   (DOA,
    DOB,
    DOC,
    DOD,
    ADDRA,
    ADDRB,
    ADDRC,
    ADDRD,
    DIA,
    DIB,
    DIC,
    DID,
    WCLK,
    WE);
  output [1:0]DOA;
  output [1:0]DOB;
  output [1:0]DOC;
  output [1:0]DOD;
  input [4:0]ADDRA;
  input [4:0]ADDRB;
  input [4:0]ADDRC;
  input [4:0]ADDRD;
  input [1:0]DIA;
  input [1:0]DIB;
  input [1:0]DIC;
  input [1:0]DID;
  input WCLK;
  input WE;

  wire ADDRA0;
  wire ADDRA1;
  wire ADDRA2;
  wire ADDRA3;
  wire ADDRA4;
  wire ADDRB0;
  wire ADDRB1;
  wire ADDRB2;
  wire ADDRB3;
  wire ADDRB4;
  wire ADDRC0;
  wire ADDRC1;
  wire ADDRC2;
  wire ADDRC3;
  wire ADDRC4;
  wire ADDRD0;
  wire ADDRD1;
  wire ADDRD2;
  wire ADDRD3;
  wire ADDRD4;
  wire DIA0;
  wire DIA1;
  wire DIB0;
  wire DIB1;
  wire DIC0;
  wire DIC1;
  wire DID0;
  wire DID1;
  wire DOA0;
  wire DOA1;
  wire DOB0;
  wire DOB1;
  wire DOC0;
  wire DOC1;
  wire DOD0;
  wire DOD1;
  wire WCLK;
  wire WE;

  assign ADDRA0 = ADDRA[0];
  assign ADDRA1 = ADDRA[1];
  assign ADDRA2 = ADDRA[2];
  assign ADDRA3 = ADDRA[3];
  assign ADDRA4 = ADDRA[4];
  assign ADDRB0 = ADDRB[0];
  assign ADDRB1 = ADDRB[1];
  assign ADDRB2 = ADDRB[2];
  assign ADDRB3 = ADDRB[3];
  assign ADDRB4 = ADDRB[4];
  assign ADDRC0 = ADDRC[0];
  assign ADDRC1 = ADDRC[1];
  assign ADDRC2 = ADDRC[2];
  assign ADDRC3 = ADDRC[3];
  assign ADDRC4 = ADDRC[4];
  assign ADDRD0 = ADDRD[0];
  assign ADDRD1 = ADDRD[1];
  assign ADDRD2 = ADDRD[2];
  assign ADDRD3 = ADDRD[3];
  assign ADDRD4 = ADDRD[4];
  assign DIA0 = DIA[0];
  assign DIA1 = DIA[1];
  assign DIB0 = DIB[0];
  assign DIB1 = DIB[1];
  assign DIC0 = DIC[0];
  assign DIC1 = DIC[1];
  assign DID0 = DID[0];
  assign DID1 = DID[1];
  assign DOA[1] = DOA1;
  assign DOA[0] = DOA0;
  assign DOB[1] = DOB1;
  assign DOB[0] = DOB0;
  assign DOC[1] = DOC1;
  assign DOC[0] = DOC0;
  assign DOD[1] = DOD1;
  assign DOD[0] = DOD0;
  RAMD32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMA
       (.CLK(WCLK),
        .I(DIA0),
        .O(DOA0),
        .RADR0(ADDRA0),
        .RADR1(ADDRA1),
        .RADR2(ADDRA2),
        .RADR3(ADDRA3),
        .RADR4(ADDRA4),
        .WADR0(ADDRD0),
        .WADR1(ADDRD1),
        .WADR2(ADDRD2),
        .WADR3(ADDRD3),
        .WADR4(ADDRD4),
        .WE(WE));
  RAMD32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMA_D1
       (.CLK(WCLK),
        .I(DIA1),
        .O(DOA1),
        .RADR0(ADDRA0),
        .RADR1(ADDRA1),
        .RADR2(ADDRA2),
        .RADR3(ADDRA3),
        .RADR4(ADDRA4),
        .WADR0(ADDRD0),
        .WADR1(ADDRD1),
        .WADR2(ADDRD2),
        .WADR3(ADDRD3),
        .WADR4(ADDRD4),
        .WE(WE));
  RAMD32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMB
       (.CLK(WCLK),
        .I(DIB0),
        .O(DOB0),
        .RADR0(ADDRB0),
        .RADR1(ADDRB1),
        .RADR2(ADDRB2),
        .RADR3(ADDRB3),
        .RADR4(ADDRB4),
        .WADR0(ADDRD0),
        .WADR1(ADDRD1),
        .WADR2(ADDRD2),
        .WADR3(ADDRD3),
        .WADR4(ADDRD4),
        .WE(WE));
  RAMD32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMB_D1
       (.CLK(WCLK),
        .I(DIB1),
        .O(DOB1),
        .RADR0(ADDRB0),
        .RADR1(ADDRB1),
        .RADR2(ADDRB2),
        .RADR3(ADDRB3),
        .RADR4(ADDRB4),
        .WADR0(ADDRD0),
        .WADR1(ADDRD1),
        .WADR2(ADDRD2),
        .WADR3(ADDRD3),
        .WADR4(ADDRD4),
        .WE(WE));
  RAMD32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMC
       (.CLK(WCLK),
        .I(DIC0),
        .O(DOC0),
        .RADR0(ADDRC0),
        .RADR1(ADDRC1),
        .RADR2(ADDRC2),
        .RADR3(ADDRC3),
        .RADR4(ADDRC4),
        .WADR0(ADDRD0),
        .WADR1(ADDRD1),
        .WADR2(ADDRD2),
        .WADR3(ADDRD3),
        .WADR4(ADDRD4),
        .WE(WE));
  RAMD32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMC_D1
       (.CLK(WCLK),
        .I(DIC1),
        .O(DOC1),
        .RADR0(ADDRC0),
        .RADR1(ADDRC1),
        .RADR2(ADDRC2),
        .RADR3(ADDRC3),
        .RADR4(ADDRC4),
        .WADR0(ADDRD0),
        .WADR1(ADDRD1),
        .WADR2(ADDRD2),
        .WADR3(ADDRD3),
        .WADR4(ADDRD4),
        .WE(WE));
  RAMS32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMD
       (.ADR0(ADDRD0),
        .ADR1(ADDRD1),
        .ADR2(ADDRD2),
        .ADR3(ADDRD3),
        .ADR4(ADDRD4),
        .CLK(WCLK),
        .I(DID0),
        .O(DOD0),
        .WE(WE));
  RAMS32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMD_D1
       (.ADR0(ADDRD0),
        .ADR1(ADDRD1),
        .ADR2(ADDRD2),
        .ADR3(ADDRD3),
        .ADR4(ADDRD4),
        .CLK(WCLK),
        .I(DID1),
        .O(DOD1),
        .WE(WE));
endmodule

module RAM32M_HD595
   (DOA,
    DOB,
    DOC,
    DOD,
    ADDRA,
    ADDRB,
    ADDRC,
    ADDRD,
    DIA,
    DIB,
    DIC,
    DID,
    WCLK,
    WE);
  output [1:0]DOA;
  output [1:0]DOB;
  output [1:0]DOC;
  output [1:0]DOD;
  input [4:0]ADDRA;
  input [4:0]ADDRB;
  input [4:0]ADDRC;
  input [4:0]ADDRD;
  input [1:0]DIA;
  input [1:0]DIB;
  input [1:0]DIC;
  input [1:0]DID;
  input WCLK;
  input WE;

  wire ADDRA0;
  wire ADDRA1;
  wire ADDRA2;
  wire ADDRA3;
  wire ADDRA4;
  wire ADDRB0;
  wire ADDRB1;
  wire ADDRB2;
  wire ADDRB3;
  wire ADDRB4;
  wire ADDRC0;
  wire ADDRC1;
  wire ADDRC2;
  wire ADDRC3;
  wire ADDRC4;
  wire ADDRD0;
  wire ADDRD1;
  wire ADDRD2;
  wire ADDRD3;
  wire ADDRD4;
  wire DIA0;
  wire DIA1;
  wire DIB0;
  wire DIB1;
  wire DIC0;
  wire DIC1;
  wire DID0;
  wire DID1;
  wire DOA0;
  wire DOA1;
  wire DOB0;
  wire DOB1;
  wire DOC0;
  wire DOC1;
  wire DOD0;
  wire DOD1;
  wire WCLK;
  wire WE;

  assign ADDRA0 = ADDRA[0];
  assign ADDRA1 = ADDRA[1];
  assign ADDRA2 = ADDRA[2];
  assign ADDRA3 = ADDRA[3];
  assign ADDRA4 = ADDRA[4];
  assign ADDRB0 = ADDRB[0];
  assign ADDRB1 = ADDRB[1];
  assign ADDRB2 = ADDRB[2];
  assign ADDRB3 = ADDRB[3];
  assign ADDRB4 = ADDRB[4];
  assign ADDRC0 = ADDRC[0];
  assign ADDRC1 = ADDRC[1];
  assign ADDRC2 = ADDRC[2];
  assign ADDRC3 = ADDRC[3];
  assign ADDRC4 = ADDRC[4];
  assign ADDRD0 = ADDRD[0];
  assign ADDRD1 = ADDRD[1];
  assign ADDRD2 = ADDRD[2];
  assign ADDRD3 = ADDRD[3];
  assign ADDRD4 = ADDRD[4];
  assign DIA0 = DIA[0];
  assign DIA1 = DIA[1];
  assign DIB0 = DIB[0];
  assign DIB1 = DIB[1];
  assign DIC0 = DIC[0];
  assign DIC1 = DIC[1];
  assign DID0 = DID[0];
  assign DID1 = DID[1];
  assign DOA[1] = DOA1;
  assign DOA[0] = DOA0;
  assign DOB[1] = DOB1;
  assign DOB[0] = DOB0;
  assign DOC[1] = DOC1;
  assign DOC[0] = DOC0;
  assign DOD[1] = DOD1;
  assign DOD[0] = DOD0;
  RAMD32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMA
       (.CLK(WCLK),
        .I(DIA0),
        .O(DOA0),
        .RADR0(ADDRA0),
        .RADR1(ADDRA1),
        .RADR2(ADDRA2),
        .RADR3(ADDRA3),
        .RADR4(ADDRA4),
        .WADR0(ADDRD0),
        .WADR1(ADDRD1),
        .WADR2(ADDRD2),
        .WADR3(ADDRD3),
        .WADR4(ADDRD4),
        .WE(WE));
  RAMD32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMA_D1
       (.CLK(WCLK),
        .I(DIA1),
        .O(DOA1),
        .RADR0(ADDRA0),
        .RADR1(ADDRA1),
        .RADR2(ADDRA2),
        .RADR3(ADDRA3),
        .RADR4(ADDRA4),
        .WADR0(ADDRD0),
        .WADR1(ADDRD1),
        .WADR2(ADDRD2),
        .WADR3(ADDRD3),
        .WADR4(ADDRD4),
        .WE(WE));
  RAMD32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMB
       (.CLK(WCLK),
        .I(DIB0),
        .O(DOB0),
        .RADR0(ADDRB0),
        .RADR1(ADDRB1),
        .RADR2(ADDRB2),
        .RADR3(ADDRB3),
        .RADR4(ADDRB4),
        .WADR0(ADDRD0),
        .WADR1(ADDRD1),
        .WADR2(ADDRD2),
        .WADR3(ADDRD3),
        .WADR4(ADDRD4),
        .WE(WE));
  RAMD32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMB_D1
       (.CLK(WCLK),
        .I(DIB1),
        .O(DOB1),
        .RADR0(ADDRB0),
        .RADR1(ADDRB1),
        .RADR2(ADDRB2),
        .RADR3(ADDRB3),
        .RADR4(ADDRB4),
        .WADR0(ADDRD0),
        .WADR1(ADDRD1),
        .WADR2(ADDRD2),
        .WADR3(ADDRD3),
        .WADR4(ADDRD4),
        .WE(WE));
  RAMD32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMC
       (.CLK(WCLK),
        .I(DIC0),
        .O(DOC0),
        .RADR0(ADDRC0),
        .RADR1(ADDRC1),
        .RADR2(ADDRC2),
        .RADR3(ADDRC3),
        .RADR4(ADDRC4),
        .WADR0(ADDRD0),
        .WADR1(ADDRD1),
        .WADR2(ADDRD2),
        .WADR3(ADDRD3),
        .WADR4(ADDRD4),
        .WE(WE));
  RAMD32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMC_D1
       (.CLK(WCLK),
        .I(DIC1),
        .O(DOC1),
        .RADR0(ADDRC0),
        .RADR1(ADDRC1),
        .RADR2(ADDRC2),
        .RADR3(ADDRC3),
        .RADR4(ADDRC4),
        .WADR0(ADDRD0),
        .WADR1(ADDRD1),
        .WADR2(ADDRD2),
        .WADR3(ADDRD3),
        .WADR4(ADDRD4),
        .WE(WE));
  RAMS32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMD
       (.ADR0(ADDRD0),
        .ADR1(ADDRD1),
        .ADR2(ADDRD2),
        .ADR3(ADDRD3),
        .ADR4(ADDRD4),
        .CLK(WCLK),
        .I(DID0),
        .O(DOD0),
        .WE(WE));
  RAMS32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMD_D1
       (.ADR0(ADDRD0),
        .ADR1(ADDRD1),
        .ADR2(ADDRD2),
        .ADR3(ADDRD3),
        .ADR4(ADDRD4),
        .CLK(WCLK),
        .I(DID1),
        .O(DOD1),
        .WE(WE));
endmodule

module RAM32M_HD596
   (DOA,
    DOB,
    DOC,
    DOD,
    ADDRA,
    ADDRB,
    ADDRC,
    ADDRD,
    DIA,
    DIB,
    DIC,
    DID,
    WCLK,
    WE);
  output [1:0]DOA;
  output [1:0]DOB;
  output [1:0]DOC;
  output [1:0]DOD;
  input [4:0]ADDRA;
  input [4:0]ADDRB;
  input [4:0]ADDRC;
  input [4:0]ADDRD;
  input [1:0]DIA;
  input [1:0]DIB;
  input [1:0]DIC;
  input [1:0]DID;
  input WCLK;
  input WE;

  wire ADDRA0;
  wire ADDRA1;
  wire ADDRA2;
  wire ADDRA3;
  wire ADDRA4;
  wire ADDRB0;
  wire ADDRB1;
  wire ADDRB2;
  wire ADDRB3;
  wire ADDRB4;
  wire ADDRC0;
  wire ADDRC1;
  wire ADDRC2;
  wire ADDRC3;
  wire ADDRC4;
  wire ADDRD0;
  wire ADDRD1;
  wire ADDRD2;
  wire ADDRD3;
  wire ADDRD4;
  wire DIA0;
  wire DIA1;
  wire DIB0;
  wire DIB1;
  wire DIC0;
  wire DIC1;
  wire DID0;
  wire DID1;
  wire DOA0;
  wire DOA1;
  wire DOB0;
  wire DOB1;
  wire DOC0;
  wire DOC1;
  wire DOD0;
  wire DOD1;
  wire WCLK;
  wire WE;

  assign ADDRA0 = ADDRA[0];
  assign ADDRA1 = ADDRA[1];
  assign ADDRA2 = ADDRA[2];
  assign ADDRA3 = ADDRA[3];
  assign ADDRA4 = ADDRA[4];
  assign ADDRB0 = ADDRB[0];
  assign ADDRB1 = ADDRB[1];
  assign ADDRB2 = ADDRB[2];
  assign ADDRB3 = ADDRB[3];
  assign ADDRB4 = ADDRB[4];
  assign ADDRC0 = ADDRC[0];
  assign ADDRC1 = ADDRC[1];
  assign ADDRC2 = ADDRC[2];
  assign ADDRC3 = ADDRC[3];
  assign ADDRC4 = ADDRC[4];
  assign ADDRD0 = ADDRD[0];
  assign ADDRD1 = ADDRD[1];
  assign ADDRD2 = ADDRD[2];
  assign ADDRD3 = ADDRD[3];
  assign ADDRD4 = ADDRD[4];
  assign DIA0 = DIA[0];
  assign DIA1 = DIA[1];
  assign DIB0 = DIB[0];
  assign DIB1 = DIB[1];
  assign DIC0 = DIC[0];
  assign DIC1 = DIC[1];
  assign DID0 = DID[0];
  assign DID1 = DID[1];
  assign DOA[1] = DOA1;
  assign DOA[0] = DOA0;
  assign DOB[1] = DOB1;
  assign DOB[0] = DOB0;
  assign DOC[1] = DOC1;
  assign DOC[0] = DOC0;
  assign DOD[1] = DOD1;
  assign DOD[0] = DOD0;
  RAMD32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMA
       (.CLK(WCLK),
        .I(DIA0),
        .O(DOA0),
        .RADR0(ADDRA0),
        .RADR1(ADDRA1),
        .RADR2(ADDRA2),
        .RADR3(ADDRA3),
        .RADR4(ADDRA4),
        .WADR0(ADDRD0),
        .WADR1(ADDRD1),
        .WADR2(ADDRD2),
        .WADR3(ADDRD3),
        .WADR4(ADDRD4),
        .WE(WE));
  RAMD32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMA_D1
       (.CLK(WCLK),
        .I(DIA1),
        .O(DOA1),
        .RADR0(ADDRA0),
        .RADR1(ADDRA1),
        .RADR2(ADDRA2),
        .RADR3(ADDRA3),
        .RADR4(ADDRA4),
        .WADR0(ADDRD0),
        .WADR1(ADDRD1),
        .WADR2(ADDRD2),
        .WADR3(ADDRD3),
        .WADR4(ADDRD4),
        .WE(WE));
  RAMD32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMB
       (.CLK(WCLK),
        .I(DIB0),
        .O(DOB0),
        .RADR0(ADDRB0),
        .RADR1(ADDRB1),
        .RADR2(ADDRB2),
        .RADR3(ADDRB3),
        .RADR4(ADDRB4),
        .WADR0(ADDRD0),
        .WADR1(ADDRD1),
        .WADR2(ADDRD2),
        .WADR3(ADDRD3),
        .WADR4(ADDRD4),
        .WE(WE));
  RAMD32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMB_D1
       (.CLK(WCLK),
        .I(DIB1),
        .O(DOB1),
        .RADR0(ADDRB0),
        .RADR1(ADDRB1),
        .RADR2(ADDRB2),
        .RADR3(ADDRB3),
        .RADR4(ADDRB4),
        .WADR0(ADDRD0),
        .WADR1(ADDRD1),
        .WADR2(ADDRD2),
        .WADR3(ADDRD3),
        .WADR4(ADDRD4),
        .WE(WE));
  RAMD32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMC
       (.CLK(WCLK),
        .I(DIC0),
        .O(DOC0),
        .RADR0(ADDRC0),
        .RADR1(ADDRC1),
        .RADR2(ADDRC2),
        .RADR3(ADDRC3),
        .RADR4(ADDRC4),
        .WADR0(ADDRD0),
        .WADR1(ADDRD1),
        .WADR2(ADDRD2),
        .WADR3(ADDRD3),
        .WADR4(ADDRD4),
        .WE(WE));
  RAMD32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMC_D1
       (.CLK(WCLK),
        .I(DIC1),
        .O(DOC1),
        .RADR0(ADDRC0),
        .RADR1(ADDRC1),
        .RADR2(ADDRC2),
        .RADR3(ADDRC3),
        .RADR4(ADDRC4),
        .WADR0(ADDRD0),
        .WADR1(ADDRD1),
        .WADR2(ADDRD2),
        .WADR3(ADDRD3),
        .WADR4(ADDRD4),
        .WE(WE));
  RAMS32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMD
       (.ADR0(ADDRD0),
        .ADR1(ADDRD1),
        .ADR2(ADDRD2),
        .ADR3(ADDRD3),
        .ADR4(ADDRD4),
        .CLK(WCLK),
        .I(DID0),
        .O(DOD0),
        .WE(WE));
  RAMS32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMD_D1
       (.ADR0(ADDRD0),
        .ADR1(ADDRD1),
        .ADR2(ADDRD2),
        .ADR3(ADDRD3),
        .ADR4(ADDRD4),
        .CLK(WCLK),
        .I(DID1),
        .O(DOD1),
        .WE(WE));
endmodule

module RAM32M_HD597
   (DOA,
    DOB,
    DOC,
    DOD,
    ADDRA,
    ADDRB,
    ADDRC,
    ADDRD,
    DIA,
    DIB,
    DIC,
    DID,
    WCLK,
    WE);
  output [1:0]DOA;
  output [1:0]DOB;
  output [1:0]DOC;
  output [1:0]DOD;
  input [4:0]ADDRA;
  input [4:0]ADDRB;
  input [4:0]ADDRC;
  input [4:0]ADDRD;
  input [1:0]DIA;
  input [1:0]DIB;
  input [1:0]DIC;
  input [1:0]DID;
  input WCLK;
  input WE;

  wire ADDRA0;
  wire ADDRA1;
  wire ADDRA2;
  wire ADDRA3;
  wire ADDRA4;
  wire ADDRB0;
  wire ADDRB1;
  wire ADDRB2;
  wire ADDRB3;
  wire ADDRB4;
  wire ADDRC0;
  wire ADDRC1;
  wire ADDRC2;
  wire ADDRC3;
  wire ADDRC4;
  wire ADDRD0;
  wire ADDRD1;
  wire ADDRD2;
  wire ADDRD3;
  wire ADDRD4;
  wire DIA0;
  wire DIA1;
  wire DIB0;
  wire DIB1;
  wire DIC0;
  wire DIC1;
  wire DID0;
  wire DID1;
  wire DOA0;
  wire DOA1;
  wire DOB0;
  wire DOB1;
  wire DOC0;
  wire DOC1;
  wire DOD0;
  wire DOD1;
  wire WCLK;
  wire WE;

  assign ADDRA0 = ADDRA[0];
  assign ADDRA1 = ADDRA[1];
  assign ADDRA2 = ADDRA[2];
  assign ADDRA3 = ADDRA[3];
  assign ADDRA4 = ADDRA[4];
  assign ADDRB0 = ADDRB[0];
  assign ADDRB1 = ADDRB[1];
  assign ADDRB2 = ADDRB[2];
  assign ADDRB3 = ADDRB[3];
  assign ADDRB4 = ADDRB[4];
  assign ADDRC0 = ADDRC[0];
  assign ADDRC1 = ADDRC[1];
  assign ADDRC2 = ADDRC[2];
  assign ADDRC3 = ADDRC[3];
  assign ADDRC4 = ADDRC[4];
  assign ADDRD0 = ADDRD[0];
  assign ADDRD1 = ADDRD[1];
  assign ADDRD2 = ADDRD[2];
  assign ADDRD3 = ADDRD[3];
  assign ADDRD4 = ADDRD[4];
  assign DIA0 = DIA[0];
  assign DIA1 = DIA[1];
  assign DIB0 = DIB[0];
  assign DIB1 = DIB[1];
  assign DIC0 = DIC[0];
  assign DIC1 = DIC[1];
  assign DID0 = DID[0];
  assign DID1 = DID[1];
  assign DOA[1] = DOA1;
  assign DOA[0] = DOA0;
  assign DOB[1] = DOB1;
  assign DOB[0] = DOB0;
  assign DOC[1] = DOC1;
  assign DOC[0] = DOC0;
  assign DOD[1] = DOD1;
  assign DOD[0] = DOD0;
  RAMD32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMA
       (.CLK(WCLK),
        .I(DIA0),
        .O(DOA0),
        .RADR0(ADDRA0),
        .RADR1(ADDRA1),
        .RADR2(ADDRA2),
        .RADR3(ADDRA3),
        .RADR4(ADDRA4),
        .WADR0(ADDRD0),
        .WADR1(ADDRD1),
        .WADR2(ADDRD2),
        .WADR3(ADDRD3),
        .WADR4(ADDRD4),
        .WE(WE));
  RAMD32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMA_D1
       (.CLK(WCLK),
        .I(DIA1),
        .O(DOA1),
        .RADR0(ADDRA0),
        .RADR1(ADDRA1),
        .RADR2(ADDRA2),
        .RADR3(ADDRA3),
        .RADR4(ADDRA4),
        .WADR0(ADDRD0),
        .WADR1(ADDRD1),
        .WADR2(ADDRD2),
        .WADR3(ADDRD3),
        .WADR4(ADDRD4),
        .WE(WE));
  RAMD32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMB
       (.CLK(WCLK),
        .I(DIB0),
        .O(DOB0),
        .RADR0(ADDRB0),
        .RADR1(ADDRB1),
        .RADR2(ADDRB2),
        .RADR3(ADDRB3),
        .RADR4(ADDRB4),
        .WADR0(ADDRD0),
        .WADR1(ADDRD1),
        .WADR2(ADDRD2),
        .WADR3(ADDRD3),
        .WADR4(ADDRD4),
        .WE(WE));
  RAMD32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMB_D1
       (.CLK(WCLK),
        .I(DIB1),
        .O(DOB1),
        .RADR0(ADDRB0),
        .RADR1(ADDRB1),
        .RADR2(ADDRB2),
        .RADR3(ADDRB3),
        .RADR4(ADDRB4),
        .WADR0(ADDRD0),
        .WADR1(ADDRD1),
        .WADR2(ADDRD2),
        .WADR3(ADDRD3),
        .WADR4(ADDRD4),
        .WE(WE));
  RAMD32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMC
       (.CLK(WCLK),
        .I(DIC0),
        .O(DOC0),
        .RADR0(ADDRC0),
        .RADR1(ADDRC1),
        .RADR2(ADDRC2),
        .RADR3(ADDRC3),
        .RADR4(ADDRC4),
        .WADR0(ADDRD0),
        .WADR1(ADDRD1),
        .WADR2(ADDRD2),
        .WADR3(ADDRD3),
        .WADR4(ADDRD4),
        .WE(WE));
  RAMD32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMC_D1
       (.CLK(WCLK),
        .I(DIC1),
        .O(DOC1),
        .RADR0(ADDRC0),
        .RADR1(ADDRC1),
        .RADR2(ADDRC2),
        .RADR3(ADDRC3),
        .RADR4(ADDRC4),
        .WADR0(ADDRD0),
        .WADR1(ADDRD1),
        .WADR2(ADDRD2),
        .WADR3(ADDRD3),
        .WADR4(ADDRD4),
        .WE(WE));
  RAMS32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMD
       (.ADR0(ADDRD0),
        .ADR1(ADDRD1),
        .ADR2(ADDRD2),
        .ADR3(ADDRD3),
        .ADR4(ADDRD4),
        .CLK(WCLK),
        .I(DID0),
        .O(DOD0),
        .WE(WE));
  RAMS32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMD_D1
       (.ADR0(ADDRD0),
        .ADR1(ADDRD1),
        .ADR2(ADDRD2),
        .ADR3(ADDRD3),
        .ADR4(ADDRD4),
        .CLK(WCLK),
        .I(DID1),
        .O(DOD1),
        .WE(WE));
endmodule

module RAM32M_HD598
   (DOA,
    DOB,
    DOC,
    DOD,
    ADDRA,
    ADDRB,
    ADDRC,
    ADDRD,
    DIA,
    DIB,
    DIC,
    DID,
    WCLK,
    WE);
  output [1:0]DOA;
  output [1:0]DOB;
  output [1:0]DOC;
  output [1:0]DOD;
  input [4:0]ADDRA;
  input [4:0]ADDRB;
  input [4:0]ADDRC;
  input [4:0]ADDRD;
  input [1:0]DIA;
  input [1:0]DIB;
  input [1:0]DIC;
  input [1:0]DID;
  input WCLK;
  input WE;

  wire ADDRA0;
  wire ADDRA1;
  wire ADDRA2;
  wire ADDRA3;
  wire ADDRA4;
  wire ADDRB0;
  wire ADDRB1;
  wire ADDRB2;
  wire ADDRB3;
  wire ADDRB4;
  wire ADDRC0;
  wire ADDRC1;
  wire ADDRC2;
  wire ADDRC3;
  wire ADDRC4;
  wire ADDRD0;
  wire ADDRD1;
  wire ADDRD2;
  wire ADDRD3;
  wire ADDRD4;
  wire DIA0;
  wire DIA1;
  wire DIB0;
  wire DIB1;
  wire DIC0;
  wire DIC1;
  wire DID0;
  wire DID1;
  wire DOA0;
  wire DOA1;
  wire DOB0;
  wire DOB1;
  wire DOC0;
  wire DOC1;
  wire DOD0;
  wire DOD1;
  wire WCLK;
  wire WE;

  assign ADDRA0 = ADDRA[0];
  assign ADDRA1 = ADDRA[1];
  assign ADDRA2 = ADDRA[2];
  assign ADDRA3 = ADDRA[3];
  assign ADDRA4 = ADDRA[4];
  assign ADDRB0 = ADDRB[0];
  assign ADDRB1 = ADDRB[1];
  assign ADDRB2 = ADDRB[2];
  assign ADDRB3 = ADDRB[3];
  assign ADDRB4 = ADDRB[4];
  assign ADDRC0 = ADDRC[0];
  assign ADDRC1 = ADDRC[1];
  assign ADDRC2 = ADDRC[2];
  assign ADDRC3 = ADDRC[3];
  assign ADDRC4 = ADDRC[4];
  assign ADDRD0 = ADDRD[0];
  assign ADDRD1 = ADDRD[1];
  assign ADDRD2 = ADDRD[2];
  assign ADDRD3 = ADDRD[3];
  assign ADDRD4 = ADDRD[4];
  assign DIA0 = DIA[0];
  assign DIA1 = DIA[1];
  assign DIB0 = DIB[0];
  assign DIB1 = DIB[1];
  assign DIC0 = DIC[0];
  assign DIC1 = DIC[1];
  assign DID0 = DID[0];
  assign DID1 = DID[1];
  assign DOA[1] = DOA1;
  assign DOA[0] = DOA0;
  assign DOB[1] = DOB1;
  assign DOB[0] = DOB0;
  assign DOC[1] = DOC1;
  assign DOC[0] = DOC0;
  assign DOD[1] = DOD1;
  assign DOD[0] = DOD0;
  RAMD32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMA
       (.CLK(WCLK),
        .I(DIA0),
        .O(DOA0),
        .RADR0(ADDRA0),
        .RADR1(ADDRA1),
        .RADR2(ADDRA2),
        .RADR3(ADDRA3),
        .RADR4(ADDRA4),
        .WADR0(ADDRD0),
        .WADR1(ADDRD1),
        .WADR2(ADDRD2),
        .WADR3(ADDRD3),
        .WADR4(ADDRD4),
        .WE(WE));
  RAMD32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMA_D1
       (.CLK(WCLK),
        .I(DIA1),
        .O(DOA1),
        .RADR0(ADDRA0),
        .RADR1(ADDRA1),
        .RADR2(ADDRA2),
        .RADR3(ADDRA3),
        .RADR4(ADDRA4),
        .WADR0(ADDRD0),
        .WADR1(ADDRD1),
        .WADR2(ADDRD2),
        .WADR3(ADDRD3),
        .WADR4(ADDRD4),
        .WE(WE));
  RAMD32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMB
       (.CLK(WCLK),
        .I(DIB0),
        .O(DOB0),
        .RADR0(ADDRB0),
        .RADR1(ADDRB1),
        .RADR2(ADDRB2),
        .RADR3(ADDRB3),
        .RADR4(ADDRB4),
        .WADR0(ADDRD0),
        .WADR1(ADDRD1),
        .WADR2(ADDRD2),
        .WADR3(ADDRD3),
        .WADR4(ADDRD4),
        .WE(WE));
  RAMD32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMB_D1
       (.CLK(WCLK),
        .I(DIB1),
        .O(DOB1),
        .RADR0(ADDRB0),
        .RADR1(ADDRB1),
        .RADR2(ADDRB2),
        .RADR3(ADDRB3),
        .RADR4(ADDRB4),
        .WADR0(ADDRD0),
        .WADR1(ADDRD1),
        .WADR2(ADDRD2),
        .WADR3(ADDRD3),
        .WADR4(ADDRD4),
        .WE(WE));
  RAMD32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMC
       (.CLK(WCLK),
        .I(DIC0),
        .O(DOC0),
        .RADR0(ADDRC0),
        .RADR1(ADDRC1),
        .RADR2(ADDRC2),
        .RADR3(ADDRC3),
        .RADR4(ADDRC4),
        .WADR0(ADDRD0),
        .WADR1(ADDRD1),
        .WADR2(ADDRD2),
        .WADR3(ADDRD3),
        .WADR4(ADDRD4),
        .WE(WE));
  RAMD32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMC_D1
       (.CLK(WCLK),
        .I(DIC1),
        .O(DOC1),
        .RADR0(ADDRC0),
        .RADR1(ADDRC1),
        .RADR2(ADDRC2),
        .RADR3(ADDRC3),
        .RADR4(ADDRC4),
        .WADR0(ADDRD0),
        .WADR1(ADDRD1),
        .WADR2(ADDRD2),
        .WADR3(ADDRD3),
        .WADR4(ADDRD4),
        .WE(WE));
  RAMS32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMD
       (.ADR0(ADDRD0),
        .ADR1(ADDRD1),
        .ADR2(ADDRD2),
        .ADR3(ADDRD3),
        .ADR4(ADDRD4),
        .CLK(WCLK),
        .I(DID0),
        .O(DOD0),
        .WE(WE));
  RAMS32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMD_D1
       (.ADR0(ADDRD0),
        .ADR1(ADDRD1),
        .ADR2(ADDRD2),
        .ADR3(ADDRD3),
        .ADR4(ADDRD4),
        .CLK(WCLK),
        .I(DID1),
        .O(DOD1),
        .WE(WE));
endmodule

module RAM32M_HD599
   (DOA,
    DOB,
    DOC,
    DOD,
    ADDRA,
    ADDRB,
    ADDRC,
    ADDRD,
    DIA,
    DIB,
    DIC,
    DID,
    WCLK,
    WE);
  output [1:0]DOA;
  output [1:0]DOB;
  output [1:0]DOC;
  output [1:0]DOD;
  input [4:0]ADDRA;
  input [4:0]ADDRB;
  input [4:0]ADDRC;
  input [4:0]ADDRD;
  input [1:0]DIA;
  input [1:0]DIB;
  input [1:0]DIC;
  input [1:0]DID;
  input WCLK;
  input WE;

  wire ADDRA0;
  wire ADDRA1;
  wire ADDRA2;
  wire ADDRA3;
  wire ADDRA4;
  wire ADDRB0;
  wire ADDRB1;
  wire ADDRB2;
  wire ADDRB3;
  wire ADDRB4;
  wire ADDRC0;
  wire ADDRC1;
  wire ADDRC2;
  wire ADDRC3;
  wire ADDRC4;
  wire ADDRD0;
  wire ADDRD1;
  wire ADDRD2;
  wire ADDRD3;
  wire ADDRD4;
  wire DIA0;
  wire DIA1;
  wire DIB0;
  wire DIB1;
  wire DIC0;
  wire DIC1;
  wire DID0;
  wire DID1;
  wire DOA0;
  wire DOA1;
  wire DOB0;
  wire DOB1;
  wire DOC0;
  wire DOC1;
  wire DOD0;
  wire DOD1;
  wire WCLK;
  wire WE;

  assign ADDRA0 = ADDRA[0];
  assign ADDRA1 = ADDRA[1];
  assign ADDRA2 = ADDRA[2];
  assign ADDRA3 = ADDRA[3];
  assign ADDRA4 = ADDRA[4];
  assign ADDRB0 = ADDRB[0];
  assign ADDRB1 = ADDRB[1];
  assign ADDRB2 = ADDRB[2];
  assign ADDRB3 = ADDRB[3];
  assign ADDRB4 = ADDRB[4];
  assign ADDRC0 = ADDRC[0];
  assign ADDRC1 = ADDRC[1];
  assign ADDRC2 = ADDRC[2];
  assign ADDRC3 = ADDRC[3];
  assign ADDRC4 = ADDRC[4];
  assign ADDRD0 = ADDRD[0];
  assign ADDRD1 = ADDRD[1];
  assign ADDRD2 = ADDRD[2];
  assign ADDRD3 = ADDRD[3];
  assign ADDRD4 = ADDRD[4];
  assign DIA0 = DIA[0];
  assign DIA1 = DIA[1];
  assign DIB0 = DIB[0];
  assign DIB1 = DIB[1];
  assign DIC0 = DIC[0];
  assign DIC1 = DIC[1];
  assign DID0 = DID[0];
  assign DID1 = DID[1];
  assign DOA[1] = DOA1;
  assign DOA[0] = DOA0;
  assign DOB[1] = DOB1;
  assign DOB[0] = DOB0;
  assign DOC[1] = DOC1;
  assign DOC[0] = DOC0;
  assign DOD[1] = DOD1;
  assign DOD[0] = DOD0;
  RAMD32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMA
       (.CLK(WCLK),
        .I(DIA0),
        .O(DOA0),
        .RADR0(ADDRA0),
        .RADR1(ADDRA1),
        .RADR2(ADDRA2),
        .RADR3(ADDRA3),
        .RADR4(ADDRA4),
        .WADR0(ADDRD0),
        .WADR1(ADDRD1),
        .WADR2(ADDRD2),
        .WADR3(ADDRD3),
        .WADR4(ADDRD4),
        .WE(WE));
  RAMD32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMA_D1
       (.CLK(WCLK),
        .I(DIA1),
        .O(DOA1),
        .RADR0(ADDRA0),
        .RADR1(ADDRA1),
        .RADR2(ADDRA2),
        .RADR3(ADDRA3),
        .RADR4(ADDRA4),
        .WADR0(ADDRD0),
        .WADR1(ADDRD1),
        .WADR2(ADDRD2),
        .WADR3(ADDRD3),
        .WADR4(ADDRD4),
        .WE(WE));
  RAMD32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMB
       (.CLK(WCLK),
        .I(DIB0),
        .O(DOB0),
        .RADR0(ADDRB0),
        .RADR1(ADDRB1),
        .RADR2(ADDRB2),
        .RADR3(ADDRB3),
        .RADR4(ADDRB4),
        .WADR0(ADDRD0),
        .WADR1(ADDRD1),
        .WADR2(ADDRD2),
        .WADR3(ADDRD3),
        .WADR4(ADDRD4),
        .WE(WE));
  RAMD32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMB_D1
       (.CLK(WCLK),
        .I(DIB1),
        .O(DOB1),
        .RADR0(ADDRB0),
        .RADR1(ADDRB1),
        .RADR2(ADDRB2),
        .RADR3(ADDRB3),
        .RADR4(ADDRB4),
        .WADR0(ADDRD0),
        .WADR1(ADDRD1),
        .WADR2(ADDRD2),
        .WADR3(ADDRD3),
        .WADR4(ADDRD4),
        .WE(WE));
  RAMD32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMC
       (.CLK(WCLK),
        .I(DIC0),
        .O(DOC0),
        .RADR0(ADDRC0),
        .RADR1(ADDRC1),
        .RADR2(ADDRC2),
        .RADR3(ADDRC3),
        .RADR4(ADDRC4),
        .WADR0(ADDRD0),
        .WADR1(ADDRD1),
        .WADR2(ADDRD2),
        .WADR3(ADDRD3),
        .WADR4(ADDRD4),
        .WE(WE));
  RAMD32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMC_D1
       (.CLK(WCLK),
        .I(DIC1),
        .O(DOC1),
        .RADR0(ADDRC0),
        .RADR1(ADDRC1),
        .RADR2(ADDRC2),
        .RADR3(ADDRC3),
        .RADR4(ADDRC4),
        .WADR0(ADDRD0),
        .WADR1(ADDRD1),
        .WADR2(ADDRD2),
        .WADR3(ADDRD3),
        .WADR4(ADDRD4),
        .WE(WE));
  RAMS32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMD
       (.ADR0(ADDRD0),
        .ADR1(ADDRD1),
        .ADR2(ADDRD2),
        .ADR3(ADDRD3),
        .ADR4(ADDRD4),
        .CLK(WCLK),
        .I(DID0),
        .O(DOD0),
        .WE(WE));
  RAMS32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMD_D1
       (.ADR0(ADDRD0),
        .ADR1(ADDRD1),
        .ADR2(ADDRD2),
        .ADR3(ADDRD3),
        .ADR4(ADDRD4),
        .CLK(WCLK),
        .I(DID1),
        .O(DOD1),
        .WE(WE));
endmodule

module RAM32M_HD600
   (DOA,
    DOB,
    DOC,
    DOD,
    ADDRA,
    ADDRB,
    ADDRC,
    ADDRD,
    DIA,
    DIB,
    DIC,
    DID,
    WCLK,
    WE);
  output [1:0]DOA;
  output [1:0]DOB;
  output [1:0]DOC;
  output [1:0]DOD;
  input [4:0]ADDRA;
  input [4:0]ADDRB;
  input [4:0]ADDRC;
  input [4:0]ADDRD;
  input [1:0]DIA;
  input [1:0]DIB;
  input [1:0]DIC;
  input [1:0]DID;
  input WCLK;
  input WE;

  wire ADDRA0;
  wire ADDRA1;
  wire ADDRA2;
  wire ADDRA3;
  wire ADDRA4;
  wire ADDRB0;
  wire ADDRB1;
  wire ADDRB2;
  wire ADDRB3;
  wire ADDRB4;
  wire ADDRC0;
  wire ADDRC1;
  wire ADDRC2;
  wire ADDRC3;
  wire ADDRC4;
  wire ADDRD0;
  wire ADDRD1;
  wire ADDRD2;
  wire ADDRD3;
  wire ADDRD4;
  wire DIA0;
  wire DIA1;
  wire DIB0;
  wire DIB1;
  wire DIC0;
  wire DIC1;
  wire DID0;
  wire DID1;
  wire DOA0;
  wire DOA1;
  wire DOB0;
  wire DOB1;
  wire DOC0;
  wire DOC1;
  wire DOD0;
  wire DOD1;
  wire WCLK;
  wire WE;

  assign ADDRA0 = ADDRA[0];
  assign ADDRA1 = ADDRA[1];
  assign ADDRA2 = ADDRA[2];
  assign ADDRA3 = ADDRA[3];
  assign ADDRA4 = ADDRA[4];
  assign ADDRB0 = ADDRB[0];
  assign ADDRB1 = ADDRB[1];
  assign ADDRB2 = ADDRB[2];
  assign ADDRB3 = ADDRB[3];
  assign ADDRB4 = ADDRB[4];
  assign ADDRC0 = ADDRC[0];
  assign ADDRC1 = ADDRC[1];
  assign ADDRC2 = ADDRC[2];
  assign ADDRC3 = ADDRC[3];
  assign ADDRC4 = ADDRC[4];
  assign ADDRD0 = ADDRD[0];
  assign ADDRD1 = ADDRD[1];
  assign ADDRD2 = ADDRD[2];
  assign ADDRD3 = ADDRD[3];
  assign ADDRD4 = ADDRD[4];
  assign DIA0 = DIA[0];
  assign DIA1 = DIA[1];
  assign DIB0 = DIB[0];
  assign DIB1 = DIB[1];
  assign DIC0 = DIC[0];
  assign DIC1 = DIC[1];
  assign DID0 = DID[0];
  assign DID1 = DID[1];
  assign DOA[1] = DOA1;
  assign DOA[0] = DOA0;
  assign DOB[1] = DOB1;
  assign DOB[0] = DOB0;
  assign DOC[1] = DOC1;
  assign DOC[0] = DOC0;
  assign DOD[1] = DOD1;
  assign DOD[0] = DOD0;
  RAMD32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMA
       (.CLK(WCLK),
        .I(DIA0),
        .O(DOA0),
        .RADR0(ADDRA0),
        .RADR1(ADDRA1),
        .RADR2(ADDRA2),
        .RADR3(ADDRA3),
        .RADR4(ADDRA4),
        .WADR0(ADDRD0),
        .WADR1(ADDRD1),
        .WADR2(ADDRD2),
        .WADR3(ADDRD3),
        .WADR4(ADDRD4),
        .WE(WE));
  RAMD32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMA_D1
       (.CLK(WCLK),
        .I(DIA1),
        .O(DOA1),
        .RADR0(ADDRA0),
        .RADR1(ADDRA1),
        .RADR2(ADDRA2),
        .RADR3(ADDRA3),
        .RADR4(ADDRA4),
        .WADR0(ADDRD0),
        .WADR1(ADDRD1),
        .WADR2(ADDRD2),
        .WADR3(ADDRD3),
        .WADR4(ADDRD4),
        .WE(WE));
  RAMD32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMB
       (.CLK(WCLK),
        .I(DIB0),
        .O(DOB0),
        .RADR0(ADDRB0),
        .RADR1(ADDRB1),
        .RADR2(ADDRB2),
        .RADR3(ADDRB3),
        .RADR4(ADDRB4),
        .WADR0(ADDRD0),
        .WADR1(ADDRD1),
        .WADR2(ADDRD2),
        .WADR3(ADDRD3),
        .WADR4(ADDRD4),
        .WE(WE));
  RAMD32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMB_D1
       (.CLK(WCLK),
        .I(DIB1),
        .O(DOB1),
        .RADR0(ADDRB0),
        .RADR1(ADDRB1),
        .RADR2(ADDRB2),
        .RADR3(ADDRB3),
        .RADR4(ADDRB4),
        .WADR0(ADDRD0),
        .WADR1(ADDRD1),
        .WADR2(ADDRD2),
        .WADR3(ADDRD3),
        .WADR4(ADDRD4),
        .WE(WE));
  RAMD32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMC
       (.CLK(WCLK),
        .I(DIC0),
        .O(DOC0),
        .RADR0(ADDRC0),
        .RADR1(ADDRC1),
        .RADR2(ADDRC2),
        .RADR3(ADDRC3),
        .RADR4(ADDRC4),
        .WADR0(ADDRD0),
        .WADR1(ADDRD1),
        .WADR2(ADDRD2),
        .WADR3(ADDRD3),
        .WADR4(ADDRD4),
        .WE(WE));
  RAMD32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMC_D1
       (.CLK(WCLK),
        .I(DIC1),
        .O(DOC1),
        .RADR0(ADDRC0),
        .RADR1(ADDRC1),
        .RADR2(ADDRC2),
        .RADR3(ADDRC3),
        .RADR4(ADDRC4),
        .WADR0(ADDRD0),
        .WADR1(ADDRD1),
        .WADR2(ADDRD2),
        .WADR3(ADDRD3),
        .WADR4(ADDRD4),
        .WE(WE));
  RAMS32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMD
       (.ADR0(ADDRD0),
        .ADR1(ADDRD1),
        .ADR2(ADDRD2),
        .ADR3(ADDRD3),
        .ADR4(ADDRD4),
        .CLK(WCLK),
        .I(DID0),
        .O(DOD0),
        .WE(WE));
  RAMS32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMD_D1
       (.ADR0(ADDRD0),
        .ADR1(ADDRD1),
        .ADR2(ADDRD2),
        .ADR3(ADDRD3),
        .ADR4(ADDRD4),
        .CLK(WCLK),
        .I(DID1),
        .O(DOD1),
        .WE(WE));
endmodule

module RAM32M_HD601
   (DOA,
    DOB,
    DOC,
    DOD,
    ADDRA,
    ADDRB,
    ADDRC,
    ADDRD,
    DIA,
    DIB,
    DIC,
    DID,
    WCLK,
    WE);
  output [1:0]DOA;
  output [1:0]DOB;
  output [1:0]DOC;
  output [1:0]DOD;
  input [4:0]ADDRA;
  input [4:0]ADDRB;
  input [4:0]ADDRC;
  input [4:0]ADDRD;
  input [1:0]DIA;
  input [1:0]DIB;
  input [1:0]DIC;
  input [1:0]DID;
  input WCLK;
  input WE;

  wire ADDRA0;
  wire ADDRA1;
  wire ADDRA2;
  wire ADDRA3;
  wire ADDRA4;
  wire ADDRB0;
  wire ADDRB1;
  wire ADDRB2;
  wire ADDRB3;
  wire ADDRB4;
  wire ADDRC0;
  wire ADDRC1;
  wire ADDRC2;
  wire ADDRC3;
  wire ADDRC4;
  wire ADDRD0;
  wire ADDRD1;
  wire ADDRD2;
  wire ADDRD3;
  wire ADDRD4;
  wire DIA0;
  wire DIA1;
  wire DIB0;
  wire DIB1;
  wire DIC0;
  wire DIC1;
  wire DID0;
  wire DID1;
  wire DOA0;
  wire DOA1;
  wire DOB0;
  wire DOB1;
  wire DOC0;
  wire DOC1;
  wire DOD0;
  wire DOD1;
  wire WCLK;
  wire WE;

  assign ADDRA0 = ADDRA[0];
  assign ADDRA1 = ADDRA[1];
  assign ADDRA2 = ADDRA[2];
  assign ADDRA3 = ADDRA[3];
  assign ADDRA4 = ADDRA[4];
  assign ADDRB0 = ADDRB[0];
  assign ADDRB1 = ADDRB[1];
  assign ADDRB2 = ADDRB[2];
  assign ADDRB3 = ADDRB[3];
  assign ADDRB4 = ADDRB[4];
  assign ADDRC0 = ADDRC[0];
  assign ADDRC1 = ADDRC[1];
  assign ADDRC2 = ADDRC[2];
  assign ADDRC3 = ADDRC[3];
  assign ADDRC4 = ADDRC[4];
  assign ADDRD0 = ADDRD[0];
  assign ADDRD1 = ADDRD[1];
  assign ADDRD2 = ADDRD[2];
  assign ADDRD3 = ADDRD[3];
  assign ADDRD4 = ADDRD[4];
  assign DIA0 = DIA[0];
  assign DIA1 = DIA[1];
  assign DIB0 = DIB[0];
  assign DIB1 = DIB[1];
  assign DIC0 = DIC[0];
  assign DIC1 = DIC[1];
  assign DID0 = DID[0];
  assign DID1 = DID[1];
  assign DOA[1] = DOA1;
  assign DOA[0] = DOA0;
  assign DOB[1] = DOB1;
  assign DOB[0] = DOB0;
  assign DOC[1] = DOC1;
  assign DOC[0] = DOC0;
  assign DOD[1] = DOD1;
  assign DOD[0] = DOD0;
  RAMD32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMA
       (.CLK(WCLK),
        .I(DIA0),
        .O(DOA0),
        .RADR0(ADDRA0),
        .RADR1(ADDRA1),
        .RADR2(ADDRA2),
        .RADR3(ADDRA3),
        .RADR4(ADDRA4),
        .WADR0(ADDRD0),
        .WADR1(ADDRD1),
        .WADR2(ADDRD2),
        .WADR3(ADDRD3),
        .WADR4(ADDRD4),
        .WE(WE));
  RAMD32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMA_D1
       (.CLK(WCLK),
        .I(DIA1),
        .O(DOA1),
        .RADR0(ADDRA0),
        .RADR1(ADDRA1),
        .RADR2(ADDRA2),
        .RADR3(ADDRA3),
        .RADR4(ADDRA4),
        .WADR0(ADDRD0),
        .WADR1(ADDRD1),
        .WADR2(ADDRD2),
        .WADR3(ADDRD3),
        .WADR4(ADDRD4),
        .WE(WE));
  RAMD32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMB
       (.CLK(WCLK),
        .I(DIB0),
        .O(DOB0),
        .RADR0(ADDRB0),
        .RADR1(ADDRB1),
        .RADR2(ADDRB2),
        .RADR3(ADDRB3),
        .RADR4(ADDRB4),
        .WADR0(ADDRD0),
        .WADR1(ADDRD1),
        .WADR2(ADDRD2),
        .WADR3(ADDRD3),
        .WADR4(ADDRD4),
        .WE(WE));
  RAMD32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMB_D1
       (.CLK(WCLK),
        .I(DIB1),
        .O(DOB1),
        .RADR0(ADDRB0),
        .RADR1(ADDRB1),
        .RADR2(ADDRB2),
        .RADR3(ADDRB3),
        .RADR4(ADDRB4),
        .WADR0(ADDRD0),
        .WADR1(ADDRD1),
        .WADR2(ADDRD2),
        .WADR3(ADDRD3),
        .WADR4(ADDRD4),
        .WE(WE));
  RAMD32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMC
       (.CLK(WCLK),
        .I(DIC0),
        .O(DOC0),
        .RADR0(ADDRC0),
        .RADR1(ADDRC1),
        .RADR2(ADDRC2),
        .RADR3(ADDRC3),
        .RADR4(ADDRC4),
        .WADR0(ADDRD0),
        .WADR1(ADDRD1),
        .WADR2(ADDRD2),
        .WADR3(ADDRD3),
        .WADR4(ADDRD4),
        .WE(WE));
  RAMD32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMC_D1
       (.CLK(WCLK),
        .I(DIC1),
        .O(DOC1),
        .RADR0(ADDRC0),
        .RADR1(ADDRC1),
        .RADR2(ADDRC2),
        .RADR3(ADDRC3),
        .RADR4(ADDRC4),
        .WADR0(ADDRD0),
        .WADR1(ADDRD1),
        .WADR2(ADDRD2),
        .WADR3(ADDRD3),
        .WADR4(ADDRD4),
        .WE(WE));
  RAMS32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMD
       (.ADR0(ADDRD0),
        .ADR1(ADDRD1),
        .ADR2(ADDRD2),
        .ADR3(ADDRD3),
        .ADR4(ADDRD4),
        .CLK(WCLK),
        .I(DID0),
        .O(DOD0),
        .WE(WE));
  RAMS32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMD_D1
       (.ADR0(ADDRD0),
        .ADR1(ADDRD1),
        .ADR2(ADDRD2),
        .ADR3(ADDRD3),
        .ADR4(ADDRD4),
        .CLK(WCLK),
        .I(DID1),
        .O(DOD1),
        .WE(WE));
endmodule

module RAM32M_HD602
   (DOA,
    DOB,
    DOC,
    DOD,
    ADDRA,
    ADDRB,
    ADDRC,
    ADDRD,
    DIA,
    DIB,
    DIC,
    DID,
    WCLK,
    WE);
  output [1:0]DOA;
  output [1:0]DOB;
  output [1:0]DOC;
  output [1:0]DOD;
  input [4:0]ADDRA;
  input [4:0]ADDRB;
  input [4:0]ADDRC;
  input [4:0]ADDRD;
  input [1:0]DIA;
  input [1:0]DIB;
  input [1:0]DIC;
  input [1:0]DID;
  input WCLK;
  input WE;

  wire ADDRA0;
  wire ADDRA1;
  wire ADDRA2;
  wire ADDRA3;
  wire ADDRA4;
  wire ADDRB0;
  wire ADDRB1;
  wire ADDRB2;
  wire ADDRB3;
  wire ADDRB4;
  wire ADDRC0;
  wire ADDRC1;
  wire ADDRC2;
  wire ADDRC3;
  wire ADDRC4;
  wire ADDRD0;
  wire ADDRD1;
  wire ADDRD2;
  wire ADDRD3;
  wire ADDRD4;
  wire DIA0;
  wire DIA1;
  wire DIB0;
  wire DIB1;
  wire DIC0;
  wire DIC1;
  wire DID0;
  wire DID1;
  wire DOA0;
  wire DOA1;
  wire DOB0;
  wire DOB1;
  wire DOC0;
  wire DOC1;
  wire DOD0;
  wire DOD1;
  wire WCLK;
  wire WE;

  assign ADDRA0 = ADDRA[0];
  assign ADDRA1 = ADDRA[1];
  assign ADDRA2 = ADDRA[2];
  assign ADDRA3 = ADDRA[3];
  assign ADDRA4 = ADDRA[4];
  assign ADDRB0 = ADDRB[0];
  assign ADDRB1 = ADDRB[1];
  assign ADDRB2 = ADDRB[2];
  assign ADDRB3 = ADDRB[3];
  assign ADDRB4 = ADDRB[4];
  assign ADDRC0 = ADDRC[0];
  assign ADDRC1 = ADDRC[1];
  assign ADDRC2 = ADDRC[2];
  assign ADDRC3 = ADDRC[3];
  assign ADDRC4 = ADDRC[4];
  assign ADDRD0 = ADDRD[0];
  assign ADDRD1 = ADDRD[1];
  assign ADDRD2 = ADDRD[2];
  assign ADDRD3 = ADDRD[3];
  assign ADDRD4 = ADDRD[4];
  assign DIA0 = DIA[0];
  assign DIA1 = DIA[1];
  assign DIB0 = DIB[0];
  assign DIB1 = DIB[1];
  assign DIC0 = DIC[0];
  assign DIC1 = DIC[1];
  assign DID0 = DID[0];
  assign DID1 = DID[1];
  assign DOA[1] = DOA1;
  assign DOA[0] = DOA0;
  assign DOB[1] = DOB1;
  assign DOB[0] = DOB0;
  assign DOC[1] = DOC1;
  assign DOC[0] = DOC0;
  assign DOD[1] = DOD1;
  assign DOD[0] = DOD0;
  RAMD32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMA
       (.CLK(WCLK),
        .I(DIA0),
        .O(DOA0),
        .RADR0(ADDRA0),
        .RADR1(ADDRA1),
        .RADR2(ADDRA2),
        .RADR3(ADDRA3),
        .RADR4(ADDRA4),
        .WADR0(ADDRD0),
        .WADR1(ADDRD1),
        .WADR2(ADDRD2),
        .WADR3(ADDRD3),
        .WADR4(ADDRD4),
        .WE(WE));
  RAMD32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMA_D1
       (.CLK(WCLK),
        .I(DIA1),
        .O(DOA1),
        .RADR0(ADDRA0),
        .RADR1(ADDRA1),
        .RADR2(ADDRA2),
        .RADR3(ADDRA3),
        .RADR4(ADDRA4),
        .WADR0(ADDRD0),
        .WADR1(ADDRD1),
        .WADR2(ADDRD2),
        .WADR3(ADDRD3),
        .WADR4(ADDRD4),
        .WE(WE));
  RAMD32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMB
       (.CLK(WCLK),
        .I(DIB0),
        .O(DOB0),
        .RADR0(ADDRB0),
        .RADR1(ADDRB1),
        .RADR2(ADDRB2),
        .RADR3(ADDRB3),
        .RADR4(ADDRB4),
        .WADR0(ADDRD0),
        .WADR1(ADDRD1),
        .WADR2(ADDRD2),
        .WADR3(ADDRD3),
        .WADR4(ADDRD4),
        .WE(WE));
  RAMD32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMB_D1
       (.CLK(WCLK),
        .I(DIB1),
        .O(DOB1),
        .RADR0(ADDRB0),
        .RADR1(ADDRB1),
        .RADR2(ADDRB2),
        .RADR3(ADDRB3),
        .RADR4(ADDRB4),
        .WADR0(ADDRD0),
        .WADR1(ADDRD1),
        .WADR2(ADDRD2),
        .WADR3(ADDRD3),
        .WADR4(ADDRD4),
        .WE(WE));
  RAMD32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMC
       (.CLK(WCLK),
        .I(DIC0),
        .O(DOC0),
        .RADR0(ADDRC0),
        .RADR1(ADDRC1),
        .RADR2(ADDRC2),
        .RADR3(ADDRC3),
        .RADR4(ADDRC4),
        .WADR0(ADDRD0),
        .WADR1(ADDRD1),
        .WADR2(ADDRD2),
        .WADR3(ADDRD3),
        .WADR4(ADDRD4),
        .WE(WE));
  RAMD32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMC_D1
       (.CLK(WCLK),
        .I(DIC1),
        .O(DOC1),
        .RADR0(ADDRC0),
        .RADR1(ADDRC1),
        .RADR2(ADDRC2),
        .RADR3(ADDRC3),
        .RADR4(ADDRC4),
        .WADR0(ADDRD0),
        .WADR1(ADDRD1),
        .WADR2(ADDRD2),
        .WADR3(ADDRD3),
        .WADR4(ADDRD4),
        .WE(WE));
  RAMS32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMD
       (.ADR0(ADDRD0),
        .ADR1(ADDRD1),
        .ADR2(ADDRD2),
        .ADR3(ADDRD3),
        .ADR4(ADDRD4),
        .CLK(WCLK),
        .I(DID0),
        .O(DOD0),
        .WE(WE));
  RAMS32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMD_D1
       (.ADR0(ADDRD0),
        .ADR1(ADDRD1),
        .ADR2(ADDRD2),
        .ADR3(ADDRD3),
        .ADR4(ADDRD4),
        .CLK(WCLK),
        .I(DID1),
        .O(DOD1),
        .WE(WE));
endmodule

module RAM32M_HD603
   (DOA,
    DOB,
    DOC,
    DOD,
    ADDRA,
    ADDRB,
    ADDRC,
    ADDRD,
    DIA,
    DIB,
    DIC,
    DID,
    WCLK,
    WE);
  output [1:0]DOA;
  output [1:0]DOB;
  output [1:0]DOC;
  output [1:0]DOD;
  input [4:0]ADDRA;
  input [4:0]ADDRB;
  input [4:0]ADDRC;
  input [4:0]ADDRD;
  input [1:0]DIA;
  input [1:0]DIB;
  input [1:0]DIC;
  input [1:0]DID;
  input WCLK;
  input WE;

  wire ADDRA0;
  wire ADDRA1;
  wire ADDRA2;
  wire ADDRA3;
  wire ADDRA4;
  wire ADDRB0;
  wire ADDRB1;
  wire ADDRB2;
  wire ADDRB3;
  wire ADDRB4;
  wire ADDRC0;
  wire ADDRC1;
  wire ADDRC2;
  wire ADDRC3;
  wire ADDRC4;
  wire ADDRD0;
  wire ADDRD1;
  wire ADDRD2;
  wire ADDRD3;
  wire ADDRD4;
  wire DIA0;
  wire DIA1;
  wire DIB0;
  wire DIB1;
  wire DIC0;
  wire DIC1;
  wire DID0;
  wire DID1;
  wire DOA0;
  wire DOA1;
  wire DOB0;
  wire DOB1;
  wire DOC0;
  wire DOC1;
  wire DOD0;
  wire DOD1;
  wire WCLK;
  wire WE;

  assign ADDRA0 = ADDRA[0];
  assign ADDRA1 = ADDRA[1];
  assign ADDRA2 = ADDRA[2];
  assign ADDRA3 = ADDRA[3];
  assign ADDRA4 = ADDRA[4];
  assign ADDRB0 = ADDRB[0];
  assign ADDRB1 = ADDRB[1];
  assign ADDRB2 = ADDRB[2];
  assign ADDRB3 = ADDRB[3];
  assign ADDRB4 = ADDRB[4];
  assign ADDRC0 = ADDRC[0];
  assign ADDRC1 = ADDRC[1];
  assign ADDRC2 = ADDRC[2];
  assign ADDRC3 = ADDRC[3];
  assign ADDRC4 = ADDRC[4];
  assign ADDRD0 = ADDRD[0];
  assign ADDRD1 = ADDRD[1];
  assign ADDRD2 = ADDRD[2];
  assign ADDRD3 = ADDRD[3];
  assign ADDRD4 = ADDRD[4];
  assign DIA0 = DIA[0];
  assign DIA1 = DIA[1];
  assign DIB0 = DIB[0];
  assign DIB1 = DIB[1];
  assign DIC0 = DIC[0];
  assign DIC1 = DIC[1];
  assign DID0 = DID[0];
  assign DID1 = DID[1];
  assign DOA[1] = DOA1;
  assign DOA[0] = DOA0;
  assign DOB[1] = DOB1;
  assign DOB[0] = DOB0;
  assign DOC[1] = DOC1;
  assign DOC[0] = DOC0;
  assign DOD[1] = DOD1;
  assign DOD[0] = DOD0;
  RAMD32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMA
       (.CLK(WCLK),
        .I(DIA0),
        .O(DOA0),
        .RADR0(ADDRA0),
        .RADR1(ADDRA1),
        .RADR2(ADDRA2),
        .RADR3(ADDRA3),
        .RADR4(ADDRA4),
        .WADR0(ADDRD0),
        .WADR1(ADDRD1),
        .WADR2(ADDRD2),
        .WADR3(ADDRD3),
        .WADR4(ADDRD4),
        .WE(WE));
  RAMD32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMA_D1
       (.CLK(WCLK),
        .I(DIA1),
        .O(DOA1),
        .RADR0(ADDRA0),
        .RADR1(ADDRA1),
        .RADR2(ADDRA2),
        .RADR3(ADDRA3),
        .RADR4(ADDRA4),
        .WADR0(ADDRD0),
        .WADR1(ADDRD1),
        .WADR2(ADDRD2),
        .WADR3(ADDRD3),
        .WADR4(ADDRD4),
        .WE(WE));
  RAMD32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMB
       (.CLK(WCLK),
        .I(DIB0),
        .O(DOB0),
        .RADR0(ADDRB0),
        .RADR1(ADDRB1),
        .RADR2(ADDRB2),
        .RADR3(ADDRB3),
        .RADR4(ADDRB4),
        .WADR0(ADDRD0),
        .WADR1(ADDRD1),
        .WADR2(ADDRD2),
        .WADR3(ADDRD3),
        .WADR4(ADDRD4),
        .WE(WE));
  RAMD32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMB_D1
       (.CLK(WCLK),
        .I(DIB1),
        .O(DOB1),
        .RADR0(ADDRB0),
        .RADR1(ADDRB1),
        .RADR2(ADDRB2),
        .RADR3(ADDRB3),
        .RADR4(ADDRB4),
        .WADR0(ADDRD0),
        .WADR1(ADDRD1),
        .WADR2(ADDRD2),
        .WADR3(ADDRD3),
        .WADR4(ADDRD4),
        .WE(WE));
  RAMD32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMC
       (.CLK(WCLK),
        .I(DIC0),
        .O(DOC0),
        .RADR0(ADDRC0),
        .RADR1(ADDRC1),
        .RADR2(ADDRC2),
        .RADR3(ADDRC3),
        .RADR4(ADDRC4),
        .WADR0(ADDRD0),
        .WADR1(ADDRD1),
        .WADR2(ADDRD2),
        .WADR3(ADDRD3),
        .WADR4(ADDRD4),
        .WE(WE));
  RAMD32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMC_D1
       (.CLK(WCLK),
        .I(DIC1),
        .O(DOC1),
        .RADR0(ADDRC0),
        .RADR1(ADDRC1),
        .RADR2(ADDRC2),
        .RADR3(ADDRC3),
        .RADR4(ADDRC4),
        .WADR0(ADDRD0),
        .WADR1(ADDRD1),
        .WADR2(ADDRD2),
        .WADR3(ADDRD3),
        .WADR4(ADDRD4),
        .WE(WE));
  RAMS32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMD
       (.ADR0(ADDRD0),
        .ADR1(ADDRD1),
        .ADR2(ADDRD2),
        .ADR3(ADDRD3),
        .ADR4(ADDRD4),
        .CLK(WCLK),
        .I(DID0),
        .O(DOD0),
        .WE(WE));
  RAMS32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMD_D1
       (.ADR0(ADDRD0),
        .ADR1(ADDRD1),
        .ADR2(ADDRD2),
        .ADR3(ADDRD3),
        .ADR4(ADDRD4),
        .CLK(WCLK),
        .I(DID1),
        .O(DOD1),
        .WE(WE));
endmodule

module RAM32M_HD604
   (DOA,
    DOB,
    DOC,
    DOD,
    ADDRA,
    ADDRB,
    ADDRC,
    ADDRD,
    DIA,
    DIB,
    DIC,
    DID,
    WCLK,
    WE);
  output [1:0]DOA;
  output [1:0]DOB;
  output [1:0]DOC;
  output [1:0]DOD;
  input [4:0]ADDRA;
  input [4:0]ADDRB;
  input [4:0]ADDRC;
  input [4:0]ADDRD;
  input [1:0]DIA;
  input [1:0]DIB;
  input [1:0]DIC;
  input [1:0]DID;
  input WCLK;
  input WE;

  wire ADDRA0;
  wire ADDRA1;
  wire ADDRA2;
  wire ADDRA3;
  wire ADDRA4;
  wire ADDRB0;
  wire ADDRB1;
  wire ADDRB2;
  wire ADDRB3;
  wire ADDRB4;
  wire ADDRC0;
  wire ADDRC1;
  wire ADDRC2;
  wire ADDRC3;
  wire ADDRC4;
  wire ADDRD0;
  wire ADDRD1;
  wire ADDRD2;
  wire ADDRD3;
  wire ADDRD4;
  wire DIA0;
  wire DIA1;
  wire DIB0;
  wire DIB1;
  wire DIC0;
  wire DIC1;
  wire DID0;
  wire DID1;
  wire DOA0;
  wire DOA1;
  wire DOB0;
  wire DOB1;
  wire DOC0;
  wire DOC1;
  wire DOD0;
  wire DOD1;
  wire WCLK;
  wire WE;

  assign ADDRA0 = ADDRA[0];
  assign ADDRA1 = ADDRA[1];
  assign ADDRA2 = ADDRA[2];
  assign ADDRA3 = ADDRA[3];
  assign ADDRA4 = ADDRA[4];
  assign ADDRB0 = ADDRB[0];
  assign ADDRB1 = ADDRB[1];
  assign ADDRB2 = ADDRB[2];
  assign ADDRB3 = ADDRB[3];
  assign ADDRB4 = ADDRB[4];
  assign ADDRC0 = ADDRC[0];
  assign ADDRC1 = ADDRC[1];
  assign ADDRC2 = ADDRC[2];
  assign ADDRC3 = ADDRC[3];
  assign ADDRC4 = ADDRC[4];
  assign ADDRD0 = ADDRD[0];
  assign ADDRD1 = ADDRD[1];
  assign ADDRD2 = ADDRD[2];
  assign ADDRD3 = ADDRD[3];
  assign ADDRD4 = ADDRD[4];
  assign DIA0 = DIA[0];
  assign DIA1 = DIA[1];
  assign DIB0 = DIB[0];
  assign DIB1 = DIB[1];
  assign DIC0 = DIC[0];
  assign DIC1 = DIC[1];
  assign DID0 = DID[0];
  assign DID1 = DID[1];
  assign DOA[1] = DOA1;
  assign DOA[0] = DOA0;
  assign DOB[1] = DOB1;
  assign DOB[0] = DOB0;
  assign DOC[1] = DOC1;
  assign DOC[0] = DOC0;
  assign DOD[1] = DOD1;
  assign DOD[0] = DOD0;
  RAMD32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMA
       (.CLK(WCLK),
        .I(DIA0),
        .O(DOA0),
        .RADR0(ADDRA0),
        .RADR1(ADDRA1),
        .RADR2(ADDRA2),
        .RADR3(ADDRA3),
        .RADR4(ADDRA4),
        .WADR0(ADDRD0),
        .WADR1(ADDRD1),
        .WADR2(ADDRD2),
        .WADR3(ADDRD3),
        .WADR4(ADDRD4),
        .WE(WE));
  RAMD32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMA_D1
       (.CLK(WCLK),
        .I(DIA1),
        .O(DOA1),
        .RADR0(ADDRA0),
        .RADR1(ADDRA1),
        .RADR2(ADDRA2),
        .RADR3(ADDRA3),
        .RADR4(ADDRA4),
        .WADR0(ADDRD0),
        .WADR1(ADDRD1),
        .WADR2(ADDRD2),
        .WADR3(ADDRD3),
        .WADR4(ADDRD4),
        .WE(WE));
  RAMD32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMB
       (.CLK(WCLK),
        .I(DIB0),
        .O(DOB0),
        .RADR0(ADDRB0),
        .RADR1(ADDRB1),
        .RADR2(ADDRB2),
        .RADR3(ADDRB3),
        .RADR4(ADDRB4),
        .WADR0(ADDRD0),
        .WADR1(ADDRD1),
        .WADR2(ADDRD2),
        .WADR3(ADDRD3),
        .WADR4(ADDRD4),
        .WE(WE));
  RAMD32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMB_D1
       (.CLK(WCLK),
        .I(DIB1),
        .O(DOB1),
        .RADR0(ADDRB0),
        .RADR1(ADDRB1),
        .RADR2(ADDRB2),
        .RADR3(ADDRB3),
        .RADR4(ADDRB4),
        .WADR0(ADDRD0),
        .WADR1(ADDRD1),
        .WADR2(ADDRD2),
        .WADR3(ADDRD3),
        .WADR4(ADDRD4),
        .WE(WE));
  RAMD32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMC
       (.CLK(WCLK),
        .I(DIC0),
        .O(DOC0),
        .RADR0(ADDRC0),
        .RADR1(ADDRC1),
        .RADR2(ADDRC2),
        .RADR3(ADDRC3),
        .RADR4(ADDRC4),
        .WADR0(ADDRD0),
        .WADR1(ADDRD1),
        .WADR2(ADDRD2),
        .WADR3(ADDRD3),
        .WADR4(ADDRD4),
        .WE(WE));
  RAMD32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMC_D1
       (.CLK(WCLK),
        .I(DIC1),
        .O(DOC1),
        .RADR0(ADDRC0),
        .RADR1(ADDRC1),
        .RADR2(ADDRC2),
        .RADR3(ADDRC3),
        .RADR4(ADDRC4),
        .WADR0(ADDRD0),
        .WADR1(ADDRD1),
        .WADR2(ADDRD2),
        .WADR3(ADDRD3),
        .WADR4(ADDRD4),
        .WE(WE));
  RAMS32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMD
       (.ADR0(ADDRD0),
        .ADR1(ADDRD1),
        .ADR2(ADDRD2),
        .ADR3(ADDRD3),
        .ADR4(ADDRD4),
        .CLK(WCLK),
        .I(DID0),
        .O(DOD0),
        .WE(WE));
  RAMS32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMD_D1
       (.ADR0(ADDRD0),
        .ADR1(ADDRD1),
        .ADR2(ADDRD2),
        .ADR3(ADDRD3),
        .ADR4(ADDRD4),
        .CLK(WCLK),
        .I(DID1),
        .O(DOD1),
        .WE(WE));
endmodule

module RAM32M_HD605
   (DOA,
    DOB,
    DOC,
    DOD,
    ADDRA,
    ADDRB,
    ADDRC,
    ADDRD,
    DIA,
    DIB,
    DIC,
    DID,
    WCLK,
    WE);
  output [1:0]DOA;
  output [1:0]DOB;
  output [1:0]DOC;
  output [1:0]DOD;
  input [4:0]ADDRA;
  input [4:0]ADDRB;
  input [4:0]ADDRC;
  input [4:0]ADDRD;
  input [1:0]DIA;
  input [1:0]DIB;
  input [1:0]DIC;
  input [1:0]DID;
  input WCLK;
  input WE;

  wire ADDRA0;
  wire ADDRA1;
  wire ADDRA2;
  wire ADDRA3;
  wire ADDRA4;
  wire ADDRB0;
  wire ADDRB1;
  wire ADDRB2;
  wire ADDRB3;
  wire ADDRB4;
  wire ADDRC0;
  wire ADDRC1;
  wire ADDRC2;
  wire ADDRC3;
  wire ADDRC4;
  wire ADDRD0;
  wire ADDRD1;
  wire ADDRD2;
  wire ADDRD3;
  wire ADDRD4;
  wire DIA0;
  wire DIA1;
  wire DIB0;
  wire DIB1;
  wire DIC0;
  wire DIC1;
  wire DID0;
  wire DID1;
  wire DOA0;
  wire DOA1;
  wire DOB0;
  wire DOB1;
  wire DOC0;
  wire DOC1;
  wire DOD0;
  wire DOD1;
  wire WCLK;
  wire WE;

  assign ADDRA0 = ADDRA[0];
  assign ADDRA1 = ADDRA[1];
  assign ADDRA2 = ADDRA[2];
  assign ADDRA3 = ADDRA[3];
  assign ADDRA4 = ADDRA[4];
  assign ADDRB0 = ADDRB[0];
  assign ADDRB1 = ADDRB[1];
  assign ADDRB2 = ADDRB[2];
  assign ADDRB3 = ADDRB[3];
  assign ADDRB4 = ADDRB[4];
  assign ADDRC0 = ADDRC[0];
  assign ADDRC1 = ADDRC[1];
  assign ADDRC2 = ADDRC[2];
  assign ADDRC3 = ADDRC[3];
  assign ADDRC4 = ADDRC[4];
  assign ADDRD0 = ADDRD[0];
  assign ADDRD1 = ADDRD[1];
  assign ADDRD2 = ADDRD[2];
  assign ADDRD3 = ADDRD[3];
  assign ADDRD4 = ADDRD[4];
  assign DIA0 = DIA[0];
  assign DIA1 = DIA[1];
  assign DIB0 = DIB[0];
  assign DIB1 = DIB[1];
  assign DIC0 = DIC[0];
  assign DIC1 = DIC[1];
  assign DID0 = DID[0];
  assign DID1 = DID[1];
  assign DOA[1] = DOA1;
  assign DOA[0] = DOA0;
  assign DOB[1] = DOB1;
  assign DOB[0] = DOB0;
  assign DOC[1] = DOC1;
  assign DOC[0] = DOC0;
  assign DOD[1] = DOD1;
  assign DOD[0] = DOD0;
  RAMD32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMA
       (.CLK(WCLK),
        .I(DIA0),
        .O(DOA0),
        .RADR0(ADDRA0),
        .RADR1(ADDRA1),
        .RADR2(ADDRA2),
        .RADR3(ADDRA3),
        .RADR4(ADDRA4),
        .WADR0(ADDRD0),
        .WADR1(ADDRD1),
        .WADR2(ADDRD2),
        .WADR3(ADDRD3),
        .WADR4(ADDRD4),
        .WE(WE));
  RAMD32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMA_D1
       (.CLK(WCLK),
        .I(DIA1),
        .O(DOA1),
        .RADR0(ADDRA0),
        .RADR1(ADDRA1),
        .RADR2(ADDRA2),
        .RADR3(ADDRA3),
        .RADR4(ADDRA4),
        .WADR0(ADDRD0),
        .WADR1(ADDRD1),
        .WADR2(ADDRD2),
        .WADR3(ADDRD3),
        .WADR4(ADDRD4),
        .WE(WE));
  RAMD32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMB
       (.CLK(WCLK),
        .I(DIB0),
        .O(DOB0),
        .RADR0(ADDRB0),
        .RADR1(ADDRB1),
        .RADR2(ADDRB2),
        .RADR3(ADDRB3),
        .RADR4(ADDRB4),
        .WADR0(ADDRD0),
        .WADR1(ADDRD1),
        .WADR2(ADDRD2),
        .WADR3(ADDRD3),
        .WADR4(ADDRD4),
        .WE(WE));
  RAMD32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMB_D1
       (.CLK(WCLK),
        .I(DIB1),
        .O(DOB1),
        .RADR0(ADDRB0),
        .RADR1(ADDRB1),
        .RADR2(ADDRB2),
        .RADR3(ADDRB3),
        .RADR4(ADDRB4),
        .WADR0(ADDRD0),
        .WADR1(ADDRD1),
        .WADR2(ADDRD2),
        .WADR3(ADDRD3),
        .WADR4(ADDRD4),
        .WE(WE));
  RAMD32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMC
       (.CLK(WCLK),
        .I(DIC0),
        .O(DOC0),
        .RADR0(ADDRC0),
        .RADR1(ADDRC1),
        .RADR2(ADDRC2),
        .RADR3(ADDRC3),
        .RADR4(ADDRC4),
        .WADR0(ADDRD0),
        .WADR1(ADDRD1),
        .WADR2(ADDRD2),
        .WADR3(ADDRD3),
        .WADR4(ADDRD4),
        .WE(WE));
  RAMD32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMC_D1
       (.CLK(WCLK),
        .I(DIC1),
        .O(DOC1),
        .RADR0(ADDRC0),
        .RADR1(ADDRC1),
        .RADR2(ADDRC2),
        .RADR3(ADDRC3),
        .RADR4(ADDRC4),
        .WADR0(ADDRD0),
        .WADR1(ADDRD1),
        .WADR2(ADDRD2),
        .WADR3(ADDRD3),
        .WADR4(ADDRD4),
        .WE(WE));
  RAMS32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMD
       (.ADR0(ADDRD0),
        .ADR1(ADDRD1),
        .ADR2(ADDRD2),
        .ADR3(ADDRD3),
        .ADR4(ADDRD4),
        .CLK(WCLK),
        .I(DID0),
        .O(DOD0),
        .WE(WE));
  RAMS32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMD_D1
       (.ADR0(ADDRD0),
        .ADR1(ADDRD1),
        .ADR2(ADDRD2),
        .ADR3(ADDRD3),
        .ADR4(ADDRD4),
        .CLK(WCLK),
        .I(DID1),
        .O(DOD1),
        .WE(WE));
endmodule

module RAM32M_HD606
   (DOA,
    DOB,
    DOC,
    DOD,
    ADDRA,
    ADDRB,
    ADDRC,
    ADDRD,
    DIA,
    DIB,
    DIC,
    DID,
    WCLK,
    WE);
  output [1:0]DOA;
  output [1:0]DOB;
  output [1:0]DOC;
  output [1:0]DOD;
  input [4:0]ADDRA;
  input [4:0]ADDRB;
  input [4:0]ADDRC;
  input [4:0]ADDRD;
  input [1:0]DIA;
  input [1:0]DIB;
  input [1:0]DIC;
  input [1:0]DID;
  input WCLK;
  input WE;

  wire ADDRA0;
  wire ADDRA1;
  wire ADDRA2;
  wire ADDRA3;
  wire ADDRA4;
  wire ADDRB0;
  wire ADDRB1;
  wire ADDRB2;
  wire ADDRB3;
  wire ADDRB4;
  wire ADDRC0;
  wire ADDRC1;
  wire ADDRC2;
  wire ADDRC3;
  wire ADDRC4;
  wire ADDRD0;
  wire ADDRD1;
  wire ADDRD2;
  wire ADDRD3;
  wire ADDRD4;
  wire DIA0;
  wire DIA1;
  wire DIB0;
  wire DIB1;
  wire DIC0;
  wire DIC1;
  wire DID0;
  wire DID1;
  wire DOA0;
  wire DOA1;
  wire DOB0;
  wire DOB1;
  wire DOC0;
  wire DOC1;
  wire DOD0;
  wire DOD1;
  wire WCLK;
  wire WE;

  assign ADDRA0 = ADDRA[0];
  assign ADDRA1 = ADDRA[1];
  assign ADDRA2 = ADDRA[2];
  assign ADDRA3 = ADDRA[3];
  assign ADDRA4 = ADDRA[4];
  assign ADDRB0 = ADDRB[0];
  assign ADDRB1 = ADDRB[1];
  assign ADDRB2 = ADDRB[2];
  assign ADDRB3 = ADDRB[3];
  assign ADDRB4 = ADDRB[4];
  assign ADDRC0 = ADDRC[0];
  assign ADDRC1 = ADDRC[1];
  assign ADDRC2 = ADDRC[2];
  assign ADDRC3 = ADDRC[3];
  assign ADDRC4 = ADDRC[4];
  assign ADDRD0 = ADDRD[0];
  assign ADDRD1 = ADDRD[1];
  assign ADDRD2 = ADDRD[2];
  assign ADDRD3 = ADDRD[3];
  assign ADDRD4 = ADDRD[4];
  assign DIA0 = DIA[0];
  assign DIA1 = DIA[1];
  assign DIB0 = DIB[0];
  assign DIB1 = DIB[1];
  assign DIC0 = DIC[0];
  assign DIC1 = DIC[1];
  assign DID0 = DID[0];
  assign DID1 = DID[1];
  assign DOA[1] = DOA1;
  assign DOA[0] = DOA0;
  assign DOB[1] = DOB1;
  assign DOB[0] = DOB0;
  assign DOC[1] = DOC1;
  assign DOC[0] = DOC0;
  assign DOD[1] = DOD1;
  assign DOD[0] = DOD0;
  RAMD32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMA
       (.CLK(WCLK),
        .I(DIA0),
        .O(DOA0),
        .RADR0(ADDRA0),
        .RADR1(ADDRA1),
        .RADR2(ADDRA2),
        .RADR3(ADDRA3),
        .RADR4(ADDRA4),
        .WADR0(ADDRD0),
        .WADR1(ADDRD1),
        .WADR2(ADDRD2),
        .WADR3(ADDRD3),
        .WADR4(ADDRD4),
        .WE(WE));
  RAMD32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMA_D1
       (.CLK(WCLK),
        .I(DIA1),
        .O(DOA1),
        .RADR0(ADDRA0),
        .RADR1(ADDRA1),
        .RADR2(ADDRA2),
        .RADR3(ADDRA3),
        .RADR4(ADDRA4),
        .WADR0(ADDRD0),
        .WADR1(ADDRD1),
        .WADR2(ADDRD2),
        .WADR3(ADDRD3),
        .WADR4(ADDRD4),
        .WE(WE));
  RAMD32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMB
       (.CLK(WCLK),
        .I(DIB0),
        .O(DOB0),
        .RADR0(ADDRB0),
        .RADR1(ADDRB1),
        .RADR2(ADDRB2),
        .RADR3(ADDRB3),
        .RADR4(ADDRB4),
        .WADR0(ADDRD0),
        .WADR1(ADDRD1),
        .WADR2(ADDRD2),
        .WADR3(ADDRD3),
        .WADR4(ADDRD4),
        .WE(WE));
  RAMD32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMB_D1
       (.CLK(WCLK),
        .I(DIB1),
        .O(DOB1),
        .RADR0(ADDRB0),
        .RADR1(ADDRB1),
        .RADR2(ADDRB2),
        .RADR3(ADDRB3),
        .RADR4(ADDRB4),
        .WADR0(ADDRD0),
        .WADR1(ADDRD1),
        .WADR2(ADDRD2),
        .WADR3(ADDRD3),
        .WADR4(ADDRD4),
        .WE(WE));
  RAMD32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMC
       (.CLK(WCLK),
        .I(DIC0),
        .O(DOC0),
        .RADR0(ADDRC0),
        .RADR1(ADDRC1),
        .RADR2(ADDRC2),
        .RADR3(ADDRC3),
        .RADR4(ADDRC4),
        .WADR0(ADDRD0),
        .WADR1(ADDRD1),
        .WADR2(ADDRD2),
        .WADR3(ADDRD3),
        .WADR4(ADDRD4),
        .WE(WE));
  RAMD32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMC_D1
       (.CLK(WCLK),
        .I(DIC1),
        .O(DOC1),
        .RADR0(ADDRC0),
        .RADR1(ADDRC1),
        .RADR2(ADDRC2),
        .RADR3(ADDRC3),
        .RADR4(ADDRC4),
        .WADR0(ADDRD0),
        .WADR1(ADDRD1),
        .WADR2(ADDRD2),
        .WADR3(ADDRD3),
        .WADR4(ADDRD4),
        .WE(WE));
  RAMS32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMD
       (.ADR0(ADDRD0),
        .ADR1(ADDRD1),
        .ADR2(ADDRD2),
        .ADR3(ADDRD3),
        .ADR4(ADDRD4),
        .CLK(WCLK),
        .I(DID0),
        .O(DOD0),
        .WE(WE));
  RAMS32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMD_D1
       (.ADR0(ADDRD0),
        .ADR1(ADDRD1),
        .ADR2(ADDRD2),
        .ADR3(ADDRD3),
        .ADR4(ADDRD4),
        .CLK(WCLK),
        .I(DID1),
        .O(DOD1),
        .WE(WE));
endmodule

module RAM32M_HD607
   (DOA,
    DOB,
    DOC,
    DOD,
    ADDRA,
    ADDRB,
    ADDRC,
    ADDRD,
    DIA,
    DIB,
    DIC,
    DID,
    WCLK,
    WE);
  output [1:0]DOA;
  output [1:0]DOB;
  output [1:0]DOC;
  output [1:0]DOD;
  input [4:0]ADDRA;
  input [4:0]ADDRB;
  input [4:0]ADDRC;
  input [4:0]ADDRD;
  input [1:0]DIA;
  input [1:0]DIB;
  input [1:0]DIC;
  input [1:0]DID;
  input WCLK;
  input WE;

  wire ADDRA0;
  wire ADDRA1;
  wire ADDRA2;
  wire ADDRA3;
  wire ADDRA4;
  wire ADDRB0;
  wire ADDRB1;
  wire ADDRB2;
  wire ADDRB3;
  wire ADDRB4;
  wire ADDRC0;
  wire ADDRC1;
  wire ADDRC2;
  wire ADDRC3;
  wire ADDRC4;
  wire ADDRD0;
  wire ADDRD1;
  wire ADDRD2;
  wire ADDRD3;
  wire ADDRD4;
  wire DIA0;
  wire DIA1;
  wire DIB0;
  wire DIB1;
  wire DIC0;
  wire DIC1;
  wire DID0;
  wire DID1;
  wire DOA0;
  wire DOA1;
  wire DOB0;
  wire DOB1;
  wire DOC0;
  wire DOC1;
  wire DOD0;
  wire DOD1;
  wire WCLK;
  wire WE;

  assign ADDRA0 = ADDRA[0];
  assign ADDRA1 = ADDRA[1];
  assign ADDRA2 = ADDRA[2];
  assign ADDRA3 = ADDRA[3];
  assign ADDRA4 = ADDRA[4];
  assign ADDRB0 = ADDRB[0];
  assign ADDRB1 = ADDRB[1];
  assign ADDRB2 = ADDRB[2];
  assign ADDRB3 = ADDRB[3];
  assign ADDRB4 = ADDRB[4];
  assign ADDRC0 = ADDRC[0];
  assign ADDRC1 = ADDRC[1];
  assign ADDRC2 = ADDRC[2];
  assign ADDRC3 = ADDRC[3];
  assign ADDRC4 = ADDRC[4];
  assign ADDRD0 = ADDRD[0];
  assign ADDRD1 = ADDRD[1];
  assign ADDRD2 = ADDRD[2];
  assign ADDRD3 = ADDRD[3];
  assign ADDRD4 = ADDRD[4];
  assign DIA0 = DIA[0];
  assign DIA1 = DIA[1];
  assign DIB0 = DIB[0];
  assign DIB1 = DIB[1];
  assign DIC0 = DIC[0];
  assign DIC1 = DIC[1];
  assign DID0 = DID[0];
  assign DID1 = DID[1];
  assign DOA[1] = DOA1;
  assign DOA[0] = DOA0;
  assign DOB[1] = DOB1;
  assign DOB[0] = DOB0;
  assign DOC[1] = DOC1;
  assign DOC[0] = DOC0;
  assign DOD[1] = DOD1;
  assign DOD[0] = DOD0;
  RAMD32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMA
       (.CLK(WCLK),
        .I(DIA0),
        .O(DOA0),
        .RADR0(ADDRA0),
        .RADR1(ADDRA1),
        .RADR2(ADDRA2),
        .RADR3(ADDRA3),
        .RADR4(ADDRA4),
        .WADR0(ADDRD0),
        .WADR1(ADDRD1),
        .WADR2(ADDRD2),
        .WADR3(ADDRD3),
        .WADR4(ADDRD4),
        .WE(WE));
  RAMD32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMA_D1
       (.CLK(WCLK),
        .I(DIA1),
        .O(DOA1),
        .RADR0(ADDRA0),
        .RADR1(ADDRA1),
        .RADR2(ADDRA2),
        .RADR3(ADDRA3),
        .RADR4(ADDRA4),
        .WADR0(ADDRD0),
        .WADR1(ADDRD1),
        .WADR2(ADDRD2),
        .WADR3(ADDRD3),
        .WADR4(ADDRD4),
        .WE(WE));
  RAMD32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMB
       (.CLK(WCLK),
        .I(DIB0),
        .O(DOB0),
        .RADR0(ADDRB0),
        .RADR1(ADDRB1),
        .RADR2(ADDRB2),
        .RADR3(ADDRB3),
        .RADR4(ADDRB4),
        .WADR0(ADDRD0),
        .WADR1(ADDRD1),
        .WADR2(ADDRD2),
        .WADR3(ADDRD3),
        .WADR4(ADDRD4),
        .WE(WE));
  RAMD32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMB_D1
       (.CLK(WCLK),
        .I(DIB1),
        .O(DOB1),
        .RADR0(ADDRB0),
        .RADR1(ADDRB1),
        .RADR2(ADDRB2),
        .RADR3(ADDRB3),
        .RADR4(ADDRB4),
        .WADR0(ADDRD0),
        .WADR1(ADDRD1),
        .WADR2(ADDRD2),
        .WADR3(ADDRD3),
        .WADR4(ADDRD4),
        .WE(WE));
  RAMD32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMC
       (.CLK(WCLK),
        .I(DIC0),
        .O(DOC0),
        .RADR0(ADDRC0),
        .RADR1(ADDRC1),
        .RADR2(ADDRC2),
        .RADR3(ADDRC3),
        .RADR4(ADDRC4),
        .WADR0(ADDRD0),
        .WADR1(ADDRD1),
        .WADR2(ADDRD2),
        .WADR3(ADDRD3),
        .WADR4(ADDRD4),
        .WE(WE));
  RAMD32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMC_D1
       (.CLK(WCLK),
        .I(DIC1),
        .O(DOC1),
        .RADR0(ADDRC0),
        .RADR1(ADDRC1),
        .RADR2(ADDRC2),
        .RADR3(ADDRC3),
        .RADR4(ADDRC4),
        .WADR0(ADDRD0),
        .WADR1(ADDRD1),
        .WADR2(ADDRD2),
        .WADR3(ADDRD3),
        .WADR4(ADDRD4),
        .WE(WE));
  RAMS32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMD
       (.ADR0(ADDRD0),
        .ADR1(ADDRD1),
        .ADR2(ADDRD2),
        .ADR3(ADDRD3),
        .ADR4(ADDRD4),
        .CLK(WCLK),
        .I(DID0),
        .O(DOD0),
        .WE(WE));
  RAMS32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMD_D1
       (.ADR0(ADDRD0),
        .ADR1(ADDRD1),
        .ADR2(ADDRD2),
        .ADR3(ADDRD3),
        .ADR4(ADDRD4),
        .CLK(WCLK),
        .I(DID1),
        .O(DOD1),
        .WE(WE));
endmodule

module RAM32M_HD608
   (DOA,
    DOB,
    DOC,
    DOD,
    ADDRA,
    ADDRB,
    ADDRC,
    ADDRD,
    DIA,
    DIB,
    DIC,
    DID,
    WCLK,
    WE);
  output [1:0]DOA;
  output [1:0]DOB;
  output [1:0]DOC;
  output [1:0]DOD;
  input [4:0]ADDRA;
  input [4:0]ADDRB;
  input [4:0]ADDRC;
  input [4:0]ADDRD;
  input [1:0]DIA;
  input [1:0]DIB;
  input [1:0]DIC;
  input [1:0]DID;
  input WCLK;
  input WE;

  wire ADDRA0;
  wire ADDRA1;
  wire ADDRA2;
  wire ADDRA3;
  wire ADDRA4;
  wire ADDRB0;
  wire ADDRB1;
  wire ADDRB2;
  wire ADDRB3;
  wire ADDRB4;
  wire ADDRC0;
  wire ADDRC1;
  wire ADDRC2;
  wire ADDRC3;
  wire ADDRC4;
  wire ADDRD0;
  wire ADDRD1;
  wire ADDRD2;
  wire ADDRD3;
  wire ADDRD4;
  wire DIA0;
  wire DIA1;
  wire DIB0;
  wire DIB1;
  wire DIC0;
  wire DIC1;
  wire DID0;
  wire DID1;
  wire DOA0;
  wire DOA1;
  wire DOB0;
  wire DOB1;
  wire DOC0;
  wire DOC1;
  wire DOD0;
  wire DOD1;
  wire WCLK;
  wire WE;

  assign ADDRA0 = ADDRA[0];
  assign ADDRA1 = ADDRA[1];
  assign ADDRA2 = ADDRA[2];
  assign ADDRA3 = ADDRA[3];
  assign ADDRA4 = ADDRA[4];
  assign ADDRB0 = ADDRB[0];
  assign ADDRB1 = ADDRB[1];
  assign ADDRB2 = ADDRB[2];
  assign ADDRB3 = ADDRB[3];
  assign ADDRB4 = ADDRB[4];
  assign ADDRC0 = ADDRC[0];
  assign ADDRC1 = ADDRC[1];
  assign ADDRC2 = ADDRC[2];
  assign ADDRC3 = ADDRC[3];
  assign ADDRC4 = ADDRC[4];
  assign ADDRD0 = ADDRD[0];
  assign ADDRD1 = ADDRD[1];
  assign ADDRD2 = ADDRD[2];
  assign ADDRD3 = ADDRD[3];
  assign ADDRD4 = ADDRD[4];
  assign DIA0 = DIA[0];
  assign DIA1 = DIA[1];
  assign DIB0 = DIB[0];
  assign DIB1 = DIB[1];
  assign DIC0 = DIC[0];
  assign DIC1 = DIC[1];
  assign DID0 = DID[0];
  assign DID1 = DID[1];
  assign DOA[1] = DOA1;
  assign DOA[0] = DOA0;
  assign DOB[1] = DOB1;
  assign DOB[0] = DOB0;
  assign DOC[1] = DOC1;
  assign DOC[0] = DOC0;
  assign DOD[1] = DOD1;
  assign DOD[0] = DOD0;
  RAMD32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMA
       (.CLK(WCLK),
        .I(DIA0),
        .O(DOA0),
        .RADR0(ADDRA0),
        .RADR1(ADDRA1),
        .RADR2(ADDRA2),
        .RADR3(ADDRA3),
        .RADR4(ADDRA4),
        .WADR0(ADDRD0),
        .WADR1(ADDRD1),
        .WADR2(ADDRD2),
        .WADR3(ADDRD3),
        .WADR4(ADDRD4),
        .WE(WE));
  RAMD32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMA_D1
       (.CLK(WCLK),
        .I(DIA1),
        .O(DOA1),
        .RADR0(ADDRA0),
        .RADR1(ADDRA1),
        .RADR2(ADDRA2),
        .RADR3(ADDRA3),
        .RADR4(ADDRA4),
        .WADR0(ADDRD0),
        .WADR1(ADDRD1),
        .WADR2(ADDRD2),
        .WADR3(ADDRD3),
        .WADR4(ADDRD4),
        .WE(WE));
  RAMD32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMB
       (.CLK(WCLK),
        .I(DIB0),
        .O(DOB0),
        .RADR0(ADDRB0),
        .RADR1(ADDRB1),
        .RADR2(ADDRB2),
        .RADR3(ADDRB3),
        .RADR4(ADDRB4),
        .WADR0(ADDRD0),
        .WADR1(ADDRD1),
        .WADR2(ADDRD2),
        .WADR3(ADDRD3),
        .WADR4(ADDRD4),
        .WE(WE));
  RAMD32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMB_D1
       (.CLK(WCLK),
        .I(DIB1),
        .O(DOB1),
        .RADR0(ADDRB0),
        .RADR1(ADDRB1),
        .RADR2(ADDRB2),
        .RADR3(ADDRB3),
        .RADR4(ADDRB4),
        .WADR0(ADDRD0),
        .WADR1(ADDRD1),
        .WADR2(ADDRD2),
        .WADR3(ADDRD3),
        .WADR4(ADDRD4),
        .WE(WE));
  RAMD32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMC
       (.CLK(WCLK),
        .I(DIC0),
        .O(DOC0),
        .RADR0(ADDRC0),
        .RADR1(ADDRC1),
        .RADR2(ADDRC2),
        .RADR3(ADDRC3),
        .RADR4(ADDRC4),
        .WADR0(ADDRD0),
        .WADR1(ADDRD1),
        .WADR2(ADDRD2),
        .WADR3(ADDRD3),
        .WADR4(ADDRD4),
        .WE(WE));
  RAMD32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMC_D1
       (.CLK(WCLK),
        .I(DIC1),
        .O(DOC1),
        .RADR0(ADDRC0),
        .RADR1(ADDRC1),
        .RADR2(ADDRC2),
        .RADR3(ADDRC3),
        .RADR4(ADDRC4),
        .WADR0(ADDRD0),
        .WADR1(ADDRD1),
        .WADR2(ADDRD2),
        .WADR3(ADDRD3),
        .WADR4(ADDRD4),
        .WE(WE));
  RAMS32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMD
       (.ADR0(ADDRD0),
        .ADR1(ADDRD1),
        .ADR2(ADDRD2),
        .ADR3(ADDRD3),
        .ADR4(ADDRD4),
        .CLK(WCLK),
        .I(DID0),
        .O(DOD0),
        .WE(WE));
  RAMS32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMD_D1
       (.ADR0(ADDRD0),
        .ADR1(ADDRD1),
        .ADR2(ADDRD2),
        .ADR3(ADDRD3),
        .ADR4(ADDRD4),
        .CLK(WCLK),
        .I(DID1),
        .O(DOD1),
        .WE(WE));
endmodule

module RAM32M_HD609
   (DOA,
    DOB,
    DOC,
    DOD,
    ADDRA,
    ADDRB,
    ADDRC,
    ADDRD,
    DIA,
    DIB,
    DIC,
    DID,
    WCLK,
    WE);
  output [1:0]DOA;
  output [1:0]DOB;
  output [1:0]DOC;
  output [1:0]DOD;
  input [4:0]ADDRA;
  input [4:0]ADDRB;
  input [4:0]ADDRC;
  input [4:0]ADDRD;
  input [1:0]DIA;
  input [1:0]DIB;
  input [1:0]DIC;
  input [1:0]DID;
  input WCLK;
  input WE;

  wire ADDRA0;
  wire ADDRA1;
  wire ADDRA2;
  wire ADDRA3;
  wire ADDRA4;
  wire ADDRB0;
  wire ADDRB1;
  wire ADDRB2;
  wire ADDRB3;
  wire ADDRB4;
  wire ADDRC0;
  wire ADDRC1;
  wire ADDRC2;
  wire ADDRC3;
  wire ADDRC4;
  wire ADDRD0;
  wire ADDRD1;
  wire ADDRD2;
  wire ADDRD3;
  wire ADDRD4;
  wire DIA0;
  wire DIA1;
  wire DIB0;
  wire DIB1;
  wire DIC0;
  wire DIC1;
  wire DID0;
  wire DID1;
  wire DOA0;
  wire DOA1;
  wire DOB0;
  wire DOB1;
  wire DOC0;
  wire DOC1;
  wire DOD0;
  wire DOD1;
  wire WCLK;
  wire WE;

  assign ADDRA0 = ADDRA[0];
  assign ADDRA1 = ADDRA[1];
  assign ADDRA2 = ADDRA[2];
  assign ADDRA3 = ADDRA[3];
  assign ADDRA4 = ADDRA[4];
  assign ADDRB0 = ADDRB[0];
  assign ADDRB1 = ADDRB[1];
  assign ADDRB2 = ADDRB[2];
  assign ADDRB3 = ADDRB[3];
  assign ADDRB4 = ADDRB[4];
  assign ADDRC0 = ADDRC[0];
  assign ADDRC1 = ADDRC[1];
  assign ADDRC2 = ADDRC[2];
  assign ADDRC3 = ADDRC[3];
  assign ADDRC4 = ADDRC[4];
  assign ADDRD0 = ADDRD[0];
  assign ADDRD1 = ADDRD[1];
  assign ADDRD2 = ADDRD[2];
  assign ADDRD3 = ADDRD[3];
  assign ADDRD4 = ADDRD[4];
  assign DIA0 = DIA[0];
  assign DIA1 = DIA[1];
  assign DIB0 = DIB[0];
  assign DIB1 = DIB[1];
  assign DIC0 = DIC[0];
  assign DIC1 = DIC[1];
  assign DID0 = DID[0];
  assign DID1 = DID[1];
  assign DOA[1] = DOA1;
  assign DOA[0] = DOA0;
  assign DOB[1] = DOB1;
  assign DOB[0] = DOB0;
  assign DOC[1] = DOC1;
  assign DOC[0] = DOC0;
  assign DOD[1] = DOD1;
  assign DOD[0] = DOD0;
  RAMD32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMA
       (.CLK(WCLK),
        .I(DIA0),
        .O(DOA0),
        .RADR0(ADDRA0),
        .RADR1(ADDRA1),
        .RADR2(ADDRA2),
        .RADR3(ADDRA3),
        .RADR4(ADDRA4),
        .WADR0(ADDRD0),
        .WADR1(ADDRD1),
        .WADR2(ADDRD2),
        .WADR3(ADDRD3),
        .WADR4(ADDRD4),
        .WE(WE));
  RAMD32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMA_D1
       (.CLK(WCLK),
        .I(DIA1),
        .O(DOA1),
        .RADR0(ADDRA0),
        .RADR1(ADDRA1),
        .RADR2(ADDRA2),
        .RADR3(ADDRA3),
        .RADR4(ADDRA4),
        .WADR0(ADDRD0),
        .WADR1(ADDRD1),
        .WADR2(ADDRD2),
        .WADR3(ADDRD3),
        .WADR4(ADDRD4),
        .WE(WE));
  RAMD32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMB
       (.CLK(WCLK),
        .I(DIB0),
        .O(DOB0),
        .RADR0(ADDRB0),
        .RADR1(ADDRB1),
        .RADR2(ADDRB2),
        .RADR3(ADDRB3),
        .RADR4(ADDRB4),
        .WADR0(ADDRD0),
        .WADR1(ADDRD1),
        .WADR2(ADDRD2),
        .WADR3(ADDRD3),
        .WADR4(ADDRD4),
        .WE(WE));
  RAMD32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMB_D1
       (.CLK(WCLK),
        .I(DIB1),
        .O(DOB1),
        .RADR0(ADDRB0),
        .RADR1(ADDRB1),
        .RADR2(ADDRB2),
        .RADR3(ADDRB3),
        .RADR4(ADDRB4),
        .WADR0(ADDRD0),
        .WADR1(ADDRD1),
        .WADR2(ADDRD2),
        .WADR3(ADDRD3),
        .WADR4(ADDRD4),
        .WE(WE));
  RAMD32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMC
       (.CLK(WCLK),
        .I(DIC0),
        .O(DOC0),
        .RADR0(ADDRC0),
        .RADR1(ADDRC1),
        .RADR2(ADDRC2),
        .RADR3(ADDRC3),
        .RADR4(ADDRC4),
        .WADR0(ADDRD0),
        .WADR1(ADDRD1),
        .WADR2(ADDRD2),
        .WADR3(ADDRD3),
        .WADR4(ADDRD4),
        .WE(WE));
  RAMD32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMC_D1
       (.CLK(WCLK),
        .I(DIC1),
        .O(DOC1),
        .RADR0(ADDRC0),
        .RADR1(ADDRC1),
        .RADR2(ADDRC2),
        .RADR3(ADDRC3),
        .RADR4(ADDRC4),
        .WADR0(ADDRD0),
        .WADR1(ADDRD1),
        .WADR2(ADDRD2),
        .WADR3(ADDRD3),
        .WADR4(ADDRD4),
        .WE(WE));
  RAMS32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMD
       (.ADR0(ADDRD0),
        .ADR1(ADDRD1),
        .ADR2(ADDRD2),
        .ADR3(ADDRD3),
        .ADR4(ADDRD4),
        .CLK(WCLK),
        .I(DID0),
        .O(DOD0),
        .WE(WE));
  RAMS32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMD_D1
       (.ADR0(ADDRD0),
        .ADR1(ADDRD1),
        .ADR2(ADDRD2),
        .ADR3(ADDRD3),
        .ADR4(ADDRD4),
        .CLK(WCLK),
        .I(DID1),
        .O(DOD1),
        .WE(WE));
endmodule

module RAM32M_HD610
   (DOA,
    DOB,
    DOC,
    DOD,
    ADDRA,
    ADDRB,
    ADDRC,
    ADDRD,
    DIA,
    DIB,
    DIC,
    DID,
    WCLK,
    WE);
  output [1:0]DOA;
  output [1:0]DOB;
  output [1:0]DOC;
  output [1:0]DOD;
  input [4:0]ADDRA;
  input [4:0]ADDRB;
  input [4:0]ADDRC;
  input [4:0]ADDRD;
  input [1:0]DIA;
  input [1:0]DIB;
  input [1:0]DIC;
  input [1:0]DID;
  input WCLK;
  input WE;

  wire ADDRA0;
  wire ADDRA1;
  wire ADDRA2;
  wire ADDRA3;
  wire ADDRA4;
  wire ADDRB0;
  wire ADDRB1;
  wire ADDRB2;
  wire ADDRB3;
  wire ADDRB4;
  wire ADDRC0;
  wire ADDRC1;
  wire ADDRC2;
  wire ADDRC3;
  wire ADDRC4;
  wire ADDRD0;
  wire ADDRD1;
  wire ADDRD2;
  wire ADDRD3;
  wire ADDRD4;
  wire DIA0;
  wire DIA1;
  wire DIB0;
  wire DIB1;
  wire DIC0;
  wire DIC1;
  wire DID0;
  wire DID1;
  wire DOA0;
  wire DOA1;
  wire DOB0;
  wire DOB1;
  wire DOC0;
  wire DOC1;
  wire DOD0;
  wire DOD1;
  wire WCLK;
  wire WE;

  assign ADDRA0 = ADDRA[0];
  assign ADDRA1 = ADDRA[1];
  assign ADDRA2 = ADDRA[2];
  assign ADDRA3 = ADDRA[3];
  assign ADDRA4 = ADDRA[4];
  assign ADDRB0 = ADDRB[0];
  assign ADDRB1 = ADDRB[1];
  assign ADDRB2 = ADDRB[2];
  assign ADDRB3 = ADDRB[3];
  assign ADDRB4 = ADDRB[4];
  assign ADDRC0 = ADDRC[0];
  assign ADDRC1 = ADDRC[1];
  assign ADDRC2 = ADDRC[2];
  assign ADDRC3 = ADDRC[3];
  assign ADDRC4 = ADDRC[4];
  assign ADDRD0 = ADDRD[0];
  assign ADDRD1 = ADDRD[1];
  assign ADDRD2 = ADDRD[2];
  assign ADDRD3 = ADDRD[3];
  assign ADDRD4 = ADDRD[4];
  assign DIA0 = DIA[0];
  assign DIA1 = DIA[1];
  assign DIB0 = DIB[0];
  assign DIB1 = DIB[1];
  assign DIC0 = DIC[0];
  assign DIC1 = DIC[1];
  assign DID0 = DID[0];
  assign DID1 = DID[1];
  assign DOA[1] = DOA1;
  assign DOA[0] = DOA0;
  assign DOB[1] = DOB1;
  assign DOB[0] = DOB0;
  assign DOC[1] = DOC1;
  assign DOC[0] = DOC0;
  assign DOD[1] = DOD1;
  assign DOD[0] = DOD0;
  RAMD32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMA
       (.CLK(WCLK),
        .I(DIA0),
        .O(DOA0),
        .RADR0(ADDRA0),
        .RADR1(ADDRA1),
        .RADR2(ADDRA2),
        .RADR3(ADDRA3),
        .RADR4(ADDRA4),
        .WADR0(ADDRD0),
        .WADR1(ADDRD1),
        .WADR2(ADDRD2),
        .WADR3(ADDRD3),
        .WADR4(ADDRD4),
        .WE(WE));
  RAMD32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMA_D1
       (.CLK(WCLK),
        .I(DIA1),
        .O(DOA1),
        .RADR0(ADDRA0),
        .RADR1(ADDRA1),
        .RADR2(ADDRA2),
        .RADR3(ADDRA3),
        .RADR4(ADDRA4),
        .WADR0(ADDRD0),
        .WADR1(ADDRD1),
        .WADR2(ADDRD2),
        .WADR3(ADDRD3),
        .WADR4(ADDRD4),
        .WE(WE));
  RAMD32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMB
       (.CLK(WCLK),
        .I(DIB0),
        .O(DOB0),
        .RADR0(ADDRB0),
        .RADR1(ADDRB1),
        .RADR2(ADDRB2),
        .RADR3(ADDRB3),
        .RADR4(ADDRB4),
        .WADR0(ADDRD0),
        .WADR1(ADDRD1),
        .WADR2(ADDRD2),
        .WADR3(ADDRD3),
        .WADR4(ADDRD4),
        .WE(WE));
  RAMD32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMB_D1
       (.CLK(WCLK),
        .I(DIB1),
        .O(DOB1),
        .RADR0(ADDRB0),
        .RADR1(ADDRB1),
        .RADR2(ADDRB2),
        .RADR3(ADDRB3),
        .RADR4(ADDRB4),
        .WADR0(ADDRD0),
        .WADR1(ADDRD1),
        .WADR2(ADDRD2),
        .WADR3(ADDRD3),
        .WADR4(ADDRD4),
        .WE(WE));
  RAMD32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMC
       (.CLK(WCLK),
        .I(DIC0),
        .O(DOC0),
        .RADR0(ADDRC0),
        .RADR1(ADDRC1),
        .RADR2(ADDRC2),
        .RADR3(ADDRC3),
        .RADR4(ADDRC4),
        .WADR0(ADDRD0),
        .WADR1(ADDRD1),
        .WADR2(ADDRD2),
        .WADR3(ADDRD3),
        .WADR4(ADDRD4),
        .WE(WE));
  RAMD32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMC_D1
       (.CLK(WCLK),
        .I(DIC1),
        .O(DOC1),
        .RADR0(ADDRC0),
        .RADR1(ADDRC1),
        .RADR2(ADDRC2),
        .RADR3(ADDRC3),
        .RADR4(ADDRC4),
        .WADR0(ADDRD0),
        .WADR1(ADDRD1),
        .WADR2(ADDRD2),
        .WADR3(ADDRD3),
        .WADR4(ADDRD4),
        .WE(WE));
  RAMS32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMD
       (.ADR0(ADDRD0),
        .ADR1(ADDRD1),
        .ADR2(ADDRD2),
        .ADR3(ADDRD3),
        .ADR4(ADDRD4),
        .CLK(WCLK),
        .I(DID0),
        .O(DOD0),
        .WE(WE));
  RAMS32 #(
    .INIT(32'h00000000),
    .IS_CLK_INVERTED(1'b0)) 
    RAMD_D1
       (.ADR0(ADDRD0),
        .ADR1(ADDRD1),
        .ADR2(ADDRD2),
        .ADR3(ADDRD3),
        .ADR4(ADDRD4),
        .CLK(WCLK),
        .I(DID1),
        .O(DOD1),
        .WE(WE));
endmodule

module client
   (\i[0][0]_orig ,
    inc_token00_in,
    Q,
    rst,
    clk,
    out,
    \i_x_r_reg[1]_0 ,
    \i_x_r_reg[0]_0 );
  output [36:0]\i[0][0]_orig ;
  output inc_token00_in;
  output [1:0]Q;
  input rst;
  input clk;
  input out;
  input [35:0]\i_x_r_reg[1]_0 ;
  input \i_x_r_reg[0]_0 ;

  wire [1:0]Q;
  wire [0:0]_00_;
  wire [1:0]_02_;
  wire [31:0]_03_;
  wire _05_;
  wire [1:0]_06_;
  wire clk;
  wire consume;
  wire [36:0]\i[0][0]_orig ;
  wire \i_x_r_reg[0]_0 ;
  wire [35:0]\i_x_r_reg[1]_0 ;
  wire out;
  wire regulator_n_37;
  wire rst;
  wire NLW_regulator_inc_token00_in_UNCONNECTED;

  (* SOFT_HLUTNM = "soft_lutpair1027" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \i_d_r[0]_i_1 
       (.I0(\i_x_r_reg[1]_0 [0]),
        .I1(\i_x_r_reg[0]_0 ),
        .O(_03_[0]));
  (* SOFT_HLUTNM = "soft_lutpair1032" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \i_d_r[10]_i_1 
       (.I0(\i_x_r_reg[1]_0 [10]),
        .I1(\i_x_r_reg[0]_0 ),
        .O(_03_[10]));
  (* SOFT_HLUTNM = "soft_lutpair1032" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \i_d_r[11]_i_1 
       (.I0(\i_x_r_reg[1]_0 [11]),
        .I1(\i_x_r_reg[0]_0 ),
        .O(_03_[11]));
  (* SOFT_HLUTNM = "soft_lutpair1033" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \i_d_r[12]_i_1 
       (.I0(\i_x_r_reg[1]_0 [12]),
        .I1(\i_x_r_reg[0]_0 ),
        .O(_03_[12]));
  (* SOFT_HLUTNM = "soft_lutpair1033" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \i_d_r[13]_i_1 
       (.I0(\i_x_r_reg[1]_0 [13]),
        .I1(\i_x_r_reg[0]_0 ),
        .O(_03_[13]));
  (* SOFT_HLUTNM = "soft_lutpair1034" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \i_d_r[14]_i_1 
       (.I0(\i_x_r_reg[1]_0 [14]),
        .I1(\i_x_r_reg[0]_0 ),
        .O(_03_[14]));
  (* SOFT_HLUTNM = "soft_lutpair1034" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \i_d_r[15]_i_1 
       (.I0(\i_x_r_reg[1]_0 [15]),
        .I1(\i_x_r_reg[0]_0 ),
        .O(_03_[15]));
  (* SOFT_HLUTNM = "soft_lutpair1035" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \i_d_r[16]_i_1 
       (.I0(\i_x_r_reg[1]_0 [16]),
        .I1(\i_x_r_reg[0]_0 ),
        .O(_03_[16]));
  (* SOFT_HLUTNM = "soft_lutpair1035" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \i_d_r[17]_i_1 
       (.I0(\i_x_r_reg[1]_0 [17]),
        .I1(\i_x_r_reg[0]_0 ),
        .O(_03_[17]));
  (* SOFT_HLUTNM = "soft_lutpair1036" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \i_d_r[18]_i_1 
       (.I0(\i_x_r_reg[1]_0 [18]),
        .I1(\i_x_r_reg[0]_0 ),
        .O(_03_[18]));
  (* SOFT_HLUTNM = "soft_lutpair1036" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \i_d_r[19]_i_1 
       (.I0(\i_x_r_reg[1]_0 [19]),
        .I1(\i_x_r_reg[0]_0 ),
        .O(_03_[19]));
  (* SOFT_HLUTNM = "soft_lutpair1027" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \i_d_r[1]_i_1 
       (.I0(\i_x_r_reg[1]_0 [1]),
        .I1(\i_x_r_reg[0]_0 ),
        .O(_03_[1]));
  (* SOFT_HLUTNM = "soft_lutpair1037" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \i_d_r[20]_i_1 
       (.I0(\i_x_r_reg[1]_0 [20]),
        .I1(\i_x_r_reg[0]_0 ),
        .O(_03_[20]));
  (* SOFT_HLUTNM = "soft_lutpair1037" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \i_d_r[21]_i_1 
       (.I0(\i_x_r_reg[1]_0 [21]),
        .I1(\i_x_r_reg[0]_0 ),
        .O(_03_[21]));
  (* SOFT_HLUTNM = "soft_lutpair1038" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \i_d_r[22]_i_1 
       (.I0(\i_x_r_reg[1]_0 [22]),
        .I1(\i_x_r_reg[0]_0 ),
        .O(_03_[22]));
  (* SOFT_HLUTNM = "soft_lutpair1038" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \i_d_r[23]_i_1 
       (.I0(\i_x_r_reg[1]_0 [23]),
        .I1(\i_x_r_reg[0]_0 ),
        .O(_03_[23]));
  (* SOFT_HLUTNM = "soft_lutpair1039" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \i_d_r[24]_i_1 
       (.I0(\i_x_r_reg[1]_0 [24]),
        .I1(\i_x_r_reg[0]_0 ),
        .O(_03_[24]));
  (* SOFT_HLUTNM = "soft_lutpair1039" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \i_d_r[25]_i_1 
       (.I0(\i_x_r_reg[1]_0 [25]),
        .I1(\i_x_r_reg[0]_0 ),
        .O(_03_[25]));
  (* SOFT_HLUTNM = "soft_lutpair1040" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \i_d_r[26]_i_1 
       (.I0(\i_x_r_reg[1]_0 [26]),
        .I1(\i_x_r_reg[0]_0 ),
        .O(_03_[26]));
  (* SOFT_HLUTNM = "soft_lutpair1040" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \i_d_r[27]_i_1 
       (.I0(\i_x_r_reg[1]_0 [27]),
        .I1(\i_x_r_reg[0]_0 ),
        .O(_03_[27]));
  (* SOFT_HLUTNM = "soft_lutpair1041" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \i_d_r[28]_i_1 
       (.I0(\i_x_r_reg[1]_0 [28]),
        .I1(\i_x_r_reg[0]_0 ),
        .O(_03_[28]));
  (* SOFT_HLUTNM = "soft_lutpair1041" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \i_d_r[29]_i_1 
       (.I0(\i_x_r_reg[1]_0 [29]),
        .I1(\i_x_r_reg[0]_0 ),
        .O(_03_[29]));
  (* SOFT_HLUTNM = "soft_lutpair1028" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \i_d_r[2]_i_1 
       (.I0(\i_x_r_reg[1]_0 [2]),
        .I1(\i_x_r_reg[0]_0 ),
        .O(_03_[2]));
  (* SOFT_HLUTNM = "soft_lutpair1042" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \i_d_r[30]_i_1 
       (.I0(\i_x_r_reg[1]_0 [30]),
        .I1(\i_x_r_reg[0]_0 ),
        .O(_03_[30]));
  LUT2 #(
    .INIT(4'hB)) 
    \i_d_r[31]_i_1 
       (.I0(out),
        .I1(\i[0][0]_orig [36]),
        .O(_05_));
  (* SOFT_HLUTNM = "soft_lutpair1042" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \i_d_r[31]_i_2 
       (.I0(\i_x_r_reg[1]_0 [31]),
        .I1(\i_x_r_reg[0]_0 ),
        .O(_03_[31]));
  (* SOFT_HLUTNM = "soft_lutpair1028" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \i_d_r[3]_i_1 
       (.I0(\i_x_r_reg[1]_0 [3]),
        .I1(\i_x_r_reg[0]_0 ),
        .O(_03_[3]));
  (* SOFT_HLUTNM = "soft_lutpair1029" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \i_d_r[4]_i_1 
       (.I0(\i_x_r_reg[1]_0 [4]),
        .I1(\i_x_r_reg[0]_0 ),
        .O(_03_[4]));
  (* SOFT_HLUTNM = "soft_lutpair1029" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \i_d_r[5]_i_1 
       (.I0(\i_x_r_reg[1]_0 [5]),
        .I1(\i_x_r_reg[0]_0 ),
        .O(_03_[5]));
  (* SOFT_HLUTNM = "soft_lutpair1030" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \i_d_r[6]_i_1 
       (.I0(\i_x_r_reg[1]_0 [6]),
        .I1(\i_x_r_reg[0]_0 ),
        .O(_03_[6]));
  (* SOFT_HLUTNM = "soft_lutpair1030" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \i_d_r[7]_i_1 
       (.I0(\i_x_r_reg[1]_0 [7]),
        .I1(\i_x_r_reg[0]_0 ),
        .O(_03_[7]));
  (* SOFT_HLUTNM = "soft_lutpair1031" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \i_d_r[8]_i_1 
       (.I0(\i_x_r_reg[1]_0 [8]),
        .I1(\i_x_r_reg[0]_0 ),
        .O(_03_[8]));
  (* SOFT_HLUTNM = "soft_lutpair1031" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \i_d_r[9]_i_1 
       (.I0(\i_x_r_reg[1]_0 [9]),
        .I1(\i_x_r_reg[0]_0 ),
        .O(_03_[9]));
  FDRE #(
    .INIT(1'b0)) 
    \i_d_r_reg[0] 
       (.C(clk),
        .CE(_05_),
        .D(_03_[0]),
        .Q(\i[0][0]_orig [0]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \i_d_r_reg[10] 
       (.C(clk),
        .CE(_05_),
        .D(_03_[10]),
        .Q(\i[0][0]_orig [10]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \i_d_r_reg[11] 
       (.C(clk),
        .CE(_05_),
        .D(_03_[11]),
        .Q(\i[0][0]_orig [11]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \i_d_r_reg[12] 
       (.C(clk),
        .CE(_05_),
        .D(_03_[12]),
        .Q(\i[0][0]_orig [12]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \i_d_r_reg[13] 
       (.C(clk),
        .CE(_05_),
        .D(_03_[13]),
        .Q(\i[0][0]_orig [13]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \i_d_r_reg[14] 
       (.C(clk),
        .CE(_05_),
        .D(_03_[14]),
        .Q(\i[0][0]_orig [14]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \i_d_r_reg[15] 
       (.C(clk),
        .CE(_05_),
        .D(_03_[15]),
        .Q(\i[0][0]_orig [15]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \i_d_r_reg[16] 
       (.C(clk),
        .CE(_05_),
        .D(_03_[16]),
        .Q(\i[0][0]_orig [16]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \i_d_r_reg[17] 
       (.C(clk),
        .CE(_05_),
        .D(_03_[17]),
        .Q(\i[0][0]_orig [17]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \i_d_r_reg[18] 
       (.C(clk),
        .CE(_05_),
        .D(_03_[18]),
        .Q(\i[0][0]_orig [18]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \i_d_r_reg[19] 
       (.C(clk),
        .CE(_05_),
        .D(_03_[19]),
        .Q(\i[0][0]_orig [19]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \i_d_r_reg[1] 
       (.C(clk),
        .CE(_05_),
        .D(_03_[1]),
        .Q(\i[0][0]_orig [1]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \i_d_r_reg[20] 
       (.C(clk),
        .CE(_05_),
        .D(_03_[20]),
        .Q(\i[0][0]_orig [20]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \i_d_r_reg[21] 
       (.C(clk),
        .CE(_05_),
        .D(_03_[21]),
        .Q(\i[0][0]_orig [21]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \i_d_r_reg[22] 
       (.C(clk),
        .CE(_05_),
        .D(_03_[22]),
        .Q(\i[0][0]_orig [22]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \i_d_r_reg[23] 
       (.C(clk),
        .CE(_05_),
        .D(_03_[23]),
        .Q(\i[0][0]_orig [23]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \i_d_r_reg[24] 
       (.C(clk),
        .CE(_05_),
        .D(_03_[24]),
        .Q(\i[0][0]_orig [24]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \i_d_r_reg[25] 
       (.C(clk),
        .CE(_05_),
        .D(_03_[25]),
        .Q(\i[0][0]_orig [25]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \i_d_r_reg[26] 
       (.C(clk),
        .CE(_05_),
        .D(_03_[26]),
        .Q(\i[0][0]_orig [26]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \i_d_r_reg[27] 
       (.C(clk),
        .CE(_05_),
        .D(_03_[27]),
        .Q(\i[0][0]_orig [27]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \i_d_r_reg[28] 
       (.C(clk),
        .CE(_05_),
        .D(_03_[28]),
        .Q(\i[0][0]_orig [28]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \i_d_r_reg[29] 
       (.C(clk),
        .CE(_05_),
        .D(_03_[29]),
        .Q(\i[0][0]_orig [29]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \i_d_r_reg[2] 
       (.C(clk),
        .CE(_05_),
        .D(_03_[2]),
        .Q(\i[0][0]_orig [2]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \i_d_r_reg[30] 
       (.C(clk),
        .CE(_05_),
        .D(_03_[30]),
        .Q(\i[0][0]_orig [30]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \i_d_r_reg[31] 
       (.C(clk),
        .CE(_05_),
        .D(_03_[31]),
        .Q(\i[0][0]_orig [31]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \i_d_r_reg[3] 
       (.C(clk),
        .CE(_05_),
        .D(_03_[3]),
        .Q(\i[0][0]_orig [3]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \i_d_r_reg[4] 
       (.C(clk),
        .CE(_05_),
        .D(_03_[4]),
        .Q(\i[0][0]_orig [4]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \i_d_r_reg[5] 
       (.C(clk),
        .CE(_05_),
        .D(_03_[5]),
        .Q(\i[0][0]_orig [5]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \i_d_r_reg[6] 
       (.C(clk),
        .CE(_05_),
        .D(_03_[6]),
        .Q(\i[0][0]_orig [6]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \i_d_r_reg[7] 
       (.C(clk),
        .CE(_05_),
        .D(_03_[7]),
        .Q(\i[0][0]_orig [7]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \i_d_r_reg[8] 
       (.C(clk),
        .CE(_05_),
        .D(_03_[8]),
        .Q(\i[0][0]_orig [8]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \i_d_r_reg[9] 
       (.C(clk),
        .CE(_05_),
        .D(_03_[9]),
        .Q(\i[0][0]_orig [9]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \i_vc_r_reg[0] 
       (.C(clk),
        .CE(_05_),
        .D(_00_),
        .Q(Q[0]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \i_vc_r_reg[2] 
       (.C(clk),
        .CE(_05_),
        .D(regulator_n_37),
        .Q(Q[1]),
        .R(rst));
  (* SOFT_HLUTNM = "soft_lutpair1026" *) 
  LUT3 #(
    .INIT(8'h96)) 
    \i_x_r[0]_i_1 
       (.I0(\i_x_r_reg[0]_0 ),
        .I1(out),
        .I2(\i_x_r_reg[1]_0 [34]),
        .O(_06_[0]));
  (* SOFT_HLUTNM = "soft_lutpair1026" *) 
  LUT3 #(
    .INIT(8'h78)) 
    \i_x_r[1]_i_1 
       (.I0(out),
        .I1(\i_x_r_reg[0]_0 ),
        .I2(\i_x_r_reg[1]_0 [35]),
        .O(_06_[1]));
  FDRE #(
    .INIT(1'b0)) 
    \i_x_r_reg[0] 
       (.C(clk),
        .CE(_05_),
        .D(_06_[0]),
        .Q(\i[0][0]_orig [34]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \i_x_r_reg[1] 
       (.C(clk),
        .CE(_05_),
        .D(_06_[1]),
        .Q(\i[0][0]_orig [35]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \i_y_r_reg[0] 
       (.C(clk),
        .CE(_05_),
        .D(_02_[0]),
        .Q(\i[0][0]_orig [32]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \i_y_r_reg[1] 
       (.C(clk),
        .CE(_05_),
        .D(_02_[1]),
        .Q(\i[0][0]_orig [33]),
        .R(rst));
  token_bucket_29 regulator
       (.D({regulator_n_37,_00_}),
        .clk(clk),
        .consume(consume),
        .\i_y_r_reg[1] ({\i_x_r_reg[1]_0 [33:32],\i_x_r_reg[1]_0 [0]}),
        .inc_token00_in(NLW_regulator_inc_token00_in_UNCONNECTED),
        .\number_tokens_reg[1]_0 (_02_),
        .out(out),
        .rst(rst),
        .waiting_for_ack_reg(\i[0][0]_orig [36]));
  FDRE #(
    .INIT(1'b0)) 
    waiting_for_ack_reg
       (.C(clk),
        .CE(_05_),
        .D(consume),
        .Q(\i[0][0]_orig [36]),
        .R(rst));
endmodule

(* ORIG_REF_NAME = "credit_bp_rx" *) 
module credit_bp_rx_205
   (\from_north_tx\.vc_credit_gnt ,
    o_empty_reg,
    o_v,
    \i_vc_r_reg[2] ,
    \grant_reg[2] ,
    \o_out_data[31]_INST_0_i_5 ,
    \to_south_rx\.vc_target ,
    o_empty_reg_0,
    p_2_in0_in,
    o_empty_reg_1,
    \i_vc_r_reg[0] ,
    \from_west_tx\.vc_credit_gnt[1]_INST_0_i_7 ,
    \grant_reg[0] ,
    i_ack,
    \to_south_rx\.packet[routeinfo][addr] ,
    \grant_reg[2]_0 ,
    \grant_reg[2]_1 ,
    \i_vc_r_reg[2]_0 ,
    \grant_reg[2]_2 ,
    \grant_reg[1] ,
    \grant_reg[1]_0 ,
    \grant_reg[2]_3 ,
    \grant_reg[2]_4 ,
    \grant_reg[2]_5 ,
    \grant_reg[2]_6 ,
    \grant_reg[2]_7 ,
    \grant_reg[2]_8 ,
    \grant_reg[2]_9 ,
    \grant_reg[2]_10 ,
    \grant_reg[2]_11 ,
    \grant_reg[2]_12 ,
    \grant_reg[2]_13 ,
    \grant_reg[2]_14 ,
    \grant_reg[2]_15 ,
    \grant_reg[2]_16 ,
    \grant_reg[2]_17 ,
    \grant_reg[2]_18 ,
    \grant_reg[2]_19 ,
    \grant_reg[2]_20 ,
    \grant_reg[2]_21 ,
    \grant_reg[2]_22 ,
    \grant_reg[2]_23 ,
    \grant_reg[2]_24 ,
    \grant_reg[2]_25 ,
    \grant_reg[2]_26 ,
    \grant_reg[2]_27 ,
    \grant_reg[2]_28 ,
    \grant_reg[2]_29 ,
    \grant_reg[2]_30 ,
    \grant_reg[2]_31 ,
    \grant_reg[2]_32 ,
    \grant_reg[2]_33 ,
    \grant_reg[2]_34 ,
    E,
    o_empty_reg_2,
    \i_vc_r_reg[0]_0 ,
    rst,
    clk,
    out_v,
    \i_x_r_reg[0] ,
    \fifo_head_reg[0] ,
    \fifo_head_reg[0]_0 ,
    i_vc,
    \fifo_head_reg[0]_1 ,
    \fifo_head_reg[0]_2 ,
    waiting_for_ack_reg,
    \to_south_rx\.vc_target[2]_INST_0_i_1 ,
    \to_south_rx\.vc_target[2]_INST_0_i_1_0 ,
    i_b,
    i_x,
    \fifo_tail_reg[4] ,
    \from_west_tx\.vc_credit_gnt[1]_INST_0_i_1 ,
    \from_west_tx\.vc_credit_gnt[1]_INST_0_i_1_0 ,
    \from_west_tx\.vc_credit_gnt[1]_INST_0_i_1_1 ,
    \from_north_tx\.vc_target ,
    \from_west_tx\.vc_target ,
    i_y,
    \to_south_rx\.vc_credit_gnt ,
    i_wdata);
  output [2:0]\from_north_tx\.vc_credit_gnt ;
  output o_empty_reg;
  output o_v;
  output \i_vc_r_reg[2] ;
  output \grant_reg[2] ;
  output \o_out_data[31]_INST_0_i_5 ;
  output [2:0]\to_south_rx\.vc_target ;
  output o_empty_reg_0;
  output p_2_in0_in;
  output o_empty_reg_1;
  output \i_vc_r_reg[0] ;
  output \from_west_tx\.vc_credit_gnt[1]_INST_0_i_7 ;
  output \grant_reg[0] ;
  output i_ack;
  output [1:0]\to_south_rx\.packet[routeinfo][addr] ;
  output \grant_reg[2]_0 ;
  output \grant_reg[2]_1 ;
  output \i_vc_r_reg[2]_0 ;
  output \grant_reg[2]_2 ;
  output \grant_reg[1] ;
  output \grant_reg[1]_0 ;
  output \grant_reg[2]_3 ;
  output \grant_reg[2]_4 ;
  output \grant_reg[2]_5 ;
  output \grant_reg[2]_6 ;
  output \grant_reg[2]_7 ;
  output \grant_reg[2]_8 ;
  output \grant_reg[2]_9 ;
  output \grant_reg[2]_10 ;
  output \grant_reg[2]_11 ;
  output \grant_reg[2]_12 ;
  output \grant_reg[2]_13 ;
  output \grant_reg[2]_14 ;
  output \grant_reg[2]_15 ;
  output \grant_reg[2]_16 ;
  output \grant_reg[2]_17 ;
  output \grant_reg[2]_18 ;
  output \grant_reg[2]_19 ;
  output \grant_reg[2]_20 ;
  output \grant_reg[2]_21 ;
  output \grant_reg[2]_22 ;
  output \grant_reg[2]_23 ;
  output \grant_reg[2]_24 ;
  output \grant_reg[2]_25 ;
  output \grant_reg[2]_26 ;
  output \grant_reg[2]_27 ;
  output \grant_reg[2]_28 ;
  output \grant_reg[2]_29 ;
  output \grant_reg[2]_30 ;
  output \grant_reg[2]_31 ;
  output \grant_reg[2]_32 ;
  output \grant_reg[2]_33 ;
  output \grant_reg[2]_34 ;
  output [0:0]E;
  output [0:0]o_empty_reg_2;
  output [0:0]\i_vc_r_reg[0]_0 ;
  input rst;
  input clk;
  input out_v;
  input \i_x_r_reg[0] ;
  input \fifo_head_reg[0] ;
  input \fifo_head_reg[0]_0 ;
  input [2:0]i_vc;
  input \fifo_head_reg[0]_1 ;
  input \fifo_head_reg[0]_2 ;
  input waiting_for_ack_reg;
  input \to_south_rx\.vc_target[2]_INST_0_i_1 ;
  input \to_south_rx\.vc_target[2]_INST_0_i_1_0 ;
  input [2:0]i_b;
  input [1:0]i_x;
  input \fifo_tail_reg[4] ;
  input \from_west_tx\.vc_credit_gnt[1]_INST_0_i_1 ;
  input \from_west_tx\.vc_credit_gnt[1]_INST_0_i_1_0 ;
  input \from_west_tx\.vc_credit_gnt[1]_INST_0_i_1_1 ;
  input [2:0]\from_north_tx\.vc_target ;
  input [1:0]\from_west_tx\.vc_target ;
  input [1:0]i_y;
  input [2:0]\to_south_rx\.vc_credit_gnt ;
  input [35:0]i_wdata;

  wire [0:0]E;
  wire clk;
  wire \fifo_head_reg[0] ;
  wire \fifo_head_reg[0]_0 ;
  wire \fifo_head_reg[0]_1 ;
  wire \fifo_head_reg[0]_2 ;
  wire \fifo_tail_reg[4] ;
  wire [2:0]\^from_north_tx\.vc_credit_gnt ;
  wire [2:0]\from_north_tx\.vc_target ;
  wire \from_west_tx\.vc_credit_gnt[1]_INST_0_i_1 ;
  wire \from_west_tx\.vc_credit_gnt[1]_INST_0_i_1_0 ;
  wire \from_west_tx\.vc_credit_gnt[1]_INST_0_i_1_1 ;
  wire \from_west_tx\.vc_credit_gnt[1]_INST_0_i_7 ;
  wire \gen_vc_logic[0].vc_fifo_n_38 ;
  wire \gen_vc_logic[0].vc_fifo_n_43 ;
  wire \gen_vc_logic[0].vc_fifo_n_44 ;
  wire \gen_vc_logic[0].vc_fifo_n_45 ;
  wire \gen_vc_logic[0].vc_fifo_n_46 ;
  wire \gen_vc_logic[0].vc_fifo_n_47 ;
  wire \gen_vc_logic[0].vc_fifo_n_48 ;
  wire \gen_vc_logic[0].vc_fifo_n_49 ;
  wire \gen_vc_logic[0].vc_fifo_n_50 ;
  wire \gen_vc_logic[0].vc_fifo_n_51 ;
  wire \gen_vc_logic[0].vc_fifo_n_52 ;
  wire \gen_vc_logic[0].vc_fifo_n_53 ;
  wire \gen_vc_logic[0].vc_fifo_n_54 ;
  wire \gen_vc_logic[0].vc_fifo_n_55 ;
  wire \gen_vc_logic[0].vc_fifo_n_56 ;
  wire \gen_vc_logic[0].vc_fifo_n_57 ;
  wire \gen_vc_logic[0].vc_fifo_n_58 ;
  wire \gen_vc_logic[0].vc_fifo_n_59 ;
  wire \gen_vc_logic[0].vc_fifo_n_60 ;
  wire \gen_vc_logic[0].vc_fifo_n_61 ;
  wire \gen_vc_logic[0].vc_fifo_n_62 ;
  wire \gen_vc_logic[0].vc_fifo_n_63 ;
  wire \gen_vc_logic[0].vc_fifo_n_64 ;
  wire \gen_vc_logic[0].vc_fifo_n_65 ;
  wire \gen_vc_logic[0].vc_fifo_n_66 ;
  wire \gen_vc_logic[0].vc_fifo_n_67 ;
  wire \gen_vc_logic[0].vc_fifo_n_68 ;
  wire \gen_vc_logic[0].vc_fifo_n_69 ;
  wire \gen_vc_logic[0].vc_fifo_n_70 ;
  wire \gen_vc_logic[0].vc_fifo_n_71 ;
  wire \gen_vc_logic[0].vc_fifo_n_72 ;
  wire \gen_vc_logic[0].vc_fifo_n_73 ;
  wire \gen_vc_logic[0].vc_fifo_n_74 ;
  wire \gen_vc_logic[1].vc_fifo_n_37 ;
  wire \gen_vc_logic[1].vc_fifo_n_42 ;
  wire \gen_vc_logic[1].vc_fifo_n_43 ;
  wire \gen_vc_logic[1].vc_fifo_n_44 ;
  wire \gen_vc_logic[1].vc_fifo_n_45 ;
  wire \gen_vc_logic[1].vc_fifo_n_46 ;
  wire \gen_vc_logic[1].vc_fifo_n_47 ;
  wire \gen_vc_logic[1].vc_fifo_n_48 ;
  wire \gen_vc_logic[1].vc_fifo_n_49 ;
  wire \gen_vc_logic[1].vc_fifo_n_50 ;
  wire \gen_vc_logic[1].vc_fifo_n_51 ;
  wire \gen_vc_logic[1].vc_fifo_n_52 ;
  wire \gen_vc_logic[1].vc_fifo_n_53 ;
  wire \gen_vc_logic[1].vc_fifo_n_54 ;
  wire \gen_vc_logic[1].vc_fifo_n_55 ;
  wire \gen_vc_logic[1].vc_fifo_n_56 ;
  wire \gen_vc_logic[1].vc_fifo_n_57 ;
  wire \gen_vc_logic[1].vc_fifo_n_58 ;
  wire \gen_vc_logic[1].vc_fifo_n_59 ;
  wire \gen_vc_logic[1].vc_fifo_n_60 ;
  wire \gen_vc_logic[1].vc_fifo_n_61 ;
  wire \gen_vc_logic[1].vc_fifo_n_62 ;
  wire \gen_vc_logic[1].vc_fifo_n_63 ;
  wire \gen_vc_logic[1].vc_fifo_n_64 ;
  wire \gen_vc_logic[1].vc_fifo_n_65 ;
  wire \gen_vc_logic[1].vc_fifo_n_66 ;
  wire \gen_vc_logic[1].vc_fifo_n_67 ;
  wire \gen_vc_logic[1].vc_fifo_n_68 ;
  wire \gen_vc_logic[1].vc_fifo_n_69 ;
  wire \gen_vc_logic[1].vc_fifo_n_70 ;
  wire \gen_vc_logic[1].vc_fifo_n_71 ;
  wire \gen_vc_logic[1].vc_fifo_n_72 ;
  wire \gen_vc_logic[1].vc_fifo_n_73 ;
  wire \gen_vc_logic[2].vc_fifo_n_38 ;
  wire \gen_vc_logic[2].vc_fifo_n_43 ;
  wire \gen_vc_logic[2].vc_fifo_n_44 ;
  wire \gen_vc_logic[2].vc_fifo_n_45 ;
  wire \gen_vc_logic[2].vc_fifo_n_46 ;
  wire \gen_vc_logic[2].vc_fifo_n_47 ;
  wire \gen_vc_logic[2].vc_fifo_n_48 ;
  wire \gen_vc_logic[2].vc_fifo_n_49 ;
  wire \gen_vc_logic[2].vc_fifo_n_50 ;
  wire \gen_vc_logic[2].vc_fifo_n_51 ;
  wire \gen_vc_logic[2].vc_fifo_n_52 ;
  wire \gen_vc_logic[2].vc_fifo_n_53 ;
  wire \gen_vc_logic[2].vc_fifo_n_54 ;
  wire \gen_vc_logic[2].vc_fifo_n_55 ;
  wire \gen_vc_logic[2].vc_fifo_n_56 ;
  wire \gen_vc_logic[2].vc_fifo_n_57 ;
  wire \gen_vc_logic[2].vc_fifo_n_58 ;
  wire \gen_vc_logic[2].vc_fifo_n_59 ;
  wire \gen_vc_logic[2].vc_fifo_n_60 ;
  wire \gen_vc_logic[2].vc_fifo_n_61 ;
  wire \gen_vc_logic[2].vc_fifo_n_62 ;
  wire \gen_vc_logic[2].vc_fifo_n_63 ;
  wire \gen_vc_logic[2].vc_fifo_n_64 ;
  wire \gen_vc_logic[2].vc_fifo_n_65 ;
  wire \gen_vc_logic[2].vc_fifo_n_66 ;
  wire \gen_vc_logic[2].vc_fifo_n_67 ;
  wire \gen_vc_logic[2].vc_fifo_n_68 ;
  wire \gen_vc_logic[2].vc_fifo_n_69 ;
  wire \gen_vc_logic[2].vc_fifo_n_70 ;
  wire \gen_vc_logic[2].vc_fifo_n_71 ;
  wire \gen_vc_logic[2].vc_fifo_n_72 ;
  wire \gen_vc_logic[2].vc_fifo_n_73 ;
  wire \gen_vc_logic[2].vc_fifo_n_74 ;
  wire \grant_reg[0] ;
  wire \grant_reg[1] ;
  wire \grant_reg[2] ;
  wire \grant_reg[2]_0 ;
  wire \grant_reg[2]_1 ;
  wire \grant_reg[2]_10 ;
  wire \grant_reg[2]_11 ;
  wire \grant_reg[2]_12 ;
  wire \grant_reg[2]_13 ;
  wire \grant_reg[2]_14 ;
  wire \grant_reg[2]_15 ;
  wire \grant_reg[2]_16 ;
  wire \grant_reg[2]_17 ;
  wire \grant_reg[2]_18 ;
  wire \grant_reg[2]_19 ;
  wire \grant_reg[2]_2 ;
  wire \grant_reg[2]_20 ;
  wire \grant_reg[2]_21 ;
  wire \grant_reg[2]_22 ;
  wire \grant_reg[2]_23 ;
  wire \grant_reg[2]_24 ;
  wire \grant_reg[2]_25 ;
  wire \grant_reg[2]_26 ;
  wire \grant_reg[2]_27 ;
  wire \grant_reg[2]_28 ;
  wire \grant_reg[2]_29 ;
  wire \grant_reg[2]_3 ;
  wire \grant_reg[2]_30 ;
  wire \grant_reg[2]_31 ;
  wire \grant_reg[2]_32 ;
  wire \grant_reg[2]_33 ;
  wire \grant_reg[2]_34 ;
  wire \grant_reg[2]_4 ;
  wire \grant_reg[2]_5 ;
  wire \grant_reg[2]_6 ;
  wire \grant_reg[2]_7 ;
  wire \grant_reg[2]_8 ;
  wire \grant_reg[2]_9 ;
  wire i_ack;
  wire [2:0]i_b;
  wire [2:0]i_vc;
  wire \i_vc_r_reg[0] ;
  wire [0:0]\i_vc_r_reg[0]_0 ;
  wire [35:0]i_wdata;
  wire [1:0]i_x;
  wire \i_x_r_reg[0] ;
  wire [1:0]i_y;
  wire o_empty;
  wire \^o_empty_reg ;
  wire o_empty_reg_0;
  wire o_empty_reg_1;
  wire [0:0]o_empty_reg_2;
  wire \o_out_data[31]_INST_0_i_5 ;
  wire o_v;
  wire out_v;
  wire [35:32]\rdata_e[0]_0 ;
  wire [35:32]\rdata_e[1]_1 ;
  wire [35:32]\rdata_e[2]_2 ;
  wire rst;
  wire [1:0]\to_south_rx\.packet[routeinfo][addr] ;
  wire \to_south_rx\.vc_target[2]_INST_0_i_1 ;
  wire \to_south_rx\.vc_target[2]_INST_0_i_1_0 ;
  wire waiting_for_ack_reg;
  wire \NLW_arb_grant_reg[1]_1_UNCONNECTED ;
  wire \NLW_arb_grant_reg[2]_1_UNCONNECTED ;
  wire \NLW_arb_i_vc_r_reg[2]_UNCONNECTED ;
  wire \NLW_arb_i_vc_r_reg[2]_0_UNCONNECTED ;
  wire [1:0]\NLW_arb_from_north_tx\.vc_target_UNCONNECTED ;
  wire [1:0]\NLW_arb_from_west_tx\.vc_target_UNCONNECTED ;
  wire [2:1]NLW_arb_i_b_UNCONNECTED;
  wire [2:0]\NLW_arb_to_south_rx\.vc_credit_gnt_UNCONNECTED ;
  wire [2:0]\NLW_arb_to_south_rx\.vc_target_UNCONNECTED ;

  matrix_arbiter_212 arb
       (.D(\gen_vc_logic[0].vc_fifo_n_38 ),
        .E(E),
        .clk(clk),
        .\fifo_head_reg[0] (\fifo_head_reg[0] ),
        .\fifo_head_reg[0]_0 (\fifo_head_reg[0]_0 ),
        .\fifo_head_reg[0]_1 (\fifo_head_reg[0]_1 ),
        .\fifo_head_reg[0]_2 (\fifo_head_reg[0]_2 ),
        .\fifo_tail_reg[4] (\^o_empty_reg ),
        .\fifo_tail_reg[4]_0 (\fifo_tail_reg[4] ),
        .\from_north_tx\.vc_target (\NLW_arb_from_north_tx\.vc_target_UNCONNECTED [1:0]),
        .\from_west_tx\.vc_credit_gnt[1]_INST_0_i_1 (\from_west_tx\.vc_credit_gnt[1]_INST_0_i_1 ),
        .\from_west_tx\.vc_credit_gnt[1]_INST_0_i_1_0 (\from_west_tx\.vc_credit_gnt[1]_INST_0_i_1_0 ),
        .\from_west_tx\.vc_credit_gnt[1]_INST_0_i_1_1 (\from_west_tx\.vc_credit_gnt[1]_INST_0_i_1_1 ),
        .\from_west_tx\.vc_credit_gnt[1]_INST_0_i_7 (\from_west_tx\.vc_credit_gnt[1]_INST_0_i_7 ),
        .\from_west_tx\.vc_target (\NLW_arb_from_west_tx\.vc_target_UNCONNECTED [1:0]),
        .\grant_reg[0]_0 (\grant_reg[0] ),
        .\grant_reg[1]_0 (\grant_reg[1] ),
        .\grant_reg[1]_1 (\NLW_arb_grant_reg[1]_1_UNCONNECTED ),
        .\grant_reg[1]_2 (\gen_vc_logic[1].vc_fifo_n_37 ),
        .\grant_reg[2]_0 (\grant_reg[2] ),
        .\grant_reg[2]_1 (\NLW_arb_grant_reg[2]_1_UNCONNECTED ),
        .\grant_reg[2]_10 (\grant_reg[2]_8 ),
        .\grant_reg[2]_11 (\grant_reg[2]_9 ),
        .\grant_reg[2]_12 (\grant_reg[2]_10 ),
        .\grant_reg[2]_13 (\grant_reg[2]_11 ),
        .\grant_reg[2]_14 (\grant_reg[2]_12 ),
        .\grant_reg[2]_15 (\grant_reg[2]_13 ),
        .\grant_reg[2]_16 (\grant_reg[2]_14 ),
        .\grant_reg[2]_17 (\grant_reg[2]_15 ),
        .\grant_reg[2]_18 (\grant_reg[2]_16 ),
        .\grant_reg[2]_19 (\grant_reg[2]_17 ),
        .\grant_reg[2]_2 (\grant_reg[2]_0 ),
        .\grant_reg[2]_20 (\grant_reg[2]_18 ),
        .\grant_reg[2]_21 (\grant_reg[2]_19 ),
        .\grant_reg[2]_22 (\grant_reg[2]_20 ),
        .\grant_reg[2]_23 (\grant_reg[2]_21 ),
        .\grant_reg[2]_24 (\grant_reg[2]_22 ),
        .\grant_reg[2]_25 (\grant_reg[2]_23 ),
        .\grant_reg[2]_26 (\grant_reg[2]_24 ),
        .\grant_reg[2]_27 (\grant_reg[2]_25 ),
        .\grant_reg[2]_28 (\grant_reg[2]_26 ),
        .\grant_reg[2]_29 (\grant_reg[2]_27 ),
        .\grant_reg[2]_3 (\grant_reg[2]_1 ),
        .\grant_reg[2]_30 (\grant_reg[2]_28 ),
        .\grant_reg[2]_31 (\grant_reg[2]_29 ),
        .\grant_reg[2]_32 (\grant_reg[2]_30 ),
        .\grant_reg[2]_33 (\grant_reg[2]_31 ),
        .\grant_reg[2]_34 (\grant_reg[2]_32 ),
        .\grant_reg[2]_35 (\grant_reg[2]_33 ),
        .\grant_reg[2]_36 (\grant_reg[2]_34 ),
        .\grant_reg[2]_37 (\gen_vc_logic[2].vc_fifo_n_38 ),
        .\grant_reg[2]_4 (\grant_reg[2]_2 ),
        .\grant_reg[2]_5 (\grant_reg[2]_3 ),
        .\grant_reg[2]_6 (\grant_reg[2]_4 ),
        .\grant_reg[2]_7 (\grant_reg[2]_5 ),
        .\grant_reg[2]_8 (\grant_reg[2]_6 ),
        .\grant_reg[2]_9 (\grant_reg[2]_7 ),
        .i_ack(i_ack),
        .i_b({NLW_arb_i_b_UNCONNECTED[2:1],i_b[0]}),
        .i_vc(i_vc),
        .\i_vc_r_reg[0] (\i_vc_r_reg[0] ),
        .\i_vc_r_reg[0]_0 (\i_vc_r_reg[0]_0 ),
        .\i_vc_r_reg[2] (\NLW_arb_i_vc_r_reg[2]_UNCONNECTED ),
        .\i_vc_r_reg[2]_0 (\NLW_arb_i_vc_r_reg[2]_0_UNCONNECTED ),
        .i_x(i_x),
        .\i_x_r_reg[0] (\i_x_r_reg[0] ),
        .i_y(i_y),
        .o_empty(o_empty),
        .o_empty_reg(o_empty_reg_0),
        .o_empty_reg_0(o_empty_reg_1),
        .o_empty_reg_1(\^from_north_tx\.vc_credit_gnt [2]),
        .o_empty_reg_2(\^from_north_tx\.vc_credit_gnt [1]),
        .o_empty_reg_3(\^from_north_tx\.vc_credit_gnt [0]),
        .o_empty_reg_4(o_empty_reg_2),
        .\o_out_data[31]_INST_0_i_5_0 (\o_out_data[31]_INST_0_i_5 ),
        .\o_out_x[1]_INST_0_0 ({\rdata_e[1]_1 ,\gen_vc_logic[1].vc_fifo_n_42 ,\gen_vc_logic[1].vc_fifo_n_43 ,\gen_vc_logic[1].vc_fifo_n_44 ,\gen_vc_logic[1].vc_fifo_n_45 ,\gen_vc_logic[1].vc_fifo_n_46 ,\gen_vc_logic[1].vc_fifo_n_47 ,\gen_vc_logic[1].vc_fifo_n_48 ,\gen_vc_logic[1].vc_fifo_n_49 ,\gen_vc_logic[1].vc_fifo_n_50 ,\gen_vc_logic[1].vc_fifo_n_51 ,\gen_vc_logic[1].vc_fifo_n_52 ,\gen_vc_logic[1].vc_fifo_n_53 ,\gen_vc_logic[1].vc_fifo_n_54 ,\gen_vc_logic[1].vc_fifo_n_55 ,\gen_vc_logic[1].vc_fifo_n_56 ,\gen_vc_logic[1].vc_fifo_n_57 ,\gen_vc_logic[1].vc_fifo_n_58 ,\gen_vc_logic[1].vc_fifo_n_59 ,\gen_vc_logic[1].vc_fifo_n_60 ,\gen_vc_logic[1].vc_fifo_n_61 ,\gen_vc_logic[1].vc_fifo_n_62 ,\gen_vc_logic[1].vc_fifo_n_63 ,\gen_vc_logic[1].vc_fifo_n_64 ,\gen_vc_logic[1].vc_fifo_n_65 ,\gen_vc_logic[1].vc_fifo_n_66 ,\gen_vc_logic[1].vc_fifo_n_67 ,\gen_vc_logic[1].vc_fifo_n_68 ,\gen_vc_logic[1].vc_fifo_n_69 ,\gen_vc_logic[1].vc_fifo_n_70 ,\gen_vc_logic[1].vc_fifo_n_71 ,\gen_vc_logic[1].vc_fifo_n_72 ,\gen_vc_logic[1].vc_fifo_n_73 }),
        .\o_out_x[1]_INST_0_1 ({\rdata_e[0]_0 ,\gen_vc_logic[0].vc_fifo_n_43 ,\gen_vc_logic[0].vc_fifo_n_44 ,\gen_vc_logic[0].vc_fifo_n_45 ,\gen_vc_logic[0].vc_fifo_n_46 ,\gen_vc_logic[0].vc_fifo_n_47 ,\gen_vc_logic[0].vc_fifo_n_48 ,\gen_vc_logic[0].vc_fifo_n_49 ,\gen_vc_logic[0].vc_fifo_n_50 ,\gen_vc_logic[0].vc_fifo_n_51 ,\gen_vc_logic[0].vc_fifo_n_52 ,\gen_vc_logic[0].vc_fifo_n_53 ,\gen_vc_logic[0].vc_fifo_n_54 ,\gen_vc_logic[0].vc_fifo_n_55 ,\gen_vc_logic[0].vc_fifo_n_56 ,\gen_vc_logic[0].vc_fifo_n_57 ,\gen_vc_logic[0].vc_fifo_n_58 ,\gen_vc_logic[0].vc_fifo_n_59 ,\gen_vc_logic[0].vc_fifo_n_60 ,\gen_vc_logic[0].vc_fifo_n_61 ,\gen_vc_logic[0].vc_fifo_n_62 ,\gen_vc_logic[0].vc_fifo_n_63 ,\gen_vc_logic[0].vc_fifo_n_64 ,\gen_vc_logic[0].vc_fifo_n_65 ,\gen_vc_logic[0].vc_fifo_n_66 ,\gen_vc_logic[0].vc_fifo_n_67 ,\gen_vc_logic[0].vc_fifo_n_68 ,\gen_vc_logic[0].vc_fifo_n_69 ,\gen_vc_logic[0].vc_fifo_n_70 ,\gen_vc_logic[0].vc_fifo_n_71 ,\gen_vc_logic[0].vc_fifo_n_72 ,\gen_vc_logic[0].vc_fifo_n_73 ,\gen_vc_logic[0].vc_fifo_n_74 }),
        .o_rdata({\rdata_e[2]_2 ,\gen_vc_logic[2].vc_fifo_n_43 ,\gen_vc_logic[2].vc_fifo_n_44 ,\gen_vc_logic[2].vc_fifo_n_45 ,\gen_vc_logic[2].vc_fifo_n_46 ,\gen_vc_logic[2].vc_fifo_n_47 ,\gen_vc_logic[2].vc_fifo_n_48 ,\gen_vc_logic[2].vc_fifo_n_49 ,\gen_vc_logic[2].vc_fifo_n_50 ,\gen_vc_logic[2].vc_fifo_n_51 ,\gen_vc_logic[2].vc_fifo_n_52 ,\gen_vc_logic[2].vc_fifo_n_53 ,\gen_vc_logic[2].vc_fifo_n_54 ,\gen_vc_logic[2].vc_fifo_n_55 ,\gen_vc_logic[2].vc_fifo_n_56 ,\gen_vc_logic[2].vc_fifo_n_57 ,\gen_vc_logic[2].vc_fifo_n_58 ,\gen_vc_logic[2].vc_fifo_n_59 ,\gen_vc_logic[2].vc_fifo_n_60 ,\gen_vc_logic[2].vc_fifo_n_61 ,\gen_vc_logic[2].vc_fifo_n_62 ,\gen_vc_logic[2].vc_fifo_n_63 ,\gen_vc_logic[2].vc_fifo_n_64 ,\gen_vc_logic[2].vc_fifo_n_65 ,\gen_vc_logic[2].vc_fifo_n_66 ,\gen_vc_logic[2].vc_fifo_n_67 ,\gen_vc_logic[2].vc_fifo_n_68 ,\gen_vc_logic[2].vc_fifo_n_69 ,\gen_vc_logic[2].vc_fifo_n_70 ,\gen_vc_logic[2].vc_fifo_n_71 ,\gen_vc_logic[2].vc_fifo_n_72 ,\gen_vc_logic[2].vc_fifo_n_73 ,\gen_vc_logic[2].vc_fifo_n_74 }),
        .o_v(o_v),
        .out_v(out_v),
        .rst(rst),
        .\to_south_rx\.packet[routeinfo][addr] (\to_south_rx\.packet[routeinfo][addr] ),
        .\to_south_rx\.vc_credit_gnt (\NLW_arb_to_south_rx\.vc_credit_gnt_UNCONNECTED [2:0]),
        .\to_south_rx\.vc_target (\NLW_arb_to_south_rx\.vc_target_UNCONNECTED [2:0]),
        .\to_south_rx\.vc_target[2]_INST_0_i_1_0 (\to_south_rx\.vc_target[2]_INST_0_i_1 ),
        .\to_south_rx\.vc_target[2]_INST_0_i_1_1 (\to_south_rx\.vc_target[2]_INST_0_i_1_0 ),
        .waiting_for_ack_reg(waiting_for_ack_reg));
  fifo32_213 \gen_vc_logic[0].vc_fifo 
       (.D(\gen_vc_logic[0].vc_fifo_n_38 ),
        .clk(clk),
        .\fifo_tail_reg[4]_0 (\^from_north_tx\.vc_credit_gnt [0]),
        .\from_north_tx\.vc_target (\from_north_tx\.vc_target [0]),
        .\grant_reg[0] (\gen_vc_logic[1].vc_fifo_n_37 ),
        .\grant_reg[0]_0 (\^o_empty_reg ),
        .\grant_reg[0]_1 (\o_out_data[31]_INST_0_i_5 ),
        .i_wdata(i_wdata),
        .o_empty(o_empty),
        .o_rdata({\rdata_e[0]_0 ,\gen_vc_logic[0].vc_fifo_n_43 ,\gen_vc_logic[0].vc_fifo_n_44 ,\gen_vc_logic[0].vc_fifo_n_45 ,\gen_vc_logic[0].vc_fifo_n_46 ,\gen_vc_logic[0].vc_fifo_n_47 ,\gen_vc_logic[0].vc_fifo_n_48 ,\gen_vc_logic[0].vc_fifo_n_49 ,\gen_vc_logic[0].vc_fifo_n_50 ,\gen_vc_logic[0].vc_fifo_n_51 ,\gen_vc_logic[0].vc_fifo_n_52 ,\gen_vc_logic[0].vc_fifo_n_53 ,\gen_vc_logic[0].vc_fifo_n_54 ,\gen_vc_logic[0].vc_fifo_n_55 ,\gen_vc_logic[0].vc_fifo_n_56 ,\gen_vc_logic[0].vc_fifo_n_57 ,\gen_vc_logic[0].vc_fifo_n_58 ,\gen_vc_logic[0].vc_fifo_n_59 ,\gen_vc_logic[0].vc_fifo_n_60 ,\gen_vc_logic[0].vc_fifo_n_61 ,\gen_vc_logic[0].vc_fifo_n_62 ,\gen_vc_logic[0].vc_fifo_n_63 ,\gen_vc_logic[0].vc_fifo_n_64 ,\gen_vc_logic[0].vc_fifo_n_65 ,\gen_vc_logic[0].vc_fifo_n_66 ,\gen_vc_logic[0].vc_fifo_n_67 ,\gen_vc_logic[0].vc_fifo_n_68 ,\gen_vc_logic[0].vc_fifo_n_69 ,\gen_vc_logic[0].vc_fifo_n_70 ,\gen_vc_logic[0].vc_fifo_n_71 ,\gen_vc_logic[0].vc_fifo_n_72 ,\gen_vc_logic[0].vc_fifo_n_73 ,\gen_vc_logic[0].vc_fifo_n_74 }),
        .rst(rst));
  fifo32_214 \gen_vc_logic[1].vc_fifo 
       (.clk(clk),
        .\fifo_tail_reg[4]_0 (\^from_north_tx\.vc_credit_gnt [1]),
        .\from_north_tx\.vc_target (\from_north_tx\.vc_target [1]),
        .i_wdata(i_wdata),
        .o_empty_reg_0(\gen_vc_logic[1].vc_fifo_n_37 ),
        .o_rdata({\rdata_e[1]_1 ,\gen_vc_logic[1].vc_fifo_n_42 ,\gen_vc_logic[1].vc_fifo_n_43 ,\gen_vc_logic[1].vc_fifo_n_44 ,\gen_vc_logic[1].vc_fifo_n_45 ,\gen_vc_logic[1].vc_fifo_n_46 ,\gen_vc_logic[1].vc_fifo_n_47 ,\gen_vc_logic[1].vc_fifo_n_48 ,\gen_vc_logic[1].vc_fifo_n_49 ,\gen_vc_logic[1].vc_fifo_n_50 ,\gen_vc_logic[1].vc_fifo_n_51 ,\gen_vc_logic[1].vc_fifo_n_52 ,\gen_vc_logic[1].vc_fifo_n_53 ,\gen_vc_logic[1].vc_fifo_n_54 ,\gen_vc_logic[1].vc_fifo_n_55 ,\gen_vc_logic[1].vc_fifo_n_56 ,\gen_vc_logic[1].vc_fifo_n_57 ,\gen_vc_logic[1].vc_fifo_n_58 ,\gen_vc_logic[1].vc_fifo_n_59 ,\gen_vc_logic[1].vc_fifo_n_60 ,\gen_vc_logic[1].vc_fifo_n_61 ,\gen_vc_logic[1].vc_fifo_n_62 ,\gen_vc_logic[1].vc_fifo_n_63 ,\gen_vc_logic[1].vc_fifo_n_64 ,\gen_vc_logic[1].vc_fifo_n_65 ,\gen_vc_logic[1].vc_fifo_n_66 ,\gen_vc_logic[1].vc_fifo_n_67 ,\gen_vc_logic[1].vc_fifo_n_68 ,\gen_vc_logic[1].vc_fifo_n_69 ,\gen_vc_logic[1].vc_fifo_n_70 ,\gen_vc_logic[1].vc_fifo_n_71 ,\gen_vc_logic[1].vc_fifo_n_72 ,\gen_vc_logic[1].vc_fifo_n_73 }),
        .rst(rst));
  fifo32_215 \gen_vc_logic[2].vc_fifo 
       (.clk(clk),
        .\fifo_tail_reg[4]_0 (\^from_north_tx\.vc_credit_gnt [2]),
        .\from_north_tx\.vc_target (\from_north_tx\.vc_target [2]),
        .\grant_reg[2] (\o_out_data[31]_INST_0_i_5 ),
        .i_wdata(i_wdata),
        .o_empty_reg_0(\^o_empty_reg ),
        .o_empty_reg_1(\gen_vc_logic[2].vc_fifo_n_38 ),
        .o_rdata({\rdata_e[2]_2 ,\gen_vc_logic[2].vc_fifo_n_43 ,\gen_vc_logic[2].vc_fifo_n_44 ,\gen_vc_logic[2].vc_fifo_n_45 ,\gen_vc_logic[2].vc_fifo_n_46 ,\gen_vc_logic[2].vc_fifo_n_47 ,\gen_vc_logic[2].vc_fifo_n_48 ,\gen_vc_logic[2].vc_fifo_n_49 ,\gen_vc_logic[2].vc_fifo_n_50 ,\gen_vc_logic[2].vc_fifo_n_51 ,\gen_vc_logic[2].vc_fifo_n_52 ,\gen_vc_logic[2].vc_fifo_n_53 ,\gen_vc_logic[2].vc_fifo_n_54 ,\gen_vc_logic[2].vc_fifo_n_55 ,\gen_vc_logic[2].vc_fifo_n_56 ,\gen_vc_logic[2].vc_fifo_n_57 ,\gen_vc_logic[2].vc_fifo_n_58 ,\gen_vc_logic[2].vc_fifo_n_59 ,\gen_vc_logic[2].vc_fifo_n_60 ,\gen_vc_logic[2].vc_fifo_n_61 ,\gen_vc_logic[2].vc_fifo_n_62 ,\gen_vc_logic[2].vc_fifo_n_63 ,\gen_vc_logic[2].vc_fifo_n_64 ,\gen_vc_logic[2].vc_fifo_n_65 ,\gen_vc_logic[2].vc_fifo_n_66 ,\gen_vc_logic[2].vc_fifo_n_67 ,\gen_vc_logic[2].vc_fifo_n_68 ,\gen_vc_logic[2].vc_fifo_n_69 ,\gen_vc_logic[2].vc_fifo_n_70 ,\gen_vc_logic[2].vc_fifo_n_71 ,\gen_vc_logic[2].vc_fifo_n_72 ,\gen_vc_logic[2].vc_fifo_n_73 ,\gen_vc_logic[2].vc_fifo_n_74 }),
        .rst(rst));
endmodule

(* ORIG_REF_NAME = "credit_bp_rx" *) 
module credit_bp_rx__parameterized0_207
   (\from_west_tx\.vc_credit_gnt ,
    \to_south_rx\.packet[routeinfo][addr] ,
    \i_vc_r_reg[0] ,
    done,
    o_empty_reg,
    o_empty_reg_0,
    o_empty_reg_1,
    \to_south_rx\.packet[payload][data] ,
    \gen_vc_logic[2].credits_reg[4] ,
    o_empty_reg_2,
    \i_vc_r_reg[2] ,
    o_empty_reg_3,
    o_empty_reg_4,
    \i_vc_r_reg[2]_0 ,
    o_empty_reg_5,
    o_empty_reg_6,
    \to_east_rx\.vc_target ,
    \to_east_rx\.packet[routeinfo][addr] ,
    \to_east_rx\.packet[payload][data] ,
    \grant_reg[2] ,
    \grant_reg[2]_0 ,
    o_empty_reg_7,
    o_empty_reg_8,
    E,
    rst,
    clk,
    i_y,
    \out[0] ,
    \i_y_r_reg[0] ,
    done_INST_0_i_1,
    i_data,
    \out[31] ,
    \out[30] ,
    \out[29] ,
    \out[28] ,
    \out[27] ,
    \out[26] ,
    \out[25] ,
    \out[24] ,
    \out[23] ,
    \out[22] ,
    \out[21] ,
    \out[20] ,
    \out[19] ,
    \out[18] ,
    \out[17] ,
    \out[16] ,
    \out[15] ,
    \out[14] ,
    \out[13] ,
    \out[12] ,
    \out[11] ,
    \out[10] ,
    \out[9] ,
    \out[8] ,
    \out[7] ,
    \out[6] ,
    \out[5] ,
    \out[4] ,
    \out[3] ,
    \out[2] ,
    \out[1] ,
    \out[0]_0 ,
    \i_y_r_reg[1] ,
    \fifo_tail_reg[4] ,
    \fifo_tail_reg[4]_0 ,
    i_vc,
    i_b,
    done_INST_0,
    \from_west_tx\.vc_target ,
    i_v,
    \from_north_tx\.vc_target ,
    p_2_in0_in,
    done_INST_0_i_1_0,
    \fifo_head_reg[4] ,
    i_x,
    \fifo_tail_reg[4]_1 ,
    \fifo_tail_reg[4]_2 ,
    \fifo_tail_reg[4]_3 ,
    \to_east_rx\.vc_credit_gnt ,
    I16);
  output [2:0]\from_west_tx\.vc_credit_gnt ;
  output [1:0]\to_south_rx\.packet[routeinfo][addr] ;
  output \i_vc_r_reg[0] ;
  output done;
  output o_empty_reg;
  output o_empty_reg_0;
  output o_empty_reg_1;
  output [31:0]\to_south_rx\.packet[payload][data] ;
  output \gen_vc_logic[2].credits_reg[4] ;
  output o_empty_reg_2;
  output \i_vc_r_reg[2] ;
  output o_empty_reg_3;
  output o_empty_reg_4;
  output \i_vc_r_reg[2]_0 ;
  output o_empty_reg_5;
  output o_empty_reg_6;
  output [2:0]\to_east_rx\.vc_target ;
  output [3:0]\to_east_rx\.packet[routeinfo][addr] ;
  output [31:0]\to_east_rx\.packet[payload][data] ;
  output \grant_reg[2] ;
  output \grant_reg[2]_0 ;
  output [0:0]o_empty_reg_7;
  output [0:0]o_empty_reg_8;
  output [0:0]E;
  input rst;
  input clk;
  input [1:0]i_y;
  input \out[0] ;
  input \i_y_r_reg[0] ;
  input done_INST_0_i_1;
  input [31:0]i_data;
  input \out[31] ;
  input \out[30] ;
  input \out[29] ;
  input \out[28] ;
  input \out[27] ;
  input \out[26] ;
  input \out[25] ;
  input \out[24] ;
  input \out[23] ;
  input \out[22] ;
  input \out[21] ;
  input \out[20] ;
  input \out[19] ;
  input \out[18] ;
  input \out[17] ;
  input \out[16] ;
  input \out[15] ;
  input \out[14] ;
  input \out[13] ;
  input \out[12] ;
  input \out[11] ;
  input \out[10] ;
  input \out[9] ;
  input \out[8] ;
  input \out[7] ;
  input \out[6] ;
  input \out[5] ;
  input \out[4] ;
  input \out[3] ;
  input \out[2] ;
  input \out[1] ;
  input \out[0]_0 ;
  input \i_y_r_reg[1] ;
  input \fifo_tail_reg[4] ;
  input \fifo_tail_reg[4]_0 ;
  input [2:0]i_vc;
  input [2:0]i_b;
  input done_INST_0;
  input [2:0]\from_west_tx\.vc_target ;
  input i_v;
  input [0:0]\from_north_tx\.vc_target ;
  input p_2_in0_in;
  input done_INST_0_i_1_0;
  input \fifo_head_reg[4] ;
  input [1:0]i_x;
  input \fifo_tail_reg[4]_1 ;
  input \fifo_tail_reg[4]_2 ;
  input \fifo_tail_reg[4]_3 ;
  input [2:0]\to_east_rx\.vc_credit_gnt ;
  input [35:0]I16;

  wire [0:0]E;
  wire [35:0]I16;
  wire arb_n_77;
  wire arb_n_83;
  wire clk;
  wire \fifo_head_reg[4] ;
  wire \fifo_tail_reg[4]_0 ;
  wire \fifo_tail_reg[4]_1 ;
  wire \fifo_tail_reg[4]_2 ;
  wire \fifo_tail_reg[4]_3 ;
  wire [2:0]\^from_west_tx\.vc_credit_gnt ;
  wire [2:0]\from_west_tx\.vc_target ;
  wire \gen_vc_logic[0].vc_fifo_n_37 ;
  wire \gen_vc_logic[0].vc_fifo_n_38 ;
  wire \gen_vc_logic[0].vc_fifo_n_39 ;
  wire \gen_vc_logic[0].vc_fifo_n_45 ;
  wire \gen_vc_logic[0].vc_fifo_n_46 ;
  wire \gen_vc_logic[0].vc_fifo_n_47 ;
  wire \gen_vc_logic[0].vc_fifo_n_48 ;
  wire \gen_vc_logic[0].vc_fifo_n_49 ;
  wire \gen_vc_logic[0].vc_fifo_n_50 ;
  wire \gen_vc_logic[0].vc_fifo_n_51 ;
  wire \gen_vc_logic[0].vc_fifo_n_52 ;
  wire \gen_vc_logic[0].vc_fifo_n_53 ;
  wire \gen_vc_logic[0].vc_fifo_n_54 ;
  wire \gen_vc_logic[0].vc_fifo_n_55 ;
  wire \gen_vc_logic[0].vc_fifo_n_56 ;
  wire \gen_vc_logic[0].vc_fifo_n_57 ;
  wire \gen_vc_logic[0].vc_fifo_n_58 ;
  wire \gen_vc_logic[0].vc_fifo_n_59 ;
  wire \gen_vc_logic[0].vc_fifo_n_60 ;
  wire \gen_vc_logic[0].vc_fifo_n_61 ;
  wire \gen_vc_logic[0].vc_fifo_n_62 ;
  wire \gen_vc_logic[0].vc_fifo_n_63 ;
  wire \gen_vc_logic[0].vc_fifo_n_64 ;
  wire \gen_vc_logic[0].vc_fifo_n_65 ;
  wire \gen_vc_logic[0].vc_fifo_n_66 ;
  wire \gen_vc_logic[0].vc_fifo_n_67 ;
  wire \gen_vc_logic[0].vc_fifo_n_68 ;
  wire \gen_vc_logic[0].vc_fifo_n_69 ;
  wire \gen_vc_logic[0].vc_fifo_n_70 ;
  wire \gen_vc_logic[0].vc_fifo_n_71 ;
  wire \gen_vc_logic[0].vc_fifo_n_72 ;
  wire \gen_vc_logic[0].vc_fifo_n_73 ;
  wire \gen_vc_logic[0].vc_fifo_n_74 ;
  wire \gen_vc_logic[0].vc_fifo_n_75 ;
  wire \gen_vc_logic[0].vc_fifo_n_76 ;
  wire \gen_vc_logic[1].vc_fifo_n_37 ;
  wire \gen_vc_logic[1].vc_fifo_n_43 ;
  wire \gen_vc_logic[1].vc_fifo_n_44 ;
  wire \gen_vc_logic[1].vc_fifo_n_45 ;
  wire \gen_vc_logic[1].vc_fifo_n_46 ;
  wire \gen_vc_logic[1].vc_fifo_n_47 ;
  wire \gen_vc_logic[1].vc_fifo_n_48 ;
  wire \gen_vc_logic[1].vc_fifo_n_49 ;
  wire \gen_vc_logic[1].vc_fifo_n_50 ;
  wire \gen_vc_logic[1].vc_fifo_n_51 ;
  wire \gen_vc_logic[1].vc_fifo_n_52 ;
  wire \gen_vc_logic[1].vc_fifo_n_53 ;
  wire \gen_vc_logic[1].vc_fifo_n_54 ;
  wire \gen_vc_logic[1].vc_fifo_n_55 ;
  wire \gen_vc_logic[1].vc_fifo_n_56 ;
  wire \gen_vc_logic[1].vc_fifo_n_57 ;
  wire \gen_vc_logic[1].vc_fifo_n_58 ;
  wire \gen_vc_logic[1].vc_fifo_n_59 ;
  wire \gen_vc_logic[1].vc_fifo_n_60 ;
  wire \gen_vc_logic[1].vc_fifo_n_61 ;
  wire \gen_vc_logic[1].vc_fifo_n_62 ;
  wire \gen_vc_logic[1].vc_fifo_n_63 ;
  wire \gen_vc_logic[1].vc_fifo_n_64 ;
  wire \gen_vc_logic[1].vc_fifo_n_65 ;
  wire \gen_vc_logic[1].vc_fifo_n_66 ;
  wire \gen_vc_logic[1].vc_fifo_n_67 ;
  wire \gen_vc_logic[1].vc_fifo_n_68 ;
  wire \gen_vc_logic[1].vc_fifo_n_69 ;
  wire \gen_vc_logic[1].vc_fifo_n_70 ;
  wire \gen_vc_logic[1].vc_fifo_n_71 ;
  wire \gen_vc_logic[1].vc_fifo_n_72 ;
  wire \gen_vc_logic[1].vc_fifo_n_73 ;
  wire \gen_vc_logic[1].vc_fifo_n_74 ;
  wire \gen_vc_logic[2].credits_reg[4] ;
  wire \gen_vc_logic[2].vc_fifo_n_37 ;
  wire \gen_vc_logic[2].vc_fifo_n_38 ;
  wire \gen_vc_logic[2].vc_fifo_n_39 ;
  wire \gen_vc_logic[2].vc_fifo_n_47 ;
  wire \gen_vc_logic[2].vc_fifo_n_48 ;
  wire \gen_vc_logic[2].vc_fifo_n_49 ;
  wire \gen_vc_logic[2].vc_fifo_n_50 ;
  wire \gen_vc_logic[2].vc_fifo_n_51 ;
  wire \gen_vc_logic[2].vc_fifo_n_52 ;
  wire \gen_vc_logic[2].vc_fifo_n_53 ;
  wire \gen_vc_logic[2].vc_fifo_n_54 ;
  wire \gen_vc_logic[2].vc_fifo_n_55 ;
  wire \gen_vc_logic[2].vc_fifo_n_56 ;
  wire \gen_vc_logic[2].vc_fifo_n_57 ;
  wire \gen_vc_logic[2].vc_fifo_n_58 ;
  wire \gen_vc_logic[2].vc_fifo_n_59 ;
  wire \gen_vc_logic[2].vc_fifo_n_60 ;
  wire \gen_vc_logic[2].vc_fifo_n_61 ;
  wire \gen_vc_logic[2].vc_fifo_n_62 ;
  wire \gen_vc_logic[2].vc_fifo_n_63 ;
  wire \gen_vc_logic[2].vc_fifo_n_64 ;
  wire \gen_vc_logic[2].vc_fifo_n_65 ;
  wire \gen_vc_logic[2].vc_fifo_n_66 ;
  wire \gen_vc_logic[2].vc_fifo_n_67 ;
  wire \gen_vc_logic[2].vc_fifo_n_68 ;
  wire \gen_vc_logic[2].vc_fifo_n_69 ;
  wire \gen_vc_logic[2].vc_fifo_n_70 ;
  wire \gen_vc_logic[2].vc_fifo_n_71 ;
  wire \gen_vc_logic[2].vc_fifo_n_72 ;
  wire \gen_vc_logic[2].vc_fifo_n_73 ;
  wire \gen_vc_logic[2].vc_fifo_n_74 ;
  wire \gen_vc_logic[2].vc_fifo_n_75 ;
  wire \gen_vc_logic[2].vc_fifo_n_76 ;
  wire \gen_vc_logic[2].vc_fifo_n_77 ;
  wire \gen_vc_logic[2].vc_fifo_n_78 ;
  wire \grant_reg[2] ;
  wire \grant_reg[2]_0 ;
  wire [2:0]i_b;
  wire [31:0]i_data;
  wire [2:0]i_vc;
  wire \i_vc_r_reg[0] ;
  wire \i_vc_r_reg[2] ;
  wire \i_vc_r_reg[2]_0 ;
  wire [1:0]i_y;
  wire \i_y_r_reg[0] ;
  wire \i_y_r_reg[1] ;
  wire o_empty_reg;
  wire o_empty_reg_0;
  wire o_empty_reg_1;
  wire o_empty_reg_2;
  wire o_empty_reg_3;
  wire o_empty_reg_4;
  wire o_empty_reg_5;
  wire o_empty_reg_6;
  wire [0:0]o_empty_reg_7;
  wire [0:0]o_empty_reg_8;
  wire \out[0] ;
  wire \out[0]_0 ;
  wire \out[10] ;
  wire \out[11] ;
  wire \out[12] ;
  wire \out[13] ;
  wire \out[14] ;
  wire \out[15] ;
  wire \out[16] ;
  wire \out[17] ;
  wire \out[18] ;
  wire \out[19] ;
  wire \out[1] ;
  wire \out[20] ;
  wire \out[21] ;
  wire \out[22] ;
  wire \out[23] ;
  wire \out[24] ;
  wire \out[25] ;
  wire \out[26] ;
  wire \out[27] ;
  wire \out[28] ;
  wire \out[29] ;
  wire \out[2] ;
  wire \out[30] ;
  wire \out[31] ;
  wire \out[3] ;
  wire \out[4] ;
  wire \out[5] ;
  wire \out[6] ;
  wire \out[7] ;
  wire \out[8] ;
  wire \out[9] ;
  wire p_1_in;
  wire p_2_in;
  wire p_2_in0_in_3;
  wire [35:32]\rdata_e[0]_0 ;
  wire [35:32]\rdata_e[1]_1 ;
  wire [35:32]\rdata_e[2]_2 ;
  wire rst;
  wire [31:0]\to_south_rx\.packet[payload][data] ;
  wire [1:0]\to_south_rx\.packet[routeinfo][addr] ;
  wire NLW_arb_done_UNCONNECTED;
  wire NLW_arb_done_INST_0_i_1_UNCONNECTED;
  wire NLW_arb_done_INST_0_i_1_0_UNCONNECTED;
  wire \NLW_arb_fifo_tail_reg[4]_0_UNCONNECTED ;
  wire [0:0]NLW_arb_i_b_UNCONNECTED;
  wire [1:0]NLW_arb_i_x_UNCONNECTED;
  wire [31:0]\NLW_arb_to_east_rx\.packet[payload][data]_UNCONNECTED ;
  wire [3:0]\NLW_arb_to_east_rx\.packet[routeinfo][addr]_UNCONNECTED ;
  wire [2:0]\NLW_arb_to_east_rx\.vc_credit_gnt_UNCONNECTED ;
  wire [2:0]\NLW_arb_to_east_rx\.vc_target_UNCONNECTED ;
  wire \NLW_gen_vc_logic[0].vc_fifo_i_ack_INST_0_i_8_UNCONNECTED ;
  wire [1:1]\NLW_gen_vc_logic[0].vc_fifo_i_b_UNCONNECTED ;
  wire [1:1]\NLW_gen_vc_logic[0].vc_fifo_i_vc_UNCONNECTED ;
  wire \NLW_gen_vc_logic[2].vc_fifo_done_INST_0_UNCONNECTED ;
  wire \NLW_gen_vc_logic[2].vc_fifo_done_INST_0_i_1_0_UNCONNECTED ;
  wire \NLW_gen_vc_logic[2].vc_fifo_done_INST_0_i_1_1_UNCONNECTED ;
  wire \NLW_gen_vc_logic[2].vc_fifo_done_INST_0_i_1_2_UNCONNECTED ;
  wire \NLW_gen_vc_logic[2].vc_fifo_i_v_UNCONNECTED ;
  wire \NLW_gen_vc_logic[2].vc_fifo_p_2_in0_in_UNCONNECTED ;
  wire \NLW_gen_vc_logic[2].vc_fifo_waiting_for_ack_reg_UNCONNECTED ;
  wire [0:0]\NLW_gen_vc_logic[2].vc_fifo_from_north_tx\.vc_target_UNCONNECTED ;
  wire [0:0]\NLW_gen_vc_logic[2].vc_fifo_i_b_UNCONNECTED ;
  wire [0:0]\NLW_gen_vc_logic[2].vc_fifo_i_vc_UNCONNECTED ;

  matrix_arbiter_208 arb
       (.D({\gen_vc_logic[2].vc_fifo_n_38 ,\gen_vc_logic[2].vc_fifo_n_39 ,\gen_vc_logic[0].vc_fifo_n_38 }),
        .E(E),
        .Q({p_2_in0_in_3,p_1_in,p_2_in}),
        .clk(clk),
        .done(NLW_arb_done_UNCONNECTED),
        .done_INST_0_i_1(NLW_arb_done_INST_0_i_1_UNCONNECTED),
        .done_INST_0_i_1_0(NLW_arb_done_INST_0_i_1_0_UNCONNECTED),
        .\fifo_head_reg[4] (\fifo_head_reg[4] ),
        .\fifo_tail_reg[0] (\gen_vc_logic[2].vc_fifo_n_37 ),
        .\fifo_tail_reg[0]_0 (\gen_vc_logic[0].vc_fifo_n_37 ),
        .\fifo_tail_reg[4] (\gen_vc_logic[0].vc_fifo_n_39 ),
        .\fifo_tail_reg[4]_0 (\NLW_arb_fifo_tail_reg[4]_0_UNCONNECTED ),
        .\fifo_tail_reg[4]_1 (o_empty_reg_2),
        .\fifo_tail_reg[4]_2 (\fifo_tail_reg[4]_0 ),
        .\fifo_tail_reg[4]_3 (\gen_vc_logic[1].vc_fifo_n_37 ),
        .\fifo_tail_reg[4]_4 (\fifo_tail_reg[4]_1 ),
        .\fifo_tail_reg[4]_5 (\fifo_tail_reg[4]_2 ),
        .\fifo_tail_reg[4]_6 (o_empty_reg_6),
        .\fifo_tail_reg[4]_7 (\fifo_tail_reg[4]_3 ),
        .\gen_vc_logic[2].credits_reg[4] (\gen_vc_logic[2].credits_reg[4] ),
        .\grant_reg[1]_0 (\^from_west_tx\.vc_credit_gnt [1]),
        .\grant_reg[2]_0 (arb_n_83),
        .\grant_reg[2]_1 (\grant_reg[2] ),
        .\grant_reg[2]_2 (\grant_reg[2]_0 ),
        .i_b(NLW_arb_i_b_UNCONNECTED[0]),
        .i_data(i_data),
        .i_vc(i_vc),
        .\i_vc_r_reg[0] (\i_vc_r_reg[0] ),
        .\i_vc_r_reg[2] (\i_vc_r_reg[2]_0 ),
        .i_x(NLW_arb_i_x_UNCONNECTED[1:0]),
        .i_y(i_y),
        .\i_y_r_reg[0] (\i_y_r_reg[0] ),
        .\i_y_r_reg[1] (\i_y_r_reg[1] ),
        .o_empty_reg(o_empty_reg),
        .o_empty_reg_0(o_empty_reg_0),
        .o_empty_reg_1(o_empty_reg_1),
        .o_empty_reg_2(\^from_west_tx\.vc_credit_gnt [2]),
        .o_empty_reg_3(\^from_west_tx\.vc_credit_gnt [0]),
        .o_empty_reg_4(o_empty_reg_3),
        .o_empty_reg_5(o_empty_reg_4),
        .o_empty_reg_6(o_empty_reg_7),
        .o_empty_reg_7(o_empty_reg_8),
        .o_rdata({\rdata_e[2]_2 ,\gen_vc_logic[2].vc_fifo_n_47 ,\gen_vc_logic[2].vc_fifo_n_48 ,\gen_vc_logic[2].vc_fifo_n_49 ,\gen_vc_logic[2].vc_fifo_n_50 ,\gen_vc_logic[2].vc_fifo_n_51 ,\gen_vc_logic[2].vc_fifo_n_52 ,\gen_vc_logic[2].vc_fifo_n_53 ,\gen_vc_logic[2].vc_fifo_n_54 ,\gen_vc_logic[2].vc_fifo_n_55 ,\gen_vc_logic[2].vc_fifo_n_56 ,\gen_vc_logic[2].vc_fifo_n_57 ,\gen_vc_logic[2].vc_fifo_n_58 ,\gen_vc_logic[2].vc_fifo_n_59 ,\gen_vc_logic[2].vc_fifo_n_60 ,\gen_vc_logic[2].vc_fifo_n_61 ,\gen_vc_logic[2].vc_fifo_n_62 ,\gen_vc_logic[2].vc_fifo_n_63 ,\gen_vc_logic[2].vc_fifo_n_64 ,\gen_vc_logic[2].vc_fifo_n_65 ,\gen_vc_logic[2].vc_fifo_n_66 ,\gen_vc_logic[2].vc_fifo_n_67 ,\gen_vc_logic[2].vc_fifo_n_68 ,\gen_vc_logic[2].vc_fifo_n_69 ,\gen_vc_logic[2].vc_fifo_n_70 ,\gen_vc_logic[2].vc_fifo_n_71 ,\gen_vc_logic[2].vc_fifo_n_72 ,\gen_vc_logic[2].vc_fifo_n_73 ,\gen_vc_logic[2].vc_fifo_n_74 ,\gen_vc_logic[2].vc_fifo_n_75 ,\gen_vc_logic[2].vc_fifo_n_76 ,\gen_vc_logic[2].vc_fifo_n_77 ,\gen_vc_logic[2].vc_fifo_n_78 }),
        .\out[0] (\out[0] ),
        .\out[0]_0 (\out[0]_0 ),
        .\out[10] (\out[10] ),
        .\out[11] (\out[11] ),
        .\out[12] (\out[12] ),
        .\out[13] (\out[13] ),
        .\out[14] (\out[14] ),
        .\out[15] (\out[15] ),
        .\out[16] (\out[16] ),
        .\out[17] (\out[17] ),
        .\out[18] (\out[18] ),
        .\out[19] (\out[19] ),
        .\out[1] (\out[1] ),
        .\out[20] (\out[20] ),
        .\out[21] (\out[21] ),
        .\out[22] (\out[22] ),
        .\out[23] (\out[23] ),
        .\out[24] (\out[24] ),
        .\out[25] (\out[25] ),
        .\out[26] (\out[26] ),
        .\out[27] (\out[27] ),
        .\out[28] (\out[28] ),
        .\out[29] (\out[29] ),
        .\out[2] (\out[2] ),
        .\out[30] (\out[30] ),
        .\out[31] (\out[31] ),
        .\out[3] (\out[3] ),
        .\out[4] (\out[4] ),
        .\out[5] (\out[5] ),
        .\out[6] (\out[6] ),
        .\out[7] (\out[7] ),
        .\out[8] (\out[8] ),
        .\out[9] (\out[9] ),
        .\to_east_rx\.packet[payload][data] (\NLW_arb_to_east_rx\.packet[payload][data]_UNCONNECTED [31:0]),
        .\to_east_rx\.packet[payload][data][31]_INST_0_i_1_0 (arb_n_77),
        .\to_east_rx\.packet[routeinfo][addr] (\NLW_arb_to_east_rx\.packet[routeinfo][addr]_UNCONNECTED [3:0]),
        .\to_east_rx\.packet[routeinfo][addr][3]_INST_0_0 ({\rdata_e[1]_1 ,\gen_vc_logic[1].vc_fifo_n_43 ,\gen_vc_logic[1].vc_fifo_n_44 ,\gen_vc_logic[1].vc_fifo_n_45 ,\gen_vc_logic[1].vc_fifo_n_46 ,\gen_vc_logic[1].vc_fifo_n_47 ,\gen_vc_logic[1].vc_fifo_n_48 ,\gen_vc_logic[1].vc_fifo_n_49 ,\gen_vc_logic[1].vc_fifo_n_50 ,\gen_vc_logic[1].vc_fifo_n_51 ,\gen_vc_logic[1].vc_fifo_n_52 ,\gen_vc_logic[1].vc_fifo_n_53 ,\gen_vc_logic[1].vc_fifo_n_54 ,\gen_vc_logic[1].vc_fifo_n_55 ,\gen_vc_logic[1].vc_fifo_n_56 ,\gen_vc_logic[1].vc_fifo_n_57 ,\gen_vc_logic[1].vc_fifo_n_58 ,\gen_vc_logic[1].vc_fifo_n_59 ,\gen_vc_logic[1].vc_fifo_n_60 ,\gen_vc_logic[1].vc_fifo_n_61 ,\gen_vc_logic[1].vc_fifo_n_62 ,\gen_vc_logic[1].vc_fifo_n_63 ,\gen_vc_logic[1].vc_fifo_n_64 ,\gen_vc_logic[1].vc_fifo_n_65 ,\gen_vc_logic[1].vc_fifo_n_66 ,\gen_vc_logic[1].vc_fifo_n_67 ,\gen_vc_logic[1].vc_fifo_n_68 ,\gen_vc_logic[1].vc_fifo_n_69 ,\gen_vc_logic[1].vc_fifo_n_70 ,\gen_vc_logic[1].vc_fifo_n_71 ,\gen_vc_logic[1].vc_fifo_n_72 ,\gen_vc_logic[1].vc_fifo_n_73 ,\gen_vc_logic[1].vc_fifo_n_74 }),
        .\to_east_rx\.packet[routeinfo][addr][3]_INST_0_1 ({\rdata_e[0]_0 ,\gen_vc_logic[0].vc_fifo_n_45 ,\gen_vc_logic[0].vc_fifo_n_46 ,\gen_vc_logic[0].vc_fifo_n_47 ,\gen_vc_logic[0].vc_fifo_n_48 ,\gen_vc_logic[0].vc_fifo_n_49 ,\gen_vc_logic[0].vc_fifo_n_50 ,\gen_vc_logic[0].vc_fifo_n_51 ,\gen_vc_logic[0].vc_fifo_n_52 ,\gen_vc_logic[0].vc_fifo_n_53 ,\gen_vc_logic[0].vc_fifo_n_54 ,\gen_vc_logic[0].vc_fifo_n_55 ,\gen_vc_logic[0].vc_fifo_n_56 ,\gen_vc_logic[0].vc_fifo_n_57 ,\gen_vc_logic[0].vc_fifo_n_58 ,\gen_vc_logic[0].vc_fifo_n_59 ,\gen_vc_logic[0].vc_fifo_n_60 ,\gen_vc_logic[0].vc_fifo_n_61 ,\gen_vc_logic[0].vc_fifo_n_62 ,\gen_vc_logic[0].vc_fifo_n_63 ,\gen_vc_logic[0].vc_fifo_n_64 ,\gen_vc_logic[0].vc_fifo_n_65 ,\gen_vc_logic[0].vc_fifo_n_66 ,\gen_vc_logic[0].vc_fifo_n_67 ,\gen_vc_logic[0].vc_fifo_n_68 ,\gen_vc_logic[0].vc_fifo_n_69 ,\gen_vc_logic[0].vc_fifo_n_70 ,\gen_vc_logic[0].vc_fifo_n_71 ,\gen_vc_logic[0].vc_fifo_n_72 ,\gen_vc_logic[0].vc_fifo_n_73 ,\gen_vc_logic[0].vc_fifo_n_74 ,\gen_vc_logic[0].vc_fifo_n_75 ,\gen_vc_logic[0].vc_fifo_n_76 }),
        .\to_east_rx\.vc_credit_gnt (\NLW_arb_to_east_rx\.vc_credit_gnt_UNCONNECTED [2:0]),
        .\to_east_rx\.vc_target (\NLW_arb_to_east_rx\.vc_target_UNCONNECTED [2:0]),
        .\to_south_rx\.packet[payload][data] (\to_south_rx\.packet[payload][data] ),
        .\to_south_rx\.packet[routeinfo][addr] (\to_south_rx\.packet[routeinfo][addr] ));
  fifo32_209 \gen_vc_logic[0].vc_fifo 
       (.D(\gen_vc_logic[0].vc_fifo_n_38 ),
        .I16(I16),
        .Q(p_2_in),
        .clk(clk),
        .\fifo_tail_reg[0]_0 (\^from_west_tx\.vc_credit_gnt [0]),
        .\from_west_tx\.vc_target (\from_west_tx\.vc_target [0]),
        .\grant_reg[0] (\gen_vc_logic[1].vc_fifo_n_37 ),
        .\grant_reg[0]_0 (\gen_vc_logic[2].vc_fifo_n_37 ),
        .i_ack_INST_0_i_8(\NLW_gen_vc_logic[0].vc_fifo_i_ack_INST_0_i_8_UNCONNECTED ),
        .i_b({\NLW_gen_vc_logic[0].vc_fifo_i_b_UNCONNECTED [1],i_b[0]}),
        .i_vc({\NLW_gen_vc_logic[0].vc_fifo_i_vc_UNCONNECTED [1],i_vc[0]}),
        .\i_vc_r_reg[0] (\gen_vc_logic[0].vc_fifo_n_39 ),
        .o_empty_reg_0(\gen_vc_logic[0].vc_fifo_n_37 ),
        .o_empty_reg_1(o_empty_reg_5),
        .o_empty_reg_2(arb_n_77),
        .o_rdata({\rdata_e[0]_0 ,\gen_vc_logic[0].vc_fifo_n_45 ,\gen_vc_logic[0].vc_fifo_n_46 ,\gen_vc_logic[0].vc_fifo_n_47 ,\gen_vc_logic[0].vc_fifo_n_48 ,\gen_vc_logic[0].vc_fifo_n_49 ,\gen_vc_logic[0].vc_fifo_n_50 ,\gen_vc_logic[0].vc_fifo_n_51 ,\gen_vc_logic[0].vc_fifo_n_52 ,\gen_vc_logic[0].vc_fifo_n_53 ,\gen_vc_logic[0].vc_fifo_n_54 ,\gen_vc_logic[0].vc_fifo_n_55 ,\gen_vc_logic[0].vc_fifo_n_56 ,\gen_vc_logic[0].vc_fifo_n_57 ,\gen_vc_logic[0].vc_fifo_n_58 ,\gen_vc_logic[0].vc_fifo_n_59 ,\gen_vc_logic[0].vc_fifo_n_60 ,\gen_vc_logic[0].vc_fifo_n_61 ,\gen_vc_logic[0].vc_fifo_n_62 ,\gen_vc_logic[0].vc_fifo_n_63 ,\gen_vc_logic[0].vc_fifo_n_64 ,\gen_vc_logic[0].vc_fifo_n_65 ,\gen_vc_logic[0].vc_fifo_n_66 ,\gen_vc_logic[0].vc_fifo_n_67 ,\gen_vc_logic[0].vc_fifo_n_68 ,\gen_vc_logic[0].vc_fifo_n_69 ,\gen_vc_logic[0].vc_fifo_n_70 ,\gen_vc_logic[0].vc_fifo_n_71 ,\gen_vc_logic[0].vc_fifo_n_72 ,\gen_vc_logic[0].vc_fifo_n_73 ,\gen_vc_logic[0].vc_fifo_n_74 ,\gen_vc_logic[0].vc_fifo_n_75 ,\gen_vc_logic[0].vc_fifo_n_76 }),
        .rst(rst));
  fifo32_210 \gen_vc_logic[1].vc_fifo 
       (.I16(I16),
        .Q(p_1_in),
        .clk(clk),
        .\fifo_tail_reg[4]_0 (\^from_west_tx\.vc_credit_gnt [1]),
        .\from_west_tx\.vc_target (\from_west_tx\.vc_target [1]),
        .o_empty_reg_0(\gen_vc_logic[1].vc_fifo_n_37 ),
        .o_empty_reg_1(o_empty_reg_6),
        .o_rdata({\rdata_e[1]_1 ,\gen_vc_logic[1].vc_fifo_n_43 ,\gen_vc_logic[1].vc_fifo_n_44 ,\gen_vc_logic[1].vc_fifo_n_45 ,\gen_vc_logic[1].vc_fifo_n_46 ,\gen_vc_logic[1].vc_fifo_n_47 ,\gen_vc_logic[1].vc_fifo_n_48 ,\gen_vc_logic[1].vc_fifo_n_49 ,\gen_vc_logic[1].vc_fifo_n_50 ,\gen_vc_logic[1].vc_fifo_n_51 ,\gen_vc_logic[1].vc_fifo_n_52 ,\gen_vc_logic[1].vc_fifo_n_53 ,\gen_vc_logic[1].vc_fifo_n_54 ,\gen_vc_logic[1].vc_fifo_n_55 ,\gen_vc_logic[1].vc_fifo_n_56 ,\gen_vc_logic[1].vc_fifo_n_57 ,\gen_vc_logic[1].vc_fifo_n_58 ,\gen_vc_logic[1].vc_fifo_n_59 ,\gen_vc_logic[1].vc_fifo_n_60 ,\gen_vc_logic[1].vc_fifo_n_61 ,\gen_vc_logic[1].vc_fifo_n_62 ,\gen_vc_logic[1].vc_fifo_n_63 ,\gen_vc_logic[1].vc_fifo_n_64 ,\gen_vc_logic[1].vc_fifo_n_65 ,\gen_vc_logic[1].vc_fifo_n_66 ,\gen_vc_logic[1].vc_fifo_n_67 ,\gen_vc_logic[1].vc_fifo_n_68 ,\gen_vc_logic[1].vc_fifo_n_69 ,\gen_vc_logic[1].vc_fifo_n_70 ,\gen_vc_logic[1].vc_fifo_n_71 ,\gen_vc_logic[1].vc_fifo_n_72 ,\gen_vc_logic[1].vc_fifo_n_73 ,\gen_vc_logic[1].vc_fifo_n_74 }),
        .rst(rst));
  fifo32_211 \gen_vc_logic[2].vc_fifo 
       (.D({\gen_vc_logic[2].vc_fifo_n_38 ,\gen_vc_logic[2].vc_fifo_n_39 }),
        .I16(I16),
        .Q(p_2_in0_in_3),
        .clk(clk),
        .done_INST_0(\NLW_gen_vc_logic[2].vc_fifo_done_INST_0_UNCONNECTED ),
        .done_INST_0_i_1_0(\NLW_gen_vc_logic[2].vc_fifo_done_INST_0_i_1_0_UNCONNECTED ),
        .done_INST_0_i_1_1(\NLW_gen_vc_logic[2].vc_fifo_done_INST_0_i_1_1_UNCONNECTED ),
        .done_INST_0_i_1_2(\NLW_gen_vc_logic[2].vc_fifo_done_INST_0_i_1_2_UNCONNECTED ),
        .\fifo_tail_reg[0]_0 (\^from_west_tx\.vc_credit_gnt [2]),
        .\from_north_tx\.vc_target (\NLW_gen_vc_logic[2].vc_fifo_from_north_tx\.vc_target_UNCONNECTED [0]),
        .\from_west_tx\.vc_target (\from_west_tx\.vc_target [2]),
        .\grant_reg[1] (\gen_vc_logic[1].vc_fifo_n_37 ),
        .i_b(\NLW_gen_vc_logic[2].vc_fifo_i_b_UNCONNECTED [0]),
        .i_v(\NLW_gen_vc_logic[2].vc_fifo_i_v_UNCONNECTED ),
        .i_vc(\NLW_gen_vc_logic[2].vc_fifo_i_vc_UNCONNECTED [0]),
        .\i_vc_r_reg[2] (\i_vc_r_reg[2] ),
        .o_empty_reg_0(\gen_vc_logic[2].vc_fifo_n_37 ),
        .o_empty_reg_1(o_empty_reg_2),
        .o_empty_reg_2(arb_n_77),
        .o_rdata({\rdata_e[2]_2 ,\gen_vc_logic[2].vc_fifo_n_47 ,\gen_vc_logic[2].vc_fifo_n_48 ,\gen_vc_logic[2].vc_fifo_n_49 ,\gen_vc_logic[2].vc_fifo_n_50 ,\gen_vc_logic[2].vc_fifo_n_51 ,\gen_vc_logic[2].vc_fifo_n_52 ,\gen_vc_logic[2].vc_fifo_n_53 ,\gen_vc_logic[2].vc_fifo_n_54 ,\gen_vc_logic[2].vc_fifo_n_55 ,\gen_vc_logic[2].vc_fifo_n_56 ,\gen_vc_logic[2].vc_fifo_n_57 ,\gen_vc_logic[2].vc_fifo_n_58 ,\gen_vc_logic[2].vc_fifo_n_59 ,\gen_vc_logic[2].vc_fifo_n_60 ,\gen_vc_logic[2].vc_fifo_n_61 ,\gen_vc_logic[2].vc_fifo_n_62 ,\gen_vc_logic[2].vc_fifo_n_63 ,\gen_vc_logic[2].vc_fifo_n_64 ,\gen_vc_logic[2].vc_fifo_n_65 ,\gen_vc_logic[2].vc_fifo_n_66 ,\gen_vc_logic[2].vc_fifo_n_67 ,\gen_vc_logic[2].vc_fifo_n_68 ,\gen_vc_logic[2].vc_fifo_n_69 ,\gen_vc_logic[2].vc_fifo_n_70 ,\gen_vc_logic[2].vc_fifo_n_71 ,\gen_vc_logic[2].vc_fifo_n_72 ,\gen_vc_logic[2].vc_fifo_n_73 ,\gen_vc_logic[2].vc_fifo_n_74 ,\gen_vc_logic[2].vc_fifo_n_75 ,\gen_vc_logic[2].vc_fifo_n_76 ,\gen_vc_logic[2].vc_fifo_n_77 ,\gen_vc_logic[2].vc_fifo_n_78 }),
        .o_v_INST_0_i_1(\out[0] ),
        .o_v_INST_0_i_1_0(\gen_vc_logic[0].vc_fifo_n_39 ),
        .o_v_INST_0_i_1_1(arb_n_83),
        .p_2_in0_in(\NLW_gen_vc_logic[2].vc_fifo_p_2_in0_in_UNCONNECTED ),
        .rst(rst),
        .waiting_for_ack_reg(\NLW_gen_vc_logic[2].vc_fifo_waiting_for_ack_reg_UNCONNECTED ));
endmodule

(* ORIG_REF_NAME = "credit_bp_tx" *) 
module credit_bp_tx_206
   (\o_out_data[31]_INST_0_i_4 ,
    \gen_vc_logic[0].credits_reg[1]_0 ,
    \gen_vc_logic[0].credits_reg[1]_1 ,
    \i_vc_r_reg[2] ,
    \gen_vc_logic[2].credits_reg[2]_0 ,
    \gen_vc_logic[1].credits_reg[2]_0 ,
    \gen_vc_logic[0].credits_reg[2]_0 ,
    \to_south_rx\.vc_target[2]_INST_0_i_1 ,
    \from_west_tx\.vc_credit_gnt[1]_INST_0_i_5 ,
    \from_west_tx\.vc_credit_gnt[1]_INST_0_i_5_0 ,
    \from_west_tx\.vc_credit_gnt[1]_INST_0_i_5_1 ,
    \from_west_tx\.vc_credit_gnt[1]_INST_0_i_5_2 ,
    \from_west_tx\.vc_credit_gnt[1]_INST_0_i_5_3 ,
    \from_west_tx\.vc_credit_gnt[1]_INST_0_i_5_4 ,
    i_vc,
    i_y,
    i_x,
    rst,
    E,
    clk,
    \gen_vc_logic[1].credits_reg[0]_0 ,
    \gen_vc_logic[2].credits_reg[0]_0 );
  output \o_out_data[31]_INST_0_i_4 ;
  output \gen_vc_logic[0].credits_reg[1]_0 ;
  output \gen_vc_logic[0].credits_reg[1]_1 ;
  output \i_vc_r_reg[2] ;
  input \gen_vc_logic[2].credits_reg[2]_0 ;
  input \gen_vc_logic[1].credits_reg[2]_0 ;
  input \gen_vc_logic[0].credits_reg[2]_0 ;
  input \to_south_rx\.vc_target[2]_INST_0_i_1 ;
  input \from_west_tx\.vc_credit_gnt[1]_INST_0_i_5 ;
  input \from_west_tx\.vc_credit_gnt[1]_INST_0_i_5_0 ;
  input \from_west_tx\.vc_credit_gnt[1]_INST_0_i_5_1 ;
  input \from_west_tx\.vc_credit_gnt[1]_INST_0_i_5_2 ;
  input \from_west_tx\.vc_credit_gnt[1]_INST_0_i_5_3 ;
  input \from_west_tx\.vc_credit_gnt[1]_INST_0_i_5_4 ;
  input [2:0]i_vc;
  input [1:0]i_y;
  input [1:0]i_x;
  input rst;
  input [0:0]E;
  input clk;
  input [0:0]\gen_vc_logic[1].credits_reg[0]_0 ;
  input [0:0]\gen_vc_logic[2].credits_reg[0]_0 ;

  wire [0:0]E;
  wire clk;
  wire \from_west_tx\.vc_credit_gnt[1]_INST_0_i_5 ;
  wire \from_west_tx\.vc_credit_gnt[1]_INST_0_i_5_0 ;
  wire \from_west_tx\.vc_credit_gnt[1]_INST_0_i_5_1 ;
  wire \from_west_tx\.vc_credit_gnt[1]_INST_0_i_5_2 ;
  wire \from_west_tx\.vc_credit_gnt[1]_INST_0_i_5_3 ;
  wire \from_west_tx\.vc_credit_gnt[1]_INST_0_i_5_4 ;
  wire \gen_vc_logic[0].credits[0]_i_1_n_37 ;
  wire \gen_vc_logic[0].credits[1]_i_1_n_37 ;
  wire \gen_vc_logic[0].credits[2]_i_1_n_37 ;
  wire \gen_vc_logic[0].credits[3]_i_1_n_37 ;
  wire \gen_vc_logic[0].credits[4]_i_2_n_37 ;
  wire [4:0]\gen_vc_logic[0].credits_reg ;
  wire \gen_vc_logic[0].credits_reg[1]_0 ;
  wire \gen_vc_logic[0].credits_reg[1]_1 ;
  wire \gen_vc_logic[0].credits_reg[2]_0 ;
  wire \gen_vc_logic[1].credits[0]_i_1_n_37 ;
  wire \gen_vc_logic[1].credits[1]_i_1_n_37 ;
  wire \gen_vc_logic[1].credits[2]_i_1_n_37 ;
  wire \gen_vc_logic[1].credits[3]_i_1_n_37 ;
  wire \gen_vc_logic[1].credits[4]_i_2_n_37 ;
  wire [4:0]\gen_vc_logic[1].credits_reg ;
  wire [0:0]\gen_vc_logic[1].credits_reg[0]_0 ;
  wire \gen_vc_logic[1].credits_reg[2]_0 ;
  wire \gen_vc_logic[2].credits[0]_i_1_n_37 ;
  wire \gen_vc_logic[2].credits[1]_i_1_n_37 ;
  wire \gen_vc_logic[2].credits[2]_i_1_n_37 ;
  wire \gen_vc_logic[2].credits[3]_i_1_n_37 ;
  wire \gen_vc_logic[2].credits[4]_i_2_n_37 ;
  wire [4:0]\gen_vc_logic[2].credits_reg ;
  wire [0:0]\gen_vc_logic[2].credits_reg[0]_0 ;
  wire \gen_vc_logic[2].credits_reg[2]_0 ;
  wire i_ack_INST_0_i_10_n_37;
  wire [2:0]i_vc;
  wire \i_vc_r_reg[2] ;
  wire [1:0]i_x;
  wire [1:0]i_y;
  wire \o_out_data[31]_INST_0_i_10_n_37 ;
  wire \o_out_data[31]_INST_0_i_4 ;
  wire \o_out_data[31]_INST_0_i_6_n_37 ;
  wire \o_out_data[31]_INST_0_i_8_n_37 ;
  wire rst;
  wire \to_south_rx\.vc_target[2]_INST_0_i_1 ;

  LUT6 #(
    .INIT(64'h111F111F111FFFFF)) 
    \from_west_tx\.vc_credit_gnt[1]_INST_0_i_6 
       (.I0(\o_out_data[31]_INST_0_i_6_n_37 ),
        .I1(\from_west_tx\.vc_credit_gnt[1]_INST_0_i_5_2 ),
        .I2(\from_west_tx\.vc_credit_gnt[1]_INST_0_i_5_3 ),
        .I3(\o_out_data[31]_INST_0_i_8_n_37 ),
        .I4(\from_west_tx\.vc_credit_gnt[1]_INST_0_i_5_4 ),
        .I5(\o_out_data[31]_INST_0_i_10_n_37 ),
        .O(\gen_vc_logic[0].credits_reg[1]_1 ));
  LUT1 #(
    .INIT(2'h1)) 
    \gen_vc_logic[0].credits[0]_i_1 
       (.I0(\gen_vc_logic[0].credits_reg [0]),
        .O(\gen_vc_logic[0].credits[0]_i_1_n_37 ));
  (* OPT_MODIFIED = "RETARGET" *) 
  LUT3 #(
    .INIT(8'h96)) 
    \gen_vc_logic[0].credits[1]_i_1 
       (.I0(\gen_vc_logic[0].credits_reg [0]),
        .I1(\gen_vc_logic[0].credits_reg[2]_0 ),
        .I2(\gen_vc_logic[0].credits_reg [1]),
        .O(\gen_vc_logic[0].credits[1]_i_1_n_37 ));
  (* OPT_MODIFIED = "RETARGET" *) 
  (* SOFT_HLUTNM = "soft_lutpair33" *) 
  LUT4 #(
    .INIT(16'hD2B4)) 
    \gen_vc_logic[0].credits[2]_i_1 
       (.I0(\gen_vc_logic[0].credits_reg [0]),
        .I1(\gen_vc_logic[0].credits_reg[2]_0 ),
        .I2(\gen_vc_logic[0].credits_reg [2]),
        .I3(\gen_vc_logic[0].credits_reg [1]),
        .O(\gen_vc_logic[0].credits[2]_i_1_n_37 ));
  (* OPT_MODIFIED = "RETARGET" *) 
  (* SOFT_HLUTNM = "soft_lutpair33" *) 
  LUT5 #(
    .INIT(32'h9AAAAAA6)) 
    \gen_vc_logic[0].credits[3]_i_1 
       (.I0(\gen_vc_logic[0].credits_reg [3]),
        .I1(\gen_vc_logic[0].credits_reg[2]_0 ),
        .I2(\gen_vc_logic[0].credits_reg [0]),
        .I3(\gen_vc_logic[0].credits_reg [2]),
        .I4(\gen_vc_logic[0].credits_reg [1]),
        .O(\gen_vc_logic[0].credits[3]_i_1_n_37 ));
  (* OPT_MODIFIED = "RETARGET" *) 
  LUT6 #(
    .INIT(64'hAAAAAAA96AAAAAAA)) 
    \gen_vc_logic[0].credits[4]_i_2 
       (.I0(\gen_vc_logic[0].credits_reg [4]),
        .I1(\gen_vc_logic[0].credits_reg [3]),
        .I2(\gen_vc_logic[0].credits_reg [1]),
        .I3(\gen_vc_logic[0].credits_reg [2]),
        .I4(\gen_vc_logic[0].credits_reg [0]),
        .I5(\gen_vc_logic[0].credits_reg[2]_0 ),
        .O(\gen_vc_logic[0].credits[4]_i_2_n_37 ));
  FDSE #(
    .INIT(1'b1)) 
    \gen_vc_logic[0].credits_reg[0] 
       (.C(clk),
        .CE(E),
        .D(\gen_vc_logic[0].credits[0]_i_1_n_37 ),
        .Q(\gen_vc_logic[0].credits_reg [0]),
        .S(rst));
  FDSE #(
    .INIT(1'b1)) 
    \gen_vc_logic[0].credits_reg[1] 
       (.C(clk),
        .CE(E),
        .D(\gen_vc_logic[0].credits[1]_i_1_n_37 ),
        .Q(\gen_vc_logic[0].credits_reg [1]),
        .S(rst));
  FDSE #(
    .INIT(1'b1)) 
    \gen_vc_logic[0].credits_reg[2] 
       (.C(clk),
        .CE(E),
        .D(\gen_vc_logic[0].credits[2]_i_1_n_37 ),
        .Q(\gen_vc_logic[0].credits_reg [2]),
        .S(rst));
  FDSE #(
    .INIT(1'b1)) 
    \gen_vc_logic[0].credits_reg[3] 
       (.C(clk),
        .CE(E),
        .D(\gen_vc_logic[0].credits[3]_i_1_n_37 ),
        .Q(\gen_vc_logic[0].credits_reg [3]),
        .S(rst));
  FDSE #(
    .INIT(1'b1)) 
    \gen_vc_logic[0].credits_reg[4] 
       (.C(clk),
        .CE(E),
        .D(\gen_vc_logic[0].credits[4]_i_2_n_37 ),
        .Q(\gen_vc_logic[0].credits_reg [4]),
        .S(rst));
  LUT1 #(
    .INIT(2'h1)) 
    \gen_vc_logic[1].credits[0]_i_1 
       (.I0(\gen_vc_logic[1].credits_reg [0]),
        .O(\gen_vc_logic[1].credits[0]_i_1_n_37 ));
  (* OPT_MODIFIED = "RETARGET" *) 
  LUT3 #(
    .INIT(8'h96)) 
    \gen_vc_logic[1].credits[1]_i_1 
       (.I0(\gen_vc_logic[1].credits_reg [0]),
        .I1(\gen_vc_logic[1].credits_reg[2]_0 ),
        .I2(\gen_vc_logic[1].credits_reg [1]),
        .O(\gen_vc_logic[1].credits[1]_i_1_n_37 ));
  (* OPT_MODIFIED = "RETARGET" *) 
  (* SOFT_HLUTNM = "soft_lutpair32" *) 
  LUT4 #(
    .INIT(16'hD2B4)) 
    \gen_vc_logic[1].credits[2]_i_1 
       (.I0(\gen_vc_logic[1].credits_reg [0]),
        .I1(\gen_vc_logic[1].credits_reg[2]_0 ),
        .I2(\gen_vc_logic[1].credits_reg [2]),
        .I3(\gen_vc_logic[1].credits_reg [1]),
        .O(\gen_vc_logic[1].credits[2]_i_1_n_37 ));
  (* OPT_MODIFIED = "RETARGET" *) 
  (* SOFT_HLUTNM = "soft_lutpair32" *) 
  LUT5 #(
    .INIT(32'h9AAAAAA6)) 
    \gen_vc_logic[1].credits[3]_i_1 
       (.I0(\gen_vc_logic[1].credits_reg [3]),
        .I1(\gen_vc_logic[1].credits_reg[2]_0 ),
        .I2(\gen_vc_logic[1].credits_reg [0]),
        .I3(\gen_vc_logic[1].credits_reg [2]),
        .I4(\gen_vc_logic[1].credits_reg [1]),
        .O(\gen_vc_logic[1].credits[3]_i_1_n_37 ));
  (* OPT_MODIFIED = "RETARGET" *) 
  LUT6 #(
    .INIT(64'hAAAAAAA96AAAAAAA)) 
    \gen_vc_logic[1].credits[4]_i_2 
       (.I0(\gen_vc_logic[1].credits_reg [4]),
        .I1(\gen_vc_logic[1].credits_reg [3]),
        .I2(\gen_vc_logic[1].credits_reg [1]),
        .I3(\gen_vc_logic[1].credits_reg [2]),
        .I4(\gen_vc_logic[1].credits_reg [0]),
        .I5(\gen_vc_logic[1].credits_reg[2]_0 ),
        .O(\gen_vc_logic[1].credits[4]_i_2_n_37 ));
  FDSE #(
    .INIT(1'b1)) 
    \gen_vc_logic[1].credits_reg[0] 
       (.C(clk),
        .CE(\gen_vc_logic[1].credits_reg[0]_0 ),
        .D(\gen_vc_logic[1].credits[0]_i_1_n_37 ),
        .Q(\gen_vc_logic[1].credits_reg [0]),
        .S(rst));
  FDSE #(
    .INIT(1'b1)) 
    \gen_vc_logic[1].credits_reg[1] 
       (.C(clk),
        .CE(\gen_vc_logic[1].credits_reg[0]_0 ),
        .D(\gen_vc_logic[1].credits[1]_i_1_n_37 ),
        .Q(\gen_vc_logic[1].credits_reg [1]),
        .S(rst));
  FDSE #(
    .INIT(1'b1)) 
    \gen_vc_logic[1].credits_reg[2] 
       (.C(clk),
        .CE(\gen_vc_logic[1].credits_reg[0]_0 ),
        .D(\gen_vc_logic[1].credits[2]_i_1_n_37 ),
        .Q(\gen_vc_logic[1].credits_reg [2]),
        .S(rst));
  FDSE #(
    .INIT(1'b1)) 
    \gen_vc_logic[1].credits_reg[3] 
       (.C(clk),
        .CE(\gen_vc_logic[1].credits_reg[0]_0 ),
        .D(\gen_vc_logic[1].credits[3]_i_1_n_37 ),
        .Q(\gen_vc_logic[1].credits_reg [3]),
        .S(rst));
  FDSE #(
    .INIT(1'b1)) 
    \gen_vc_logic[1].credits_reg[4] 
       (.C(clk),
        .CE(\gen_vc_logic[1].credits_reg[0]_0 ),
        .D(\gen_vc_logic[1].credits[4]_i_2_n_37 ),
        .Q(\gen_vc_logic[1].credits_reg [4]),
        .S(rst));
  LUT1 #(
    .INIT(2'h1)) 
    \gen_vc_logic[2].credits[0]_i_1 
       (.I0(\gen_vc_logic[2].credits_reg [0]),
        .O(\gen_vc_logic[2].credits[0]_i_1_n_37 ));
  (* OPT_MODIFIED = "RETARGET" *) 
  LUT3 #(
    .INIT(8'h96)) 
    \gen_vc_logic[2].credits[1]_i_1 
       (.I0(\gen_vc_logic[2].credits_reg [0]),
        .I1(\gen_vc_logic[2].credits_reg[2]_0 ),
        .I2(\gen_vc_logic[2].credits_reg [1]),
        .O(\gen_vc_logic[2].credits[1]_i_1_n_37 ));
  (* OPT_MODIFIED = "RETARGET" *) 
  (* SOFT_HLUTNM = "soft_lutpair31" *) 
  LUT4 #(
    .INIT(16'hD2B4)) 
    \gen_vc_logic[2].credits[2]_i_1 
       (.I0(\gen_vc_logic[2].credits_reg [0]),
        .I1(\gen_vc_logic[2].credits_reg[2]_0 ),
        .I2(\gen_vc_logic[2].credits_reg [2]),
        .I3(\gen_vc_logic[2].credits_reg [1]),
        .O(\gen_vc_logic[2].credits[2]_i_1_n_37 ));
  (* OPT_MODIFIED = "RETARGET" *) 
  (* SOFT_HLUTNM = "soft_lutpair31" *) 
  LUT5 #(
    .INIT(32'h9AAAAAA6)) 
    \gen_vc_logic[2].credits[3]_i_1 
       (.I0(\gen_vc_logic[2].credits_reg [3]),
        .I1(\gen_vc_logic[2].credits_reg[2]_0 ),
        .I2(\gen_vc_logic[2].credits_reg [0]),
        .I3(\gen_vc_logic[2].credits_reg [2]),
        .I4(\gen_vc_logic[2].credits_reg [1]),
        .O(\gen_vc_logic[2].credits[3]_i_1_n_37 ));
  (* OPT_MODIFIED = "RETARGET" *) 
  LUT6 #(
    .INIT(64'hAAAAAAA96AAAAAAA)) 
    \gen_vc_logic[2].credits[4]_i_2 
       (.I0(\gen_vc_logic[2].credits_reg [4]),
        .I1(\gen_vc_logic[2].credits_reg [3]),
        .I2(\gen_vc_logic[2].credits_reg [1]),
        .I3(\gen_vc_logic[2].credits_reg [2]),
        .I4(\gen_vc_logic[2].credits_reg [0]),
        .I5(\gen_vc_logic[2].credits_reg[2]_0 ),
        .O(\gen_vc_logic[2].credits[4]_i_2_n_37 ));
  FDSE #(
    .INIT(1'b1)) 
    \gen_vc_logic[2].credits_reg[0] 
       (.C(clk),
        .CE(\gen_vc_logic[2].credits_reg[0]_0 ),
        .D(\gen_vc_logic[2].credits[0]_i_1_n_37 ),
        .Q(\gen_vc_logic[2].credits_reg [0]),
        .S(rst));
  FDSE #(
    .INIT(1'b1)) 
    \gen_vc_logic[2].credits_reg[1] 
       (.C(clk),
        .CE(\gen_vc_logic[2].credits_reg[0]_0 ),
        .D(\gen_vc_logic[2].credits[1]_i_1_n_37 ),
        .Q(\gen_vc_logic[2].credits_reg [1]),
        .S(rst));
  FDSE #(
    .INIT(1'b1)) 
    \gen_vc_logic[2].credits_reg[2] 
       (.C(clk),
        .CE(\gen_vc_logic[2].credits_reg[0]_0 ),
        .D(\gen_vc_logic[2].credits[2]_i_1_n_37 ),
        .Q(\gen_vc_logic[2].credits_reg [2]),
        .S(rst));
  FDSE #(
    .INIT(1'b1)) 
    \gen_vc_logic[2].credits_reg[3] 
       (.C(clk),
        .CE(\gen_vc_logic[2].credits_reg[0]_0 ),
        .D(\gen_vc_logic[2].credits[3]_i_1_n_37 ),
        .Q(\gen_vc_logic[2].credits_reg [3]),
        .S(rst));
  FDSE #(
    .INIT(1'b1)) 
    \gen_vc_logic[2].credits_reg[4] 
       (.C(clk),
        .CE(\gen_vc_logic[2].credits_reg[0]_0 ),
        .D(\gen_vc_logic[2].credits[4]_i_2_n_37 ),
        .Q(\gen_vc_logic[2].credits_reg [4]),
        .S(rst));
  LUT6 #(
    .INIT(64'hFFF1FFFFFFF1FFF1)) 
    i_ack_INST_0_i_10
       (.I0(i_y[1]),
        .I1(i_y[0]),
        .I2(i_x[0]),
        .I3(i_x[1]),
        .I4(\o_out_data[31]_INST_0_i_8_n_37 ),
        .I5(i_vc[2]),
        .O(i_ack_INST_0_i_10_n_37));
  LUT5 #(
    .INIT(32'hFFFF22F2)) 
    i_ack_INST_0_i_7
       (.I0(i_vc[1]),
        .I1(\o_out_data[31]_INST_0_i_10_n_37 ),
        .I2(i_vc[0]),
        .I3(\o_out_data[31]_INST_0_i_6_n_37 ),
        .I4(i_ack_INST_0_i_10_n_37),
        .O(\i_vc_r_reg[2] ));
  LUT5 #(
    .INIT(32'hFFFFFFFE)) 
    \o_out_data[31]_INST_0_i_10 
       (.I0(\gen_vc_logic[1].credits_reg [1]),
        .I1(\gen_vc_logic[1].credits_reg [2]),
        .I2(\gen_vc_logic[1].credits_reg [0]),
        .I3(\gen_vc_logic[1].credits_reg [4]),
        .I4(\gen_vc_logic[1].credits_reg [3]),
        .O(\o_out_data[31]_INST_0_i_10_n_37 ));
  LUT6 #(
    .INIT(64'h44F444F4FFFF44F4)) 
    \o_out_data[31]_INST_0_i_3 
       (.I0(\o_out_data[31]_INST_0_i_6_n_37 ),
        .I1(\from_west_tx\.vc_credit_gnt[1]_INST_0_i_5 ),
        .I2(\from_west_tx\.vc_credit_gnt[1]_INST_0_i_5_0 ),
        .I3(\o_out_data[31]_INST_0_i_8_n_37 ),
        .I4(\from_west_tx\.vc_credit_gnt[1]_INST_0_i_5_1 ),
        .I5(\o_out_data[31]_INST_0_i_10_n_37 ),
        .O(\gen_vc_logic[0].credits_reg[1]_0 ));
  LUT5 #(
    .INIT(32'hFFFFFFFE)) 
    \o_out_data[31]_INST_0_i_6 
       (.I0(\gen_vc_logic[0].credits_reg [1]),
        .I1(\gen_vc_logic[0].credits_reg [2]),
        .I2(\gen_vc_logic[0].credits_reg [0]),
        .I3(\gen_vc_logic[0].credits_reg [4]),
        .I4(\gen_vc_logic[0].credits_reg [3]),
        .O(\o_out_data[31]_INST_0_i_6_n_37 ));
  LUT5 #(
    .INIT(32'hFFFFFFFE)) 
    \o_out_data[31]_INST_0_i_8 
       (.I0(\gen_vc_logic[2].credits_reg [1]),
        .I1(\gen_vc_logic[2].credits_reg [2]),
        .I2(\gen_vc_logic[2].credits_reg [0]),
        .I3(\gen_vc_logic[2].credits_reg [4]),
        .I4(\gen_vc_logic[2].credits_reg [3]),
        .O(\o_out_data[31]_INST_0_i_8_n_37 ));
  LUT2 #(
    .INIT(4'hB)) 
    \to_south_rx\.vc_target[2]_INST_0_i_3 
       (.I0(\gen_vc_logic[0].credits_reg[1]_0 ),
        .I1(\to_south_rx\.vc_target[2]_INST_0_i_1 ),
        .O(\o_out_data[31]_INST_0_i_4 ));
endmodule

(* ORIG_REF_NAME = "credit_bp_tx" *) 
module credit_bp_tx__parameterized0_204
   (\i_x_r_reg[1] ,
    \gen_vc_logic[2].credits_reg[4]_0 ,
    \gen_vc_logic[1].credits_reg[4]_0 ,
    \gen_vc_logic[0].credits_reg[0]_0 ,
    \gen_vc_logic[0].credits_reg[3]_0 ,
    \gen_vc_logic[1].credits_reg[2]_0 ,
    \gen_vc_logic[2].credits_reg[2]_0 ,
    i_ack_INST_0,
    i_x,
    i_vc,
    \to_east_rx\.packet[payload][data][31]_INST_0_i_1 ,
    rst,
    E,
    clk,
    \gen_vc_logic[1].credits_reg[0]_0 ,
    \gen_vc_logic[2].credits_reg[0]_0 );
  output \i_x_r_reg[1] ;
  output \gen_vc_logic[2].credits_reg[4]_0 ;
  output \gen_vc_logic[1].credits_reg[4]_0 ;
  output \gen_vc_logic[0].credits_reg[0]_0 ;
  input \gen_vc_logic[0].credits_reg[3]_0 ;
  input \gen_vc_logic[1].credits_reg[2]_0 ;
  input \gen_vc_logic[2].credits_reg[2]_0 ;
  input i_ack_INST_0;
  input [1:0]i_x;
  input [2:0]i_vc;
  input \to_east_rx\.packet[payload][data][31]_INST_0_i_1 ;
  input rst;
  input [0:0]E;
  input clk;
  input [0:0]\gen_vc_logic[1].credits_reg[0]_0 ;
  input [0:0]\gen_vc_logic[2].credits_reg[0]_0 ;

  wire [0:0]E;
  wire clk;
  wire \gen_vc_logic[0].credits[0]_i_1__0_n_37 ;
  wire \gen_vc_logic[0].credits[1]_i_1__0_n_37 ;
  wire \gen_vc_logic[0].credits[2]_i_1__0_n_37 ;
  wire \gen_vc_logic[0].credits[3]_i_1__0_n_37 ;
  wire \gen_vc_logic[0].credits[4]_i_2__0_n_37 ;
  wire [4:0]\gen_vc_logic[0].credits_reg ;
  wire \gen_vc_logic[0].credits_reg[0]_0 ;
  wire \gen_vc_logic[0].credits_reg[3]_0 ;
  wire \gen_vc_logic[1].credits[0]_i_1__0_n_37 ;
  wire \gen_vc_logic[1].credits[1]_i_1__0_n_37 ;
  wire \gen_vc_logic[1].credits[2]_i_1__0_n_37 ;
  wire \gen_vc_logic[1].credits[3]_i_1__0_n_37 ;
  wire \gen_vc_logic[1].credits[4]_i_2__0_n_37 ;
  wire [4:0]\gen_vc_logic[1].credits_reg ;
  wire [0:0]\gen_vc_logic[1].credits_reg[0]_0 ;
  wire \gen_vc_logic[1].credits_reg[2]_0 ;
  wire \gen_vc_logic[1].credits_reg[4]_0 ;
  wire \gen_vc_logic[2].credits[0]_i_1__0_n_37 ;
  wire \gen_vc_logic[2].credits[1]_i_1__0_n_37 ;
  wire \gen_vc_logic[2].credits[2]_i_1__0_n_37 ;
  wire \gen_vc_logic[2].credits[3]_i_1__0_n_37 ;
  wire \gen_vc_logic[2].credits[4]_i_2__0_n_37 ;
  wire [4:0]\gen_vc_logic[2].credits_reg ;
  wire [0:0]\gen_vc_logic[2].credits_reg[0]_0 ;
  wire \gen_vc_logic[2].credits_reg[2]_0 ;
  wire \gen_vc_logic[2].credits_reg[4]_0 ;
  wire i_ack_INST_0;
  wire i_ack_INST_0_i_6_n_37;
  wire i_ack_INST_0_i_9_n_37;
  wire [2:0]i_vc;
  wire [1:0]i_x;
  wire \i_x_r_reg[1] ;
  wire rst;
  wire \to_east_rx\.packet[payload][data][31]_INST_0_i_1 ;

  LUT1 #(
    .INIT(2'h1)) 
    \gen_vc_logic[0].credits[0]_i_1__0 
       (.I0(\gen_vc_logic[0].credits_reg [0]),
        .O(\gen_vc_logic[0].credits[0]_i_1__0_n_37 ));
  (* OPT_MODIFIED = "RETARGET" *) 
  LUT3 #(
    .INIT(8'h96)) 
    \gen_vc_logic[0].credits[1]_i_1__0 
       (.I0(\gen_vc_logic[0].credits_reg [0]),
        .I1(\gen_vc_logic[0].credits_reg[3]_0 ),
        .I2(\gen_vc_logic[0].credits_reg [1]),
        .O(\gen_vc_logic[0].credits[1]_i_1__0_n_37 ));
  (* OPT_MODIFIED = "RETARGET" *) 
  (* SOFT_HLUTNM = "soft_lutpair2" *) 
  LUT4 #(
    .INIT(16'hD2B4)) 
    \gen_vc_logic[0].credits[2]_i_1__0 
       (.I0(\gen_vc_logic[0].credits_reg [0]),
        .I1(\gen_vc_logic[0].credits_reg[3]_0 ),
        .I2(\gen_vc_logic[0].credits_reg [2]),
        .I3(\gen_vc_logic[0].credits_reg [1]),
        .O(\gen_vc_logic[0].credits[2]_i_1__0_n_37 ));
  (* OPT_MODIFIED = "RETARGET" *) 
  (* SOFT_HLUTNM = "soft_lutpair2" *) 
  LUT5 #(
    .INIT(32'h9AAAAAA6)) 
    \gen_vc_logic[0].credits[3]_i_1__0 
       (.I0(\gen_vc_logic[0].credits_reg [3]),
        .I1(\gen_vc_logic[0].credits_reg[3]_0 ),
        .I2(\gen_vc_logic[0].credits_reg [0]),
        .I3(\gen_vc_logic[0].credits_reg [2]),
        .I4(\gen_vc_logic[0].credits_reg [1]),
        .O(\gen_vc_logic[0].credits[3]_i_1__0_n_37 ));
  (* OPT_MODIFIED = "RETARGET" *) 
  LUT6 #(
    .INIT(64'hAAAAAAA96AAAAAAA)) 
    \gen_vc_logic[0].credits[4]_i_2__0 
       (.I0(\gen_vc_logic[0].credits_reg [4]),
        .I1(\gen_vc_logic[0].credits_reg [3]),
        .I2(\gen_vc_logic[0].credits_reg [1]),
        .I3(\gen_vc_logic[0].credits_reg [2]),
        .I4(\gen_vc_logic[0].credits_reg [0]),
        .I5(\gen_vc_logic[0].credits_reg[3]_0 ),
        .O(\gen_vc_logic[0].credits[4]_i_2__0_n_37 ));
  FDSE #(
    .INIT(1'b1)) 
    \gen_vc_logic[0].credits_reg[0] 
       (.C(clk),
        .CE(E),
        .D(\gen_vc_logic[0].credits[0]_i_1__0_n_37 ),
        .Q(\gen_vc_logic[0].credits_reg [0]),
        .S(rst));
  FDSE #(
    .INIT(1'b1)) 
    \gen_vc_logic[0].credits_reg[1] 
       (.C(clk),
        .CE(E),
        .D(\gen_vc_logic[0].credits[1]_i_1__0_n_37 ),
        .Q(\gen_vc_logic[0].credits_reg [1]),
        .S(rst));
  FDSE #(
    .INIT(1'b1)) 
    \gen_vc_logic[0].credits_reg[2] 
       (.C(clk),
        .CE(E),
        .D(\gen_vc_logic[0].credits[2]_i_1__0_n_37 ),
        .Q(\gen_vc_logic[0].credits_reg [2]),
        .S(rst));
  FDSE #(
    .INIT(1'b1)) 
    \gen_vc_logic[0].credits_reg[3] 
       (.C(clk),
        .CE(E),
        .D(\gen_vc_logic[0].credits[3]_i_1__0_n_37 ),
        .Q(\gen_vc_logic[0].credits_reg [3]),
        .S(rst));
  FDSE #(
    .INIT(1'b1)) 
    \gen_vc_logic[0].credits_reg[4] 
       (.C(clk),
        .CE(E),
        .D(\gen_vc_logic[0].credits[4]_i_2__0_n_37 ),
        .Q(\gen_vc_logic[0].credits_reg [4]),
        .S(rst));
  LUT1 #(
    .INIT(2'h1)) 
    \gen_vc_logic[1].credits[0]_i_1__0 
       (.I0(\gen_vc_logic[1].credits_reg [0]),
        .O(\gen_vc_logic[1].credits[0]_i_1__0_n_37 ));
  (* OPT_MODIFIED = "RETARGET" *) 
  LUT3 #(
    .INIT(8'h96)) 
    \gen_vc_logic[1].credits[1]_i_1__0 
       (.I0(\gen_vc_logic[1].credits_reg [0]),
        .I1(\gen_vc_logic[1].credits_reg[2]_0 ),
        .I2(\gen_vc_logic[1].credits_reg [1]),
        .O(\gen_vc_logic[1].credits[1]_i_1__0_n_37 ));
  (* OPT_MODIFIED = "RETARGET" *) 
  (* SOFT_HLUTNM = "soft_lutpair3" *) 
  LUT4 #(
    .INIT(16'hD2B4)) 
    \gen_vc_logic[1].credits[2]_i_1__0 
       (.I0(\gen_vc_logic[1].credits_reg [0]),
        .I1(\gen_vc_logic[1].credits_reg[2]_0 ),
        .I2(\gen_vc_logic[1].credits_reg [2]),
        .I3(\gen_vc_logic[1].credits_reg [1]),
        .O(\gen_vc_logic[1].credits[2]_i_1__0_n_37 ));
  (* OPT_MODIFIED = "RETARGET" *) 
  (* SOFT_HLUTNM = "soft_lutpair3" *) 
  LUT5 #(
    .INIT(32'h9AAAAAA6)) 
    \gen_vc_logic[1].credits[3]_i_1__0 
       (.I0(\gen_vc_logic[1].credits_reg [3]),
        .I1(\gen_vc_logic[1].credits_reg[2]_0 ),
        .I2(\gen_vc_logic[1].credits_reg [0]),
        .I3(\gen_vc_logic[1].credits_reg [2]),
        .I4(\gen_vc_logic[1].credits_reg [1]),
        .O(\gen_vc_logic[1].credits[3]_i_1__0_n_37 ));
  (* OPT_MODIFIED = "RETARGET" *) 
  LUT6 #(
    .INIT(64'hAAAAAAA96AAAAAAA)) 
    \gen_vc_logic[1].credits[4]_i_2__0 
       (.I0(\gen_vc_logic[1].credits_reg [4]),
        .I1(\gen_vc_logic[1].credits_reg [3]),
        .I2(\gen_vc_logic[1].credits_reg [1]),
        .I3(\gen_vc_logic[1].credits_reg [2]),
        .I4(\gen_vc_logic[1].credits_reg [0]),
        .I5(\gen_vc_logic[1].credits_reg[2]_0 ),
        .O(\gen_vc_logic[1].credits[4]_i_2__0_n_37 ));
  FDSE #(
    .INIT(1'b1)) 
    \gen_vc_logic[1].credits_reg[0] 
       (.C(clk),
        .CE(\gen_vc_logic[1].credits_reg[0]_0 ),
        .D(\gen_vc_logic[1].credits[0]_i_1__0_n_37 ),
        .Q(\gen_vc_logic[1].credits_reg [0]),
        .S(rst));
  FDSE #(
    .INIT(1'b1)) 
    \gen_vc_logic[1].credits_reg[1] 
       (.C(clk),
        .CE(\gen_vc_logic[1].credits_reg[0]_0 ),
        .D(\gen_vc_logic[1].credits[1]_i_1__0_n_37 ),
        .Q(\gen_vc_logic[1].credits_reg [1]),
        .S(rst));
  FDSE #(
    .INIT(1'b1)) 
    \gen_vc_logic[1].credits_reg[2] 
       (.C(clk),
        .CE(\gen_vc_logic[1].credits_reg[0]_0 ),
        .D(\gen_vc_logic[1].credits[2]_i_1__0_n_37 ),
        .Q(\gen_vc_logic[1].credits_reg [2]),
        .S(rst));
  FDSE #(
    .INIT(1'b1)) 
    \gen_vc_logic[1].credits_reg[3] 
       (.C(clk),
        .CE(\gen_vc_logic[1].credits_reg[0]_0 ),
        .D(\gen_vc_logic[1].credits[3]_i_1__0_n_37 ),
        .Q(\gen_vc_logic[1].credits_reg [3]),
        .S(rst));
  FDSE #(
    .INIT(1'b1)) 
    \gen_vc_logic[1].credits_reg[4] 
       (.C(clk),
        .CE(\gen_vc_logic[1].credits_reg[0]_0 ),
        .D(\gen_vc_logic[1].credits[4]_i_2__0_n_37 ),
        .Q(\gen_vc_logic[1].credits_reg [4]),
        .S(rst));
  LUT1 #(
    .INIT(2'h1)) 
    \gen_vc_logic[2].credits[0]_i_1__0 
       (.I0(\gen_vc_logic[2].credits_reg [0]),
        .O(\gen_vc_logic[2].credits[0]_i_1__0_n_37 ));
  (* OPT_MODIFIED = "RETARGET" *) 
  LUT3 #(
    .INIT(8'h96)) 
    \gen_vc_logic[2].credits[1]_i_1__0 
       (.I0(\gen_vc_logic[2].credits_reg [0]),
        .I1(\gen_vc_logic[2].credits_reg[2]_0 ),
        .I2(\gen_vc_logic[2].credits_reg [1]),
        .O(\gen_vc_logic[2].credits[1]_i_1__0_n_37 ));
  (* OPT_MODIFIED = "RETARGET" *) 
  (* SOFT_HLUTNM = "soft_lutpair4" *) 
  LUT4 #(
    .INIT(16'hD2B4)) 
    \gen_vc_logic[2].credits[2]_i_1__0 
       (.I0(\gen_vc_logic[2].credits_reg [0]),
        .I1(\gen_vc_logic[2].credits_reg[2]_0 ),
        .I2(\gen_vc_logic[2].credits_reg [2]),
        .I3(\gen_vc_logic[2].credits_reg [1]),
        .O(\gen_vc_logic[2].credits[2]_i_1__0_n_37 ));
  (* OPT_MODIFIED = "RETARGET" *) 
  (* SOFT_HLUTNM = "soft_lutpair4" *) 
  LUT5 #(
    .INIT(32'h9AAAAAA6)) 
    \gen_vc_logic[2].credits[3]_i_1__0 
       (.I0(\gen_vc_logic[2].credits_reg [3]),
        .I1(\gen_vc_logic[2].credits_reg[2]_0 ),
        .I2(\gen_vc_logic[2].credits_reg [0]),
        .I3(\gen_vc_logic[2].credits_reg [2]),
        .I4(\gen_vc_logic[2].credits_reg [1]),
        .O(\gen_vc_logic[2].credits[3]_i_1__0_n_37 ));
  (* OPT_MODIFIED = "RETARGET" *) 
  LUT6 #(
    .INIT(64'hAAAAAAA96AAAAAAA)) 
    \gen_vc_logic[2].credits[4]_i_2__0 
       (.I0(\gen_vc_logic[2].credits_reg [4]),
        .I1(\gen_vc_logic[2].credits_reg [3]),
        .I2(\gen_vc_logic[2].credits_reg [1]),
        .I3(\gen_vc_logic[2].credits_reg [2]),
        .I4(\gen_vc_logic[2].credits_reg [0]),
        .I5(\gen_vc_logic[2].credits_reg[2]_0 ),
        .O(\gen_vc_logic[2].credits[4]_i_2__0_n_37 ));
  FDSE #(
    .INIT(1'b1)) 
    \gen_vc_logic[2].credits_reg[0] 
       (.C(clk),
        .CE(\gen_vc_logic[2].credits_reg[0]_0 ),
        .D(\gen_vc_logic[2].credits[0]_i_1__0_n_37 ),
        .Q(\gen_vc_logic[2].credits_reg [0]),
        .S(rst));
  FDSE #(
    .INIT(1'b1)) 
    \gen_vc_logic[2].credits_reg[1] 
       (.C(clk),
        .CE(\gen_vc_logic[2].credits_reg[0]_0 ),
        .D(\gen_vc_logic[2].credits[1]_i_1__0_n_37 ),
        .Q(\gen_vc_logic[2].credits_reg [1]),
        .S(rst));
  FDSE #(
    .INIT(1'b1)) 
    \gen_vc_logic[2].credits_reg[2] 
       (.C(clk),
        .CE(\gen_vc_logic[2].credits_reg[0]_0 ),
        .D(\gen_vc_logic[2].credits[2]_i_1__0_n_37 ),
        .Q(\gen_vc_logic[2].credits_reg [2]),
        .S(rst));
  FDSE #(
    .INIT(1'b1)) 
    \gen_vc_logic[2].credits_reg[3] 
       (.C(clk),
        .CE(\gen_vc_logic[2].credits_reg[0]_0 ),
        .D(\gen_vc_logic[2].credits[3]_i_1__0_n_37 ),
        .Q(\gen_vc_logic[2].credits_reg [3]),
        .S(rst));
  FDSE #(
    .INIT(1'b1)) 
    \gen_vc_logic[2].credits_reg[4] 
       (.C(clk),
        .CE(\gen_vc_logic[2].credits_reg[0]_0 ),
        .D(\gen_vc_logic[2].credits[4]_i_2__0_n_37 ),
        .Q(\gen_vc_logic[2].credits_reg [4]),
        .S(rst));
  LUT6 #(
    .INIT(64'hDDDFFFFFDDDFDDDF)) 
    i_ack_INST_0_i_2
       (.I0(i_ack_INST_0),
        .I1(i_ack_INST_0_i_6_n_37),
        .I2(i_x[1]),
        .I3(i_x[0]),
        .I4(\gen_vc_logic[2].credits_reg[4]_0 ),
        .I5(i_vc[2]),
        .O(\i_x_r_reg[1] ));
  LUT4 #(
    .INIT(16'h4F44)) 
    i_ack_INST_0_i_6
       (.I0(i_ack_INST_0_i_9_n_37),
        .I1(i_vc[0]),
        .I2(\gen_vc_logic[1].credits_reg[4]_0 ),
        .I3(i_vc[1]),
        .O(i_ack_INST_0_i_6_n_37));
  LUT5 #(
    .INIT(32'hFFFFFFFE)) 
    i_ack_INST_0_i_9
       (.I0(\gen_vc_logic[0].credits_reg [4]),
        .I1(\gen_vc_logic[0].credits_reg [3]),
        .I2(\gen_vc_logic[0].credits_reg [1]),
        .I3(\gen_vc_logic[0].credits_reg [2]),
        .I4(\gen_vc_logic[0].credits_reg [0]),
        .O(i_ack_INST_0_i_9_n_37));
  LUT5 #(
    .INIT(32'hFFFFFFFE)) 
    \to_east_rx\.packet[payload][data][31]_INST_0_i_4 
       (.I0(\gen_vc_logic[2].credits_reg [4]),
        .I1(\gen_vc_logic[2].credits_reg [3]),
        .I2(\gen_vc_logic[2].credits_reg [1]),
        .I3(\gen_vc_logic[2].credits_reg [2]),
        .I4(\gen_vc_logic[2].credits_reg [0]),
        .O(\gen_vc_logic[2].credits_reg[4]_0 ));
  LUT6 #(
    .INIT(64'h0000000000000001)) 
    \to_east_rx\.packet[payload][data][31]_INST_0_i_6 
       (.I0(\to_east_rx\.packet[payload][data][31]_INST_0_i_1 ),
        .I1(\gen_vc_logic[0].credits_reg [0]),
        .I2(\gen_vc_logic[0].credits_reg [2]),
        .I3(\gen_vc_logic[0].credits_reg [1]),
        .I4(\gen_vc_logic[0].credits_reg [3]),
        .I5(\gen_vc_logic[0].credits_reg [4]),
        .O(\gen_vc_logic[0].credits_reg[0]_0 ));
  LUT5 #(
    .INIT(32'hFFFFFFFE)) 
    \to_east_rx\.packet[payload][data][31]_INST_0_i_8 
       (.I0(\gen_vc_logic[1].credits_reg [4]),
        .I1(\gen_vc_logic[1].credits_reg [3]),
        .I2(\gen_vc_logic[1].credits_reg [1]),
        .I3(\gen_vc_logic[1].credits_reg [2]),
        .I4(\gen_vc_logic[1].credits_reg [0]),
        .O(\gen_vc_logic[1].credits_reg[4]_0 ));
endmodule

(* ORIG_REF_NAME = "fifo32" *) 
module fifo32_209
   (o_empty_reg_0,
    D,
    \i_vc_r_reg[0] ,
    o_empty_reg_1,
    o_rdata,
    rst,
    \fifo_tail_reg[0]_0 ,
    clk,
    \grant_reg[0] ,
    \grant_reg[0]_0 ,
    o_empty_reg_2,
    i_vc,
    i_b,
    i_ack_INST_0_i_8,
    Q,
    \from_west_tx\.vc_target ,
    I16);
  output o_empty_reg_0;
  output [0:0]D;
  output \i_vc_r_reg[0] ;
  output o_empty_reg_1;
  output [35:0]o_rdata;
  input rst;
  input \fifo_tail_reg[0]_0 ;
  input clk;
  input \grant_reg[0] ;
  input \grant_reg[0]_0 ;
  input o_empty_reg_2;
  input [1:0]i_vc;
  input [1:0]i_b;
  input i_ack_INST_0_i_8;
  input [0:0]Q;
  input [0:0]\from_west_tx\.vc_target ;
  input [35:0]I16;

  wire [0:0]D;
  wire [35:0]I16;
  wire [0:0]Q;
  wire clk;
  wire [4:0]fifo_tail_reg;
  wire \fifo_tail_reg[0]_0 ;
  wire [0:0]\from_west_tx\.vc_target ;
  wire \grant_reg[0] ;
  wire \grant_reg[0]_0 ;
  wire [1:0]i_b;
  wire [1:0]i_vc;
  wire \i_vc_r_reg[0] ;
  wire [4:0]next_fifo_tail;
  wire o_empty_i_1__2_n_37;
  wire o_empty_i_4__1_n_37;
  wire o_empty_i_5__1_n_37;
  wire o_empty_i_7__1_n_37;
  wire o_empty_i_8__1_n_37;
  wire o_empty_i_9__1_n_37;
  wire o_empty_reg_0;
  wire o_empty_reg_1;
  wire o_empty_reg_2;
  wire o_empty_reg_i_2__0_n_37;
  wire [35:0]o_rdata;
  wire rst;
  wire [1:0]NLW_fifo_data_reg_0_31_0_5_DOD_UNCONNECTED;
  wire [1:0]NLW_fifo_data_reg_0_31_12_17_DOD_UNCONNECTED;
  wire [1:0]NLW_fifo_data_reg_0_31_18_23_DOD_UNCONNECTED;
  wire [1:0]NLW_fifo_data_reg_0_31_24_29_DOD_UNCONNECTED;
  wire [1:0]NLW_fifo_data_reg_0_31_30_35_DOD_UNCONNECTED;
  wire [1:0]NLW_fifo_data_reg_0_31_6_11_DOD_UNCONNECTED;

  (* INIT_A = "64'h0000000000000000" *) 
  (* INIT_B = "64'h0000000000000000" *) 
  (* INIT_C = "64'h0000000000000000" *) 
  (* INIT_D = "64'h0000000000000000" *) 
  (* METHODOLOGY_DRC_VIOS = "" *) 
  (* OPT_MODIFIED = "PROPCONST" *) 
  (* RTL_RAM_BITS = "1152" *) 
  (* RTL_RAM_NAME = "torus_switch_credit/west_conn_rx/gen_vc_logic[0].vc_fifo/fifo_data_reg" *) 
  (* RTL_RAM_STYLE = "auto" *) 
  (* RTL_RAM_TYPE = "RAM_SDP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "31" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "0" *) 
  (* ram_slice_end = "5" *) 
  RAM32M_HD593 fifo_data_reg_0_31_0_5
       (.ADDRA(fifo_tail_reg),
        .ADDRB(fifo_tail_reg),
        .ADDRC(fifo_tail_reg),
        .ADDRD({1'b0,1'b0,1'b0,1'b0,1'b0}),
        .DIA(I16[1:0]),
        .DIB(I16[3:2]),
        .DIC(I16[5:4]),
        .DID({1'b0,1'b0}),
        .DOA(o_rdata[1:0]),
        .DOB(o_rdata[3:2]),
        .DOC(o_rdata[5:4]),
        .DOD(NLW_fifo_data_reg_0_31_0_5_DOD_UNCONNECTED[1:0]),
        .WCLK(clk),
        .WE(\from_west_tx\.vc_target ));
  (* INIT_A = "64'h0000000000000000" *) 
  (* INIT_B = "64'h0000000000000000" *) 
  (* INIT_C = "64'h0000000000000000" *) 
  (* INIT_D = "64'h0000000000000000" *) 
  (* METHODOLOGY_DRC_VIOS = "" *) 
  (* OPT_MODIFIED = "PROPCONST" *) 
  (* RTL_RAM_BITS = "1152" *) 
  (* RTL_RAM_NAME = "torus_switch_credit/west_conn_rx/gen_vc_logic[0].vc_fifo/fifo_data_reg" *) 
  (* RTL_RAM_STYLE = "auto" *) 
  (* RTL_RAM_TYPE = "RAM_SDP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "31" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "12" *) 
  (* ram_slice_end = "17" *) 
  RAM32M_HD594 fifo_data_reg_0_31_12_17
       (.ADDRA(fifo_tail_reg),
        .ADDRB(fifo_tail_reg),
        .ADDRC(fifo_tail_reg),
        .ADDRD({1'b0,1'b0,1'b0,1'b0,1'b0}),
        .DIA(I16[13:12]),
        .DIB(I16[15:14]),
        .DIC(I16[17:16]),
        .DID({1'b0,1'b0}),
        .DOA(o_rdata[13:12]),
        .DOB(o_rdata[15:14]),
        .DOC(o_rdata[17:16]),
        .DOD(NLW_fifo_data_reg_0_31_12_17_DOD_UNCONNECTED[1:0]),
        .WCLK(clk),
        .WE(\from_west_tx\.vc_target ));
  (* INIT_A = "64'h0000000000000000" *) 
  (* INIT_B = "64'h0000000000000000" *) 
  (* INIT_C = "64'h0000000000000000" *) 
  (* INIT_D = "64'h0000000000000000" *) 
  (* METHODOLOGY_DRC_VIOS = "" *) 
  (* OPT_MODIFIED = "PROPCONST" *) 
  (* RTL_RAM_BITS = "1152" *) 
  (* RTL_RAM_NAME = "torus_switch_credit/west_conn_rx/gen_vc_logic[0].vc_fifo/fifo_data_reg" *) 
  (* RTL_RAM_STYLE = "auto" *) 
  (* RTL_RAM_TYPE = "RAM_SDP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "31" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "18" *) 
  (* ram_slice_end = "23" *) 
  RAM32M_HD595 fifo_data_reg_0_31_18_23
       (.ADDRA(fifo_tail_reg),
        .ADDRB(fifo_tail_reg),
        .ADDRC(fifo_tail_reg),
        .ADDRD({1'b0,1'b0,1'b0,1'b0,1'b0}),
        .DIA(I16[19:18]),
        .DIB(I16[21:20]),
        .DIC(I16[23:22]),
        .DID({1'b0,1'b0}),
        .DOA(o_rdata[19:18]),
        .DOB(o_rdata[21:20]),
        .DOC(o_rdata[23:22]),
        .DOD(NLW_fifo_data_reg_0_31_18_23_DOD_UNCONNECTED[1:0]),
        .WCLK(clk),
        .WE(\from_west_tx\.vc_target ));
  (* INIT_A = "64'h0000000000000000" *) 
  (* INIT_B = "64'h0000000000000000" *) 
  (* INIT_C = "64'h0000000000000000" *) 
  (* INIT_D = "64'h0000000000000000" *) 
  (* METHODOLOGY_DRC_VIOS = "" *) 
  (* OPT_MODIFIED = "PROPCONST" *) 
  (* RTL_RAM_BITS = "1152" *) 
  (* RTL_RAM_NAME = "torus_switch_credit/west_conn_rx/gen_vc_logic[0].vc_fifo/fifo_data_reg" *) 
  (* RTL_RAM_STYLE = "auto" *) 
  (* RTL_RAM_TYPE = "RAM_SDP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "31" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "24" *) 
  (* ram_slice_end = "29" *) 
  RAM32M_HD596 fifo_data_reg_0_31_24_29
       (.ADDRA(fifo_tail_reg),
        .ADDRB(fifo_tail_reg),
        .ADDRC(fifo_tail_reg),
        .ADDRD({1'b0,1'b0,1'b0,1'b0,1'b0}),
        .DIA(I16[25:24]),
        .DIB(I16[27:26]),
        .DIC(I16[29:28]),
        .DID({1'b0,1'b0}),
        .DOA(o_rdata[25:24]),
        .DOB(o_rdata[27:26]),
        .DOC(o_rdata[29:28]),
        .DOD(NLW_fifo_data_reg_0_31_24_29_DOD_UNCONNECTED[1:0]),
        .WCLK(clk),
        .WE(\from_west_tx\.vc_target ));
  (* INIT_A = "64'h0000000000000000" *) 
  (* INIT_B = "64'h0000000000000000" *) 
  (* INIT_C = "64'h0000000000000000" *) 
  (* INIT_D = "64'h0000000000000000" *) 
  (* METHODOLOGY_DRC_VIOS = "" *) 
  (* OPT_MODIFIED = "PROPCONST" *) 
  (* RTL_RAM_BITS = "1152" *) 
  (* RTL_RAM_NAME = "torus_switch_credit/west_conn_rx/gen_vc_logic[0].vc_fifo/fifo_data_reg" *) 
  (* RTL_RAM_STYLE = "auto" *) 
  (* RTL_RAM_TYPE = "RAM_SDP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "31" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "30" *) 
  (* ram_slice_end = "35" *) 
  RAM32M_HD597 fifo_data_reg_0_31_30_35
       (.ADDRA(fifo_tail_reg),
        .ADDRB(fifo_tail_reg),
        .ADDRC(fifo_tail_reg),
        .ADDRD({1'b0,1'b0,1'b0,1'b0,1'b0}),
        .DIA(I16[31:30]),
        .DIB(I16[33:32]),
        .DIC(I16[35:34]),
        .DID({1'b0,1'b0}),
        .DOA(o_rdata[31:30]),
        .DOB(o_rdata[33:32]),
        .DOC(o_rdata[35:34]),
        .DOD(NLW_fifo_data_reg_0_31_30_35_DOD_UNCONNECTED[1:0]),
        .WCLK(clk),
        .WE(\from_west_tx\.vc_target ));
  (* INIT_A = "64'h0000000000000000" *) 
  (* INIT_B = "64'h0000000000000000" *) 
  (* INIT_C = "64'h0000000000000000" *) 
  (* INIT_D = "64'h0000000000000000" *) 
  (* METHODOLOGY_DRC_VIOS = "" *) 
  (* OPT_MODIFIED = "PROPCONST" *) 
  (* RTL_RAM_BITS = "1152" *) 
  (* RTL_RAM_NAME = "torus_switch_credit/west_conn_rx/gen_vc_logic[0].vc_fifo/fifo_data_reg" *) 
  (* RTL_RAM_STYLE = "auto" *) 
  (* RTL_RAM_TYPE = "RAM_SDP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "31" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "6" *) 
  (* ram_slice_end = "11" *) 
  RAM32M_HD598 fifo_data_reg_0_31_6_11
       (.ADDRA(fifo_tail_reg),
        .ADDRB(fifo_tail_reg),
        .ADDRC(fifo_tail_reg),
        .ADDRD({1'b0,1'b0,1'b0,1'b0,1'b0}),
        .DIA(I16[7:6]),
        .DIB(I16[9:8]),
        .DIC(I16[11:10]),
        .DID({1'b0,1'b0}),
        .DOA(o_rdata[7:6]),
        .DOB(o_rdata[9:8]),
        .DOC(o_rdata[11:10]),
        .DOD(NLW_fifo_data_reg_0_31_6_11_DOD_UNCONNECTED[1:0]),
        .WCLK(clk),
        .WE(\from_west_tx\.vc_target ));
  (* SOFT_HLUTNM = "soft_lutpair41" *) 
  LUT1 #(
    .INIT(2'h1)) 
    \fifo_tail[0]_i_1__1 
       (.I0(fifo_tail_reg[0]),
        .O(next_fifo_tail[0]));
  (* SOFT_HLUTNM = "soft_lutpair41" *) 
  LUT2 #(
    .INIT(4'h6)) 
    \fifo_tail[1]_i_1__1 
       (.I0(fifo_tail_reg[0]),
        .I1(fifo_tail_reg[1]),
        .O(next_fifo_tail[1]));
  LUT3 #(
    .INIT(8'h6A)) 
    \fifo_tail[2]_i_1__1 
       (.I0(fifo_tail_reg[2]),
        .I1(fifo_tail_reg[1]),
        .I2(fifo_tail_reg[0]),
        .O(next_fifo_tail[2]));
  (* SOFT_HLUTNM = "soft_lutpair38" *) 
  LUT4 #(
    .INIT(16'h6AAA)) 
    \fifo_tail[3]_i_1__1 
       (.I0(fifo_tail_reg[3]),
        .I1(fifo_tail_reg[0]),
        .I2(fifo_tail_reg[1]),
        .I3(fifo_tail_reg[2]),
        .O(next_fifo_tail[3]));
  (* SOFT_HLUTNM = "soft_lutpair38" *) 
  LUT5 #(
    .INIT(32'h7FFF8000)) 
    \fifo_tail[4]_i_1__1 
       (.I0(fifo_tail_reg[3]),
        .I1(fifo_tail_reg[0]),
        .I2(fifo_tail_reg[1]),
        .I3(fifo_tail_reg[2]),
        .I4(fifo_tail_reg[4]),
        .O(next_fifo_tail[4]));
  FDRE #(
    .INIT(1'b0)) 
    \fifo_tail_reg[0] 
       (.C(clk),
        .CE(\fifo_tail_reg[0]_0 ),
        .D(next_fifo_tail[0]),
        .Q(fifo_tail_reg[0]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \fifo_tail_reg[1] 
       (.C(clk),
        .CE(\fifo_tail_reg[0]_0 ),
        .D(next_fifo_tail[1]),
        .Q(fifo_tail_reg[1]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \fifo_tail_reg[2] 
       (.C(clk),
        .CE(\fifo_tail_reg[0]_0 ),
        .D(next_fifo_tail[2]),
        .Q(fifo_tail_reg[2]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \fifo_tail_reg[3] 
       (.C(clk),
        .CE(\fifo_tail_reg[0]_0 ),
        .D(next_fifo_tail[3]),
        .Q(fifo_tail_reg[3]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \fifo_tail_reg[4] 
       (.C(clk),
        .CE(\fifo_tail_reg[0]_0 ),
        .D(next_fifo_tail[4]),
        .Q(fifo_tail_reg[4]),
        .R(rst));
  (* OPT_MODIFIED = "PROPCONST" *) 
  LUT3 #(
    .INIT(8'h40)) 
    \from_west_tx\.vc_credit_gnt[1]_INST_0_i_3 
       (.I0(o_empty_reg_1),
        .I1(i_vc[0]),
        .I2(i_b[0]),
        .O(\i_vc_r_reg[0] ));
  LUT5 #(
    .INIT(32'h00000400)) 
    \grant[0]_i_1__0 
       (.I0(o_empty_reg_0),
        .I1(\grant_reg[0] ),
        .I2(rst),
        .I3(\grant_reg[0]_0 ),
        .I4(o_empty_reg_2),
        .O(D));
  (* OPT_MODIFIED = "RETARGET" *) 
  LUT4 #(
    .INIT(16'hF2F0)) 
    o_empty_i_1__2
       (.I0(o_empty_reg_i_2__0_n_37),
        .I1(o_empty_reg_2),
        .I2(o_empty_reg_0),
        .I3(Q),
        .O(o_empty_i_1__2_n_37));
  (* OPT_MODIFIED = "PROPCONST" *) 
  LUT4 #(
    .INIT(16'h4001)) 
    o_empty_i_4__1
       (.I0(o_empty_i_8__1_n_37),
        .I1(fifo_tail_reg[4]),
        .I2(fifo_tail_reg[3]),
        .I3(o_empty_i_7__1_n_37),
        .O(o_empty_i_4__1_n_37));
  (* OPT_MODIFIED = "PROPCONST" *) 
  LUT3 #(
    .INIT(8'h04)) 
    o_empty_i_5__1
       (.I0(fifo_tail_reg[4]),
        .I1(o_empty_i_9__1_n_37),
        .I2(fifo_tail_reg[3]),
        .O(o_empty_i_5__1_n_37));
  LUT3 #(
    .INIT(8'h80)) 
    o_empty_i_7__1
       (.I0(fifo_tail_reg[2]),
        .I1(fifo_tail_reg[1]),
        .I2(fifo_tail_reg[0]),
        .O(o_empty_i_7__1_n_37));
  (* OPT_MODIFIED = "PROPCONST" *) 
  LUT3 #(
    .INIT(8'h7F)) 
    o_empty_i_8__1
       (.I0(fifo_tail_reg[1]),
        .I1(fifo_tail_reg[2]),
        .I2(fifo_tail_reg[0]),
        .O(o_empty_i_8__1_n_37));
  (* OPT_MODIFIED = "PROPCONST" *) 
  LUT3 #(
    .INIT(8'h02)) 
    o_empty_i_9__1
       (.I0(fifo_tail_reg[0]),
        .I1(fifo_tail_reg[2]),
        .I2(fifo_tail_reg[1]),
        .O(o_empty_i_9__1_n_37));
  FDSE #(
    .INIT(1'b1)) 
    o_empty_reg
       (.C(clk),
        .CE(1'b1),
        .D(o_empty_i_1__2_n_37),
        .Q(o_empty_reg_0),
        .S(rst));
  MUXF7 o_empty_reg_i_2__0
       (.I0(o_empty_i_4__1_n_37),
        .I1(o_empty_i_5__1_n_37),
        .O(o_empty_reg_i_2__0_n_37),
        .S(\from_west_tx\.vc_target ));
  LUT2 #(
    .INIT(4'hB)) 
    \to_south_rx\.vc_target[0]_INST_0_i_2 
       (.I0(o_empty_reg_0),
        .I1(Q),
        .O(o_empty_reg_1));
endmodule

(* ORIG_REF_NAME = "fifo32" *) 
module fifo32_210
   (o_empty_reg_0,
    o_empty_reg_1,
    o_rdata,
    rst,
    \fifo_tail_reg[4]_0 ,
    clk,
    Q,
    \from_west_tx\.vc_target ,
    I16);
  output o_empty_reg_0;
  output o_empty_reg_1;
  output [35:0]o_rdata;
  input rst;
  input \fifo_tail_reg[4]_0 ;
  input clk;
  input [0:0]Q;
  input [0:0]\from_west_tx\.vc_target ;
  input [35:0]I16;

  wire [35:0]I16;
  wire [0:0]Q;
  wire clk;
  wire [4:0]fifo_tail_reg;
  wire \fifo_tail_reg[4]_0 ;
  wire [0:0]\from_west_tx\.vc_target ;
  wire [4:0]next_fifo_tail;
  wire o_empty_i_10__0_n_37;
  wire o_empty_i_1__3_n_37;
  wire o_empty_i_5__0_n_37;
  wire o_empty_i_6__0_n_37;
  wire o_empty_i_8__0_n_37;
  wire o_empty_i_9__0_n_37;
  wire o_empty_reg_0;
  wire o_empty_reg_1;
  wire o_empty_reg_i_2_n_37;
  wire [35:0]o_rdata;
  wire rst;
  wire [1:0]NLW_fifo_data_reg_0_31_0_5_DOD_UNCONNECTED;
  wire [1:0]NLW_fifo_data_reg_0_31_12_17_DOD_UNCONNECTED;
  wire [1:0]NLW_fifo_data_reg_0_31_18_23_DOD_UNCONNECTED;
  wire [1:0]NLW_fifo_data_reg_0_31_24_29_DOD_UNCONNECTED;
  wire [1:0]NLW_fifo_data_reg_0_31_30_35_DOD_UNCONNECTED;
  wire [1:0]NLW_fifo_data_reg_0_31_6_11_DOD_UNCONNECTED;

  (* INIT_A = "64'h0000000000000000" *) 
  (* INIT_B = "64'h0000000000000000" *) 
  (* INIT_C = "64'h0000000000000000" *) 
  (* INIT_D = "64'h0000000000000000" *) 
  (* METHODOLOGY_DRC_VIOS = "" *) 
  (* OPT_MODIFIED = "PROPCONST" *) 
  (* RTL_RAM_BITS = "1152" *) 
  (* RTL_RAM_NAME = "torus_switch_credit/west_conn_rx/gen_vc_logic[1].vc_fifo/fifo_data_reg" *) 
  (* RTL_RAM_STYLE = "auto" *) 
  (* RTL_RAM_TYPE = "RAM_SDP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "31" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "0" *) 
  (* ram_slice_end = "5" *) 
  RAM32M_HD599 fifo_data_reg_0_31_0_5
       (.ADDRA(fifo_tail_reg),
        .ADDRB(fifo_tail_reg),
        .ADDRC(fifo_tail_reg),
        .ADDRD({1'b0,1'b0,1'b0,1'b0,1'b0}),
        .DIA(I16[1:0]),
        .DIB(I16[3:2]),
        .DIC(I16[5:4]),
        .DID({1'b0,1'b0}),
        .DOA(o_rdata[1:0]),
        .DOB(o_rdata[3:2]),
        .DOC(o_rdata[5:4]),
        .DOD(NLW_fifo_data_reg_0_31_0_5_DOD_UNCONNECTED[1:0]),
        .WCLK(clk),
        .WE(\from_west_tx\.vc_target ));
  (* INIT_A = "64'h0000000000000000" *) 
  (* INIT_B = "64'h0000000000000000" *) 
  (* INIT_C = "64'h0000000000000000" *) 
  (* INIT_D = "64'h0000000000000000" *) 
  (* METHODOLOGY_DRC_VIOS = "" *) 
  (* OPT_MODIFIED = "PROPCONST" *) 
  (* RTL_RAM_BITS = "1152" *) 
  (* RTL_RAM_NAME = "torus_switch_credit/west_conn_rx/gen_vc_logic[1].vc_fifo/fifo_data_reg" *) 
  (* RTL_RAM_STYLE = "auto" *) 
  (* RTL_RAM_TYPE = "RAM_SDP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "31" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "12" *) 
  (* ram_slice_end = "17" *) 
  RAM32M_HD600 fifo_data_reg_0_31_12_17
       (.ADDRA(fifo_tail_reg),
        .ADDRB(fifo_tail_reg),
        .ADDRC(fifo_tail_reg),
        .ADDRD({1'b0,1'b0,1'b0,1'b0,1'b0}),
        .DIA(I16[13:12]),
        .DIB(I16[15:14]),
        .DIC(I16[17:16]),
        .DID({1'b0,1'b0}),
        .DOA(o_rdata[13:12]),
        .DOB(o_rdata[15:14]),
        .DOC(o_rdata[17:16]),
        .DOD(NLW_fifo_data_reg_0_31_12_17_DOD_UNCONNECTED[1:0]),
        .WCLK(clk),
        .WE(\from_west_tx\.vc_target ));
  (* INIT_A = "64'h0000000000000000" *) 
  (* INIT_B = "64'h0000000000000000" *) 
  (* INIT_C = "64'h0000000000000000" *) 
  (* INIT_D = "64'h0000000000000000" *) 
  (* METHODOLOGY_DRC_VIOS = "" *) 
  (* OPT_MODIFIED = "PROPCONST" *) 
  (* RTL_RAM_BITS = "1152" *) 
  (* RTL_RAM_NAME = "torus_switch_credit/west_conn_rx/gen_vc_logic[1].vc_fifo/fifo_data_reg" *) 
  (* RTL_RAM_STYLE = "auto" *) 
  (* RTL_RAM_TYPE = "RAM_SDP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "31" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "18" *) 
  (* ram_slice_end = "23" *) 
  RAM32M_HD601 fifo_data_reg_0_31_18_23
       (.ADDRA(fifo_tail_reg),
        .ADDRB(fifo_tail_reg),
        .ADDRC(fifo_tail_reg),
        .ADDRD({1'b0,1'b0,1'b0,1'b0,1'b0}),
        .DIA(I16[19:18]),
        .DIB(I16[21:20]),
        .DIC(I16[23:22]),
        .DID({1'b0,1'b0}),
        .DOA(o_rdata[19:18]),
        .DOB(o_rdata[21:20]),
        .DOC(o_rdata[23:22]),
        .DOD(NLW_fifo_data_reg_0_31_18_23_DOD_UNCONNECTED[1:0]),
        .WCLK(clk),
        .WE(\from_west_tx\.vc_target ));
  (* INIT_A = "64'h0000000000000000" *) 
  (* INIT_B = "64'h0000000000000000" *) 
  (* INIT_C = "64'h0000000000000000" *) 
  (* INIT_D = "64'h0000000000000000" *) 
  (* METHODOLOGY_DRC_VIOS = "" *) 
  (* OPT_MODIFIED = "PROPCONST" *) 
  (* RTL_RAM_BITS = "1152" *) 
  (* RTL_RAM_NAME = "torus_switch_credit/west_conn_rx/gen_vc_logic[1].vc_fifo/fifo_data_reg" *) 
  (* RTL_RAM_STYLE = "auto" *) 
  (* RTL_RAM_TYPE = "RAM_SDP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "31" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "24" *) 
  (* ram_slice_end = "29" *) 
  RAM32M_HD602 fifo_data_reg_0_31_24_29
       (.ADDRA(fifo_tail_reg),
        .ADDRB(fifo_tail_reg),
        .ADDRC(fifo_tail_reg),
        .ADDRD({1'b0,1'b0,1'b0,1'b0,1'b0}),
        .DIA(I16[25:24]),
        .DIB(I16[27:26]),
        .DIC(I16[29:28]),
        .DID({1'b0,1'b0}),
        .DOA(o_rdata[25:24]),
        .DOB(o_rdata[27:26]),
        .DOC(o_rdata[29:28]),
        .DOD(NLW_fifo_data_reg_0_31_24_29_DOD_UNCONNECTED[1:0]),
        .WCLK(clk),
        .WE(\from_west_tx\.vc_target ));
  (* INIT_A = "64'h0000000000000000" *) 
  (* INIT_B = "64'h0000000000000000" *) 
  (* INIT_C = "64'h0000000000000000" *) 
  (* INIT_D = "64'h0000000000000000" *) 
  (* METHODOLOGY_DRC_VIOS = "" *) 
  (* OPT_MODIFIED = "PROPCONST" *) 
  (* RTL_RAM_BITS = "1152" *) 
  (* RTL_RAM_NAME = "torus_switch_credit/west_conn_rx/gen_vc_logic[1].vc_fifo/fifo_data_reg" *) 
  (* RTL_RAM_STYLE = "auto" *) 
  (* RTL_RAM_TYPE = "RAM_SDP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "31" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "30" *) 
  (* ram_slice_end = "35" *) 
  RAM32M_HD603 fifo_data_reg_0_31_30_35
       (.ADDRA(fifo_tail_reg),
        .ADDRB(fifo_tail_reg),
        .ADDRC(fifo_tail_reg),
        .ADDRD({1'b0,1'b0,1'b0,1'b0,1'b0}),
        .DIA(I16[31:30]),
        .DIB(I16[33:32]),
        .DIC(I16[35:34]),
        .DID({1'b0,1'b0}),
        .DOA(o_rdata[31:30]),
        .DOB(o_rdata[33:32]),
        .DOC(o_rdata[35:34]),
        .DOD(NLW_fifo_data_reg_0_31_30_35_DOD_UNCONNECTED[1:0]),
        .WCLK(clk),
        .WE(\from_west_tx\.vc_target ));
  (* INIT_A = "64'h0000000000000000" *) 
  (* INIT_B = "64'h0000000000000000" *) 
  (* INIT_C = "64'h0000000000000000" *) 
  (* INIT_D = "64'h0000000000000000" *) 
  (* METHODOLOGY_DRC_VIOS = "" *) 
  (* OPT_MODIFIED = "PROPCONST" *) 
  (* RTL_RAM_BITS = "1152" *) 
  (* RTL_RAM_NAME = "torus_switch_credit/west_conn_rx/gen_vc_logic[1].vc_fifo/fifo_data_reg" *) 
  (* RTL_RAM_STYLE = "auto" *) 
  (* RTL_RAM_TYPE = "RAM_SDP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "31" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "6" *) 
  (* ram_slice_end = "11" *) 
  RAM32M_HD604 fifo_data_reg_0_31_6_11
       (.ADDRA(fifo_tail_reg),
        .ADDRB(fifo_tail_reg),
        .ADDRC(fifo_tail_reg),
        .ADDRD({1'b0,1'b0,1'b0,1'b0,1'b0}),
        .DIA(I16[7:6]),
        .DIB(I16[9:8]),
        .DIC(I16[11:10]),
        .DID({1'b0,1'b0}),
        .DOA(o_rdata[7:6]),
        .DOB(o_rdata[9:8]),
        .DOC(o_rdata[11:10]),
        .DOD(NLW_fifo_data_reg_0_31_6_11_DOD_UNCONNECTED[1:0]),
        .WCLK(clk),
        .WE(\from_west_tx\.vc_target ));
  (* SOFT_HLUTNM = "soft_lutpair47" *) 
  LUT1 #(
    .INIT(2'h1)) 
    \fifo_tail[0]_i_1__0 
       (.I0(fifo_tail_reg[0]),
        .O(next_fifo_tail[0]));
  (* SOFT_HLUTNM = "soft_lutpair47" *) 
  LUT2 #(
    .INIT(4'h6)) 
    \fifo_tail[1]_i_1__0 
       (.I0(fifo_tail_reg[0]),
        .I1(fifo_tail_reg[1]),
        .O(next_fifo_tail[1]));
  LUT3 #(
    .INIT(8'h6A)) 
    \fifo_tail[2]_i_1__0 
       (.I0(fifo_tail_reg[2]),
        .I1(fifo_tail_reg[1]),
        .I2(fifo_tail_reg[0]),
        .O(next_fifo_tail[2]));
  (* SOFT_HLUTNM = "soft_lutpair43" *) 
  LUT4 #(
    .INIT(16'h6AAA)) 
    \fifo_tail[3]_i_1__0 
       (.I0(fifo_tail_reg[3]),
        .I1(fifo_tail_reg[0]),
        .I2(fifo_tail_reg[1]),
        .I3(fifo_tail_reg[2]),
        .O(next_fifo_tail[3]));
  (* SOFT_HLUTNM = "soft_lutpair43" *) 
  LUT5 #(
    .INIT(32'h6AAAAAAA)) 
    \fifo_tail[4]_i_1__0 
       (.I0(fifo_tail_reg[4]),
        .I1(fifo_tail_reg[2]),
        .I2(fifo_tail_reg[1]),
        .I3(fifo_tail_reg[0]),
        .I4(fifo_tail_reg[3]),
        .O(next_fifo_tail[4]));
  FDRE #(
    .INIT(1'b0)) 
    \fifo_tail_reg[0] 
       (.C(clk),
        .CE(\fifo_tail_reg[4]_0 ),
        .D(next_fifo_tail[0]),
        .Q(fifo_tail_reg[0]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \fifo_tail_reg[1] 
       (.C(clk),
        .CE(\fifo_tail_reg[4]_0 ),
        .D(next_fifo_tail[1]),
        .Q(fifo_tail_reg[1]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \fifo_tail_reg[2] 
       (.C(clk),
        .CE(\fifo_tail_reg[4]_0 ),
        .D(next_fifo_tail[2]),
        .Q(fifo_tail_reg[2]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \fifo_tail_reg[3] 
       (.C(clk),
        .CE(\fifo_tail_reg[4]_0 ),
        .D(next_fifo_tail[3]),
        .Q(fifo_tail_reg[3]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \fifo_tail_reg[4] 
       (.C(clk),
        .CE(\fifo_tail_reg[4]_0 ),
        .D(next_fifo_tail[4]),
        .Q(fifo_tail_reg[4]),
        .R(rst));
  (* OPT_MODIFIED = "PROPCONST" *) 
  LUT3 #(
    .INIT(8'h02)) 
    o_empty_i_10__0
       (.I0(fifo_tail_reg[0]),
        .I1(fifo_tail_reg[2]),
        .I2(fifo_tail_reg[1]),
        .O(o_empty_i_10__0_n_37));
  (* OPT_MODIFIED = "RETARGET" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    o_empty_i_1__3
       (.I0(o_empty_reg_i_2_n_37),
        .I1(\fifo_tail_reg[4]_0 ),
        .I2(o_empty_reg_0),
        .O(o_empty_i_1__3_n_37));
  (* OPT_MODIFIED = "PROPCONST" *) 
  LUT4 #(
    .INIT(16'h8004)) 
    o_empty_i_5__0
       (.I0(fifo_tail_reg[4]),
        .I1(o_empty_i_9__0_n_37),
        .I2(fifo_tail_reg[3]),
        .I3(o_empty_i_8__0_n_37),
        .O(o_empty_i_5__0_n_37));
  (* OPT_MODIFIED = "PROPCONST" *) 
  LUT3 #(
    .INIT(8'h04)) 
    o_empty_i_6__0
       (.I0(fifo_tail_reg[4]),
        .I1(o_empty_i_10__0_n_37),
        .I2(fifo_tail_reg[3]),
        .O(o_empty_i_6__0_n_37));
  LUT3 #(
    .INIT(8'h80)) 
    o_empty_i_8__0
       (.I0(fifo_tail_reg[2]),
        .I1(fifo_tail_reg[1]),
        .I2(fifo_tail_reg[0]),
        .O(o_empty_i_8__0_n_37));
  (* OPT_MODIFIED = "PROPCONST" *) 
  LUT3 #(
    .INIT(8'h80)) 
    o_empty_i_9__0
       (.I0(fifo_tail_reg[0]),
        .I1(fifo_tail_reg[1]),
        .I2(fifo_tail_reg[2]),
        .O(o_empty_i_9__0_n_37));
  FDSE #(
    .INIT(1'b1)) 
    o_empty_reg
       (.C(clk),
        .CE(1'b1),
        .D(o_empty_i_1__3_n_37),
        .Q(o_empty_reg_0),
        .S(rst));
  MUXF7 o_empty_reg_i_2
       (.I0(o_empty_i_5__0_n_37),
        .I1(o_empty_i_6__0_n_37),
        .O(o_empty_reg_i_2_n_37),
        .S(\from_west_tx\.vc_target ));
  LUT2 #(
    .INIT(4'hB)) 
    \to_east_rx\.packet[payload][data][31]_INST_0_i_7 
       (.I0(o_empty_reg_0),
        .I1(Q),
        .O(o_empty_reg_1));
endmodule

(* ORIG_REF_NAME = "fifo32" *) 
module fifo32_211
   (o_empty_reg_0,
    D,
    \i_vc_r_reg[2] ,
    o_empty_reg_1,
    waiting_for_ack_reg,
    o_rdata,
    rst,
    \fifo_tail_reg[0]_0 ,
    clk,
    \grant_reg[1] ,
    o_empty_reg_2,
    o_v_INST_0_i_1,
    i_vc,
    i_b,
    o_v_INST_0_i_1_0,
    o_v_INST_0_i_1_1,
    done_INST_0,
    \from_west_tx\.vc_target ,
    i_v,
    \from_north_tx\.vc_target ,
    Q,
    p_2_in0_in,
    done_INST_0_i_1_0,
    done_INST_0_i_1_1,
    done_INST_0_i_1_2,
    I16);
  output o_empty_reg_0;
  output [1:0]D;
  output \i_vc_r_reg[2] ;
  output o_empty_reg_1;
  output waiting_for_ack_reg;
  output [35:0]o_rdata;
  input rst;
  input \fifo_tail_reg[0]_0 ;
  input clk;
  input \grant_reg[1] ;
  input o_empty_reg_2;
  input o_v_INST_0_i_1;
  input [0:0]i_vc;
  input [0:0]i_b;
  input o_v_INST_0_i_1_0;
  input o_v_INST_0_i_1_1;
  input done_INST_0;
  input [0:0]\from_west_tx\.vc_target ;
  input i_v;
  input [0:0]\from_north_tx\.vc_target ;
  input [0:0]Q;
  input p_2_in0_in;
  input done_INST_0_i_1_0;
  input done_INST_0_i_1_1;
  input done_INST_0_i_1_2;
  input [35:0]I16;

  wire [1:0]D;
  wire [35:0]I16;
  wire [0:0]Q;
  wire clk;
  wire [4:0]fifo_tail_reg;
  wire \fifo_tail_reg[0]_0 ;
  wire [0:0]\from_west_tx\.vc_target ;
  wire \grant_reg[1] ;
  wire \i_vc_r_reg[2] ;
  wire [4:0]next_fifo_tail;
  wire o_empty_i_1__4_n_37;
  wire o_empty_i_5_n_37;
  wire o_empty_i_6_n_37;
  wire o_empty_i_7_n_37;
  wire o_empty_i_8_n_37;
  wire o_empty_i_9_n_37;
  wire o_empty_reg_0;
  wire o_empty_reg_1;
  wire o_empty_reg_2;
  wire o_empty_reg_i_3_n_37;
  wire [35:0]o_rdata;
  wire o_v_INST_0_i_1;
  wire o_v_INST_0_i_1_0;
  wire o_v_INST_0_i_1_1;
  wire rst;
  wire [1:0]NLW_fifo_data_reg_0_31_0_5_DOD_UNCONNECTED;
  wire [1:0]NLW_fifo_data_reg_0_31_12_17_DOD_UNCONNECTED;
  wire [1:0]NLW_fifo_data_reg_0_31_18_23_DOD_UNCONNECTED;
  wire [1:0]NLW_fifo_data_reg_0_31_24_29_DOD_UNCONNECTED;
  wire [1:0]NLW_fifo_data_reg_0_31_30_35_DOD_UNCONNECTED;
  wire [1:0]NLW_fifo_data_reg_0_31_6_11_DOD_UNCONNECTED;

  (* INIT_A = "64'h0000000000000000" *) 
  (* INIT_B = "64'h0000000000000000" *) 
  (* INIT_C = "64'h0000000000000000" *) 
  (* INIT_D = "64'h0000000000000000" *) 
  (* METHODOLOGY_DRC_VIOS = "" *) 
  (* OPT_MODIFIED = "PROPCONST" *) 
  (* RTL_RAM_BITS = "1152" *) 
  (* RTL_RAM_NAME = "torus_switch_credit/west_conn_rx/gen_vc_logic[2].vc_fifo/fifo_data_reg" *) 
  (* RTL_RAM_STYLE = "auto" *) 
  (* RTL_RAM_TYPE = "RAM_SDP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "31" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "0" *) 
  (* ram_slice_end = "5" *) 
  RAM32M_HD605 fifo_data_reg_0_31_0_5
       (.ADDRA(fifo_tail_reg),
        .ADDRB(fifo_tail_reg),
        .ADDRC(fifo_tail_reg),
        .ADDRD({1'b0,1'b0,1'b0,1'b0,1'b0}),
        .DIA(I16[1:0]),
        .DIB(I16[3:2]),
        .DIC(I16[5:4]),
        .DID({1'b0,1'b0}),
        .DOA(o_rdata[1:0]),
        .DOB(o_rdata[3:2]),
        .DOC(o_rdata[5:4]),
        .DOD(NLW_fifo_data_reg_0_31_0_5_DOD_UNCONNECTED[1:0]),
        .WCLK(clk),
        .WE(\from_west_tx\.vc_target ));
  (* INIT_A = "64'h0000000000000000" *) 
  (* INIT_B = "64'h0000000000000000" *) 
  (* INIT_C = "64'h0000000000000000" *) 
  (* INIT_D = "64'h0000000000000000" *) 
  (* METHODOLOGY_DRC_VIOS = "" *) 
  (* OPT_MODIFIED = "PROPCONST" *) 
  (* RTL_RAM_BITS = "1152" *) 
  (* RTL_RAM_NAME = "torus_switch_credit/west_conn_rx/gen_vc_logic[2].vc_fifo/fifo_data_reg" *) 
  (* RTL_RAM_STYLE = "auto" *) 
  (* RTL_RAM_TYPE = "RAM_SDP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "31" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "12" *) 
  (* ram_slice_end = "17" *) 
  RAM32M_HD606 fifo_data_reg_0_31_12_17
       (.ADDRA(fifo_tail_reg),
        .ADDRB(fifo_tail_reg),
        .ADDRC(fifo_tail_reg),
        .ADDRD({1'b0,1'b0,1'b0,1'b0,1'b0}),
        .DIA(I16[13:12]),
        .DIB(I16[15:14]),
        .DIC(I16[17:16]),
        .DID({1'b0,1'b0}),
        .DOA(o_rdata[13:12]),
        .DOB(o_rdata[15:14]),
        .DOC(o_rdata[17:16]),
        .DOD(NLW_fifo_data_reg_0_31_12_17_DOD_UNCONNECTED[1:0]),
        .WCLK(clk),
        .WE(\from_west_tx\.vc_target ));
  (* INIT_A = "64'h0000000000000000" *) 
  (* INIT_B = "64'h0000000000000000" *) 
  (* INIT_C = "64'h0000000000000000" *) 
  (* INIT_D = "64'h0000000000000000" *) 
  (* METHODOLOGY_DRC_VIOS = "" *) 
  (* OPT_MODIFIED = "PROPCONST" *) 
  (* RTL_RAM_BITS = "1152" *) 
  (* RTL_RAM_NAME = "torus_switch_credit/west_conn_rx/gen_vc_logic[2].vc_fifo/fifo_data_reg" *) 
  (* RTL_RAM_STYLE = "auto" *) 
  (* RTL_RAM_TYPE = "RAM_SDP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "31" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "18" *) 
  (* ram_slice_end = "23" *) 
  RAM32M_HD607 fifo_data_reg_0_31_18_23
       (.ADDRA(fifo_tail_reg),
        .ADDRB(fifo_tail_reg),
        .ADDRC(fifo_tail_reg),
        .ADDRD({1'b0,1'b0,1'b0,1'b0,1'b0}),
        .DIA(I16[19:18]),
        .DIB(I16[21:20]),
        .DIC(I16[23:22]),
        .DID({1'b0,1'b0}),
        .DOA(o_rdata[19:18]),
        .DOB(o_rdata[21:20]),
        .DOC(o_rdata[23:22]),
        .DOD(NLW_fifo_data_reg_0_31_18_23_DOD_UNCONNECTED[1:0]),
        .WCLK(clk),
        .WE(\from_west_tx\.vc_target ));
  (* INIT_A = "64'h0000000000000000" *) 
  (* INIT_B = "64'h0000000000000000" *) 
  (* INIT_C = "64'h0000000000000000" *) 
  (* INIT_D = "64'h0000000000000000" *) 
  (* METHODOLOGY_DRC_VIOS = "" *) 
  (* OPT_MODIFIED = "PROPCONST" *) 
  (* RTL_RAM_BITS = "1152" *) 
  (* RTL_RAM_NAME = "torus_switch_credit/west_conn_rx/gen_vc_logic[2].vc_fifo/fifo_data_reg" *) 
  (* RTL_RAM_STYLE = "auto" *) 
  (* RTL_RAM_TYPE = "RAM_SDP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "31" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "24" *) 
  (* ram_slice_end = "29" *) 
  RAM32M_HD608 fifo_data_reg_0_31_24_29
       (.ADDRA(fifo_tail_reg),
        .ADDRB(fifo_tail_reg),
        .ADDRC(fifo_tail_reg),
        .ADDRD({1'b0,1'b0,1'b0,1'b0,1'b0}),
        .DIA(I16[25:24]),
        .DIB(I16[27:26]),
        .DIC(I16[29:28]),
        .DID({1'b0,1'b0}),
        .DOA(o_rdata[25:24]),
        .DOB(o_rdata[27:26]),
        .DOC(o_rdata[29:28]),
        .DOD(NLW_fifo_data_reg_0_31_24_29_DOD_UNCONNECTED[1:0]),
        .WCLK(clk),
        .WE(\from_west_tx\.vc_target ));
  (* INIT_A = "64'h0000000000000000" *) 
  (* INIT_B = "64'h0000000000000000" *) 
  (* INIT_C = "64'h0000000000000000" *) 
  (* INIT_D = "64'h0000000000000000" *) 
  (* METHODOLOGY_DRC_VIOS = "" *) 
  (* OPT_MODIFIED = "PROPCONST" *) 
  (* RTL_RAM_BITS = "1152" *) 
  (* RTL_RAM_NAME = "torus_switch_credit/west_conn_rx/gen_vc_logic[2].vc_fifo/fifo_data_reg" *) 
  (* RTL_RAM_STYLE = "auto" *) 
  (* RTL_RAM_TYPE = "RAM_SDP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "31" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "30" *) 
  (* ram_slice_end = "35" *) 
  RAM32M_HD609 fifo_data_reg_0_31_30_35
       (.ADDRA(fifo_tail_reg),
        .ADDRB(fifo_tail_reg),
        .ADDRC(fifo_tail_reg),
        .ADDRD({1'b0,1'b0,1'b0,1'b0,1'b0}),
        .DIA(I16[31:30]),
        .DIB(I16[33:32]),
        .DIC(I16[35:34]),
        .DID({1'b0,1'b0}),
        .DOA(o_rdata[31:30]),
        .DOB(o_rdata[33:32]),
        .DOC(o_rdata[35:34]),
        .DOD(NLW_fifo_data_reg_0_31_30_35_DOD_UNCONNECTED[1:0]),
        .WCLK(clk),
        .WE(\from_west_tx\.vc_target ));
  (* INIT_A = "64'h0000000000000000" *) 
  (* INIT_B = "64'h0000000000000000" *) 
  (* INIT_C = "64'h0000000000000000" *) 
  (* INIT_D = "64'h0000000000000000" *) 
  (* METHODOLOGY_DRC_VIOS = "" *) 
  (* OPT_MODIFIED = "PROPCONST" *) 
  (* RTL_RAM_BITS = "1152" *) 
  (* RTL_RAM_NAME = "torus_switch_credit/west_conn_rx/gen_vc_logic[2].vc_fifo/fifo_data_reg" *) 
  (* RTL_RAM_STYLE = "auto" *) 
  (* RTL_RAM_TYPE = "RAM_SDP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "31" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "6" *) 
  (* ram_slice_end = "11" *) 
  RAM32M_HD610 fifo_data_reg_0_31_6_11
       (.ADDRA(fifo_tail_reg),
        .ADDRB(fifo_tail_reg),
        .ADDRC(fifo_tail_reg),
        .ADDRD({1'b0,1'b0,1'b0,1'b0,1'b0}),
        .DIA(I16[7:6]),
        .DIB(I16[9:8]),
        .DIC(I16[11:10]),
        .DID({1'b0,1'b0}),
        .DOA(o_rdata[7:6]),
        .DOB(o_rdata[9:8]),
        .DOC(o_rdata[11:10]),
        .DOD(NLW_fifo_data_reg_0_31_6_11_DOD_UNCONNECTED[1:0]),
        .WCLK(clk),
        .WE(\from_west_tx\.vc_target ));
  (* SOFT_HLUTNM = "soft_lutpair54" *) 
  LUT1 #(
    .INIT(2'h1)) 
    \fifo_tail[0]_i_1 
       (.I0(fifo_tail_reg[0]),
        .O(next_fifo_tail[0]));
  (* SOFT_HLUTNM = "soft_lutpair54" *) 
  LUT2 #(
    .INIT(4'h6)) 
    \fifo_tail[1]_i_1 
       (.I0(fifo_tail_reg[0]),
        .I1(fifo_tail_reg[1]),
        .O(next_fifo_tail[1]));
  LUT3 #(
    .INIT(8'h6A)) 
    \fifo_tail[2]_i_1 
       (.I0(fifo_tail_reg[2]),
        .I1(fifo_tail_reg[1]),
        .I2(fifo_tail_reg[0]),
        .O(next_fifo_tail[2]));
  (* SOFT_HLUTNM = "soft_lutpair50" *) 
  LUT4 #(
    .INIT(16'h6AAA)) 
    \fifo_tail[3]_i_1 
       (.I0(fifo_tail_reg[3]),
        .I1(fifo_tail_reg[0]),
        .I2(fifo_tail_reg[1]),
        .I3(fifo_tail_reg[2]),
        .O(next_fifo_tail[3]));
  (* SOFT_HLUTNM = "soft_lutpair50" *) 
  LUT5 #(
    .INIT(32'h6AAAAAAA)) 
    \fifo_tail[4]_i_1 
       (.I0(fifo_tail_reg[4]),
        .I1(fifo_tail_reg[2]),
        .I2(fifo_tail_reg[1]),
        .I3(fifo_tail_reg[0]),
        .I4(fifo_tail_reg[3]),
        .O(next_fifo_tail[4]));
  FDRE #(
    .INIT(1'b0)) 
    \fifo_tail_reg[0] 
       (.C(clk),
        .CE(\fifo_tail_reg[0]_0 ),
        .D(next_fifo_tail[0]),
        .Q(fifo_tail_reg[0]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \fifo_tail_reg[1] 
       (.C(clk),
        .CE(\fifo_tail_reg[0]_0 ),
        .D(next_fifo_tail[1]),
        .Q(fifo_tail_reg[1]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \fifo_tail_reg[2] 
       (.C(clk),
        .CE(\fifo_tail_reg[0]_0 ),
        .D(next_fifo_tail[2]),
        .Q(fifo_tail_reg[2]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \fifo_tail_reg[3] 
       (.C(clk),
        .CE(\fifo_tail_reg[0]_0 ),
        .D(next_fifo_tail[3]),
        .Q(fifo_tail_reg[3]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \fifo_tail_reg[4] 
       (.C(clk),
        .CE(\fifo_tail_reg[0]_0 ),
        .D(next_fifo_tail[4]),
        .Q(fifo_tail_reg[4]),
        .R(rst));
  (* SOFT_HLUTNM = "soft_lutpair51" *) 
  LUT4 #(
    .INIT(16'h0004)) 
    \grant[1]_i_1__0 
       (.I0(rst),
        .I1(o_empty_reg_0),
        .I2(\grant_reg[1] ),
        .I3(o_empty_reg_2),
        .O(D[0]));
  (* SOFT_HLUTNM = "soft_lutpair51" *) 
  LUT3 #(
    .INIT(8'h01)) 
    \grant[2]_i_1__0 
       (.I0(rst),
        .I1(o_empty_reg_0),
        .I2(o_empty_reg_2),
        .O(D[1]));
  (* OPT_MODIFIED = "RETARGET" *) 
  LUT4 #(
    .INIT(16'hF2F0)) 
    o_empty_i_1__4
       (.I0(o_empty_reg_i_3_n_37),
        .I1(o_empty_reg_2),
        .I2(o_empty_reg_0),
        .I3(Q),
        .O(o_empty_i_1__4_n_37));
  LUT3 #(
    .INIT(8'h80)) 
    o_empty_i_5
       (.I0(fifo_tail_reg[2]),
        .I1(fifo_tail_reg[1]),
        .I2(fifo_tail_reg[0]),
        .O(o_empty_i_5_n_37));
  (* OPT_MODIFIED = "PROPCONST" *) 
  LUT4 #(
    .INIT(16'h8004)) 
    o_empty_i_6
       (.I0(fifo_tail_reg[4]),
        .I1(o_empty_i_8_n_37),
        .I2(fifo_tail_reg[3]),
        .I3(o_empty_i_5_n_37),
        .O(o_empty_i_6_n_37));
  (* OPT_MODIFIED = "PROPCONST" *) 
  LUT3 #(
    .INIT(8'h04)) 
    o_empty_i_7
       (.I0(fifo_tail_reg[4]),
        .I1(o_empty_i_9_n_37),
        .I2(fifo_tail_reg[3]),
        .O(o_empty_i_7_n_37));
  (* OPT_MODIFIED = "PROPCONST" *) 
  LUT3 #(
    .INIT(8'h80)) 
    o_empty_i_8
       (.I0(fifo_tail_reg[0]),
        .I1(fifo_tail_reg[1]),
        .I2(fifo_tail_reg[2]),
        .O(o_empty_i_8_n_37));
  (* OPT_MODIFIED = "PROPCONST" *) 
  LUT3 #(
    .INIT(8'h02)) 
    o_empty_i_9
       (.I0(fifo_tail_reg[0]),
        .I1(fifo_tail_reg[2]),
        .I2(fifo_tail_reg[1]),
        .O(o_empty_i_9_n_37));
  FDSE #(
    .INIT(1'b1)) 
    o_empty_reg
       (.C(clk),
        .CE(1'b1),
        .D(o_empty_i_1__4_n_37),
        .Q(o_empty_reg_0),
        .S(rst));
  MUXF7 o_empty_reg_i_3
       (.I0(o_empty_i_6_n_37),
        .I1(o_empty_i_7_n_37),
        .O(o_empty_reg_i_3_n_37),
        .S(\from_west_tx\.vc_target ));
  (* OPT_MODIFIED = "PROPCONST" *) 
  LUT3 #(
    .INIT(8'h20)) 
    o_v_INST_0_i_2
       (.I0(o_v_INST_0_i_1),
        .I1(o_v_INST_0_i_1_0),
        .I2(o_v_INST_0_i_1_1),
        .O(\i_vc_r_reg[2] ));
  LUT2 #(
    .INIT(4'hB)) 
    \to_east_rx\.packet[payload][data][31]_INST_0_i_5 
       (.I0(o_empty_reg_0),
        .I1(Q),
        .O(o_empty_reg_1));
endmodule

(* ORIG_REF_NAME = "fifo32" *) 
module fifo32_213
   (o_empty,
    D,
    o_rdata,
    rst,
    \fifo_tail_reg[4]_0 ,
    clk,
    \grant_reg[0] ,
    \grant_reg[0]_0 ,
    \grant_reg[0]_1 ,
    \from_north_tx\.vc_target ,
    i_wdata);
  output o_empty;
  output [0:0]D;
  output [35:0]o_rdata;
  input rst;
  input \fifo_tail_reg[4]_0 ;
  input clk;
  input \grant_reg[0] ;
  input \grant_reg[0]_0 ;
  input \grant_reg[0]_1 ;
  input [0:0]\from_north_tx\.vc_target ;
  input [35:0]i_wdata;

  wire [0:0]D;
  wire clk;
  wire [3:3]fifo_head_reg;
  wire [4:0]fifo_tail;
  wire \fifo_tail_reg[4]_0 ;
  wire [0:0]\from_north_tx\.vc_target ;
  wire \grant_reg[0] ;
  wire \grant_reg[0]_0 ;
  wire \grant_reg[0]_1 ;
  wire [35:0]i_wdata;
  wire [4:0]next_fifo_tail;
  wire o_empty;
  wire o_empty_i_1_n_37;
  wire o_empty_i_3__3_n_37;
  wire o_empty_i_7__2_n_37;
  wire o_empty_i_8__4_n_37;
  wire [35:0]o_rdata;
  wire rst;
  wire [1:0]NLW_fifo_data_reg_0_31_0_5_DOD_UNCONNECTED;
  wire [1:0]NLW_fifo_data_reg_0_31_12_17_DOD_UNCONNECTED;
  wire [1:0]NLW_fifo_data_reg_0_31_18_23_DOD_UNCONNECTED;
  wire [1:0]NLW_fifo_data_reg_0_31_24_29_DOD_UNCONNECTED;
  wire [1:0]NLW_fifo_data_reg_0_31_30_35_DOD_UNCONNECTED;
  wire [1:0]NLW_fifo_data_reg_0_31_6_11_DOD_UNCONNECTED;

  (* OPT_MODIFIED = "PROPCONST" *) 
  GND GND_1
       (.G(fifo_head_reg));
  (* INIT_A = "64'h0000000000000000" *) 
  (* INIT_B = "64'h0000000000000000" *) 
  (* INIT_C = "64'h0000000000000000" *) 
  (* INIT_D = "64'h0000000000000000" *) 
  (* METHODOLOGY_DRC_VIOS = "" *) 
  (* OPT_MODIFIED = "PROPCONST" *) 
  (* RTL_RAM_BITS = "1152" *) 
  (* RTL_RAM_NAME = "torus_switch_credit/north_conn_rx/gen_vc_logic[0].vc_fifo/fifo_data_reg" *) 
  (* RTL_RAM_STYLE = "auto" *) 
  (* RTL_RAM_TYPE = "RAM_SDP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "31" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "0" *) 
  (* ram_slice_end = "5" *) 
  RAM32M_UNIQ_BASE_ fifo_data_reg_0_31_0_5
       (.ADDRA(fifo_tail),
        .ADDRB(fifo_tail),
        .ADDRC(fifo_tail),
        .ADDRD({fifo_head_reg,fifo_head_reg,fifo_head_reg,fifo_head_reg,fifo_head_reg}),
        .DIA(i_wdata[1:0]),
        .DIB(i_wdata[3:2]),
        .DIC(i_wdata[5:4]),
        .DID({1'b0,1'b0}),
        .DOA(o_rdata[1:0]),
        .DOB(o_rdata[3:2]),
        .DOC(o_rdata[5:4]),
        .DOD(NLW_fifo_data_reg_0_31_0_5_DOD_UNCONNECTED[1:0]),
        .WCLK(clk),
        .WE(\from_north_tx\.vc_target ));
  (* INIT_A = "64'h0000000000000000" *) 
  (* INIT_B = "64'h0000000000000000" *) 
  (* INIT_C = "64'h0000000000000000" *) 
  (* INIT_D = "64'h0000000000000000" *) 
  (* METHODOLOGY_DRC_VIOS = "" *) 
  (* OPT_MODIFIED = "PROPCONST" *) 
  (* RTL_RAM_BITS = "1152" *) 
  (* RTL_RAM_NAME = "torus_switch_credit/north_conn_rx/gen_vc_logic[0].vc_fifo/fifo_data_reg" *) 
  (* RTL_RAM_STYLE = "auto" *) 
  (* RTL_RAM_TYPE = "RAM_SDP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "31" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "12" *) 
  (* ram_slice_end = "17" *) 
  RAM32M_HD576 fifo_data_reg_0_31_12_17
       (.ADDRA(fifo_tail),
        .ADDRB(fifo_tail),
        .ADDRC(fifo_tail),
        .ADDRD({fifo_head_reg,fifo_head_reg,fifo_head_reg,fifo_head_reg,fifo_head_reg}),
        .DIA(i_wdata[13:12]),
        .DIB(i_wdata[15:14]),
        .DIC(i_wdata[17:16]),
        .DID({1'b0,1'b0}),
        .DOA(o_rdata[13:12]),
        .DOB(o_rdata[15:14]),
        .DOC(o_rdata[17:16]),
        .DOD(NLW_fifo_data_reg_0_31_12_17_DOD_UNCONNECTED[1:0]),
        .WCLK(clk),
        .WE(\from_north_tx\.vc_target ));
  (* INIT_A = "64'h0000000000000000" *) 
  (* INIT_B = "64'h0000000000000000" *) 
  (* INIT_C = "64'h0000000000000000" *) 
  (* INIT_D = "64'h0000000000000000" *) 
  (* METHODOLOGY_DRC_VIOS = "" *) 
  (* OPT_MODIFIED = "PROPCONST" *) 
  (* RTL_RAM_BITS = "1152" *) 
  (* RTL_RAM_NAME = "torus_switch_credit/north_conn_rx/gen_vc_logic[0].vc_fifo/fifo_data_reg" *) 
  (* RTL_RAM_STYLE = "auto" *) 
  (* RTL_RAM_TYPE = "RAM_SDP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "31" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "18" *) 
  (* ram_slice_end = "23" *) 
  RAM32M_HD577 fifo_data_reg_0_31_18_23
       (.ADDRA(fifo_tail),
        .ADDRB(fifo_tail),
        .ADDRC(fifo_tail),
        .ADDRD({fifo_head_reg,fifo_head_reg,fifo_head_reg,fifo_head_reg,fifo_head_reg}),
        .DIA(i_wdata[19:18]),
        .DIB(i_wdata[21:20]),
        .DIC(i_wdata[23:22]),
        .DID({1'b0,1'b0}),
        .DOA(o_rdata[19:18]),
        .DOB(o_rdata[21:20]),
        .DOC(o_rdata[23:22]),
        .DOD(NLW_fifo_data_reg_0_31_18_23_DOD_UNCONNECTED[1:0]),
        .WCLK(clk),
        .WE(\from_north_tx\.vc_target ));
  (* INIT_A = "64'h0000000000000000" *) 
  (* INIT_B = "64'h0000000000000000" *) 
  (* INIT_C = "64'h0000000000000000" *) 
  (* INIT_D = "64'h0000000000000000" *) 
  (* METHODOLOGY_DRC_VIOS = "" *) 
  (* OPT_MODIFIED = "PROPCONST" *) 
  (* RTL_RAM_BITS = "1152" *) 
  (* RTL_RAM_NAME = "torus_switch_credit/north_conn_rx/gen_vc_logic[0].vc_fifo/fifo_data_reg" *) 
  (* RTL_RAM_STYLE = "auto" *) 
  (* RTL_RAM_TYPE = "RAM_SDP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "31" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "24" *) 
  (* ram_slice_end = "29" *) 
  RAM32M_HD578 fifo_data_reg_0_31_24_29
       (.ADDRA(fifo_tail),
        .ADDRB(fifo_tail),
        .ADDRC(fifo_tail),
        .ADDRD({fifo_head_reg,fifo_head_reg,fifo_head_reg,fifo_head_reg,fifo_head_reg}),
        .DIA(i_wdata[25:24]),
        .DIB(i_wdata[27:26]),
        .DIC(i_wdata[29:28]),
        .DID({1'b0,1'b0}),
        .DOA(o_rdata[25:24]),
        .DOB(o_rdata[27:26]),
        .DOC(o_rdata[29:28]),
        .DOD(NLW_fifo_data_reg_0_31_24_29_DOD_UNCONNECTED[1:0]),
        .WCLK(clk),
        .WE(\from_north_tx\.vc_target ));
  (* INIT_A = "64'h0000000000000000" *) 
  (* INIT_B = "64'h0000000000000000" *) 
  (* INIT_C = "64'h0000000000000000" *) 
  (* INIT_D = "64'h0000000000000000" *) 
  (* METHODOLOGY_DRC_VIOS = "" *) 
  (* OPT_MODIFIED = "PROPCONST" *) 
  (* RTL_RAM_BITS = "1152" *) 
  (* RTL_RAM_NAME = "torus_switch_credit/north_conn_rx/gen_vc_logic[0].vc_fifo/fifo_data_reg" *) 
  (* RTL_RAM_STYLE = "auto" *) 
  (* RTL_RAM_TYPE = "RAM_SDP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "31" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "30" *) 
  (* ram_slice_end = "35" *) 
  RAM32M_HD579 fifo_data_reg_0_31_30_35
       (.ADDRA(fifo_tail),
        .ADDRB(fifo_tail),
        .ADDRC(fifo_tail),
        .ADDRD({fifo_head_reg,fifo_head_reg,fifo_head_reg,fifo_head_reg,fifo_head_reg}),
        .DIA(i_wdata[31:30]),
        .DIB(i_wdata[33:32]),
        .DIC(i_wdata[35:34]),
        .DID({1'b0,1'b0}),
        .DOA(o_rdata[31:30]),
        .DOB(o_rdata[33:32]),
        .DOC(o_rdata[35:34]),
        .DOD(NLW_fifo_data_reg_0_31_30_35_DOD_UNCONNECTED[1:0]),
        .WCLK(clk),
        .WE(\from_north_tx\.vc_target ));
  (* INIT_A = "64'h0000000000000000" *) 
  (* INIT_B = "64'h0000000000000000" *) 
  (* INIT_C = "64'h0000000000000000" *) 
  (* INIT_D = "64'h0000000000000000" *) 
  (* METHODOLOGY_DRC_VIOS = "" *) 
  (* OPT_MODIFIED = "PROPCONST" *) 
  (* RTL_RAM_BITS = "1152" *) 
  (* RTL_RAM_NAME = "torus_switch_credit/north_conn_rx/gen_vc_logic[0].vc_fifo/fifo_data_reg" *) 
  (* RTL_RAM_STYLE = "auto" *) 
  (* RTL_RAM_TYPE = "RAM_SDP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "31" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "6" *) 
  (* ram_slice_end = "11" *) 
  RAM32M_HD580 fifo_data_reg_0_31_6_11
       (.ADDRA(fifo_tail),
        .ADDRB(fifo_tail),
        .ADDRC(fifo_tail),
        .ADDRD({fifo_head_reg,fifo_head_reg,fifo_head_reg,fifo_head_reg,fifo_head_reg}),
        .DIA(i_wdata[7:6]),
        .DIB(i_wdata[9:8]),
        .DIC(i_wdata[11:10]),
        .DID({1'b0,1'b0}),
        .DOA(o_rdata[7:6]),
        .DOB(o_rdata[9:8]),
        .DOC(o_rdata[11:10]),
        .DOD(NLW_fifo_data_reg_0_31_6_11_DOD_UNCONNECTED[1:0]),
        .WCLK(clk),
        .WE(\from_north_tx\.vc_target ));
  LUT1 #(
    .INIT(2'h1)) 
    \fifo_tail[0]_i_1__4 
       (.I0(fifo_tail[0]),
        .O(next_fifo_tail[0]));
  (* SOFT_HLUTNM = "soft_lutpair15" *) 
  LUT2 #(
    .INIT(4'h6)) 
    \fifo_tail[1]_i_1__4 
       (.I0(fifo_tail[0]),
        .I1(fifo_tail[1]),
        .O(next_fifo_tail[1]));
  (* SOFT_HLUTNM = "soft_lutpair15" *) 
  LUT3 #(
    .INIT(8'h6A)) 
    \fifo_tail[2]_i_1__4 
       (.I0(fifo_tail[2]),
        .I1(fifo_tail[1]),
        .I2(fifo_tail[0]),
        .O(next_fifo_tail[2]));
  (* SOFT_HLUTNM = "soft_lutpair13" *) 
  LUT4 #(
    .INIT(16'h6AAA)) 
    \fifo_tail[3]_i_1__4 
       (.I0(fifo_tail[3]),
        .I1(fifo_tail[0]),
        .I2(fifo_tail[1]),
        .I3(fifo_tail[2]),
        .O(next_fifo_tail[3]));
  (* SOFT_HLUTNM = "soft_lutpair13" *) 
  LUT5 #(
    .INIT(32'h7FFF8000)) 
    \fifo_tail[4]_i_1__4 
       (.I0(fifo_tail[0]),
        .I1(fifo_tail[1]),
        .I2(fifo_tail[2]),
        .I3(fifo_tail[3]),
        .I4(fifo_tail[4]),
        .O(next_fifo_tail[4]));
  FDRE #(
    .INIT(1'b0)) 
    \fifo_tail_reg[0] 
       (.C(clk),
        .CE(\fifo_tail_reg[4]_0 ),
        .D(next_fifo_tail[0]),
        .Q(fifo_tail[0]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \fifo_tail_reg[1] 
       (.C(clk),
        .CE(\fifo_tail_reg[4]_0 ),
        .D(next_fifo_tail[1]),
        .Q(fifo_tail[1]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \fifo_tail_reg[2] 
       (.C(clk),
        .CE(\fifo_tail_reg[4]_0 ),
        .D(next_fifo_tail[2]),
        .Q(fifo_tail[2]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \fifo_tail_reg[3] 
       (.C(clk),
        .CE(\fifo_tail_reg[4]_0 ),
        .D(next_fifo_tail[3]),
        .Q(fifo_tail[3]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \fifo_tail_reg[4] 
       (.C(clk),
        .CE(\fifo_tail_reg[4]_0 ),
        .D(next_fifo_tail[4]),
        .Q(fifo_tail[4]),
        .R(rst));
  LUT5 #(
    .INIT(32'h00000400)) 
    \grant[0]_i_1 
       (.I0(o_empty),
        .I1(\grant_reg[0] ),
        .I2(rst),
        .I3(\grant_reg[0]_0 ),
        .I4(\grant_reg[0]_1 ),
        .O(D));
  (* OPT_MODIFIED = "RETARGET PROPCONST" *) 
  LUT4 #(
    .INIT(16'h2F20)) 
    o_empty_i_1
       (.I0(fifo_tail[0]),
        .I1(o_empty_i_3__3_n_37),
        .I2(\fifo_tail_reg[4]_0 ),
        .I3(o_empty),
        .O(o_empty_i_1_n_37));
  (* OPT_MODIFIED = "PROPCONST" *) 
  LUT4 #(
    .INIT(16'hFF7E)) 
    o_empty_i_3__3
       (.I0(fifo_tail[4]),
        .I1(o_empty_i_7__2_n_37),
        .I2(fifo_tail[3]),
        .I3(o_empty_i_8__4_n_37),
        .O(o_empty_i_3__3_n_37));
  LUT3 #(
    .INIT(8'h80)) 
    o_empty_i_7__2
       (.I0(fifo_tail[2]),
        .I1(fifo_tail[1]),
        .I2(fifo_tail[0]),
        .O(o_empty_i_7__2_n_37));
  (* OPT_MODIFIED = "PROPCONST" *) 
  LUT3 #(
    .INIT(8'h7E)) 
    o_empty_i_8__4
       (.I0(fifo_tail[2]),
        .I1(fifo_tail[0]),
        .I2(fifo_tail[1]),
        .O(o_empty_i_8__4_n_37));
  FDSE #(
    .INIT(1'b1)) 
    o_empty_reg
       (.C(clk),
        .CE(1'b1),
        .D(o_empty_i_1_n_37),
        .Q(o_empty),
        .S(rst));
endmodule

(* ORIG_REF_NAME = "fifo32" *) 
module fifo32_214
   (o_empty_reg_0,
    o_rdata,
    rst,
    \fifo_tail_reg[4]_0 ,
    clk,
    \from_north_tx\.vc_target ,
    i_wdata);
  output o_empty_reg_0;
  output [35:0]o_rdata;
  input rst;
  input \fifo_tail_reg[4]_0 ;
  input clk;
  input [0:0]\from_north_tx\.vc_target ;
  input [35:0]i_wdata;

  wire clk;
  wire [4:0]fifo_tail;
  wire \fifo_tail_reg[4]_0 ;
  wire [0:0]\from_north_tx\.vc_target ;
  wire [35:0]i_wdata;
  wire [4:0]next_fifo_tail;
  wire o_empty_i_1__0_n_37;
  wire o_empty_i_3__2_n_37;
  wire o_empty_i_7__4_n_37;
  wire o_empty_i_8__3_n_37;
  wire o_empty_reg_0;
  wire [35:0]o_rdata;
  wire rst;
  wire [1:0]NLW_fifo_data_reg_0_31_0_5_DOD_UNCONNECTED;
  wire [1:0]NLW_fifo_data_reg_0_31_12_17_DOD_UNCONNECTED;
  wire [1:0]NLW_fifo_data_reg_0_31_18_23_DOD_UNCONNECTED;
  wire [1:0]NLW_fifo_data_reg_0_31_24_29_DOD_UNCONNECTED;
  wire [1:0]NLW_fifo_data_reg_0_31_30_35_DOD_UNCONNECTED;
  wire [1:0]NLW_fifo_data_reg_0_31_6_11_DOD_UNCONNECTED;

  (* INIT_A = "64'h0000000000000000" *) 
  (* INIT_B = "64'h0000000000000000" *) 
  (* INIT_C = "64'h0000000000000000" *) 
  (* INIT_D = "64'h0000000000000000" *) 
  (* METHODOLOGY_DRC_VIOS = "" *) 
  (* OPT_MODIFIED = "PROPCONST" *) 
  (* RTL_RAM_BITS = "1152" *) 
  (* RTL_RAM_NAME = "torus_switch_credit/north_conn_rx/gen_vc_logic[1].vc_fifo/fifo_data_reg" *) 
  (* RTL_RAM_STYLE = "auto" *) 
  (* RTL_RAM_TYPE = "RAM_SDP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "31" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "0" *) 
  (* ram_slice_end = "5" *) 
  RAM32M_HD581 fifo_data_reg_0_31_0_5
       (.ADDRA(fifo_tail),
        .ADDRB(fifo_tail),
        .ADDRC(fifo_tail),
        .ADDRD({1'b0,1'b0,1'b0,1'b0,1'b0}),
        .DIA(i_wdata[1:0]),
        .DIB(i_wdata[3:2]),
        .DIC(i_wdata[5:4]),
        .DID({1'b0,1'b0}),
        .DOA(o_rdata[1:0]),
        .DOB(o_rdata[3:2]),
        .DOC(o_rdata[5:4]),
        .DOD(NLW_fifo_data_reg_0_31_0_5_DOD_UNCONNECTED[1:0]),
        .WCLK(clk),
        .WE(\from_north_tx\.vc_target ));
  (* INIT_A = "64'h0000000000000000" *) 
  (* INIT_B = "64'h0000000000000000" *) 
  (* INIT_C = "64'h0000000000000000" *) 
  (* INIT_D = "64'h0000000000000000" *) 
  (* METHODOLOGY_DRC_VIOS = "" *) 
  (* OPT_MODIFIED = "PROPCONST" *) 
  (* RTL_RAM_BITS = "1152" *) 
  (* RTL_RAM_NAME = "torus_switch_credit/north_conn_rx/gen_vc_logic[1].vc_fifo/fifo_data_reg" *) 
  (* RTL_RAM_STYLE = "auto" *) 
  (* RTL_RAM_TYPE = "RAM_SDP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "31" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "12" *) 
  (* ram_slice_end = "17" *) 
  RAM32M_HD582 fifo_data_reg_0_31_12_17
       (.ADDRA(fifo_tail),
        .ADDRB(fifo_tail),
        .ADDRC(fifo_tail),
        .ADDRD({1'b0,1'b0,1'b0,1'b0,1'b0}),
        .DIA(i_wdata[13:12]),
        .DIB(i_wdata[15:14]),
        .DIC(i_wdata[17:16]),
        .DID({1'b0,1'b0}),
        .DOA(o_rdata[13:12]),
        .DOB(o_rdata[15:14]),
        .DOC(o_rdata[17:16]),
        .DOD(NLW_fifo_data_reg_0_31_12_17_DOD_UNCONNECTED[1:0]),
        .WCLK(clk),
        .WE(\from_north_tx\.vc_target ));
  (* INIT_A = "64'h0000000000000000" *) 
  (* INIT_B = "64'h0000000000000000" *) 
  (* INIT_C = "64'h0000000000000000" *) 
  (* INIT_D = "64'h0000000000000000" *) 
  (* METHODOLOGY_DRC_VIOS = "" *) 
  (* OPT_MODIFIED = "PROPCONST" *) 
  (* RTL_RAM_BITS = "1152" *) 
  (* RTL_RAM_NAME = "torus_switch_credit/north_conn_rx/gen_vc_logic[1].vc_fifo/fifo_data_reg" *) 
  (* RTL_RAM_STYLE = "auto" *) 
  (* RTL_RAM_TYPE = "RAM_SDP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "31" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "18" *) 
  (* ram_slice_end = "23" *) 
  RAM32M_HD583 fifo_data_reg_0_31_18_23
       (.ADDRA(fifo_tail),
        .ADDRB(fifo_tail),
        .ADDRC(fifo_tail),
        .ADDRD({1'b0,1'b0,1'b0,1'b0,1'b0}),
        .DIA(i_wdata[19:18]),
        .DIB(i_wdata[21:20]),
        .DIC(i_wdata[23:22]),
        .DID({1'b0,1'b0}),
        .DOA(o_rdata[19:18]),
        .DOB(o_rdata[21:20]),
        .DOC(o_rdata[23:22]),
        .DOD(NLW_fifo_data_reg_0_31_18_23_DOD_UNCONNECTED[1:0]),
        .WCLK(clk),
        .WE(\from_north_tx\.vc_target ));
  (* INIT_A = "64'h0000000000000000" *) 
  (* INIT_B = "64'h0000000000000000" *) 
  (* INIT_C = "64'h0000000000000000" *) 
  (* INIT_D = "64'h0000000000000000" *) 
  (* METHODOLOGY_DRC_VIOS = "" *) 
  (* OPT_MODIFIED = "PROPCONST" *) 
  (* RTL_RAM_BITS = "1152" *) 
  (* RTL_RAM_NAME = "torus_switch_credit/north_conn_rx/gen_vc_logic[1].vc_fifo/fifo_data_reg" *) 
  (* RTL_RAM_STYLE = "auto" *) 
  (* RTL_RAM_TYPE = "RAM_SDP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "31" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "24" *) 
  (* ram_slice_end = "29" *) 
  RAM32M_HD584 fifo_data_reg_0_31_24_29
       (.ADDRA(fifo_tail),
        .ADDRB(fifo_tail),
        .ADDRC(fifo_tail),
        .ADDRD({1'b0,1'b0,1'b0,1'b0,1'b0}),
        .DIA(i_wdata[25:24]),
        .DIB(i_wdata[27:26]),
        .DIC(i_wdata[29:28]),
        .DID({1'b0,1'b0}),
        .DOA(o_rdata[25:24]),
        .DOB(o_rdata[27:26]),
        .DOC(o_rdata[29:28]),
        .DOD(NLW_fifo_data_reg_0_31_24_29_DOD_UNCONNECTED[1:0]),
        .WCLK(clk),
        .WE(\from_north_tx\.vc_target ));
  (* INIT_A = "64'h0000000000000000" *) 
  (* INIT_B = "64'h0000000000000000" *) 
  (* INIT_C = "64'h0000000000000000" *) 
  (* INIT_D = "64'h0000000000000000" *) 
  (* METHODOLOGY_DRC_VIOS = "" *) 
  (* OPT_MODIFIED = "PROPCONST" *) 
  (* RTL_RAM_BITS = "1152" *) 
  (* RTL_RAM_NAME = "torus_switch_credit/north_conn_rx/gen_vc_logic[1].vc_fifo/fifo_data_reg" *) 
  (* RTL_RAM_STYLE = "auto" *) 
  (* RTL_RAM_TYPE = "RAM_SDP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "31" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "30" *) 
  (* ram_slice_end = "35" *) 
  RAM32M_HD585 fifo_data_reg_0_31_30_35
       (.ADDRA(fifo_tail),
        .ADDRB(fifo_tail),
        .ADDRC(fifo_tail),
        .ADDRD({1'b0,1'b0,1'b0,1'b0,1'b0}),
        .DIA(i_wdata[31:30]),
        .DIB(i_wdata[33:32]),
        .DIC(i_wdata[35:34]),
        .DID({1'b0,1'b0}),
        .DOA(o_rdata[31:30]),
        .DOB(o_rdata[33:32]),
        .DOC(o_rdata[35:34]),
        .DOD(NLW_fifo_data_reg_0_31_30_35_DOD_UNCONNECTED[1:0]),
        .WCLK(clk),
        .WE(\from_north_tx\.vc_target ));
  (* INIT_A = "64'h0000000000000000" *) 
  (* INIT_B = "64'h0000000000000000" *) 
  (* INIT_C = "64'h0000000000000000" *) 
  (* INIT_D = "64'h0000000000000000" *) 
  (* METHODOLOGY_DRC_VIOS = "" *) 
  (* OPT_MODIFIED = "PROPCONST" *) 
  (* RTL_RAM_BITS = "1152" *) 
  (* RTL_RAM_NAME = "torus_switch_credit/north_conn_rx/gen_vc_logic[1].vc_fifo/fifo_data_reg" *) 
  (* RTL_RAM_STYLE = "auto" *) 
  (* RTL_RAM_TYPE = "RAM_SDP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "31" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "6" *) 
  (* ram_slice_end = "11" *) 
  RAM32M_HD586 fifo_data_reg_0_31_6_11
       (.ADDRA(fifo_tail),
        .ADDRB(fifo_tail),
        .ADDRC(fifo_tail),
        .ADDRD({1'b0,1'b0,1'b0,1'b0,1'b0}),
        .DIA(i_wdata[7:6]),
        .DIB(i_wdata[9:8]),
        .DIC(i_wdata[11:10]),
        .DID({1'b0,1'b0}),
        .DOA(o_rdata[7:6]),
        .DOB(o_rdata[9:8]),
        .DOC(o_rdata[11:10]),
        .DOD(NLW_fifo_data_reg_0_31_6_11_DOD_UNCONNECTED[1:0]),
        .WCLK(clk),
        .WE(\from_north_tx\.vc_target ));
  (* SOFT_HLUTNM = "soft_lutpair21" *) 
  LUT1 #(
    .INIT(2'h1)) 
    \fifo_tail[0]_i_1__3 
       (.I0(fifo_tail[0]),
        .O(next_fifo_tail[0]));
  (* SOFT_HLUTNM = "soft_lutpair21" *) 
  LUT2 #(
    .INIT(4'h6)) 
    \fifo_tail[1]_i_1__3 
       (.I0(fifo_tail[0]),
        .I1(fifo_tail[1]),
        .O(next_fifo_tail[1]));
  LUT3 #(
    .INIT(8'h6A)) 
    \fifo_tail[2]_i_1__3 
       (.I0(fifo_tail[2]),
        .I1(fifo_tail[1]),
        .I2(fifo_tail[0]),
        .O(next_fifo_tail[2]));
  (* SOFT_HLUTNM = "soft_lutpair17" *) 
  LUT4 #(
    .INIT(16'h6AAA)) 
    \fifo_tail[3]_i_1__3 
       (.I0(fifo_tail[3]),
        .I1(fifo_tail[0]),
        .I2(fifo_tail[1]),
        .I3(fifo_tail[2]),
        .O(next_fifo_tail[3]));
  (* SOFT_HLUTNM = "soft_lutpair17" *) 
  LUT5 #(
    .INIT(32'h7FFF8000)) 
    \fifo_tail[4]_i_1__3 
       (.I0(fifo_tail[0]),
        .I1(fifo_tail[1]),
        .I2(fifo_tail[2]),
        .I3(fifo_tail[3]),
        .I4(fifo_tail[4]),
        .O(next_fifo_tail[4]));
  FDRE #(
    .INIT(1'b0)) 
    \fifo_tail_reg[0] 
       (.C(clk),
        .CE(\fifo_tail_reg[4]_0 ),
        .D(next_fifo_tail[0]),
        .Q(fifo_tail[0]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \fifo_tail_reg[1] 
       (.C(clk),
        .CE(\fifo_tail_reg[4]_0 ),
        .D(next_fifo_tail[1]),
        .Q(fifo_tail[1]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \fifo_tail_reg[2] 
       (.C(clk),
        .CE(\fifo_tail_reg[4]_0 ),
        .D(next_fifo_tail[2]),
        .Q(fifo_tail[2]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \fifo_tail_reg[3] 
       (.C(clk),
        .CE(\fifo_tail_reg[4]_0 ),
        .D(next_fifo_tail[3]),
        .Q(fifo_tail[3]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \fifo_tail_reg[4] 
       (.C(clk),
        .CE(\fifo_tail_reg[4]_0 ),
        .D(next_fifo_tail[4]),
        .Q(fifo_tail[4]),
        .R(rst));
  (* OPT_MODIFIED = "RETARGET" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    o_empty_i_1__0
       (.I0(o_empty_i_3__2_n_37),
        .I1(\fifo_tail_reg[4]_0 ),
        .I2(o_empty_reg_0),
        .O(o_empty_i_1__0_n_37));
  (* OPT_MODIFIED = "PROPCONST" *) 
  LUT4 #(
    .INIT(16'h4001)) 
    o_empty_i_3__2
       (.I0(o_empty_i_7__4_n_37),
        .I1(o_empty_i_8__3_n_37),
        .I2(fifo_tail[3]),
        .I3(fifo_tail[4]),
        .O(o_empty_i_3__2_n_37));
  (* OPT_MODIFIED = "PROPCONST" *) 
  LUT3 #(
    .INIT(8'h7F)) 
    o_empty_i_7__4
       (.I0(fifo_tail[1]),
        .I1(fifo_tail[2]),
        .I2(fifo_tail[0]),
        .O(o_empty_i_7__4_n_37));
  LUT3 #(
    .INIT(8'h80)) 
    o_empty_i_8__3
       (.I0(fifo_tail[2]),
        .I1(fifo_tail[1]),
        .I2(fifo_tail[0]),
        .O(o_empty_i_8__3_n_37));
  FDSE #(
    .INIT(1'b1)) 
    o_empty_reg
       (.C(clk),
        .CE(1'b1),
        .D(o_empty_i_1__0_n_37),
        .Q(o_empty_reg_0),
        .S(rst));
endmodule

(* ORIG_REF_NAME = "fifo32" *) 
module fifo32_215
   (o_empty_reg_0,
    o_empty_reg_1,
    o_rdata,
    rst,
    \fifo_tail_reg[4]_0 ,
    clk,
    \grant_reg[2] ,
    \from_north_tx\.vc_target ,
    i_wdata);
  output o_empty_reg_0;
  output o_empty_reg_1;
  output [35:0]o_rdata;
  input rst;
  input \fifo_tail_reg[4]_0 ;
  input clk;
  input \grant_reg[2] ;
  input [0:0]\from_north_tx\.vc_target ;
  input [35:0]i_wdata;

  wire clk;
  wire [4:0]fifo_tail;
  wire \fifo_tail_reg[4]_0 ;
  wire [0:0]\from_north_tx\.vc_target ;
  wire \grant_reg[2] ;
  wire [35:0]i_wdata;
  wire [4:0]next_fifo_tail;
  wire o_empty_i_1__1_n_37;
  wire o_empty_i_3__1_n_37;
  wire o_empty_i_7__3_n_37;
  wire o_empty_i_8__2_n_37;
  wire o_empty_reg_0;
  wire o_empty_reg_1;
  wire [35:0]o_rdata;
  wire rst;
  wire [1:0]NLW_fifo_data_reg_0_31_0_5_DOD_UNCONNECTED;
  wire [1:0]NLW_fifo_data_reg_0_31_12_17_DOD_UNCONNECTED;
  wire [1:0]NLW_fifo_data_reg_0_31_18_23_DOD_UNCONNECTED;
  wire [1:0]NLW_fifo_data_reg_0_31_24_29_DOD_UNCONNECTED;
  wire [1:0]NLW_fifo_data_reg_0_31_30_35_DOD_UNCONNECTED;
  wire [1:0]NLW_fifo_data_reg_0_31_6_11_DOD_UNCONNECTED;

  (* INIT_A = "64'h0000000000000000" *) 
  (* INIT_B = "64'h0000000000000000" *) 
  (* INIT_C = "64'h0000000000000000" *) 
  (* INIT_D = "64'h0000000000000000" *) 
  (* METHODOLOGY_DRC_VIOS = "" *) 
  (* OPT_MODIFIED = "PROPCONST" *) 
  (* RTL_RAM_BITS = "1152" *) 
  (* RTL_RAM_NAME = "torus_switch_credit/north_conn_rx/gen_vc_logic[2].vc_fifo/fifo_data_reg" *) 
  (* RTL_RAM_STYLE = "auto" *) 
  (* RTL_RAM_TYPE = "RAM_SDP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "31" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "0" *) 
  (* ram_slice_end = "5" *) 
  RAM32M_HD587 fifo_data_reg_0_31_0_5
       (.ADDRA(fifo_tail),
        .ADDRB(fifo_tail),
        .ADDRC(fifo_tail),
        .ADDRD({1'b0,1'b0,1'b0,1'b0,1'b0}),
        .DIA(i_wdata[1:0]),
        .DIB(i_wdata[3:2]),
        .DIC(i_wdata[5:4]),
        .DID({1'b0,1'b0}),
        .DOA(o_rdata[1:0]),
        .DOB(o_rdata[3:2]),
        .DOC(o_rdata[5:4]),
        .DOD(NLW_fifo_data_reg_0_31_0_5_DOD_UNCONNECTED[1:0]),
        .WCLK(clk),
        .WE(\from_north_tx\.vc_target ));
  (* INIT_A = "64'h0000000000000000" *) 
  (* INIT_B = "64'h0000000000000000" *) 
  (* INIT_C = "64'h0000000000000000" *) 
  (* INIT_D = "64'h0000000000000000" *) 
  (* METHODOLOGY_DRC_VIOS = "" *) 
  (* OPT_MODIFIED = "PROPCONST" *) 
  (* RTL_RAM_BITS = "1152" *) 
  (* RTL_RAM_NAME = "torus_switch_credit/north_conn_rx/gen_vc_logic[2].vc_fifo/fifo_data_reg" *) 
  (* RTL_RAM_STYLE = "auto" *) 
  (* RTL_RAM_TYPE = "RAM_SDP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "31" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "12" *) 
  (* ram_slice_end = "17" *) 
  RAM32M_HD588 fifo_data_reg_0_31_12_17
       (.ADDRA(fifo_tail),
        .ADDRB(fifo_tail),
        .ADDRC(fifo_tail),
        .ADDRD({1'b0,1'b0,1'b0,1'b0,1'b0}),
        .DIA(i_wdata[13:12]),
        .DIB(i_wdata[15:14]),
        .DIC(i_wdata[17:16]),
        .DID({1'b0,1'b0}),
        .DOA(o_rdata[13:12]),
        .DOB(o_rdata[15:14]),
        .DOC(o_rdata[17:16]),
        .DOD(NLW_fifo_data_reg_0_31_12_17_DOD_UNCONNECTED[1:0]),
        .WCLK(clk),
        .WE(\from_north_tx\.vc_target ));
  (* INIT_A = "64'h0000000000000000" *) 
  (* INIT_B = "64'h0000000000000000" *) 
  (* INIT_C = "64'h0000000000000000" *) 
  (* INIT_D = "64'h0000000000000000" *) 
  (* METHODOLOGY_DRC_VIOS = "" *) 
  (* OPT_MODIFIED = "PROPCONST" *) 
  (* RTL_RAM_BITS = "1152" *) 
  (* RTL_RAM_NAME = "torus_switch_credit/north_conn_rx/gen_vc_logic[2].vc_fifo/fifo_data_reg" *) 
  (* RTL_RAM_STYLE = "auto" *) 
  (* RTL_RAM_TYPE = "RAM_SDP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "31" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "18" *) 
  (* ram_slice_end = "23" *) 
  RAM32M_HD589 fifo_data_reg_0_31_18_23
       (.ADDRA(fifo_tail),
        .ADDRB(fifo_tail),
        .ADDRC(fifo_tail),
        .ADDRD({1'b0,1'b0,1'b0,1'b0,1'b0}),
        .DIA(i_wdata[19:18]),
        .DIB(i_wdata[21:20]),
        .DIC(i_wdata[23:22]),
        .DID({1'b0,1'b0}),
        .DOA(o_rdata[19:18]),
        .DOB(o_rdata[21:20]),
        .DOC(o_rdata[23:22]),
        .DOD(NLW_fifo_data_reg_0_31_18_23_DOD_UNCONNECTED[1:0]),
        .WCLK(clk),
        .WE(\from_north_tx\.vc_target ));
  (* INIT_A = "64'h0000000000000000" *) 
  (* INIT_B = "64'h0000000000000000" *) 
  (* INIT_C = "64'h0000000000000000" *) 
  (* INIT_D = "64'h0000000000000000" *) 
  (* METHODOLOGY_DRC_VIOS = "" *) 
  (* OPT_MODIFIED = "PROPCONST" *) 
  (* RTL_RAM_BITS = "1152" *) 
  (* RTL_RAM_NAME = "torus_switch_credit/north_conn_rx/gen_vc_logic[2].vc_fifo/fifo_data_reg" *) 
  (* RTL_RAM_STYLE = "auto" *) 
  (* RTL_RAM_TYPE = "RAM_SDP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "31" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "24" *) 
  (* ram_slice_end = "29" *) 
  RAM32M_HD590 fifo_data_reg_0_31_24_29
       (.ADDRA(fifo_tail),
        .ADDRB(fifo_tail),
        .ADDRC(fifo_tail),
        .ADDRD({1'b0,1'b0,1'b0,1'b0,1'b0}),
        .DIA(i_wdata[25:24]),
        .DIB(i_wdata[27:26]),
        .DIC(i_wdata[29:28]),
        .DID({1'b0,1'b0}),
        .DOA(o_rdata[25:24]),
        .DOB(o_rdata[27:26]),
        .DOC(o_rdata[29:28]),
        .DOD(NLW_fifo_data_reg_0_31_24_29_DOD_UNCONNECTED[1:0]),
        .WCLK(clk),
        .WE(\from_north_tx\.vc_target ));
  (* INIT_A = "64'h0000000000000000" *) 
  (* INIT_B = "64'h0000000000000000" *) 
  (* INIT_C = "64'h0000000000000000" *) 
  (* INIT_D = "64'h0000000000000000" *) 
  (* METHODOLOGY_DRC_VIOS = "" *) 
  (* OPT_MODIFIED = "PROPCONST" *) 
  (* RTL_RAM_BITS = "1152" *) 
  (* RTL_RAM_NAME = "torus_switch_credit/north_conn_rx/gen_vc_logic[2].vc_fifo/fifo_data_reg" *) 
  (* RTL_RAM_STYLE = "auto" *) 
  (* RTL_RAM_TYPE = "RAM_SDP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "31" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "30" *) 
  (* ram_slice_end = "35" *) 
  RAM32M_HD591 fifo_data_reg_0_31_30_35
       (.ADDRA(fifo_tail),
        .ADDRB(fifo_tail),
        .ADDRC(fifo_tail),
        .ADDRD({1'b0,1'b0,1'b0,1'b0,1'b0}),
        .DIA(i_wdata[31:30]),
        .DIB(i_wdata[33:32]),
        .DIC(i_wdata[35:34]),
        .DID({1'b0,1'b0}),
        .DOA(o_rdata[31:30]),
        .DOB(o_rdata[33:32]),
        .DOC(o_rdata[35:34]),
        .DOD(NLW_fifo_data_reg_0_31_30_35_DOD_UNCONNECTED[1:0]),
        .WCLK(clk),
        .WE(\from_north_tx\.vc_target ));
  (* INIT_A = "64'h0000000000000000" *) 
  (* INIT_B = "64'h0000000000000000" *) 
  (* INIT_C = "64'h0000000000000000" *) 
  (* INIT_D = "64'h0000000000000000" *) 
  (* METHODOLOGY_DRC_VIOS = "" *) 
  (* OPT_MODIFIED = "PROPCONST" *) 
  (* RTL_RAM_BITS = "1152" *) 
  (* RTL_RAM_NAME = "torus_switch_credit/north_conn_rx/gen_vc_logic[2].vc_fifo/fifo_data_reg" *) 
  (* RTL_RAM_STYLE = "auto" *) 
  (* RTL_RAM_TYPE = "RAM_SDP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "31" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "6" *) 
  (* ram_slice_end = "11" *) 
  RAM32M_HD592 fifo_data_reg_0_31_6_11
       (.ADDRA(fifo_tail),
        .ADDRB(fifo_tail),
        .ADDRC(fifo_tail),
        .ADDRD({1'b0,1'b0,1'b0,1'b0,1'b0}),
        .DIA(i_wdata[7:6]),
        .DIB(i_wdata[9:8]),
        .DIC(i_wdata[11:10]),
        .DID({1'b0,1'b0}),
        .DOA(o_rdata[7:6]),
        .DOB(o_rdata[9:8]),
        .DOC(o_rdata[11:10]),
        .DOD(NLW_fifo_data_reg_0_31_6_11_DOD_UNCONNECTED[1:0]),
        .WCLK(clk),
        .WE(\from_north_tx\.vc_target ));
  (* SOFT_HLUTNM = "soft_lutpair27" *) 
  LUT1 #(
    .INIT(2'h1)) 
    \fifo_tail[0]_i_1__2 
       (.I0(fifo_tail[0]),
        .O(next_fifo_tail[0]));
  (* SOFT_HLUTNM = "soft_lutpair27" *) 
  LUT2 #(
    .INIT(4'h6)) 
    \fifo_tail[1]_i_1__2 
       (.I0(fifo_tail[0]),
        .I1(fifo_tail[1]),
        .O(next_fifo_tail[1]));
  LUT3 #(
    .INIT(8'h6A)) 
    \fifo_tail[2]_i_1__2 
       (.I0(fifo_tail[2]),
        .I1(fifo_tail[1]),
        .I2(fifo_tail[0]),
        .O(next_fifo_tail[2]));
  (* SOFT_HLUTNM = "soft_lutpair23" *) 
  LUT4 #(
    .INIT(16'h6AAA)) 
    \fifo_tail[3]_i_1__2 
       (.I0(fifo_tail[3]),
        .I1(fifo_tail[0]),
        .I2(fifo_tail[1]),
        .I3(fifo_tail[2]),
        .O(next_fifo_tail[3]));
  (* SOFT_HLUTNM = "soft_lutpair23" *) 
  LUT5 #(
    .INIT(32'h7FFF8000)) 
    \fifo_tail[4]_i_1__2 
       (.I0(fifo_tail[0]),
        .I1(fifo_tail[1]),
        .I2(fifo_tail[2]),
        .I3(fifo_tail[3]),
        .I4(fifo_tail[4]),
        .O(next_fifo_tail[4]));
  FDRE #(
    .INIT(1'b0)) 
    \fifo_tail_reg[0] 
       (.C(clk),
        .CE(\fifo_tail_reg[4]_0 ),
        .D(next_fifo_tail[0]),
        .Q(fifo_tail[0]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \fifo_tail_reg[1] 
       (.C(clk),
        .CE(\fifo_tail_reg[4]_0 ),
        .D(next_fifo_tail[1]),
        .Q(fifo_tail[1]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \fifo_tail_reg[2] 
       (.C(clk),
        .CE(\fifo_tail_reg[4]_0 ),
        .D(next_fifo_tail[2]),
        .Q(fifo_tail[2]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \fifo_tail_reg[3] 
       (.C(clk),
        .CE(\fifo_tail_reg[4]_0 ),
        .D(next_fifo_tail[3]),
        .Q(fifo_tail[3]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \fifo_tail_reg[4] 
       (.C(clk),
        .CE(\fifo_tail_reg[4]_0 ),
        .D(next_fifo_tail[4]),
        .Q(fifo_tail[4]),
        .R(rst));
  LUT2 #(
    .INIT(4'h1)) 
    \grant[2]_i_1 
       (.I0(o_empty_reg_0),
        .I1(\grant_reg[2] ),
        .O(o_empty_reg_1));
  (* OPT_MODIFIED = "RETARGET" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    o_empty_i_1__1
       (.I0(o_empty_i_3__1_n_37),
        .I1(\fifo_tail_reg[4]_0 ),
        .I2(o_empty_reg_0),
        .O(o_empty_i_1__1_n_37));
  (* OPT_MODIFIED = "PROPCONST" *) 
  LUT4 #(
    .INIT(16'h4001)) 
    o_empty_i_3__1
       (.I0(o_empty_i_7__3_n_37),
        .I1(o_empty_i_8__2_n_37),
        .I2(fifo_tail[3]),
        .I3(fifo_tail[4]),
        .O(o_empty_i_3__1_n_37));
  (* OPT_MODIFIED = "PROPCONST" *) 
  LUT3 #(
    .INIT(8'h7F)) 
    o_empty_i_7__3
       (.I0(fifo_tail[1]),
        .I1(fifo_tail[2]),
        .I2(fifo_tail[0]),
        .O(o_empty_i_7__3_n_37));
  LUT3 #(
    .INIT(8'h80)) 
    o_empty_i_8__2
       (.I0(fifo_tail[2]),
        .I1(fifo_tail[1]),
        .I2(fifo_tail[0]),
        .O(o_empty_i_8__2_n_37));
  FDSE #(
    .INIT(1'b1)) 
    o_empty_reg
       (.C(clk),
        .CE(1'b1),
        .D(o_empty_i_1__1_n_37),
        .Q(o_empty_reg_0),
        .S(rst));
endmodule

(* ORIG_REF_NAME = "low_swing_rx" *) 
module low_swing_rx__1
   (i,
    o);
  input i;
  output o;

  wire i;

  assign o = i;
endmodule

(* ORIG_REF_NAME = "low_swing_rx" *) 
module low_swing_rx__10
   (i,
    o);
  input i;
  output o;

  wire i;

  assign o = i;
endmodule

(* ORIG_REF_NAME = "low_swing_rx" *) 
module low_swing_rx__11
   (i,
    o);
  input i;
  output o;

  wire i;

  assign o = i;
endmodule

(* ORIG_REF_NAME = "low_swing_rx" *) 
module low_swing_rx__12
   (i,
    o);
  input i;
  output o;

  wire i;

  assign o = i;
endmodule

(* ORIG_REF_NAME = "low_swing_rx" *) 
module low_swing_rx__13
   (i,
    o);
  input i;
  output o;

  wire i;

  assign o = i;
endmodule

(* ORIG_REF_NAME = "low_swing_rx" *) 
module low_swing_rx__14
   (i,
    o);
  input i;
  output o;

  wire i;

  assign o = i;
endmodule

(* ORIG_REF_NAME = "low_swing_rx" *) 
module low_swing_rx__15
   (i,
    o);
  input i;
  output o;

  wire i;

  assign o = i;
endmodule

(* ORIG_REF_NAME = "low_swing_rx" *) 
module low_swing_rx__16
   (i,
    o);
  input i;
  output o;

  wire i;

  assign o = i;
endmodule

(* ORIG_REF_NAME = "low_swing_rx" *) 
module low_swing_rx__17
   (i,
    o);
  input i;
  output o;

  wire i;

  assign o = i;
endmodule

(* ORIG_REF_NAME = "low_swing_rx" *) 
module low_swing_rx__18
   (i,
    o);
  input i;
  output o;

  wire i;

  assign o = i;
endmodule

(* ORIG_REF_NAME = "low_swing_rx" *) 
module low_swing_rx__19
   (i,
    o);
  input i;
  output o;

  wire i;

  assign o = i;
endmodule

(* ORIG_REF_NAME = "low_swing_rx" *) 
module low_swing_rx__2
   (i,
    o);
  input i;
  output o;

  wire i;

  assign o = i;
endmodule

(* ORIG_REF_NAME = "low_swing_rx" *) 
module low_swing_rx__20
   (i,
    o);
  input i;
  output o;

  wire i;

  assign o = i;
endmodule

(* ORIG_REF_NAME = "low_swing_rx" *) 
module low_swing_rx__21
   (i,
    o);
  input i;
  output o;

  wire i;

  assign o = i;
endmodule

(* ORIG_REF_NAME = "low_swing_rx" *) 
module low_swing_rx__22
   (i,
    o);
  input i;
  output o;

  wire i;

  assign o = i;
endmodule

(* ORIG_REF_NAME = "low_swing_rx" *) 
module low_swing_rx__23
   (i,
    o);
  input i;
  output o;

  wire i;

  assign o = i;
endmodule

(* ORIG_REF_NAME = "low_swing_rx" *) 
module low_swing_rx__24
   (i,
    o);
  input i;
  output o;

  wire i;

  assign o = i;
endmodule

(* ORIG_REF_NAME = "low_swing_rx" *) 
module low_swing_rx__25
   (i,
    o);
  input i;
  output o;

  wire i;

  assign o = i;
endmodule

(* ORIG_REF_NAME = "low_swing_rx" *) 
module low_swing_rx__26
   (i,
    o);
  input i;
  output o;

  wire i;

  assign o = i;
endmodule

(* ORIG_REF_NAME = "low_swing_rx" *) 
module low_swing_rx__27
   (i,
    o);
  input i;
  output o;

  wire i;

  assign o = i;
endmodule

(* ORIG_REF_NAME = "low_swing_rx" *) 
module low_swing_rx__28
   (i,
    o);
  input i;
  output o;

  wire i;

  assign o = i;
endmodule

(* ORIG_REF_NAME = "low_swing_rx" *) 
module low_swing_rx__29
   (i,
    o);
  input i;
  output o;

  wire i;

  assign o = i;
endmodule

(* ORIG_REF_NAME = "low_swing_rx" *) 
module low_swing_rx__3
   (i,
    o);
  input i;
  output o;

  wire i;

  assign o = i;
endmodule

(* ORIG_REF_NAME = "low_swing_rx" *) 
module low_swing_rx__30
   (i,
    o);
  input i;
  output o;

  wire i;

  assign o = i;
endmodule

(* ORIG_REF_NAME = "low_swing_rx" *) 
module low_swing_rx__31
   (i,
    o);
  input i;
  output o;

  wire i;

  assign o = i;
endmodule

(* ORIG_REF_NAME = "low_swing_rx" *) 
module low_swing_rx__32
   (i,
    o);
  input i;
  output o;

  wire i;

  assign o = i;
endmodule

(* ORIG_REF_NAME = "low_swing_rx" *) 
module low_swing_rx__33
   (i,
    o);
  input i;
  output o;

  wire i;

  assign o = i;
endmodule

(* ORIG_REF_NAME = "low_swing_rx" *) 
module low_swing_rx__34
   (i,
    o);
  input i;
  output o;

  wire i;

  assign o = i;
endmodule

(* ORIG_REF_NAME = "low_swing_rx" *) 
module low_swing_rx__35
   (i,
    o);
  input i;
  output o;

  wire i;

  assign o = i;
endmodule

(* ORIG_REF_NAME = "low_swing_rx" *) 
module low_swing_rx__36
   (i,
    o);
  input i;
  output o;

  wire i;

  assign o = i;
endmodule

(* ORIG_REF_NAME = "low_swing_rx" *) 
module low_swing_rx__37
   (i,
    o);
  input i;
  output o;

  wire i;

  assign o = i;
endmodule

(* ORIG_REF_NAME = "low_swing_rx" *) 
module low_swing_rx__38
   (i,
    o);
  input i;
  output o;

  wire i;

  assign o = i;
endmodule

(* ORIG_REF_NAME = "low_swing_rx" *) 
module low_swing_rx__39
   (i,
    o);
  input i;
  output o;

  wire i;

  assign o = i;
endmodule

(* ORIG_REF_NAME = "low_swing_rx" *) 
module low_swing_rx__4
   (i,
    o);
  input i;
  output o;

  wire i;

  assign o = i;
endmodule

(* ORIG_REF_NAME = "low_swing_rx" *) 
module low_swing_rx__40
   (i,
    o);
  input i;
  output o;

  wire i;

  assign o = i;
endmodule

(* ORIG_REF_NAME = "low_swing_rx" *) 
module low_swing_rx__41
   (i,
    o);
  input i;
  output o;

  wire i;

  assign o = i;
endmodule

(* ORIG_REF_NAME = "low_swing_rx" *) 
module low_swing_rx__42
   (i,
    o);
  input i;
  output o;

  wire i;

  assign o = i;
endmodule

(* ORIG_REF_NAME = "low_swing_rx" *) 
module low_swing_rx__43
   (i,
    o);
  input i;
  output o;

  wire i;

  assign o = i;
endmodule

(* ORIG_REF_NAME = "low_swing_rx" *) 
module low_swing_rx__44
   (i,
    o);
  input i;
  output o;

  wire i;

  assign o = i;
endmodule

(* ORIG_REF_NAME = "low_swing_rx" *) 
module low_swing_rx__45
   (i,
    o);
  input i;
  output o;

  wire i;

  assign o = i;
endmodule

(* ORIG_REF_NAME = "low_swing_rx" *) 
module low_swing_rx__46
   (i,
    o);
  input i;
  output o;

  wire i;

  assign o = i;
endmodule

(* ORIG_REF_NAME = "low_swing_rx" *) 
module low_swing_rx__47
   (i,
    o);
  input i;
  output o;

  wire i;

  assign o = i;
endmodule

(* ORIG_REF_NAME = "low_swing_rx" *) 
module low_swing_rx__48
   (i,
    o);
  input i;
  output o;

  wire i;

  assign o = i;
endmodule

(* ORIG_REF_NAME = "low_swing_rx" *) 
module low_swing_rx__49
   (i,
    o);
  input i;
  output o;

  wire i;

  assign o = i;
endmodule

(* ORIG_REF_NAME = "low_swing_rx" *) 
module low_swing_rx__5
   (i,
    o);
  input i;
  output o;

  wire i;

  assign o = i;
endmodule

(* ORIG_REF_NAME = "low_swing_rx" *) 
module low_swing_rx__50
   (i,
    o);
  input i;
  output o;

  wire i;

  assign o = i;
endmodule

(* ORIG_REF_NAME = "low_swing_rx" *) 
module low_swing_rx__51
   (i,
    o);
  input i;
  output o;

  wire i;

  assign o = i;
endmodule

(* ORIG_REF_NAME = "low_swing_rx" *) 
module low_swing_rx__52
   (i,
    o);
  input i;
  output o;

  wire i;

  assign o = i;
endmodule

(* ORIG_REF_NAME = "low_swing_rx" *) 
module low_swing_rx__53
   (i,
    o);
  input i;
  output o;

  wire i;

  assign o = i;
endmodule

(* ORIG_REF_NAME = "low_swing_rx" *) 
module low_swing_rx__54
   (i,
    o);
  input i;
  output o;

  wire i;

  assign o = i;
endmodule

(* ORIG_REF_NAME = "low_swing_rx" *) 
module low_swing_rx__55
   (i,
    o);
  input i;
  output o;

  wire i;

  assign o = i;
endmodule

(* ORIG_REF_NAME = "low_swing_rx" *) 
module low_swing_rx__56
   (i,
    o);
  input i;
  output o;

  wire i;

  assign o = i;
endmodule

(* ORIG_REF_NAME = "low_swing_rx" *) 
module low_swing_rx__57
   (i,
    o);
  input i;
  output o;

  wire i;

  assign o = i;
endmodule

(* ORIG_REF_NAME = "low_swing_rx" *) 
module low_swing_rx__58
   (i,
    o);
  input i;
  output o;

  wire i;

  assign o = i;
endmodule

(* ORIG_REF_NAME = "low_swing_rx" *) 
module low_swing_rx__59
   (i,
    o);
  input i;
  output o;

  wire i;

  assign o = i;
endmodule

(* ORIG_REF_NAME = "low_swing_rx" *) 
module low_swing_rx__6
   (i,
    o);
  input i;
  output o;

  wire i;

  assign o = i;
endmodule

(* ORIG_REF_NAME = "low_swing_rx" *) 
module low_swing_rx__60
   (i,
    o);
  input i;
  output o;

  wire i;

  assign o = i;
endmodule

(* ORIG_REF_NAME = "low_swing_rx" *) 
module low_swing_rx__61
   (i,
    o);
  input i;
  output o;

  wire i;

  assign o = i;
endmodule

(* ORIG_REF_NAME = "low_swing_rx" *) 
module low_swing_rx__62
   (i,
    o);
  input i;
  output o;

  wire i;

  assign o = i;
endmodule

(* ORIG_REF_NAME = "low_swing_rx" *) 
module low_swing_rx__63
   (i,
    o);
  input i;
  output o;

  wire i;

  assign o = i;
endmodule

(* ORIG_REF_NAME = "low_swing_rx" *) 
module low_swing_rx__64
   (i,
    o);
  input i;
  output o;

  wire i;

  assign o = i;
endmodule

(* ORIG_REF_NAME = "low_swing_rx" *) 
module low_swing_rx__65
   (i,
    o);
  input i;
  output o;

  wire i;

  assign o = i;
endmodule

(* ORIG_REF_NAME = "low_swing_rx" *) 
module low_swing_rx__66
   (i,
    o);
  input i;
  output o;

  wire i;

  assign o = i;
endmodule

(* ORIG_REF_NAME = "low_swing_rx" *) 
module low_swing_rx__67
   (i,
    o);
  input i;
  output o;

  wire i;

  assign o = i;
endmodule

(* ORIG_REF_NAME = "low_swing_rx" *) 
module low_swing_rx__68
   (i,
    o);
  input i;
  output o;

  wire i;

  assign o = i;
endmodule

(* ORIG_REF_NAME = "low_swing_rx" *) 
module low_swing_rx__69
   (i,
    o);
  input i;
  output o;

  wire i;

  assign o = i;
endmodule

(* ORIG_REF_NAME = "low_swing_rx" *) 
module low_swing_rx__7
   (i,
    o);
  input i;
  output o;

  wire i;

  assign o = i;
endmodule

(* ORIG_REF_NAME = "low_swing_rx" *) 
module low_swing_rx__70
   (i,
    o);
  input i;
  output o;

  wire i;

  assign o = i;
endmodule

(* ORIG_REF_NAME = "low_swing_rx" *) 
module low_swing_rx__71
   (i,
    o);
  input i;
  output o;

  wire i;

  assign o = i;
endmodule

(* ORIG_REF_NAME = "low_swing_rx" *) 
module low_swing_rx__72
   (i,
    o);
  input i;
  output o;

  wire i;

  assign o = i;
endmodule

(* ORIG_REF_NAME = "low_swing_rx" *) 
module low_swing_rx__73
   (i,
    o);
  input i;
  output o;

  wire i;

  assign o = i;
endmodule

(* ORIG_REF_NAME = "low_swing_rx" *) 
module low_swing_rx__74
   (i,
    o);
  input i;
  output o;

  wire i;

  assign o = i;
endmodule

(* ORIG_REF_NAME = "low_swing_rx" *) 
module low_swing_rx__75
   (i,
    o);
  input i;
  output o;

  wire i;

  assign o = i;
endmodule

(* ORIG_REF_NAME = "low_swing_rx" *) 
module low_swing_rx__76
   (i,
    o);
  input i;
  output o;

  wire i;

  assign o = i;
endmodule

(* ORIG_REF_NAME = "low_swing_rx" *) 
module low_swing_rx__77
   (i,
    o);
  input i;
  output o;

  wire i;

  assign o = i;
endmodule

(* ORIG_REF_NAME = "low_swing_rx" *) 
module low_swing_rx__78
   (i,
    o);
  input i;
  output o;

  wire i;

  assign o = i;
endmodule

(* ORIG_REF_NAME = "low_swing_rx" *) 
module low_swing_rx__8
   (i,
    o);
  input i;
  output o;

  wire i;

  assign o = i;
endmodule

(* ORIG_REF_NAME = "low_swing_rx" *) 
module low_swing_rx__9
   (i,
    o);
  input i;
  output o;

  wire i;

  assign o = i;
endmodule

(* ORIG_REF_NAME = "matrix_arbiter" *) 
module matrix_arbiter_208
   (\to_south_rx\.packet[routeinfo][addr] ,
    \i_vc_r_reg[0] ,
    done,
    o_empty_reg,
    o_empty_reg_0,
    o_empty_reg_1,
    \to_south_rx\.packet[payload][data] ,
    o_empty_reg_2,
    \to_east_rx\.packet[payload][data][31]_INST_0_i_1_0 ,
    Q,
    o_empty_reg_3,
    \gen_vc_logic[2].credits_reg[4] ,
    \grant_reg[2]_0 ,
    o_empty_reg_4,
    o_empty_reg_5,
    \i_vc_r_reg[2] ,
    \to_east_rx\.vc_target ,
    \to_east_rx\.packet[routeinfo][addr] ,
    \to_east_rx\.packet[payload][data] ,
    \grant_reg[2]_1 ,
    \grant_reg[2]_2 ,
    \grant_reg[1]_0 ,
    o_empty_reg_6,
    o_empty_reg_7,
    E,
    i_y,
    \out[0] ,
    \i_y_r_reg[0] ,
    done_INST_0_i_1,
    done_INST_0_i_1_0,
    i_data,
    \out[31] ,
    \out[30] ,
    \out[29] ,
    \out[28] ,
    \out[27] ,
    \out[26] ,
    \out[25] ,
    \out[24] ,
    \out[23] ,
    \out[22] ,
    \out[21] ,
    \out[20] ,
    \out[19] ,
    \out[18] ,
    \out[17] ,
    \out[16] ,
    \out[15] ,
    \out[14] ,
    \out[13] ,
    \out[12] ,
    \out[11] ,
    \out[10] ,
    \out[9] ,
    \out[8] ,
    \out[7] ,
    \out[6] ,
    \out[5] ,
    \out[4] ,
    \out[3] ,
    \out[2] ,
    \out[1] ,
    \out[0]_0 ,
    \i_y_r_reg[1] ,
    \fifo_tail_reg[0] ,
    \fifo_tail_reg[0]_0 ,
    \fifo_tail_reg[4] ,
    \fifo_tail_reg[4]_0 ,
    \fifo_tail_reg[4]_1 ,
    \fifo_tail_reg[4]_2 ,
    \fifo_tail_reg[4]_3 ,
    i_b,
    i_vc,
    \fifo_head_reg[4] ,
    i_x,
    \fifo_tail_reg[4]_4 ,
    \fifo_tail_reg[4]_5 ,
    \fifo_tail_reg[4]_6 ,
    \fifo_tail_reg[4]_7 ,
    o_rdata,
    \to_east_rx\.packet[routeinfo][addr][3]_INST_0_0 ,
    \to_east_rx\.packet[routeinfo][addr][3]_INST_0_1 ,
    \to_east_rx\.vc_credit_gnt ,
    D,
    clk);
  output [1:0]\to_south_rx\.packet[routeinfo][addr] ;
  output \i_vc_r_reg[0] ;
  output done;
  output o_empty_reg;
  output o_empty_reg_0;
  output o_empty_reg_1;
  output [31:0]\to_south_rx\.packet[payload][data] ;
  output o_empty_reg_2;
  output \to_east_rx\.packet[payload][data][31]_INST_0_i_1_0 ;
  output [2:0]Q;
  output o_empty_reg_3;
  output \gen_vc_logic[2].credits_reg[4] ;
  output \grant_reg[2]_0 ;
  output o_empty_reg_4;
  output o_empty_reg_5;
  output \i_vc_r_reg[2] ;
  output [2:0]\to_east_rx\.vc_target ;
  output [3:0]\to_east_rx\.packet[routeinfo][addr] ;
  output [31:0]\to_east_rx\.packet[payload][data] ;
  output \grant_reg[2]_1 ;
  output \grant_reg[2]_2 ;
  output \grant_reg[1]_0 ;
  output [0:0]o_empty_reg_6;
  output [0:0]o_empty_reg_7;
  output [0:0]E;
  input [1:0]i_y;
  input \out[0] ;
  input \i_y_r_reg[0] ;
  input done_INST_0_i_1;
  input done_INST_0_i_1_0;
  input [31:0]i_data;
  input \out[31] ;
  input \out[30] ;
  input \out[29] ;
  input \out[28] ;
  input \out[27] ;
  input \out[26] ;
  input \out[25] ;
  input \out[24] ;
  input \out[23] ;
  input \out[22] ;
  input \out[21] ;
  input \out[20] ;
  input \out[19] ;
  input \out[18] ;
  input \out[17] ;
  input \out[16] ;
  input \out[15] ;
  input \out[14] ;
  input \out[13] ;
  input \out[12] ;
  input \out[11] ;
  input \out[10] ;
  input \out[9] ;
  input \out[8] ;
  input \out[7] ;
  input \out[6] ;
  input \out[5] ;
  input \out[4] ;
  input \out[3] ;
  input \out[2] ;
  input \out[1] ;
  input \out[0]_0 ;
  input \i_y_r_reg[1] ;
  input \fifo_tail_reg[0] ;
  input \fifo_tail_reg[0]_0 ;
  input \fifo_tail_reg[4] ;
  input \fifo_tail_reg[4]_0 ;
  input \fifo_tail_reg[4]_1 ;
  input \fifo_tail_reg[4]_2 ;
  input \fifo_tail_reg[4]_3 ;
  input [0:0]i_b;
  input [2:0]i_vc;
  input \fifo_head_reg[4] ;
  input [1:0]i_x;
  input \fifo_tail_reg[4]_4 ;
  input \fifo_tail_reg[4]_5 ;
  input \fifo_tail_reg[4]_6 ;
  input \fifo_tail_reg[4]_7 ;
  input [35:0]o_rdata;
  input [35:0]\to_east_rx\.packet[routeinfo][addr][3]_INST_0_0 ;
  input [35:0]\to_east_rx\.packet[routeinfo][addr][3]_INST_0_1 ;
  input [2:0]\to_east_rx\.vc_credit_gnt ;
  input [2:0]D;
  input clk;

  wire [2:0]D;
  wire [0:0]E;
  wire [2:0]Q;
  wire clk;
  wire \fifo_head_reg[4] ;
  wire \fifo_tail_reg[0] ;
  wire \fifo_tail_reg[0]_0 ;
  wire \fifo_tail_reg[4] ;
  wire \fifo_tail_reg[4]_1 ;
  wire \fifo_tail_reg[4]_2 ;
  wire \fifo_tail_reg[4]_3 ;
  wire \fifo_tail_reg[4]_4 ;
  wire \fifo_tail_reg[4]_5 ;
  wire \fifo_tail_reg[4]_6 ;
  wire \fifo_tail_reg[4]_7 ;
  wire \gen_vc_logic[2].credits_reg[4] ;
  wire \grant_reg[1]_0 ;
  wire \grant_reg[2]_0 ;
  wire \grant_reg[2]_1 ;
  wire \grant_reg[2]_2 ;
  wire [31:0]i_data;
  wire [2:0]i_vc;
  wire \i_vc_r_reg[0] ;
  wire \i_vc_r_reg[2] ;
  wire [1:0]i_y;
  wire \i_y_r_reg[0] ;
  wire \i_y_r_reg[1] ;
  wire o_empty_reg_2;
  wire o_empty_reg_3;
  wire o_empty_reg_4;
  wire o_empty_reg_5;
  wire [0:0]o_empty_reg_6;
  wire [0:0]o_empty_reg_7;
  wire [35:0]o_rdata;
  wire \out[0] ;
  wire \out[0]_0 ;
  wire \out[10] ;
  wire \out[11] ;
  wire \out[12] ;
  wire \out[13] ;
  wire \out[14] ;
  wire \out[15] ;
  wire \out[16] ;
  wire \out[17] ;
  wire \out[18] ;
  wire \out[19] ;
  wire \out[1] ;
  wire \out[20] ;
  wire \out[21] ;
  wire \out[22] ;
  wire \out[23] ;
  wire \out[24] ;
  wire \out[25] ;
  wire \out[26] ;
  wire \out[27] ;
  wire \out[28] ;
  wire \out[29] ;
  wire \out[2] ;
  wire \out[30] ;
  wire \out[31] ;
  wire \out[3] ;
  wire \out[4] ;
  wire \out[5] ;
  wire \out[6] ;
  wire \out[7] ;
  wire \out[8] ;
  wire \out[9] ;
  wire \to_east_rx\.packet[payload][data][0]_INST_0_i_1_n_37 ;
  wire \to_east_rx\.packet[payload][data][10]_INST_0_i_1_n_37 ;
  wire \to_east_rx\.packet[payload][data][11]_INST_0_i_1_n_37 ;
  wire \to_east_rx\.packet[payload][data][12]_INST_0_i_1_n_37 ;
  wire \to_east_rx\.packet[payload][data][13]_INST_0_i_1_n_37 ;
  wire \to_east_rx\.packet[payload][data][14]_INST_0_i_1_n_37 ;
  wire \to_east_rx\.packet[payload][data][15]_INST_0_i_1_n_37 ;
  wire \to_east_rx\.packet[payload][data][16]_INST_0_i_1_n_37 ;
  wire \to_east_rx\.packet[payload][data][17]_INST_0_i_1_n_37 ;
  wire \to_east_rx\.packet[payload][data][18]_INST_0_i_1_n_37 ;
  wire \to_east_rx\.packet[payload][data][19]_INST_0_i_1_n_37 ;
  wire \to_east_rx\.packet[payload][data][1]_INST_0_i_1_n_37 ;
  wire \to_east_rx\.packet[payload][data][20]_INST_0_i_1_n_37 ;
  wire \to_east_rx\.packet[payload][data][21]_INST_0_i_1_n_37 ;
  wire \to_east_rx\.packet[payload][data][22]_INST_0_i_1_n_37 ;
  wire \to_east_rx\.packet[payload][data][23]_INST_0_i_1_n_37 ;
  wire \to_east_rx\.packet[payload][data][24]_INST_0_i_1_n_37 ;
  wire \to_east_rx\.packet[payload][data][25]_INST_0_i_1_n_37 ;
  wire \to_east_rx\.packet[payload][data][26]_INST_0_i_1_n_37 ;
  wire \to_east_rx\.packet[payload][data][27]_INST_0_i_1_n_37 ;
  wire \to_east_rx\.packet[payload][data][28]_INST_0_i_1_n_37 ;
  wire \to_east_rx\.packet[payload][data][29]_INST_0_i_1_n_37 ;
  wire \to_east_rx\.packet[payload][data][2]_INST_0_i_1_n_37 ;
  wire \to_east_rx\.packet[payload][data][30]_INST_0_i_1_n_37 ;
  wire \to_east_rx\.packet[payload][data][31]_INST_0_i_1_0 ;
  wire \to_east_rx\.packet[payload][data][31]_INST_0_i_2_n_37 ;
  wire \to_east_rx\.packet[payload][data][3]_INST_0_i_1_n_37 ;
  wire \to_east_rx\.packet[payload][data][4]_INST_0_i_1_n_37 ;
  wire \to_east_rx\.packet[payload][data][5]_INST_0_i_1_n_37 ;
  wire \to_east_rx\.packet[payload][data][6]_INST_0_i_1_n_37 ;
  wire \to_east_rx\.packet[payload][data][7]_INST_0_i_1_n_37 ;
  wire \to_east_rx\.packet[payload][data][8]_INST_0_i_1_n_37 ;
  wire \to_east_rx\.packet[payload][data][9]_INST_0_i_1_n_37 ;
  wire \to_east_rx\.packet[routeinfo][addr][0]_INST_0_i_1_n_37 ;
  wire \to_east_rx\.packet[routeinfo][addr][1]_INST_0_i_1_n_37 ;
  wire \to_east_rx\.packet[routeinfo][addr][2]_INST_0_i_1_n_37 ;
  wire [35:0]\to_east_rx\.packet[routeinfo][addr][3]_INST_0_0 ;
  wire [35:0]\to_east_rx\.packet[routeinfo][addr][3]_INST_0_1 ;
  wire \to_east_rx\.packet[routeinfo][addr][3]_INST_0_i_1_n_37 ;
  wire [31:0]\to_south_rx\.packet[payload][data] ;
  wire [1:0]\to_south_rx\.packet[routeinfo][addr] ;

  assign o_empty_reg = E;
  assign o_empty_reg_0 = o_empty_reg_7;
  assign o_empty_reg_1 = o_empty_reg_6;
  LUT3 #(
    .INIT(8'h10)) 
    \from_west_tx\.vc_credit_gnt[0]_INST_0 
       (.I0(\to_east_rx\.packet[payload][data][31]_INST_0_i_1_0 ),
        .I1(\fifo_tail_reg[0]_0 ),
        .I2(Q[0]),
        .O(o_empty_reg_3));
  LUT4 #(
    .INIT(16'h0222)) 
    \from_west_tx\.vc_credit_gnt[1]_INST_0 
       (.I0(Q[1]),
        .I1(\fifo_tail_reg[4]_3 ),
        .I2(\gen_vc_logic[2].credits_reg[4] ),
        .I3(\i_vc_r_reg[0] ),
        .O(\grant_reg[1]_0 ));
  (* OPT_MODIFIED = "PROPCONST" *) 
  LUT4 #(
    .INIT(16'h00DF)) 
    \from_west_tx\.vc_credit_gnt[1]_INST_0_i_1 
       (.I0(\grant_reg[2]_0 ),
        .I1(\fifo_tail_reg[4] ),
        .I2(\out[0] ),
        .I3(\fifo_tail_reg[4]_2 ),
        .O(\i_vc_r_reg[0] ));
  LUT4 #(
    .INIT(16'h0001)) 
    \from_west_tx\.vc_credit_gnt[1]_INST_0_i_2 
       (.I0(\to_east_rx\.packet[routeinfo][addr][3]_INST_0_i_1_n_37 ),
        .I1(\to_east_rx\.packet[routeinfo][addr][2]_INST_0_i_1_n_37 ),
        .I2(\to_east_rx\.packet[routeinfo][addr][0]_INST_0_i_1_n_37 ),
        .I3(\to_east_rx\.packet[routeinfo][addr][1]_INST_0_i_1_n_37 ),
        .O(\grant_reg[2]_0 ));
  LUT2 #(
    .INIT(4'hE)) 
    \from_west_tx\.vc_credit_gnt[1]_INST_0_i_7 
       (.I0(\to_east_rx\.packet[routeinfo][addr][1]_INST_0_i_1_n_37 ),
        .I1(\to_east_rx\.packet[routeinfo][addr][0]_INST_0_i_1_n_37 ),
        .O(\grant_reg[2]_2 ));
  LUT3 #(
    .INIT(8'h10)) 
    \from_west_tx\.vc_credit_gnt[2]_INST_0 
       (.I0(\to_east_rx\.packet[payload][data][31]_INST_0_i_1_0 ),
        .I1(\fifo_tail_reg[0] ),
        .I2(Q[2]),
        .O(o_empty_reg_2));
  LUT2 #(
    .INIT(4'h8)) 
    \from_west_tx\.vc_credit_gnt[2]_INST_0_i_1 
       (.I0(\i_vc_r_reg[0] ),
        .I1(\gen_vc_logic[2].credits_reg[4] ),
        .O(\to_east_rx\.packet[payload][data][31]_INST_0_i_1_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \grant_reg[0] 
       (.C(clk),
        .CE(1'b1),
        .D(D[0]),
        .Q(Q[0]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \grant_reg[1] 
       (.C(clk),
        .CE(1'b1),
        .D(D[1]),
        .Q(Q[1]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \grant_reg[2] 
       (.C(clk),
        .CE(1'b1),
        .D(D[2]),
        .Q(Q[2]),
        .R(1'b0));
  (* OPT_MODIFIED = "PROPCONST" *) 
  LUT2 #(
    .INIT(4'hD)) 
    i_ack_INST_0_i_8
       (.I0(\grant_reg[2]_0 ),
        .I1(\fifo_tail_reg[4] ),
        .O(\i_vc_r_reg[2] ));
  LUT5 #(
    .INIT(32'hB8FFB800)) 
    \o_out_data[0]_INST_0 
       (.I0(i_data[0]),
        .I1(\i_vc_r_reg[0] ),
        .I2(\to_east_rx\.packet[payload][data][0]_INST_0_i_1_n_37 ),
        .I3(\out[0] ),
        .I4(\out[0]_0 ),
        .O(\to_south_rx\.packet[payload][data] [0]));
  LUT5 #(
    .INIT(32'hB8FFB800)) 
    \o_out_data[10]_INST_0 
       (.I0(i_data[10]),
        .I1(\i_vc_r_reg[0] ),
        .I2(\to_east_rx\.packet[payload][data][10]_INST_0_i_1_n_37 ),
        .I3(\out[0] ),
        .I4(\out[10] ),
        .O(\to_south_rx\.packet[payload][data] [10]));
  LUT5 #(
    .INIT(32'hB8FFB800)) 
    \o_out_data[11]_INST_0 
       (.I0(i_data[11]),
        .I1(\i_vc_r_reg[0] ),
        .I2(\to_east_rx\.packet[payload][data][11]_INST_0_i_1_n_37 ),
        .I3(\out[0] ),
        .I4(\out[11] ),
        .O(\to_south_rx\.packet[payload][data] [11]));
  LUT5 #(
    .INIT(32'hB8FFB800)) 
    \o_out_data[12]_INST_0 
       (.I0(i_data[12]),
        .I1(\i_vc_r_reg[0] ),
        .I2(\to_east_rx\.packet[payload][data][12]_INST_0_i_1_n_37 ),
        .I3(\out[0] ),
        .I4(\out[12] ),
        .O(\to_south_rx\.packet[payload][data] [12]));
  LUT5 #(
    .INIT(32'hB8FFB800)) 
    \o_out_data[13]_INST_0 
       (.I0(i_data[13]),
        .I1(\i_vc_r_reg[0] ),
        .I2(\to_east_rx\.packet[payload][data][13]_INST_0_i_1_n_37 ),
        .I3(\out[0] ),
        .I4(\out[13] ),
        .O(\to_south_rx\.packet[payload][data] [13]));
  LUT5 #(
    .INIT(32'hB8FFB800)) 
    \o_out_data[14]_INST_0 
       (.I0(i_data[14]),
        .I1(\i_vc_r_reg[0] ),
        .I2(\to_east_rx\.packet[payload][data][14]_INST_0_i_1_n_37 ),
        .I3(\out[0] ),
        .I4(\out[14] ),
        .O(\to_south_rx\.packet[payload][data] [14]));
  LUT5 #(
    .INIT(32'hB8FFB800)) 
    \o_out_data[15]_INST_0 
       (.I0(i_data[15]),
        .I1(\i_vc_r_reg[0] ),
        .I2(\to_east_rx\.packet[payload][data][15]_INST_0_i_1_n_37 ),
        .I3(\out[0] ),
        .I4(\out[15] ),
        .O(\to_south_rx\.packet[payload][data] [15]));
  LUT5 #(
    .INIT(32'hB8FFB800)) 
    \o_out_data[16]_INST_0 
       (.I0(i_data[16]),
        .I1(\i_vc_r_reg[0] ),
        .I2(\to_east_rx\.packet[payload][data][16]_INST_0_i_1_n_37 ),
        .I3(\out[0] ),
        .I4(\out[16] ),
        .O(\to_south_rx\.packet[payload][data] [16]));
  LUT5 #(
    .INIT(32'hB8FFB800)) 
    \o_out_data[17]_INST_0 
       (.I0(i_data[17]),
        .I1(\i_vc_r_reg[0] ),
        .I2(\to_east_rx\.packet[payload][data][17]_INST_0_i_1_n_37 ),
        .I3(\out[0] ),
        .I4(\out[17] ),
        .O(\to_south_rx\.packet[payload][data] [17]));
  LUT5 #(
    .INIT(32'hB8FFB800)) 
    \o_out_data[18]_INST_0 
       (.I0(i_data[18]),
        .I1(\i_vc_r_reg[0] ),
        .I2(\to_east_rx\.packet[payload][data][18]_INST_0_i_1_n_37 ),
        .I3(\out[0] ),
        .I4(\out[18] ),
        .O(\to_south_rx\.packet[payload][data] [18]));
  LUT5 #(
    .INIT(32'hB8FFB800)) 
    \o_out_data[19]_INST_0 
       (.I0(i_data[19]),
        .I1(\i_vc_r_reg[0] ),
        .I2(\to_east_rx\.packet[payload][data][19]_INST_0_i_1_n_37 ),
        .I3(\out[0] ),
        .I4(\out[19] ),
        .O(\to_south_rx\.packet[payload][data] [19]));
  LUT5 #(
    .INIT(32'hB8FFB800)) 
    \o_out_data[1]_INST_0 
       (.I0(i_data[1]),
        .I1(\i_vc_r_reg[0] ),
        .I2(\to_east_rx\.packet[payload][data][1]_INST_0_i_1_n_37 ),
        .I3(\out[0] ),
        .I4(\out[1] ),
        .O(\to_south_rx\.packet[payload][data] [1]));
  LUT5 #(
    .INIT(32'hB8FFB800)) 
    \o_out_data[20]_INST_0 
       (.I0(i_data[20]),
        .I1(\i_vc_r_reg[0] ),
        .I2(\to_east_rx\.packet[payload][data][20]_INST_0_i_1_n_37 ),
        .I3(\out[0] ),
        .I4(\out[20] ),
        .O(\to_south_rx\.packet[payload][data] [20]));
  LUT5 #(
    .INIT(32'hB8FFB800)) 
    \o_out_data[21]_INST_0 
       (.I0(i_data[21]),
        .I1(\i_vc_r_reg[0] ),
        .I2(\to_east_rx\.packet[payload][data][21]_INST_0_i_1_n_37 ),
        .I3(\out[0] ),
        .I4(\out[21] ),
        .O(\to_south_rx\.packet[payload][data] [21]));
  LUT5 #(
    .INIT(32'hB8FFB800)) 
    \o_out_data[22]_INST_0 
       (.I0(i_data[22]),
        .I1(\i_vc_r_reg[0] ),
        .I2(\to_east_rx\.packet[payload][data][22]_INST_0_i_1_n_37 ),
        .I3(\out[0] ),
        .I4(\out[22] ),
        .O(\to_south_rx\.packet[payload][data] [22]));
  LUT5 #(
    .INIT(32'hB8FFB800)) 
    \o_out_data[23]_INST_0 
       (.I0(i_data[23]),
        .I1(\i_vc_r_reg[0] ),
        .I2(\to_east_rx\.packet[payload][data][23]_INST_0_i_1_n_37 ),
        .I3(\out[0] ),
        .I4(\out[23] ),
        .O(\to_south_rx\.packet[payload][data] [23]));
  LUT5 #(
    .INIT(32'hB8FFB800)) 
    \o_out_data[24]_INST_0 
       (.I0(i_data[24]),
        .I1(\i_vc_r_reg[0] ),
        .I2(\to_east_rx\.packet[payload][data][24]_INST_0_i_1_n_37 ),
        .I3(\out[0] ),
        .I4(\out[24] ),
        .O(\to_south_rx\.packet[payload][data] [24]));
  LUT5 #(
    .INIT(32'hB8FFB800)) 
    \o_out_data[25]_INST_0 
       (.I0(i_data[25]),
        .I1(\i_vc_r_reg[0] ),
        .I2(\to_east_rx\.packet[payload][data][25]_INST_0_i_1_n_37 ),
        .I3(\out[0] ),
        .I4(\out[25] ),
        .O(\to_south_rx\.packet[payload][data] [25]));
  LUT5 #(
    .INIT(32'hB8FFB800)) 
    \o_out_data[26]_INST_0 
       (.I0(i_data[26]),
        .I1(\i_vc_r_reg[0] ),
        .I2(\to_east_rx\.packet[payload][data][26]_INST_0_i_1_n_37 ),
        .I3(\out[0] ),
        .I4(\out[26] ),
        .O(\to_south_rx\.packet[payload][data] [26]));
  LUT5 #(
    .INIT(32'hB8FFB800)) 
    \o_out_data[27]_INST_0 
       (.I0(i_data[27]),
        .I1(\i_vc_r_reg[0] ),
        .I2(\to_east_rx\.packet[payload][data][27]_INST_0_i_1_n_37 ),
        .I3(\out[0] ),
        .I4(\out[27] ),
        .O(\to_south_rx\.packet[payload][data] [27]));
  LUT5 #(
    .INIT(32'hB8FFB800)) 
    \o_out_data[28]_INST_0 
       (.I0(i_data[28]),
        .I1(\i_vc_r_reg[0] ),
        .I2(\to_east_rx\.packet[payload][data][28]_INST_0_i_1_n_37 ),
        .I3(\out[0] ),
        .I4(\out[28] ),
        .O(\to_south_rx\.packet[payload][data] [28]));
  LUT5 #(
    .INIT(32'hB8FFB800)) 
    \o_out_data[29]_INST_0 
       (.I0(i_data[29]),
        .I1(\i_vc_r_reg[0] ),
        .I2(\to_east_rx\.packet[payload][data][29]_INST_0_i_1_n_37 ),
        .I3(\out[0] ),
        .I4(\out[29] ),
        .O(\to_south_rx\.packet[payload][data] [29]));
  LUT5 #(
    .INIT(32'hB8FFB800)) 
    \o_out_data[2]_INST_0 
       (.I0(i_data[2]),
        .I1(\i_vc_r_reg[0] ),
        .I2(\to_east_rx\.packet[payload][data][2]_INST_0_i_1_n_37 ),
        .I3(\out[0] ),
        .I4(\out[2] ),
        .O(\to_south_rx\.packet[payload][data] [2]));
  LUT5 #(
    .INIT(32'hB8FFB800)) 
    \o_out_data[30]_INST_0 
       (.I0(i_data[30]),
        .I1(\i_vc_r_reg[0] ),
        .I2(\to_east_rx\.packet[payload][data][30]_INST_0_i_1_n_37 ),
        .I3(\out[0] ),
        .I4(\out[30] ),
        .O(\to_south_rx\.packet[payload][data] [30]));
  LUT5 #(
    .INIT(32'hB8FFB800)) 
    \o_out_data[31]_INST_0 
       (.I0(i_data[31]),
        .I1(\i_vc_r_reg[0] ),
        .I2(\to_east_rx\.packet[payload][data][31]_INST_0_i_2_n_37 ),
        .I3(\out[0] ),
        .I4(\out[31] ),
        .O(\to_south_rx\.packet[payload][data] [31]));
  LUT5 #(
    .INIT(32'hB8FFB800)) 
    \o_out_data[3]_INST_0 
       (.I0(i_data[3]),
        .I1(\i_vc_r_reg[0] ),
        .I2(\to_east_rx\.packet[payload][data][3]_INST_0_i_1_n_37 ),
        .I3(\out[0] ),
        .I4(\out[3] ),
        .O(\to_south_rx\.packet[payload][data] [3]));
  LUT5 #(
    .INIT(32'hB8FFB800)) 
    \o_out_data[4]_INST_0 
       (.I0(i_data[4]),
        .I1(\i_vc_r_reg[0] ),
        .I2(\to_east_rx\.packet[payload][data][4]_INST_0_i_1_n_37 ),
        .I3(\out[0] ),
        .I4(\out[4] ),
        .O(\to_south_rx\.packet[payload][data] [4]));
  LUT5 #(
    .INIT(32'hB8FFB800)) 
    \o_out_data[5]_INST_0 
       (.I0(i_data[5]),
        .I1(\i_vc_r_reg[0] ),
        .I2(\to_east_rx\.packet[payload][data][5]_INST_0_i_1_n_37 ),
        .I3(\out[0] ),
        .I4(\out[5] ),
        .O(\to_south_rx\.packet[payload][data] [5]));
  LUT5 #(
    .INIT(32'hB8FFB800)) 
    \o_out_data[6]_INST_0 
       (.I0(i_data[6]),
        .I1(\i_vc_r_reg[0] ),
        .I2(\to_east_rx\.packet[payload][data][6]_INST_0_i_1_n_37 ),
        .I3(\out[0] ),
        .I4(\out[6] ),
        .O(\to_south_rx\.packet[payload][data] [6]));
  LUT5 #(
    .INIT(32'hB8FFB800)) 
    \o_out_data[7]_INST_0 
       (.I0(i_data[7]),
        .I1(\i_vc_r_reg[0] ),
        .I2(\to_east_rx\.packet[payload][data][7]_INST_0_i_1_n_37 ),
        .I3(\out[0] ),
        .I4(\out[7] ),
        .O(\to_south_rx\.packet[payload][data] [7]));
  LUT5 #(
    .INIT(32'hB8FFB800)) 
    \o_out_data[8]_INST_0 
       (.I0(i_data[8]),
        .I1(\i_vc_r_reg[0] ),
        .I2(\to_east_rx\.packet[payload][data][8]_INST_0_i_1_n_37 ),
        .I3(\out[0] ),
        .I4(\out[8] ),
        .O(\to_south_rx\.packet[payload][data] [8]));
  LUT5 #(
    .INIT(32'hB8FFB800)) 
    \o_out_data[9]_INST_0 
       (.I0(i_data[9]),
        .I1(\i_vc_r_reg[0] ),
        .I2(\to_east_rx\.packet[payload][data][9]_INST_0_i_1_n_37 ),
        .I3(\out[0] ),
        .I4(\out[9] ),
        .O(\to_south_rx\.packet[payload][data] [9]));
  LUT5 #(
    .INIT(32'hB8FFB800)) 
    \o_out_y[0]_INST_0 
       (.I0(i_y[0]),
        .I1(\i_vc_r_reg[0] ),
        .I2(\to_east_rx\.packet[routeinfo][addr][0]_INST_0_i_1_n_37 ),
        .I3(\out[0] ),
        .I4(\i_y_r_reg[0] ),
        .O(\to_south_rx\.packet[routeinfo][addr] [0]));
  LUT5 #(
    .INIT(32'hB8FFB800)) 
    \o_out_y[1]_INST_0 
       (.I0(i_y[1]),
        .I1(\i_vc_r_reg[0] ),
        .I2(\to_east_rx\.packet[routeinfo][addr][1]_INST_0_i_1_n_37 ),
        .I3(\out[0] ),
        .I4(\i_y_r_reg[1] ),
        .O(\to_south_rx\.packet[routeinfo][addr] [1]));
  LUT6 #(
    .INIT(64'hB8BBB888B888B888)) 
    \to_east_rx\.packet[payload][data][0]_INST_0_i_1 
       (.I0(o_rdata[0]),
        .I1(Q[2]),
        .I2(\to_east_rx\.packet[routeinfo][addr][3]_INST_0_0 [0]),
        .I3(Q[1]),
        .I4(Q[0]),
        .I5(\to_east_rx\.packet[routeinfo][addr][3]_INST_0_1 [0]),
        .O(\to_east_rx\.packet[payload][data][0]_INST_0_i_1_n_37 ));
  LUT6 #(
    .INIT(64'hB8BBB888B888B888)) 
    \to_east_rx\.packet[payload][data][10]_INST_0_i_1 
       (.I0(o_rdata[10]),
        .I1(Q[2]),
        .I2(\to_east_rx\.packet[routeinfo][addr][3]_INST_0_0 [10]),
        .I3(Q[1]),
        .I4(Q[0]),
        .I5(\to_east_rx\.packet[routeinfo][addr][3]_INST_0_1 [10]),
        .O(\to_east_rx\.packet[payload][data][10]_INST_0_i_1_n_37 ));
  LUT6 #(
    .INIT(64'hB8BBB888B888B888)) 
    \to_east_rx\.packet[payload][data][11]_INST_0_i_1 
       (.I0(o_rdata[11]),
        .I1(Q[2]),
        .I2(\to_east_rx\.packet[routeinfo][addr][3]_INST_0_0 [11]),
        .I3(Q[1]),
        .I4(Q[0]),
        .I5(\to_east_rx\.packet[routeinfo][addr][3]_INST_0_1 [11]),
        .O(\to_east_rx\.packet[payload][data][11]_INST_0_i_1_n_37 ));
  LUT6 #(
    .INIT(64'hB8BBB888B888B888)) 
    \to_east_rx\.packet[payload][data][12]_INST_0_i_1 
       (.I0(o_rdata[12]),
        .I1(Q[2]),
        .I2(\to_east_rx\.packet[routeinfo][addr][3]_INST_0_0 [12]),
        .I3(Q[1]),
        .I4(Q[0]),
        .I5(\to_east_rx\.packet[routeinfo][addr][3]_INST_0_1 [12]),
        .O(\to_east_rx\.packet[payload][data][12]_INST_0_i_1_n_37 ));
  LUT6 #(
    .INIT(64'hB8BBB888B888B888)) 
    \to_east_rx\.packet[payload][data][13]_INST_0_i_1 
       (.I0(o_rdata[13]),
        .I1(Q[2]),
        .I2(\to_east_rx\.packet[routeinfo][addr][3]_INST_0_0 [13]),
        .I3(Q[1]),
        .I4(Q[0]),
        .I5(\to_east_rx\.packet[routeinfo][addr][3]_INST_0_1 [13]),
        .O(\to_east_rx\.packet[payload][data][13]_INST_0_i_1_n_37 ));
  LUT6 #(
    .INIT(64'hB8BBB888B888B888)) 
    \to_east_rx\.packet[payload][data][14]_INST_0_i_1 
       (.I0(o_rdata[14]),
        .I1(Q[2]),
        .I2(\to_east_rx\.packet[routeinfo][addr][3]_INST_0_0 [14]),
        .I3(Q[1]),
        .I4(Q[0]),
        .I5(\to_east_rx\.packet[routeinfo][addr][3]_INST_0_1 [14]),
        .O(\to_east_rx\.packet[payload][data][14]_INST_0_i_1_n_37 ));
  LUT6 #(
    .INIT(64'hB8BBB888B888B888)) 
    \to_east_rx\.packet[payload][data][15]_INST_0_i_1 
       (.I0(o_rdata[15]),
        .I1(Q[2]),
        .I2(\to_east_rx\.packet[routeinfo][addr][3]_INST_0_0 [15]),
        .I3(Q[1]),
        .I4(Q[0]),
        .I5(\to_east_rx\.packet[routeinfo][addr][3]_INST_0_1 [15]),
        .O(\to_east_rx\.packet[payload][data][15]_INST_0_i_1_n_37 ));
  LUT6 #(
    .INIT(64'hB8BBB888B888B888)) 
    \to_east_rx\.packet[payload][data][16]_INST_0_i_1 
       (.I0(o_rdata[16]),
        .I1(Q[2]),
        .I2(\to_east_rx\.packet[routeinfo][addr][3]_INST_0_0 [16]),
        .I3(Q[1]),
        .I4(Q[0]),
        .I5(\to_east_rx\.packet[routeinfo][addr][3]_INST_0_1 [16]),
        .O(\to_east_rx\.packet[payload][data][16]_INST_0_i_1_n_37 ));
  LUT6 #(
    .INIT(64'hB8BBB888B888B888)) 
    \to_east_rx\.packet[payload][data][17]_INST_0_i_1 
       (.I0(o_rdata[17]),
        .I1(Q[2]),
        .I2(\to_east_rx\.packet[routeinfo][addr][3]_INST_0_0 [17]),
        .I3(Q[1]),
        .I4(Q[0]),
        .I5(\to_east_rx\.packet[routeinfo][addr][3]_INST_0_1 [17]),
        .O(\to_east_rx\.packet[payload][data][17]_INST_0_i_1_n_37 ));
  LUT6 #(
    .INIT(64'hB8BBB888B888B888)) 
    \to_east_rx\.packet[payload][data][18]_INST_0_i_1 
       (.I0(o_rdata[18]),
        .I1(Q[2]),
        .I2(\to_east_rx\.packet[routeinfo][addr][3]_INST_0_0 [18]),
        .I3(Q[1]),
        .I4(Q[0]),
        .I5(\to_east_rx\.packet[routeinfo][addr][3]_INST_0_1 [18]),
        .O(\to_east_rx\.packet[payload][data][18]_INST_0_i_1_n_37 ));
  LUT6 #(
    .INIT(64'hB8BBB888B888B888)) 
    \to_east_rx\.packet[payload][data][19]_INST_0_i_1 
       (.I0(o_rdata[19]),
        .I1(Q[2]),
        .I2(\to_east_rx\.packet[routeinfo][addr][3]_INST_0_0 [19]),
        .I3(Q[1]),
        .I4(Q[0]),
        .I5(\to_east_rx\.packet[routeinfo][addr][3]_INST_0_1 [19]),
        .O(\to_east_rx\.packet[payload][data][19]_INST_0_i_1_n_37 ));
  LUT6 #(
    .INIT(64'hB8BBB888B888B888)) 
    \to_east_rx\.packet[payload][data][1]_INST_0_i_1 
       (.I0(o_rdata[1]),
        .I1(Q[2]),
        .I2(\to_east_rx\.packet[routeinfo][addr][3]_INST_0_0 [1]),
        .I3(Q[1]),
        .I4(Q[0]),
        .I5(\to_east_rx\.packet[routeinfo][addr][3]_INST_0_1 [1]),
        .O(\to_east_rx\.packet[payload][data][1]_INST_0_i_1_n_37 ));
  LUT6 #(
    .INIT(64'hB8BBB888B888B888)) 
    \to_east_rx\.packet[payload][data][20]_INST_0_i_1 
       (.I0(o_rdata[20]),
        .I1(Q[2]),
        .I2(\to_east_rx\.packet[routeinfo][addr][3]_INST_0_0 [20]),
        .I3(Q[1]),
        .I4(Q[0]),
        .I5(\to_east_rx\.packet[routeinfo][addr][3]_INST_0_1 [20]),
        .O(\to_east_rx\.packet[payload][data][20]_INST_0_i_1_n_37 ));
  LUT6 #(
    .INIT(64'hB8BBB888B888B888)) 
    \to_east_rx\.packet[payload][data][21]_INST_0_i_1 
       (.I0(o_rdata[21]),
        .I1(Q[2]),
        .I2(\to_east_rx\.packet[routeinfo][addr][3]_INST_0_0 [21]),
        .I3(Q[1]),
        .I4(Q[0]),
        .I5(\to_east_rx\.packet[routeinfo][addr][3]_INST_0_1 [21]),
        .O(\to_east_rx\.packet[payload][data][21]_INST_0_i_1_n_37 ));
  LUT6 #(
    .INIT(64'hB8BBB888B888B888)) 
    \to_east_rx\.packet[payload][data][22]_INST_0_i_1 
       (.I0(o_rdata[22]),
        .I1(Q[2]),
        .I2(\to_east_rx\.packet[routeinfo][addr][3]_INST_0_0 [22]),
        .I3(Q[1]),
        .I4(Q[0]),
        .I5(\to_east_rx\.packet[routeinfo][addr][3]_INST_0_1 [22]),
        .O(\to_east_rx\.packet[payload][data][22]_INST_0_i_1_n_37 ));
  LUT6 #(
    .INIT(64'hB8BBB888B888B888)) 
    \to_east_rx\.packet[payload][data][23]_INST_0_i_1 
       (.I0(o_rdata[23]),
        .I1(Q[2]),
        .I2(\to_east_rx\.packet[routeinfo][addr][3]_INST_0_0 [23]),
        .I3(Q[1]),
        .I4(Q[0]),
        .I5(\to_east_rx\.packet[routeinfo][addr][3]_INST_0_1 [23]),
        .O(\to_east_rx\.packet[payload][data][23]_INST_0_i_1_n_37 ));
  LUT6 #(
    .INIT(64'hB8BBB888B888B888)) 
    \to_east_rx\.packet[payload][data][24]_INST_0_i_1 
       (.I0(o_rdata[24]),
        .I1(Q[2]),
        .I2(\to_east_rx\.packet[routeinfo][addr][3]_INST_0_0 [24]),
        .I3(Q[1]),
        .I4(Q[0]),
        .I5(\to_east_rx\.packet[routeinfo][addr][3]_INST_0_1 [24]),
        .O(\to_east_rx\.packet[payload][data][24]_INST_0_i_1_n_37 ));
  LUT6 #(
    .INIT(64'hB8BBB888B888B888)) 
    \to_east_rx\.packet[payload][data][25]_INST_0_i_1 
       (.I0(o_rdata[25]),
        .I1(Q[2]),
        .I2(\to_east_rx\.packet[routeinfo][addr][3]_INST_0_0 [25]),
        .I3(Q[1]),
        .I4(Q[0]),
        .I5(\to_east_rx\.packet[routeinfo][addr][3]_INST_0_1 [25]),
        .O(\to_east_rx\.packet[payload][data][25]_INST_0_i_1_n_37 ));
  LUT6 #(
    .INIT(64'hB8BBB888B888B888)) 
    \to_east_rx\.packet[payload][data][26]_INST_0_i_1 
       (.I0(o_rdata[26]),
        .I1(Q[2]),
        .I2(\to_east_rx\.packet[routeinfo][addr][3]_INST_0_0 [26]),
        .I3(Q[1]),
        .I4(Q[0]),
        .I5(\to_east_rx\.packet[routeinfo][addr][3]_INST_0_1 [26]),
        .O(\to_east_rx\.packet[payload][data][26]_INST_0_i_1_n_37 ));
  LUT6 #(
    .INIT(64'hB8BBB888B888B888)) 
    \to_east_rx\.packet[payload][data][27]_INST_0_i_1 
       (.I0(o_rdata[27]),
        .I1(Q[2]),
        .I2(\to_east_rx\.packet[routeinfo][addr][3]_INST_0_0 [27]),
        .I3(Q[1]),
        .I4(Q[0]),
        .I5(\to_east_rx\.packet[routeinfo][addr][3]_INST_0_1 [27]),
        .O(\to_east_rx\.packet[payload][data][27]_INST_0_i_1_n_37 ));
  LUT6 #(
    .INIT(64'hB8BBB888B888B888)) 
    \to_east_rx\.packet[payload][data][28]_INST_0_i_1 
       (.I0(o_rdata[28]),
        .I1(Q[2]),
        .I2(\to_east_rx\.packet[routeinfo][addr][3]_INST_0_0 [28]),
        .I3(Q[1]),
        .I4(Q[0]),
        .I5(\to_east_rx\.packet[routeinfo][addr][3]_INST_0_1 [28]),
        .O(\to_east_rx\.packet[payload][data][28]_INST_0_i_1_n_37 ));
  LUT6 #(
    .INIT(64'hB8BBB888B888B888)) 
    \to_east_rx\.packet[payload][data][29]_INST_0_i_1 
       (.I0(o_rdata[29]),
        .I1(Q[2]),
        .I2(\to_east_rx\.packet[routeinfo][addr][3]_INST_0_0 [29]),
        .I3(Q[1]),
        .I4(Q[0]),
        .I5(\to_east_rx\.packet[routeinfo][addr][3]_INST_0_1 [29]),
        .O(\to_east_rx\.packet[payload][data][29]_INST_0_i_1_n_37 ));
  LUT6 #(
    .INIT(64'hB8BBB888B888B888)) 
    \to_east_rx\.packet[payload][data][2]_INST_0_i_1 
       (.I0(o_rdata[2]),
        .I1(Q[2]),
        .I2(\to_east_rx\.packet[routeinfo][addr][3]_INST_0_0 [2]),
        .I3(Q[1]),
        .I4(Q[0]),
        .I5(\to_east_rx\.packet[routeinfo][addr][3]_INST_0_1 [2]),
        .O(\to_east_rx\.packet[payload][data][2]_INST_0_i_1_n_37 ));
  LUT6 #(
    .INIT(64'hB8BBB888B888B888)) 
    \to_east_rx\.packet[payload][data][30]_INST_0_i_1 
       (.I0(o_rdata[30]),
        .I1(Q[2]),
        .I2(\to_east_rx\.packet[routeinfo][addr][3]_INST_0_0 [30]),
        .I3(Q[1]),
        .I4(Q[0]),
        .I5(\to_east_rx\.packet[routeinfo][addr][3]_INST_0_1 [30]),
        .O(\to_east_rx\.packet[payload][data][30]_INST_0_i_1_n_37 ));
  LUT6 #(
    .INIT(64'hFFABFFABFFABFFFF)) 
    \to_east_rx\.packet[payload][data][31]_INST_0_i_1 
       (.I0(\grant_reg[2]_1 ),
        .I1(\fifo_tail_reg[4]_4 ),
        .I2(\fifo_tail_reg[4]_1 ),
        .I3(\fifo_tail_reg[4]_5 ),
        .I4(\fifo_tail_reg[4]_6 ),
        .I5(\fifo_tail_reg[4]_7 ),
        .O(\gen_vc_logic[2].credits_reg[4] ));
  LUT6 #(
    .INIT(64'hB8BBB888B888B888)) 
    \to_east_rx\.packet[payload][data][31]_INST_0_i_2 
       (.I0(o_rdata[31]),
        .I1(Q[2]),
        .I2(\to_east_rx\.packet[routeinfo][addr][3]_INST_0_0 [31]),
        .I3(Q[1]),
        .I4(Q[0]),
        .I5(\to_east_rx\.packet[routeinfo][addr][3]_INST_0_1 [31]),
        .O(\to_east_rx\.packet[payload][data][31]_INST_0_i_2_n_37 ));
  LUT2 #(
    .INIT(4'h1)) 
    \to_east_rx\.packet[payload][data][31]_INST_0_i_3 
       (.I0(\to_east_rx\.packet[routeinfo][addr][2]_INST_0_i_1_n_37 ),
        .I1(\to_east_rx\.packet[routeinfo][addr][3]_INST_0_i_1_n_37 ),
        .O(\grant_reg[2]_1 ));
  LUT6 #(
    .INIT(64'hB8BBB888B888B888)) 
    \to_east_rx\.packet[payload][data][3]_INST_0_i_1 
       (.I0(o_rdata[3]),
        .I1(Q[2]),
        .I2(\to_east_rx\.packet[routeinfo][addr][3]_INST_0_0 [3]),
        .I3(Q[1]),
        .I4(Q[0]),
        .I5(\to_east_rx\.packet[routeinfo][addr][3]_INST_0_1 [3]),
        .O(\to_east_rx\.packet[payload][data][3]_INST_0_i_1_n_37 ));
  LUT6 #(
    .INIT(64'hB8BBB888B888B888)) 
    \to_east_rx\.packet[payload][data][4]_INST_0_i_1 
       (.I0(o_rdata[4]),
        .I1(Q[2]),
        .I2(\to_east_rx\.packet[routeinfo][addr][3]_INST_0_0 [4]),
        .I3(Q[1]),
        .I4(Q[0]),
        .I5(\to_east_rx\.packet[routeinfo][addr][3]_INST_0_1 [4]),
        .O(\to_east_rx\.packet[payload][data][4]_INST_0_i_1_n_37 ));
  LUT6 #(
    .INIT(64'hB8BBB888B888B888)) 
    \to_east_rx\.packet[payload][data][5]_INST_0_i_1 
       (.I0(o_rdata[5]),
        .I1(Q[2]),
        .I2(\to_east_rx\.packet[routeinfo][addr][3]_INST_0_0 [5]),
        .I3(Q[1]),
        .I4(Q[0]),
        .I5(\to_east_rx\.packet[routeinfo][addr][3]_INST_0_1 [5]),
        .O(\to_east_rx\.packet[payload][data][5]_INST_0_i_1_n_37 ));
  LUT6 #(
    .INIT(64'hB8BBB888B888B888)) 
    \to_east_rx\.packet[payload][data][6]_INST_0_i_1 
       (.I0(o_rdata[6]),
        .I1(Q[2]),
        .I2(\to_east_rx\.packet[routeinfo][addr][3]_INST_0_0 [6]),
        .I3(Q[1]),
        .I4(Q[0]),
        .I5(\to_east_rx\.packet[routeinfo][addr][3]_INST_0_1 [6]),
        .O(\to_east_rx\.packet[payload][data][6]_INST_0_i_1_n_37 ));
  LUT6 #(
    .INIT(64'hB8BBB888B888B888)) 
    \to_east_rx\.packet[payload][data][7]_INST_0_i_1 
       (.I0(o_rdata[7]),
        .I1(Q[2]),
        .I2(\to_east_rx\.packet[routeinfo][addr][3]_INST_0_0 [7]),
        .I3(Q[1]),
        .I4(Q[0]),
        .I5(\to_east_rx\.packet[routeinfo][addr][3]_INST_0_1 [7]),
        .O(\to_east_rx\.packet[payload][data][7]_INST_0_i_1_n_37 ));
  LUT6 #(
    .INIT(64'hB8BBB888B888B888)) 
    \to_east_rx\.packet[payload][data][8]_INST_0_i_1 
       (.I0(o_rdata[8]),
        .I1(Q[2]),
        .I2(\to_east_rx\.packet[routeinfo][addr][3]_INST_0_0 [8]),
        .I3(Q[1]),
        .I4(Q[0]),
        .I5(\to_east_rx\.packet[routeinfo][addr][3]_INST_0_1 [8]),
        .O(\to_east_rx\.packet[payload][data][8]_INST_0_i_1_n_37 ));
  LUT6 #(
    .INIT(64'hB8BBB888B888B888)) 
    \to_east_rx\.packet[payload][data][9]_INST_0_i_1 
       (.I0(o_rdata[9]),
        .I1(Q[2]),
        .I2(\to_east_rx\.packet[routeinfo][addr][3]_INST_0_0 [9]),
        .I3(Q[1]),
        .I4(Q[0]),
        .I5(\to_east_rx\.packet[routeinfo][addr][3]_INST_0_1 [9]),
        .O(\to_east_rx\.packet[payload][data][9]_INST_0_i_1_n_37 ));
  LUT6 #(
    .INIT(64'hB8BBB888B888B888)) 
    \to_east_rx\.packet[routeinfo][addr][0]_INST_0_i_1 
       (.I0(o_rdata[32]),
        .I1(Q[2]),
        .I2(\to_east_rx\.packet[routeinfo][addr][3]_INST_0_0 [32]),
        .I3(Q[1]),
        .I4(Q[0]),
        .I5(\to_east_rx\.packet[routeinfo][addr][3]_INST_0_1 [32]),
        .O(\to_east_rx\.packet[routeinfo][addr][0]_INST_0_i_1_n_37 ));
  LUT6 #(
    .INIT(64'hB8BBB888B888B888)) 
    \to_east_rx\.packet[routeinfo][addr][1]_INST_0_i_1 
       (.I0(o_rdata[33]),
        .I1(Q[2]),
        .I2(\to_east_rx\.packet[routeinfo][addr][3]_INST_0_0 [33]),
        .I3(Q[1]),
        .I4(Q[0]),
        .I5(\to_east_rx\.packet[routeinfo][addr][3]_INST_0_1 [33]),
        .O(\to_east_rx\.packet[routeinfo][addr][1]_INST_0_i_1_n_37 ));
  LUT6 #(
    .INIT(64'hB8BBB888B888B888)) 
    \to_east_rx\.packet[routeinfo][addr][2]_INST_0_i_1 
       (.I0(o_rdata[34]),
        .I1(Q[2]),
        .I2(\to_east_rx\.packet[routeinfo][addr][3]_INST_0_0 [34]),
        .I3(Q[1]),
        .I4(Q[0]),
        .I5(\to_east_rx\.packet[routeinfo][addr][3]_INST_0_1 [34]),
        .O(\to_east_rx\.packet[routeinfo][addr][2]_INST_0_i_1_n_37 ));
  LUT6 #(
    .INIT(64'hB8BBB888B888B888)) 
    \to_east_rx\.packet[routeinfo][addr][3]_INST_0_i_1 
       (.I0(o_rdata[35]),
        .I1(Q[2]),
        .I2(\to_east_rx\.packet[routeinfo][addr][3]_INST_0_0 [35]),
        .I3(Q[1]),
        .I4(Q[0]),
        .I5(\to_east_rx\.packet[routeinfo][addr][3]_INST_0_1 [35]),
        .O(\to_east_rx\.packet[routeinfo][addr][3]_INST_0_i_1_n_37 ));
  (* OPT_MODIFIED = "RETARGET" *) 
  LUT5 #(
    .INIT(32'h10FF1010)) 
    \to_east_rx\.vc_target[0]_INST_0_i_1 
       (.I0(\gen_vc_logic[2].credits_reg[4] ),
        .I1(\fifo_tail_reg[0]_0 ),
        .I2(Q[0]),
        .I3(\fifo_head_reg[4] ),
        .I4(i_vc[0]),
        .O(E));
  (* OPT_MODIFIED = "RETARGET" *) 
  LUT5 #(
    .INIT(32'h10FF1010)) 
    \to_east_rx\.vc_target[1]_INST_0_i_1 
       (.I0(\gen_vc_logic[2].credits_reg[4] ),
        .I1(\fifo_tail_reg[4]_3 ),
        .I2(Q[1]),
        .I3(\fifo_head_reg[4] ),
        .I4(i_vc[1]),
        .O(o_empty_reg_6));
  (* OPT_MODIFIED = "RETARGET" *) 
  LUT5 #(
    .INIT(32'h10FF1010)) 
    \to_east_rx\.vc_target[2]_INST_0_i_1 
       (.I0(\gen_vc_logic[2].credits_reg[4] ),
        .I1(\fifo_tail_reg[0] ),
        .I2(Q[2]),
        .I3(\fifo_head_reg[4] ),
        .I4(i_vc[2]),
        .O(o_empty_reg_7));
  LUT4 #(
    .INIT(16'h0020)) 
    \to_south_rx\.vc_target[1]_INST_0_i_2 
       (.I0(\fifo_tail_reg[4]_2 ),
        .I1(\fifo_tail_reg[4]_3 ),
        .I2(Q[1]),
        .I3(\grant_reg[2]_0 ),
        .O(o_empty_reg_5));
  LUT4 #(
    .INIT(16'h0020)) 
    \to_south_rx\.vc_target[2]_INST_0_i_2 
       (.I0(\fifo_tail_reg[4]_2 ),
        .I1(\fifo_tail_reg[0] ),
        .I2(Q[2]),
        .I3(\grant_reg[2]_0 ),
        .O(o_empty_reg_4));
endmodule

(* ORIG_REF_NAME = "matrix_arbiter" *) 
module matrix_arbiter_212
   (o_v,
    \i_vc_r_reg[2] ,
    \grant_reg[2]_0 ,
    \o_out_data[31]_INST_0_i_5_0 ,
    \to_south_rx\.vc_target ,
    o_empty_reg,
    \grant_reg[2]_1 ,
    o_empty_reg_0,
    \i_vc_r_reg[0] ,
    \from_west_tx\.vc_credit_gnt[1]_INST_0_i_7 ,
    \grant_reg[0]_0 ,
    i_ack,
    \to_south_rx\.packet[routeinfo][addr] ,
    o_empty_reg_1,
    o_empty_reg_2,
    o_empty_reg_3,
    \grant_reg[2]_2 ,
    \grant_reg[2]_3 ,
    \i_vc_r_reg[2]_0 ,
    \grant_reg[2]_4 ,
    \grant_reg[1]_0 ,
    \grant_reg[1]_1 ,
    \grant_reg[2]_5 ,
    \grant_reg[2]_6 ,
    \grant_reg[2]_7 ,
    \grant_reg[2]_8 ,
    \grant_reg[2]_9 ,
    \grant_reg[2]_10 ,
    \grant_reg[2]_11 ,
    \grant_reg[2]_12 ,
    \grant_reg[2]_13 ,
    \grant_reg[2]_14 ,
    \grant_reg[2]_15 ,
    \grant_reg[2]_16 ,
    \grant_reg[2]_17 ,
    \grant_reg[2]_18 ,
    \grant_reg[2]_19 ,
    \grant_reg[2]_20 ,
    \grant_reg[2]_21 ,
    \grant_reg[2]_22 ,
    \grant_reg[2]_23 ,
    \grant_reg[2]_24 ,
    \grant_reg[2]_25 ,
    \grant_reg[2]_26 ,
    \grant_reg[2]_27 ,
    \grant_reg[2]_28 ,
    \grant_reg[2]_29 ,
    \grant_reg[2]_30 ,
    \grant_reg[2]_31 ,
    \grant_reg[2]_32 ,
    \grant_reg[2]_33 ,
    \grant_reg[2]_34 ,
    \grant_reg[2]_35 ,
    \grant_reg[2]_36 ,
    E,
    o_empty_reg_4,
    \i_vc_r_reg[0]_0 ,
    out_v,
    \i_x_r_reg[0] ,
    \fifo_head_reg[0] ,
    \fifo_head_reg[0]_0 ,
    \fifo_tail_reg[4] ,
    i_vc,
    \fifo_head_reg[0]_1 ,
    \grant_reg[1]_2 ,
    \fifo_head_reg[0]_2 ,
    waiting_for_ack_reg,
    \to_south_rx\.vc_target[2]_INST_0_i_1_0 ,
    \to_south_rx\.vc_target[2]_INST_0_i_1_1 ,
    i_b,
    i_x,
    rst,
    \fifo_tail_reg[4]_0 ,
    \from_west_tx\.vc_credit_gnt[1]_INST_0_i_1 ,
    \from_west_tx\.vc_credit_gnt[1]_INST_0_i_1_0 ,
    \from_west_tx\.vc_credit_gnt[1]_INST_0_i_1_1 ,
    o_empty,
    o_rdata,
    \o_out_x[1]_INST_0_0 ,
    \o_out_x[1]_INST_0_1 ,
    \from_north_tx\.vc_target ,
    \from_west_tx\.vc_target ,
    i_y,
    \to_south_rx\.vc_credit_gnt ,
    clk,
    D,
    \grant_reg[2]_37 );
  output o_v;
  output \i_vc_r_reg[2] ;
  output \grant_reg[2]_0 ;
  output \o_out_data[31]_INST_0_i_5_0 ;
  output [2:0]\to_south_rx\.vc_target ;
  output o_empty_reg;
  output \grant_reg[2]_1 ;
  output o_empty_reg_0;
  output \i_vc_r_reg[0] ;
  output \from_west_tx\.vc_credit_gnt[1]_INST_0_i_7 ;
  output \grant_reg[0]_0 ;
  output i_ack;
  output [1:0]\to_south_rx\.packet[routeinfo][addr] ;
  output o_empty_reg_1;
  output o_empty_reg_2;
  output o_empty_reg_3;
  output \grant_reg[2]_2 ;
  output \grant_reg[2]_3 ;
  output \i_vc_r_reg[2]_0 ;
  output \grant_reg[2]_4 ;
  output \grant_reg[1]_0 ;
  output \grant_reg[1]_1 ;
  output \grant_reg[2]_5 ;
  output \grant_reg[2]_6 ;
  output \grant_reg[2]_7 ;
  output \grant_reg[2]_8 ;
  output \grant_reg[2]_9 ;
  output \grant_reg[2]_10 ;
  output \grant_reg[2]_11 ;
  output \grant_reg[2]_12 ;
  output \grant_reg[2]_13 ;
  output \grant_reg[2]_14 ;
  output \grant_reg[2]_15 ;
  output \grant_reg[2]_16 ;
  output \grant_reg[2]_17 ;
  output \grant_reg[2]_18 ;
  output \grant_reg[2]_19 ;
  output \grant_reg[2]_20 ;
  output \grant_reg[2]_21 ;
  output \grant_reg[2]_22 ;
  output \grant_reg[2]_23 ;
  output \grant_reg[2]_24 ;
  output \grant_reg[2]_25 ;
  output \grant_reg[2]_26 ;
  output \grant_reg[2]_27 ;
  output \grant_reg[2]_28 ;
  output \grant_reg[2]_29 ;
  output \grant_reg[2]_30 ;
  output \grant_reg[2]_31 ;
  output \grant_reg[2]_32 ;
  output \grant_reg[2]_33 ;
  output \grant_reg[2]_34 ;
  output \grant_reg[2]_35 ;
  output \grant_reg[2]_36 ;
  output [0:0]E;
  output [0:0]o_empty_reg_4;
  output [0:0]\i_vc_r_reg[0]_0 ;
  input out_v;
  input \i_x_r_reg[0] ;
  input \fifo_head_reg[0] ;
  input \fifo_head_reg[0]_0 ;
  input \fifo_tail_reg[4] ;
  input [2:0]i_vc;
  input \fifo_head_reg[0]_1 ;
  input \grant_reg[1]_2 ;
  input \fifo_head_reg[0]_2 ;
  input waiting_for_ack_reg;
  input \to_south_rx\.vc_target[2]_INST_0_i_1_0 ;
  input \to_south_rx\.vc_target[2]_INST_0_i_1_1 ;
  input [2:0]i_b;
  input [1:0]i_x;
  input rst;
  input \fifo_tail_reg[4]_0 ;
  input \from_west_tx\.vc_credit_gnt[1]_INST_0_i_1 ;
  input \from_west_tx\.vc_credit_gnt[1]_INST_0_i_1_0 ;
  input \from_west_tx\.vc_credit_gnt[1]_INST_0_i_1_1 ;
  input o_empty;
  input [35:0]o_rdata;
  input [35:0]\o_out_x[1]_INST_0_0 ;
  input [35:0]\o_out_x[1]_INST_0_1 ;
  input [1:0]\from_north_tx\.vc_target ;
  input [1:0]\from_west_tx\.vc_target ;
  input [1:0]i_y;
  input [2:0]\to_south_rx\.vc_credit_gnt ;
  input clk;
  input [0:0]D;
  input \grant_reg[2]_37 ;

  wire [0:0]D;
  wire [0:0]E;
  wire clk;
  wire \fifo_head_reg[0] ;
  wire \fifo_head_reg[0]_0 ;
  wire \fifo_head_reg[0]_1 ;
  wire \fifo_head_reg[0]_2 ;
  wire \fifo_tail_reg[4] ;
  wire \fifo_tail_reg[4]_0 ;
  wire \from_west_tx\.vc_credit_gnt[1]_INST_0_i_1 ;
  wire \from_west_tx\.vc_credit_gnt[1]_INST_0_i_1_0 ;
  wire \from_west_tx\.vc_credit_gnt[1]_INST_0_i_1_1 ;
  wire \from_west_tx\.vc_credit_gnt[1]_INST_0_i_7 ;
  wire \grant[1]_i_1_n_37 ;
  wire \grant_reg[0]_0 ;
  wire \grant_reg[1]_0 ;
  wire \grant_reg[1]_2 ;
  wire \grant_reg[2]_0 ;
  wire \^grant_reg[2]_1 ;
  wire \grant_reg[2]_10 ;
  wire \grant_reg[2]_11 ;
  wire \grant_reg[2]_12 ;
  wire \grant_reg[2]_13 ;
  wire \grant_reg[2]_14 ;
  wire \grant_reg[2]_15 ;
  wire \grant_reg[2]_16 ;
  wire \grant_reg[2]_17 ;
  wire \grant_reg[2]_18 ;
  wire \grant_reg[2]_19 ;
  wire \grant_reg[2]_2 ;
  wire \grant_reg[2]_20 ;
  wire \grant_reg[2]_21 ;
  wire \grant_reg[2]_22 ;
  wire \grant_reg[2]_23 ;
  wire \grant_reg[2]_24 ;
  wire \grant_reg[2]_25 ;
  wire \grant_reg[2]_26 ;
  wire \grant_reg[2]_27 ;
  wire \grant_reg[2]_28 ;
  wire \grant_reg[2]_29 ;
  wire \grant_reg[2]_3 ;
  wire \grant_reg[2]_30 ;
  wire \grant_reg[2]_31 ;
  wire \grant_reg[2]_32 ;
  wire \grant_reg[2]_33 ;
  wire \grant_reg[2]_34 ;
  wire \grant_reg[2]_35 ;
  wire \grant_reg[2]_36 ;
  wire \grant_reg[2]_37 ;
  wire \grant_reg[2]_4 ;
  wire \grant_reg[2]_5 ;
  wire \grant_reg[2]_6 ;
  wire \grant_reg[2]_7 ;
  wire \grant_reg[2]_8 ;
  wire \grant_reg[2]_9 ;
  wire i_ack;
  wire i_ack_INST_0_i_1_n_37;
  wire i_ack_INST_0_i_3_n_37;
  wire i_ack_INST_0_i_4_n_37;
  wire i_ack_INST_0_i_5_n_37;
  wire [2:0]i_b;
  wire [2:0]i_vc;
  wire [0:0]\i_vc_r_reg[0]_0 ;
  wire [1:0]i_x;
  wire \i_x_r_reg[0] ;
  wire [1:0]i_y;
  wire o_empty;
  wire o_empty_reg_1;
  wire o_empty_reg_2;
  wire o_empty_reg_3;
  wire [0:0]o_empty_reg_4;
  wire \o_out_data[31]_INST_0_i_5_0 ;
  wire \o_out_data[31]_INST_0_i_5_n_37 ;
  wire \o_out_x[0]_INST_0_i_1_n_37 ;
  wire [35:0]\o_out_x[1]_INST_0_0 ;
  wire [35:0]\o_out_x[1]_INST_0_1 ;
  wire \o_out_x[1]_INST_0_i_1_n_37 ;
  wire [35:0]o_rdata;
  wire o_v;
  wire o_v_INST_0_i_3_n_37;
  wire out_v;
  wire p_1_in;
  wire p_2_in;
  wire rst;
  wire [1:0]\to_south_rx\.packet[routeinfo][addr] ;
  wire \to_south_rx\.vc_target[2]_INST_0_i_1_0 ;
  wire \to_south_rx\.vc_target[2]_INST_0_i_1_1 ;
  wire waiting_for_ack_reg;

  assign \i_vc_r_reg[0]  = \i_vc_r_reg[0]_0 ;
  assign o_empty_reg = E;
  assign o_empty_reg_0 = o_empty_reg_4;
  LUT3 #(
    .INIT(8'h04)) 
    \from_north_tx\.vc_credit_gnt[0]_INST_0 
       (.I0(o_empty),
        .I1(p_2_in),
        .I2(\o_out_data[31]_INST_0_i_5_0 ),
        .O(o_empty_reg_3));
  LUT3 #(
    .INIT(8'h04)) 
    \from_north_tx\.vc_credit_gnt[1]_INST_0 
       (.I0(\grant_reg[1]_2 ),
        .I1(p_1_in),
        .I2(\o_out_data[31]_INST_0_i_5_0 ),
        .O(o_empty_reg_2));
  LUT3 #(
    .INIT(8'h04)) 
    \from_north_tx\.vc_credit_gnt[2]_INST_0 
       (.I0(\fifo_tail_reg[4] ),
        .I1(\^grant_reg[2]_1 ),
        .I2(\o_out_data[31]_INST_0_i_5_0 ),
        .O(o_empty_reg_1));
  LUT6 #(
    .INIT(64'h00E2000000000000)) 
    \from_west_tx\.vc_credit_gnt[1]_INST_0_i_5 
       (.I0(\o_out_data[31]_INST_0_i_5_n_37 ),
        .I1(\grant_reg[2]_0 ),
        .I2(\fifo_tail_reg[4]_0 ),
        .I3(\from_west_tx\.vc_credit_gnt[1]_INST_0_i_1 ),
        .I4(\from_west_tx\.vc_credit_gnt[1]_INST_0_i_1_0 ),
        .I5(\from_west_tx\.vc_credit_gnt[1]_INST_0_i_1_1 ),
        .O(\from_west_tx\.vc_credit_gnt[1]_INST_0_i_7 ));
  LUT4 #(
    .INIT(16'h0010)) 
    \grant[1]_i_1 
       (.I0(\o_out_data[31]_INST_0_i_5_0 ),
        .I1(\grant_reg[1]_2 ),
        .I2(\fifo_tail_reg[4] ),
        .I3(rst),
        .O(\grant[1]_i_1_n_37 ));
  FDRE #(
    .INIT(1'b0)) 
    \grant_reg[0] 
       (.C(clk),
        .CE(1'b1),
        .D(D),
        .Q(p_2_in),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \grant_reg[1] 
       (.C(clk),
        .CE(1'b1),
        .D(\grant[1]_i_1_n_37 ),
        .Q(p_1_in),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \grant_reg[2] 
       (.C(clk),
        .CE(1'b1),
        .D(\grant_reg[2]_37 ),
        .Q(\^grant_reg[2]_1 ),
        .R(rst));
  LUT3 #(
    .INIT(8'hBF)) 
    i_ack_INST_0
       (.I0(i_ack_INST_0_i_1_n_37),
        .I1(waiting_for_ack_reg),
        .I2(i_ack_INST_0_i_3_n_37),
        .O(i_ack));
  (* OPT_MODIFIED = "PROPCONST" *) 
  LUT4 #(
    .INIT(16'h0008)) 
    i_ack_INST_0_i_1
       (.I0(\o_out_data[31]_INST_0_i_5_0 ),
        .I1(\i_x_r_reg[0] ),
        .I2(i_ack_INST_0_i_4_n_37),
        .I3(i_ack_INST_0_i_5_n_37),
        .O(i_ack_INST_0_i_1_n_37));
  LUT4 #(
    .INIT(16'hFFBF)) 
    i_ack_INST_0_i_3
       (.I0(\to_south_rx\.vc_target[2]_INST_0_i_1_0 ),
        .I1(\o_out_data[31]_INST_0_i_5_0 ),
        .I2(\to_south_rx\.vc_target[2]_INST_0_i_1_1 ),
        .I3(\from_west_tx\.vc_credit_gnt[1]_INST_0_i_7 ),
        .O(i_ack_INST_0_i_3_n_37));
  (* OPT_MODIFIED = "PROPCONST" *) 
  LUT4 #(
    .INIT(16'hFFFE)) 
    i_ack_INST_0_i_4
       (.I0(i_y[1]),
        .I1(i_y[0]),
        .I2(i_x[0]),
        .I3(i_x[1]),
        .O(i_ack_INST_0_i_4_n_37));
  LUT2 #(
    .INIT(4'h8)) 
    i_ack_INST_0_i_5
       (.I0(i_vc[0]),
        .I1(i_b[0]),
        .O(i_ack_INST_0_i_5_n_37));
  LUT6 #(
    .INIT(64'hB8BBB888B888B888)) 
    \o_out_data[0]_INST_0_i_1 
       (.I0(o_rdata[0]),
        .I1(\^grant_reg[2]_1 ),
        .I2(\o_out_x[1]_INST_0_0 [0]),
        .I3(p_1_in),
        .I4(p_2_in),
        .I5(\o_out_x[1]_INST_0_1 [0]),
        .O(\grant_reg[2]_36 ));
  LUT6 #(
    .INIT(64'hB8BBB888B888B888)) 
    \o_out_data[10]_INST_0_i_1 
       (.I0(o_rdata[10]),
        .I1(\^grant_reg[2]_1 ),
        .I2(\o_out_x[1]_INST_0_0 [10]),
        .I3(p_1_in),
        .I4(p_2_in),
        .I5(\o_out_x[1]_INST_0_1 [10]),
        .O(\grant_reg[2]_26 ));
  LUT6 #(
    .INIT(64'hB8BBB888B888B888)) 
    \o_out_data[11]_INST_0_i_1 
       (.I0(o_rdata[11]),
        .I1(\^grant_reg[2]_1 ),
        .I2(\o_out_x[1]_INST_0_0 [11]),
        .I3(p_1_in),
        .I4(p_2_in),
        .I5(\o_out_x[1]_INST_0_1 [11]),
        .O(\grant_reg[2]_25 ));
  LUT6 #(
    .INIT(64'hB8BBB888B888B888)) 
    \o_out_data[12]_INST_0_i_1 
       (.I0(o_rdata[12]),
        .I1(\^grant_reg[2]_1 ),
        .I2(\o_out_x[1]_INST_0_0 [12]),
        .I3(p_1_in),
        .I4(p_2_in),
        .I5(\o_out_x[1]_INST_0_1 [12]),
        .O(\grant_reg[2]_24 ));
  LUT6 #(
    .INIT(64'hB8BBB888B888B888)) 
    \o_out_data[13]_INST_0_i_1 
       (.I0(o_rdata[13]),
        .I1(\^grant_reg[2]_1 ),
        .I2(\o_out_x[1]_INST_0_0 [13]),
        .I3(p_1_in),
        .I4(p_2_in),
        .I5(\o_out_x[1]_INST_0_1 [13]),
        .O(\grant_reg[2]_23 ));
  LUT6 #(
    .INIT(64'hB8BBB888B888B888)) 
    \o_out_data[14]_INST_0_i_1 
       (.I0(o_rdata[14]),
        .I1(\^grant_reg[2]_1 ),
        .I2(\o_out_x[1]_INST_0_0 [14]),
        .I3(p_1_in),
        .I4(p_2_in),
        .I5(\o_out_x[1]_INST_0_1 [14]),
        .O(\grant_reg[2]_22 ));
  LUT6 #(
    .INIT(64'hB8BBB888B888B888)) 
    \o_out_data[15]_INST_0_i_1 
       (.I0(o_rdata[15]),
        .I1(\^grant_reg[2]_1 ),
        .I2(\o_out_x[1]_INST_0_0 [15]),
        .I3(p_1_in),
        .I4(p_2_in),
        .I5(\o_out_x[1]_INST_0_1 [15]),
        .O(\grant_reg[2]_21 ));
  LUT6 #(
    .INIT(64'hB8BBB888B888B888)) 
    \o_out_data[16]_INST_0_i_1 
       (.I0(o_rdata[16]),
        .I1(\^grant_reg[2]_1 ),
        .I2(\o_out_x[1]_INST_0_0 [16]),
        .I3(p_1_in),
        .I4(p_2_in),
        .I5(\o_out_x[1]_INST_0_1 [16]),
        .O(\grant_reg[2]_20 ));
  LUT6 #(
    .INIT(64'hB8BBB888B888B888)) 
    \o_out_data[17]_INST_0_i_1 
       (.I0(o_rdata[17]),
        .I1(\^grant_reg[2]_1 ),
        .I2(\o_out_x[1]_INST_0_0 [17]),
        .I3(p_1_in),
        .I4(p_2_in),
        .I5(\o_out_x[1]_INST_0_1 [17]),
        .O(\grant_reg[2]_19 ));
  LUT6 #(
    .INIT(64'hB8BBB888B888B888)) 
    \o_out_data[18]_INST_0_i_1 
       (.I0(o_rdata[18]),
        .I1(\^grant_reg[2]_1 ),
        .I2(\o_out_x[1]_INST_0_0 [18]),
        .I3(p_1_in),
        .I4(p_2_in),
        .I5(\o_out_x[1]_INST_0_1 [18]),
        .O(\grant_reg[2]_18 ));
  LUT6 #(
    .INIT(64'hB8BBB888B888B888)) 
    \o_out_data[19]_INST_0_i_1 
       (.I0(o_rdata[19]),
        .I1(\^grant_reg[2]_1 ),
        .I2(\o_out_x[1]_INST_0_0 [19]),
        .I3(p_1_in),
        .I4(p_2_in),
        .I5(\o_out_x[1]_INST_0_1 [19]),
        .O(\grant_reg[2]_17 ));
  LUT6 #(
    .INIT(64'hB8BBB888B888B888)) 
    \o_out_data[1]_INST_0_i_1 
       (.I0(o_rdata[1]),
        .I1(\^grant_reg[2]_1 ),
        .I2(\o_out_x[1]_INST_0_0 [1]),
        .I3(p_1_in),
        .I4(p_2_in),
        .I5(\o_out_x[1]_INST_0_1 [1]),
        .O(\grant_reg[2]_35 ));
  LUT6 #(
    .INIT(64'hB8BBB888B888B888)) 
    \o_out_data[20]_INST_0_i_1 
       (.I0(o_rdata[20]),
        .I1(\^grant_reg[2]_1 ),
        .I2(\o_out_x[1]_INST_0_0 [20]),
        .I3(p_1_in),
        .I4(p_2_in),
        .I5(\o_out_x[1]_INST_0_1 [20]),
        .O(\grant_reg[2]_16 ));
  LUT6 #(
    .INIT(64'hB8BBB888B888B888)) 
    \o_out_data[21]_INST_0_i_1 
       (.I0(o_rdata[21]),
        .I1(\^grant_reg[2]_1 ),
        .I2(\o_out_x[1]_INST_0_0 [21]),
        .I3(p_1_in),
        .I4(p_2_in),
        .I5(\o_out_x[1]_INST_0_1 [21]),
        .O(\grant_reg[2]_15 ));
  LUT6 #(
    .INIT(64'hB8BBB888B888B888)) 
    \o_out_data[22]_INST_0_i_1 
       (.I0(o_rdata[22]),
        .I1(\^grant_reg[2]_1 ),
        .I2(\o_out_x[1]_INST_0_0 [22]),
        .I3(p_1_in),
        .I4(p_2_in),
        .I5(\o_out_x[1]_INST_0_1 [22]),
        .O(\grant_reg[2]_14 ));
  LUT6 #(
    .INIT(64'hB8BBB888B888B888)) 
    \o_out_data[23]_INST_0_i_1 
       (.I0(o_rdata[23]),
        .I1(\^grant_reg[2]_1 ),
        .I2(\o_out_x[1]_INST_0_0 [23]),
        .I3(p_1_in),
        .I4(p_2_in),
        .I5(\o_out_x[1]_INST_0_1 [23]),
        .O(\grant_reg[2]_13 ));
  LUT6 #(
    .INIT(64'hB8BBB888B888B888)) 
    \o_out_data[24]_INST_0_i_1 
       (.I0(o_rdata[24]),
        .I1(\^grant_reg[2]_1 ),
        .I2(\o_out_x[1]_INST_0_0 [24]),
        .I3(p_1_in),
        .I4(p_2_in),
        .I5(\o_out_x[1]_INST_0_1 [24]),
        .O(\grant_reg[2]_12 ));
  LUT6 #(
    .INIT(64'hB8BBB888B888B888)) 
    \o_out_data[25]_INST_0_i_1 
       (.I0(o_rdata[25]),
        .I1(\^grant_reg[2]_1 ),
        .I2(\o_out_x[1]_INST_0_0 [25]),
        .I3(p_1_in),
        .I4(p_2_in),
        .I5(\o_out_x[1]_INST_0_1 [25]),
        .O(\grant_reg[2]_11 ));
  LUT6 #(
    .INIT(64'hB8BBB888B888B888)) 
    \o_out_data[26]_INST_0_i_1 
       (.I0(o_rdata[26]),
        .I1(\^grant_reg[2]_1 ),
        .I2(\o_out_x[1]_INST_0_0 [26]),
        .I3(p_1_in),
        .I4(p_2_in),
        .I5(\o_out_x[1]_INST_0_1 [26]),
        .O(\grant_reg[2]_10 ));
  LUT6 #(
    .INIT(64'hB8BBB888B888B888)) 
    \o_out_data[27]_INST_0_i_1 
       (.I0(o_rdata[27]),
        .I1(\^grant_reg[2]_1 ),
        .I2(\o_out_x[1]_INST_0_0 [27]),
        .I3(p_1_in),
        .I4(p_2_in),
        .I5(\o_out_x[1]_INST_0_1 [27]),
        .O(\grant_reg[2]_9 ));
  LUT6 #(
    .INIT(64'hB8BBB888B888B888)) 
    \o_out_data[28]_INST_0_i_1 
       (.I0(o_rdata[28]),
        .I1(\^grant_reg[2]_1 ),
        .I2(\o_out_x[1]_INST_0_0 [28]),
        .I3(p_1_in),
        .I4(p_2_in),
        .I5(\o_out_x[1]_INST_0_1 [28]),
        .O(\grant_reg[2]_8 ));
  LUT6 #(
    .INIT(64'hB8BBB888B888B888)) 
    \o_out_data[29]_INST_0_i_1 
       (.I0(o_rdata[29]),
        .I1(\^grant_reg[2]_1 ),
        .I2(\o_out_x[1]_INST_0_0 [29]),
        .I3(p_1_in),
        .I4(p_2_in),
        .I5(\o_out_x[1]_INST_0_1 [29]),
        .O(\grant_reg[2]_7 ));
  LUT6 #(
    .INIT(64'hB8BBB888B888B888)) 
    \o_out_data[2]_INST_0_i_1 
       (.I0(o_rdata[2]),
        .I1(\^grant_reg[2]_1 ),
        .I2(\o_out_x[1]_INST_0_0 [2]),
        .I3(p_1_in),
        .I4(p_2_in),
        .I5(\o_out_x[1]_INST_0_1 [2]),
        .O(\grant_reg[2]_34 ));
  LUT6 #(
    .INIT(64'hB8BBB888B888B888)) 
    \o_out_data[30]_INST_0_i_1 
       (.I0(o_rdata[30]),
        .I1(\^grant_reg[2]_1 ),
        .I2(\o_out_x[1]_INST_0_0 [30]),
        .I3(p_1_in),
        .I4(p_2_in),
        .I5(\o_out_x[1]_INST_0_1 [30]),
        .O(\grant_reg[2]_6 ));
  LUT3 #(
    .INIT(8'hB8)) 
    \o_out_data[31]_INST_0_i_1 
       (.I0(\fifo_tail_reg[4]_0 ),
        .I1(\grant_reg[2]_0 ),
        .I2(\o_out_data[31]_INST_0_i_5_n_37 ),
        .O(\o_out_data[31]_INST_0_i_5_0 ));
  LUT6 #(
    .INIT(64'hB8BBB888B888B888)) 
    \o_out_data[31]_INST_0_i_2 
       (.I0(o_rdata[31]),
        .I1(\^grant_reg[2]_1 ),
        .I2(\o_out_x[1]_INST_0_0 [31]),
        .I3(p_1_in),
        .I4(p_2_in),
        .I5(\o_out_x[1]_INST_0_1 [31]),
        .O(\grant_reg[2]_5 ));
  LUT2 #(
    .INIT(4'hE)) 
    \o_out_data[31]_INST_0_i_4 
       (.I0(\grant_reg[2]_2 ),
        .I1(\grant_reg[2]_3 ),
        .O(\grant_reg[2]_0 ));
  (* OPT_MODIFIED = "PROPCONST" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \o_out_data[31]_INST_0_i_5 
       (.I0(\grant_reg[0]_0 ),
        .I1(i_ack_INST_0_i_5_n_37),
        .O(\o_out_data[31]_INST_0_i_5_n_37 ));
  LUT2 #(
    .INIT(4'h2)) 
    \o_out_data[31]_INST_0_i_7 
       (.I0(\^grant_reg[2]_1 ),
        .I1(\fifo_tail_reg[4] ),
        .O(\grant_reg[2]_4 ));
  LUT2 #(
    .INIT(4'h2)) 
    \o_out_data[31]_INST_0_i_9 
       (.I0(p_1_in),
        .I1(\grant_reg[1]_2 ),
        .O(\grant_reg[1]_0 ));
  LUT6 #(
    .INIT(64'hB8BBB888B888B888)) 
    \o_out_data[3]_INST_0_i_1 
       (.I0(o_rdata[3]),
        .I1(\^grant_reg[2]_1 ),
        .I2(\o_out_x[1]_INST_0_0 [3]),
        .I3(p_1_in),
        .I4(p_2_in),
        .I5(\o_out_x[1]_INST_0_1 [3]),
        .O(\grant_reg[2]_33 ));
  LUT6 #(
    .INIT(64'hB8BBB888B888B888)) 
    \o_out_data[4]_INST_0_i_1 
       (.I0(o_rdata[4]),
        .I1(\^grant_reg[2]_1 ),
        .I2(\o_out_x[1]_INST_0_0 [4]),
        .I3(p_1_in),
        .I4(p_2_in),
        .I5(\o_out_x[1]_INST_0_1 [4]),
        .O(\grant_reg[2]_32 ));
  LUT6 #(
    .INIT(64'hB8BBB888B888B888)) 
    \o_out_data[5]_INST_0_i_1 
       (.I0(o_rdata[5]),
        .I1(\^grant_reg[2]_1 ),
        .I2(\o_out_x[1]_INST_0_0 [5]),
        .I3(p_1_in),
        .I4(p_2_in),
        .I5(\o_out_x[1]_INST_0_1 [5]),
        .O(\grant_reg[2]_31 ));
  LUT6 #(
    .INIT(64'hB8BBB888B888B888)) 
    \o_out_data[6]_INST_0_i_1 
       (.I0(o_rdata[6]),
        .I1(\^grant_reg[2]_1 ),
        .I2(\o_out_x[1]_INST_0_0 [6]),
        .I3(p_1_in),
        .I4(p_2_in),
        .I5(\o_out_x[1]_INST_0_1 [6]),
        .O(\grant_reg[2]_30 ));
  LUT6 #(
    .INIT(64'hB8BBB888B888B888)) 
    \o_out_data[7]_INST_0_i_1 
       (.I0(o_rdata[7]),
        .I1(\^grant_reg[2]_1 ),
        .I2(\o_out_x[1]_INST_0_0 [7]),
        .I3(p_1_in),
        .I4(p_2_in),
        .I5(\o_out_x[1]_INST_0_1 [7]),
        .O(\grant_reg[2]_29 ));
  LUT6 #(
    .INIT(64'hB8BBB888B888B888)) 
    \o_out_data[8]_INST_0_i_1 
       (.I0(o_rdata[8]),
        .I1(\^grant_reg[2]_1 ),
        .I2(\o_out_x[1]_INST_0_0 [8]),
        .I3(p_1_in),
        .I4(p_2_in),
        .I5(\o_out_x[1]_INST_0_1 [8]),
        .O(\grant_reg[2]_28 ));
  LUT6 #(
    .INIT(64'hB8BBB888B888B888)) 
    \o_out_data[9]_INST_0_i_1 
       (.I0(o_rdata[9]),
        .I1(\^grant_reg[2]_1 ),
        .I2(\o_out_x[1]_INST_0_0 [9]),
        .I3(p_1_in),
        .I4(p_2_in),
        .I5(\o_out_x[1]_INST_0_1 [9]),
        .O(\grant_reg[2]_27 ));
  LUT4 #(
    .INIT(16'h8F80)) 
    \o_out_x[0]_INST_0 
       (.I0(i_x[0]),
        .I1(\i_x_r_reg[0] ),
        .I2(\o_out_data[31]_INST_0_i_5_0 ),
        .I3(\o_out_x[0]_INST_0_i_1_n_37 ),
        .O(\to_south_rx\.packet[routeinfo][addr] [0]));
  LUT6 #(
    .INIT(64'hB8BBB888B888B888)) 
    \o_out_x[0]_INST_0_i_1 
       (.I0(o_rdata[34]),
        .I1(\^grant_reg[2]_1 ),
        .I2(\o_out_x[1]_INST_0_0 [34]),
        .I3(p_1_in),
        .I4(p_2_in),
        .I5(\o_out_x[1]_INST_0_1 [34]),
        .O(\o_out_x[0]_INST_0_i_1_n_37 ));
  LUT4 #(
    .INIT(16'h8F80)) 
    \o_out_x[1]_INST_0 
       (.I0(i_x[1]),
        .I1(\i_x_r_reg[0] ),
        .I2(\o_out_data[31]_INST_0_i_5_0 ),
        .I3(\o_out_x[1]_INST_0_i_1_n_37 ),
        .O(\to_south_rx\.packet[routeinfo][addr] [1]));
  LUT6 #(
    .INIT(64'hB8BBB888B888B888)) 
    \o_out_x[1]_INST_0_i_1 
       (.I0(o_rdata[35]),
        .I1(\^grant_reg[2]_1 ),
        .I2(\o_out_x[1]_INST_0_0 [35]),
        .I3(p_1_in),
        .I4(p_2_in),
        .I5(\o_out_x[1]_INST_0_1 [35]),
        .O(\o_out_x[1]_INST_0_i_1_n_37 ));
  LUT6 #(
    .INIT(64'hB8BBB888B888B888)) 
    \o_out_y[0]_INST_0_i_1 
       (.I0(o_rdata[32]),
        .I1(\^grant_reg[2]_1 ),
        .I2(\o_out_x[1]_INST_0_0 [32]),
        .I3(p_1_in),
        .I4(p_2_in),
        .I5(\o_out_x[1]_INST_0_1 [32]),
        .O(\grant_reg[2]_3 ));
  LUT6 #(
    .INIT(64'hB8BBB888B888B888)) 
    \o_out_y[1]_INST_0_i_1 
       (.I0(o_rdata[33]),
        .I1(\^grant_reg[2]_1 ),
        .I2(\o_out_x[1]_INST_0_0 [33]),
        .I3(p_1_in),
        .I4(p_2_in),
        .I5(\o_out_x[1]_INST_0_1 [33]),
        .O(\grant_reg[2]_2 ));
  (* OPT_MODIFIED = "RETARGET" *) 
  LUT6 #(
    .INIT(64'hABFFABABABABABAB)) 
    o_v_INST_0_i_1
       (.I0(out_v),
        .I1(\grant_reg[2]_0 ),
        .I2(\o_out_data[31]_INST_0_i_5_n_37 ),
        .I3(o_v_INST_0_i_3_n_37),
        .I4(\i_x_r_reg[0] ),
        .I5(\o_out_data[31]_INST_0_i_5_0 ),
        .O(o_v));
  (* OPT_MODIFIED = "PROPCONST" *) 
  LUT3 #(
    .INIT(8'hF8)) 
    o_v_INST_0_i_3
       (.I0(i_vc[0]),
        .I1(i_b[0]),
        .I2(i_ack_INST_0_i_4_n_37),
        .O(o_v_INST_0_i_3_n_37));
  (* OPT_MODIFIED = "RETARGET" *) 
  LUT6 #(
    .INIT(64'h2F22FFFF2F222F22)) 
    \to_south_rx\.vc_target[0]_INST_0_i_1 
       (.I0(\from_west_tx\.vc_credit_gnt[1]_INST_0_i_7 ),
        .I1(\fifo_head_reg[0]_2 ),
        .I2(\fifo_head_reg[0]_0 ),
        .I3(\grant_reg[0]_0 ),
        .I4(i_ack_INST_0_i_3_n_37),
        .I5(i_vc[0]),
        .O(\i_vc_r_reg[0]_0 ));
  LUT2 #(
    .INIT(4'h2)) 
    \to_south_rx\.vc_target[0]_INST_0_i_3 
       (.I0(p_2_in),
        .I1(o_empty),
        .O(\grant_reg[0]_0 ));
  (* OPT_MODIFIED = "RETARGET" *) 
  LUT6 #(
    .INIT(64'hABAAFFFFABAAABAA)) 
    \to_south_rx\.vc_target[1]_INST_0_i_1 
       (.I0(\fifo_head_reg[0]_1 ),
        .I1(\fifo_head_reg[0]_0 ),
        .I2(\grant_reg[1]_2 ),
        .I3(p_1_in),
        .I4(i_ack_INST_0_i_3_n_37),
        .I5(i_vc[1]),
        .O(o_empty_reg_4));
  (* OPT_MODIFIED = "RETARGET" *) 
  LUT6 #(
    .INIT(64'hABAAFFFFABAAABAA)) 
    \to_south_rx\.vc_target[2]_INST_0_i_1 
       (.I0(\fifo_head_reg[0] ),
        .I1(\fifo_head_reg[0]_0 ),
        .I2(\fifo_tail_reg[4] ),
        .I3(\^grant_reg[2]_1 ),
        .I4(i_ack_INST_0_i_3_n_37),
        .I5(i_vc[2]),
        .O(E));
endmodule

(* ORIG_REF_NAME = "token_bucket" *) 
module token_bucket_29
   (D,
    \number_tokens_reg[1]_0 ,
    consume,
    inc_token00_in,
    out,
    waiting_for_ack_reg,
    \i_y_r_reg[1] ,
    rst,
    clk);
  output [1:0]D;
  output [1:0]\number_tokens_reg[1]_0 ;
  output consume;
  output inc_token00_in;
  input out;
  input waiting_for_ack_reg;
  input [2:0]\i_y_r_reg[1] ;
  input rst;
  input clk;

  wire [1:0]D;
  wire clk;
  wire consume;
  wire [2:0]\i_y_r_reg[1] ;
  wire \^inc_token00_in ;
  wire [1:0]number_tokens;
  wire \number_tokens[0]_i_1_n_37 ;
  wire \number_tokens[1]_i_1_n_37 ;
  wire [1:0]\number_tokens_reg[1]_0 ;
  wire out;
  wire \rate_counter[0]_i_1_n_37 ;
  wire \rate_counter[1]_i_1_n_37 ;
  wire \rate_counter[2]_i_1_n_37 ;
  wire \rate_counter[3]_i_1_n_37 ;
  wire \rate_counter[4]_i_1_n_37 ;
  wire rst;
  wire waiting_for_ack_reg;
  wire [4:0]\ys[3].xs[3].i_client/regulator/rate_counter_reg ;

  (* SOFT_HLUTNM = "soft_lutpair1020" *) 
  LUT5 #(
    .INIT(32'h444FBBB0)) 
    \i_vc_r[0]_i_1 
       (.I0(out),
        .I1(waiting_for_ack_reg),
        .I2(number_tokens[0]),
        .I3(number_tokens[1]),
        .I4(\i_y_r_reg[1] [0]),
        .O(D[0]));
  (* SOFT_HLUTNM = "soft_lutpair1020" *) 
  LUT5 #(
    .INIT(32'hEFEFEFAA)) 
    \i_vc_r[2]_i_1 
       (.I0(\i_y_r_reg[1] [0]),
        .I1(out),
        .I2(waiting_for_ack_reg),
        .I3(number_tokens[0]),
        .I4(number_tokens[1]),
        .O(D[1]));
  (* SOFT_HLUTNM = "soft_lutpair1021" *) 
  LUT5 #(
    .INIT(32'h656565AA)) 
    \i_y_r[0]_i_1 
       (.I0(\i_y_r_reg[1] [1]),
        .I1(out),
        .I2(waiting_for_ack_reg),
        .I3(number_tokens[0]),
        .I4(number_tokens[1]),
        .O(\number_tokens_reg[1]_0 [0]));
  LUT6 #(
    .INIT(64'h5757FF57A8A800A8)) 
    \i_y_r[1]_i_1 
       (.I0(\i_y_r_reg[1] [1]),
        .I1(number_tokens[1]),
        .I2(number_tokens[0]),
        .I3(waiting_for_ack_reg),
        .I4(out),
        .I5(\i_y_r_reg[1] [2]),
        .O(\number_tokens_reg[1]_0 [1]));
  (* SOFT_HLUTNM = "soft_lutpair1022" *) 
  LUT5 #(
    .INIT(32'hFD2F22D0)) 
    \number_tokens[0]_i_1 
       (.I0(waiting_for_ack_reg),
        .I1(out),
        .I2(number_tokens[1]),
        .I3(number_tokens[0]),
        .I4(\^inc_token00_in ),
        .O(\number_tokens[0]_i_1_n_37 ));
  (* SOFT_HLUTNM = "soft_lutpair1022" *) 
  LUT5 #(
    .INIT(32'hF2F0F020)) 
    \number_tokens[1]_i_1 
       (.I0(waiting_for_ack_reg),
        .I1(out),
        .I2(number_tokens[1]),
        .I3(number_tokens[0]),
        .I4(\^inc_token00_in ),
        .O(\number_tokens[1]_i_1_n_37 ));
  LUT5 #(
    .INIT(32'h00002000)) 
    \number_tokens[1]_i_2 
       (.I0(\ys[3].xs[3].i_client/regulator/rate_counter_reg [4]),
        .I1(\ys[3].xs[3].i_client/regulator/rate_counter_reg [3]),
        .I2(\ys[3].xs[3].i_client/regulator/rate_counter_reg [1]),
        .I3(\ys[3].xs[3].i_client/regulator/rate_counter_reg [0]),
        .I4(\ys[3].xs[3].i_client/regulator/rate_counter_reg [2]),
        .O(\^inc_token00_in ));
  FDSE #(
    .INIT(1'b1)) 
    \number_tokens_reg[0] 
       (.C(clk),
        .CE(1'b1),
        .D(\number_tokens[0]_i_1_n_37 ),
        .Q(number_tokens[0]),
        .S(rst));
  FDSE #(
    .INIT(1'b1)) 
    \number_tokens_reg[1] 
       (.C(clk),
        .CE(1'b1),
        .D(\number_tokens[1]_i_1_n_37 ),
        .Q(number_tokens[1]),
        .S(rst));
  (* SOFT_HLUTNM = "soft_lutpair1025" *) 
  LUT1 #(
    .INIT(2'h1)) 
    \rate_counter[0]_i_1 
       (.I0(\ys[3].xs[3].i_client/regulator/rate_counter_reg [0]),
        .O(\rate_counter[0]_i_1_n_37 ));
  (* SOFT_HLUTNM = "soft_lutpair1025" *) 
  LUT2 #(
    .INIT(4'h6)) 
    \rate_counter[1]_i_1 
       (.I0(\ys[3].xs[3].i_client/regulator/rate_counter_reg [0]),
        .I1(\ys[3].xs[3].i_client/regulator/rate_counter_reg [1]),
        .O(\rate_counter[1]_i_1_n_37 ));
  (* SOFT_HLUTNM = "soft_lutpair1024" *) 
  LUT3 #(
    .INIT(8'h78)) 
    \rate_counter[2]_i_1 
       (.I0(\ys[3].xs[3].i_client/regulator/rate_counter_reg [0]),
        .I1(\ys[3].xs[3].i_client/regulator/rate_counter_reg [1]),
        .I2(\ys[3].xs[3].i_client/regulator/rate_counter_reg [2]),
        .O(\rate_counter[2]_i_1_n_37 ));
  (* SOFT_HLUTNM = "soft_lutpair1024" *) 
  LUT4 #(
    .INIT(16'h7F80)) 
    \rate_counter[3]_i_1 
       (.I0(\ys[3].xs[3].i_client/regulator/rate_counter_reg [1]),
        .I1(\ys[3].xs[3].i_client/regulator/rate_counter_reg [0]),
        .I2(\ys[3].xs[3].i_client/regulator/rate_counter_reg [2]),
        .I3(\ys[3].xs[3].i_client/regulator/rate_counter_reg [3]),
        .O(\rate_counter[3]_i_1_n_37 ));
  LUT5 #(
    .INIT(32'h7FFF8000)) 
    \rate_counter[4]_i_1 
       (.I0(\ys[3].xs[3].i_client/regulator/rate_counter_reg [2]),
        .I1(\ys[3].xs[3].i_client/regulator/rate_counter_reg [0]),
        .I2(\ys[3].xs[3].i_client/regulator/rate_counter_reg [1]),
        .I3(\ys[3].xs[3].i_client/regulator/rate_counter_reg [3]),
        .I4(\ys[3].xs[3].i_client/regulator/rate_counter_reg [4]),
        .O(\rate_counter[4]_i_1_n_37 ));
  FDRE #(
    .INIT(1'b0)) 
    \rate_counter_reg[0] 
       (.C(clk),
        .CE(1'b1),
        .D(\rate_counter[0]_i_1_n_37 ),
        .Q(\ys[3].xs[3].i_client/regulator/rate_counter_reg [0]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \rate_counter_reg[1] 
       (.C(clk),
        .CE(1'b1),
        .D(\rate_counter[1]_i_1_n_37 ),
        .Q(\ys[3].xs[3].i_client/regulator/rate_counter_reg [1]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \rate_counter_reg[2] 
       (.C(clk),
        .CE(1'b1),
        .D(\rate_counter[2]_i_1_n_37 ),
        .Q(\ys[3].xs[3].i_client/regulator/rate_counter_reg [2]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \rate_counter_reg[3] 
       (.C(clk),
        .CE(1'b1),
        .D(\rate_counter[3]_i_1_n_37 ),
        .Q(\ys[3].xs[3].i_client/regulator/rate_counter_reg [3]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \rate_counter_reg[4] 
       (.C(clk),
        .CE(1'b1),
        .D(\rate_counter[4]_i_1_n_37 ),
        .Q(\ys[3].xs[3].i_client/regulator/rate_counter_reg [4]),
        .R(rst));
  (* SOFT_HLUTNM = "soft_lutpair1021" *) 
  LUT4 #(
    .INIT(16'hEE0E)) 
    waiting_for_ack_i_1
       (.I0(number_tokens[1]),
        .I1(number_tokens[0]),
        .I2(waiting_for_ack_reg),
        .I3(out),
        .O(consume));
endmodule

(* D_W = "32" *) (* ECO_CHECKSUM = "44c35d7c" *) (* N_PACKETS = "128" *) 
(* RATE = "20" *) (* SIGMA = "3" *) (* VC_W = "3" *) 
(* X_MAX = "4" *) (* X_W = "2" *) (* Y_MAX = "4" *) 
(* Y_W = "2" *) 
(* NotValidForBitStream *)
(* \DesignAttr:ENABLE_NOC_NETLIST_VIEW  *) 
(* \DesignAttr:ENABLE_AIE_NETLIST_VIEW  *) 
module torus_credit
   (clk,
    rst,
    out_v,
    out,
    done);
  input clk;
  input rst;
  output out_v;
  output [31:0]out;
  output done;

  wire ZERO;
  (* RTL_KEEP = "true" *) wire [2:0]\client_b[0][0] ;
  wire clk;
  (* RTL_KEEP = "true" *) wire [36:0]\i[0][0] ;
  (* RTL_KEEP = "true" *) wire \i_ack[0][0] ;
  (* RTL_KEEP = "true" *) wire [2:0]\i_vc[0][0] ;
  (* RTL_KEEP = "true" *) wire [36:0]\o_out[0][0] ;
  (* RTL_KEEP = "true" *) wire \o_v[0][0] ;
  wire rst;
  wire [31:0]\ys[0].xs[0].conn_if_n\.packet[payload][data] ;
  wire [3:0]\ys[0].xs[0].conn_if_n\.packet[routeinfo][addr] ;
  wire [2:0]\ys[0].xs[0].conn_if_n\.vc_target ;
  wire [31:0]\ys[0].xs[0].conn_if_w\.packet[payload][data] ;
  wire [3:0]\ys[0].xs[0].conn_if_w\.packet[routeinfo][addr] ;
  wire [2:0]\ys[0].xs[0].conn_if_w\.vc_target ;
  wire \NLW_ys[0].xs[0].i_client_inc_token00_in_UNCONNECTED ;
  wire \NLW_ys[0].xs[0].i_torus_switch_done_UNCONNECTED ;
  wire \NLW_ys[0].xs[0].i_torus_switch_from_north_tx\.clk_UNCONNECTED ;
  wire \NLW_ys[0].xs[0].i_torus_switch_from_north_tx\.rst_UNCONNECTED ;
  wire \NLW_ys[0].xs[0].i_torus_switch_from_west_tx\.clk_UNCONNECTED ;
  wire \NLW_ys[0].xs[0].i_torus_switch_from_west_tx\.rst_UNCONNECTED ;
  wire \NLW_ys[0].xs[0].i_torus_switch_i_v_UNCONNECTED ;
  wire \NLW_ys[0].xs[0].i_torus_switch_to_east_rx\.clk_UNCONNECTED ;
  wire \NLW_ys[0].xs[0].i_torus_switch_to_east_rx\.rst_UNCONNECTED ;
  wire \NLW_ys[0].xs[0].i_torus_switch_to_south_rx\.clk_UNCONNECTED ;
  wire \NLW_ys[0].xs[0].i_torus_switch_to_south_rx\.rst_UNCONNECTED ;
  wire [2:0]\NLW_ys[0].xs[0].i_torus_switch_from_north_tx\.vc_credit_gnt_UNCONNECTED ;
  wire [2:0]\NLW_ys[0].xs[0].i_torus_switch_from_west_tx\.vc_credit_gnt_UNCONNECTED ;
  wire [2:1]\NLW_ys[0].xs[0].i_torus_switch_i_b_UNCONNECTED ;
  wire [31:0]\NLW_ys[0].xs[0].i_torus_switch_to_east_rx\.packet[payload][data]_UNCONNECTED ;
  wire [3:0]\NLW_ys[0].xs[0].i_torus_switch_to_east_rx\.packet[routeinfo][addr]_UNCONNECTED ;
  wire [2:0]\NLW_ys[0].xs[0].i_torus_switch_to_east_rx\.vc_credit_gnt_UNCONNECTED ;
  wire [2:0]\NLW_ys[0].xs[0].i_torus_switch_to_east_rx\.vc_target_UNCONNECTED ;
  wire [31:0]\NLW_ys[0].xs[0].i_torus_switch_to_south_rx\.packet[payload][data]_UNCONNECTED ;
  wire [3:0]\NLW_ys[0].xs[0].i_torus_switch_to_south_rx\.packet[routeinfo][addr]_UNCONNECTED ;
  wire [2:0]\NLW_ys[0].xs[0].i_torus_switch_to_south_rx\.vc_credit_gnt_UNCONNECTED ;
  wire [2:0]\NLW_ys[0].xs[0].i_torus_switch_to_south_rx\.vc_target_UNCONNECTED ;

initial begin
 $sdf_annotate("fpga-post-par.torus_credit.32.3.2.2.sdf",,,,"tool_control");
end
  assign done = ZERO;
  assign out[31:0] = \o_out[0][0] [31:0];
  assign out_v = \o_v[0][0] ;
  (* OPT_MODIFIED = "PROPCONST" *) 
  GND GND_1
       (.G(ZERO));
  (* KEEP_HIERARCHY = "true" *) 
  low_swing_rx__71 \ys[0].xs[0].conns_addr[0].n_low_swing_rx 
       (.i(1'b0),
        .o(\ys[0].xs[0].conn_if_n\.packet[routeinfo][addr] [0]));
  (* KEEP_HIERARCHY = "true" *) 
  low_swing_rx__72 \ys[0].xs[0].conns_addr[0].w_low_swing_rx 
       (.i(1'b0),
        .o(\ys[0].xs[0].conn_if_w\.packet[routeinfo][addr] [0]));
  (* KEEP_HIERARCHY = "true" *) 
  low_swing_rx__73 \ys[0].xs[0].conns_addr[1].n_low_swing_rx 
       (.i(1'b0),
        .o(\ys[0].xs[0].conn_if_n\.packet[routeinfo][addr] [1]));
  (* KEEP_HIERARCHY = "true" *) 
  low_swing_rx__74 \ys[0].xs[0].conns_addr[1].w_low_swing_rx 
       (.i(1'b0),
        .o(\ys[0].xs[0].conn_if_w\.packet[routeinfo][addr] [1]));
  (* KEEP_HIERARCHY = "true" *) 
  low_swing_rx__75 \ys[0].xs[0].conns_addr[2].n_low_swing_rx 
       (.i(1'b0),
        .o(\ys[0].xs[0].conn_if_n\.packet[routeinfo][addr] [2]));
  (* KEEP_HIERARCHY = "true" *) 
  low_swing_rx__76 \ys[0].xs[0].conns_addr[2].w_low_swing_rx 
       (.i(1'b0),
        .o(\ys[0].xs[0].conn_if_w\.packet[routeinfo][addr] [2]));
  (* KEEP_HIERARCHY = "true" *) 
  low_swing_rx__77 \ys[0].xs[0].conns_addr[3].n_low_swing_rx 
       (.i(1'b0),
        .o(\ys[0].xs[0].conn_if_n\.packet[routeinfo][addr] [3]));
  (* KEEP_HIERARCHY = "true" *) 
  low_swing_rx__78 \ys[0].xs[0].conns_addr[3].w_low_swing_rx 
       (.i(1'b0),
        .o(\ys[0].xs[0].conn_if_w\.packet[routeinfo][addr] [3]));
  (* KEEP_HIERARCHY = "true" *) 
  low_swing_rx__7 \ys[0].xs[0].conns_data[0].n_low_swing_rx 
       (.i(1'b0),
        .o(\ys[0].xs[0].conn_if_n\.packet[payload][data] [0]));
  (* KEEP_HIERARCHY = "true" *) 
  low_swing_rx__8 \ys[0].xs[0].conns_data[0].w_low_swing_rx 
       (.i(1'b0),
        .o(\ys[0].xs[0].conn_if_w\.packet[payload][data] [0]));
  (* KEEP_HIERARCHY = "true" *) 
  low_swing_rx__27 \ys[0].xs[0].conns_data[10].n_low_swing_rx 
       (.i(1'b0),
        .o(\ys[0].xs[0].conn_if_n\.packet[payload][data] [10]));
  (* KEEP_HIERARCHY = "true" *) 
  low_swing_rx__28 \ys[0].xs[0].conns_data[10].w_low_swing_rx 
       (.i(1'b0),
        .o(\ys[0].xs[0].conn_if_w\.packet[payload][data] [10]));
  (* KEEP_HIERARCHY = "true" *) 
  low_swing_rx__29 \ys[0].xs[0].conns_data[11].n_low_swing_rx 
       (.i(1'b0),
        .o(\ys[0].xs[0].conn_if_n\.packet[payload][data] [11]));
  (* KEEP_HIERARCHY = "true" *) 
  low_swing_rx__30 \ys[0].xs[0].conns_data[11].w_low_swing_rx 
       (.i(1'b0),
        .o(\ys[0].xs[0].conn_if_w\.packet[payload][data] [11]));
  (* KEEP_HIERARCHY = "true" *) 
  low_swing_rx__31 \ys[0].xs[0].conns_data[12].n_low_swing_rx 
       (.i(1'b0),
        .o(\ys[0].xs[0].conn_if_n\.packet[payload][data] [12]));
  (* KEEP_HIERARCHY = "true" *) 
  low_swing_rx__32 \ys[0].xs[0].conns_data[12].w_low_swing_rx 
       (.i(1'b0),
        .o(\ys[0].xs[0].conn_if_w\.packet[payload][data] [12]));
  (* KEEP_HIERARCHY = "true" *) 
  low_swing_rx__33 \ys[0].xs[0].conns_data[13].n_low_swing_rx 
       (.i(1'b0),
        .o(\ys[0].xs[0].conn_if_n\.packet[payload][data] [13]));
  (* KEEP_HIERARCHY = "true" *) 
  low_swing_rx__34 \ys[0].xs[0].conns_data[13].w_low_swing_rx 
       (.i(1'b0),
        .o(\ys[0].xs[0].conn_if_w\.packet[payload][data] [13]));
  (* KEEP_HIERARCHY = "true" *) 
  low_swing_rx__35 \ys[0].xs[0].conns_data[14].n_low_swing_rx 
       (.i(1'b0),
        .o(\ys[0].xs[0].conn_if_n\.packet[payload][data] [14]));
  (* KEEP_HIERARCHY = "true" *) 
  low_swing_rx__36 \ys[0].xs[0].conns_data[14].w_low_swing_rx 
       (.i(1'b0),
        .o(\ys[0].xs[0].conn_if_w\.packet[payload][data] [14]));
  (* KEEP_HIERARCHY = "true" *) 
  low_swing_rx__37 \ys[0].xs[0].conns_data[15].n_low_swing_rx 
       (.i(1'b0),
        .o(\ys[0].xs[0].conn_if_n\.packet[payload][data] [15]));
  (* KEEP_HIERARCHY = "true" *) 
  low_swing_rx__38 \ys[0].xs[0].conns_data[15].w_low_swing_rx 
       (.i(1'b0),
        .o(\ys[0].xs[0].conn_if_w\.packet[payload][data] [15]));
  (* KEEP_HIERARCHY = "true" *) 
  low_swing_rx__39 \ys[0].xs[0].conns_data[16].n_low_swing_rx 
       (.i(1'b0),
        .o(\ys[0].xs[0].conn_if_n\.packet[payload][data] [16]));
  (* KEEP_HIERARCHY = "true" *) 
  low_swing_rx__40 \ys[0].xs[0].conns_data[16].w_low_swing_rx 
       (.i(1'b0),
        .o(\ys[0].xs[0].conn_if_w\.packet[payload][data] [16]));
  (* KEEP_HIERARCHY = "true" *) 
  low_swing_rx__41 \ys[0].xs[0].conns_data[17].n_low_swing_rx 
       (.i(1'b0),
        .o(\ys[0].xs[0].conn_if_n\.packet[payload][data] [17]));
  (* KEEP_HIERARCHY = "true" *) 
  low_swing_rx__42 \ys[0].xs[0].conns_data[17].w_low_swing_rx 
       (.i(1'b0),
        .o(\ys[0].xs[0].conn_if_w\.packet[payload][data] [17]));
  (* KEEP_HIERARCHY = "true" *) 
  low_swing_rx__43 \ys[0].xs[0].conns_data[18].n_low_swing_rx 
       (.i(1'b0),
        .o(\ys[0].xs[0].conn_if_n\.packet[payload][data] [18]));
  (* KEEP_HIERARCHY = "true" *) 
  low_swing_rx__44 \ys[0].xs[0].conns_data[18].w_low_swing_rx 
       (.i(1'b0),
        .o(\ys[0].xs[0].conn_if_w\.packet[payload][data] [18]));
  (* KEEP_HIERARCHY = "true" *) 
  low_swing_rx__45 \ys[0].xs[0].conns_data[19].n_low_swing_rx 
       (.i(1'b0),
        .o(\ys[0].xs[0].conn_if_n\.packet[payload][data] [19]));
  (* KEEP_HIERARCHY = "true" *) 
  low_swing_rx__46 \ys[0].xs[0].conns_data[19].w_low_swing_rx 
       (.i(1'b0),
        .o(\ys[0].xs[0].conn_if_w\.packet[payload][data] [19]));
  (* KEEP_HIERARCHY = "true" *) 
  low_swing_rx__9 \ys[0].xs[0].conns_data[1].n_low_swing_rx 
       (.i(1'b0),
        .o(\ys[0].xs[0].conn_if_n\.packet[payload][data] [1]));
  (* KEEP_HIERARCHY = "true" *) 
  low_swing_rx__10 \ys[0].xs[0].conns_data[1].w_low_swing_rx 
       (.i(1'b0),
        .o(\ys[0].xs[0].conn_if_w\.packet[payload][data] [1]));
  (* KEEP_HIERARCHY = "true" *) 
  low_swing_rx__47 \ys[0].xs[0].conns_data[20].n_low_swing_rx 
       (.i(1'b0),
        .o(\ys[0].xs[0].conn_if_n\.packet[payload][data] [20]));
  (* KEEP_HIERARCHY = "true" *) 
  low_swing_rx__48 \ys[0].xs[0].conns_data[20].w_low_swing_rx 
       (.i(1'b0),
        .o(\ys[0].xs[0].conn_if_w\.packet[payload][data] [20]));
  (* KEEP_HIERARCHY = "true" *) 
  low_swing_rx__49 \ys[0].xs[0].conns_data[21].n_low_swing_rx 
       (.i(1'b0),
        .o(\ys[0].xs[0].conn_if_n\.packet[payload][data] [21]));
  (* KEEP_HIERARCHY = "true" *) 
  low_swing_rx__50 \ys[0].xs[0].conns_data[21].w_low_swing_rx 
       (.i(1'b0),
        .o(\ys[0].xs[0].conn_if_w\.packet[payload][data] [21]));
  (* KEEP_HIERARCHY = "true" *) 
  low_swing_rx__51 \ys[0].xs[0].conns_data[22].n_low_swing_rx 
       (.i(1'b0),
        .o(\ys[0].xs[0].conn_if_n\.packet[payload][data] [22]));
  (* KEEP_HIERARCHY = "true" *) 
  low_swing_rx__52 \ys[0].xs[0].conns_data[22].w_low_swing_rx 
       (.i(1'b0),
        .o(\ys[0].xs[0].conn_if_w\.packet[payload][data] [22]));
  (* KEEP_HIERARCHY = "true" *) 
  low_swing_rx__53 \ys[0].xs[0].conns_data[23].n_low_swing_rx 
       (.i(1'b0),
        .o(\ys[0].xs[0].conn_if_n\.packet[payload][data] [23]));
  (* KEEP_HIERARCHY = "true" *) 
  low_swing_rx__54 \ys[0].xs[0].conns_data[23].w_low_swing_rx 
       (.i(1'b0),
        .o(\ys[0].xs[0].conn_if_w\.packet[payload][data] [23]));
  (* KEEP_HIERARCHY = "true" *) 
  low_swing_rx__55 \ys[0].xs[0].conns_data[24].n_low_swing_rx 
       (.i(1'b0),
        .o(\ys[0].xs[0].conn_if_n\.packet[payload][data] [24]));
  (* KEEP_HIERARCHY = "true" *) 
  low_swing_rx__56 \ys[0].xs[0].conns_data[24].w_low_swing_rx 
       (.i(1'b0),
        .o(\ys[0].xs[0].conn_if_w\.packet[payload][data] [24]));
  (* KEEP_HIERARCHY = "true" *) 
  low_swing_rx__57 \ys[0].xs[0].conns_data[25].n_low_swing_rx 
       (.i(1'b0),
        .o(\ys[0].xs[0].conn_if_n\.packet[payload][data] [25]));
  (* KEEP_HIERARCHY = "true" *) 
  low_swing_rx__58 \ys[0].xs[0].conns_data[25].w_low_swing_rx 
       (.i(1'b0),
        .o(\ys[0].xs[0].conn_if_w\.packet[payload][data] [25]));
  (* KEEP_HIERARCHY = "true" *) 
  low_swing_rx__59 \ys[0].xs[0].conns_data[26].n_low_swing_rx 
       (.i(1'b0),
        .o(\ys[0].xs[0].conn_if_n\.packet[payload][data] [26]));
  (* KEEP_HIERARCHY = "true" *) 
  low_swing_rx__60 \ys[0].xs[0].conns_data[26].w_low_swing_rx 
       (.i(1'b0),
        .o(\ys[0].xs[0].conn_if_w\.packet[payload][data] [26]));
  (* KEEP_HIERARCHY = "true" *) 
  low_swing_rx__61 \ys[0].xs[0].conns_data[27].n_low_swing_rx 
       (.i(1'b0),
        .o(\ys[0].xs[0].conn_if_n\.packet[payload][data] [27]));
  (* KEEP_HIERARCHY = "true" *) 
  low_swing_rx__62 \ys[0].xs[0].conns_data[27].w_low_swing_rx 
       (.i(1'b0),
        .o(\ys[0].xs[0].conn_if_w\.packet[payload][data] [27]));
  (* KEEP_HIERARCHY = "true" *) 
  low_swing_rx__63 \ys[0].xs[0].conns_data[28].n_low_swing_rx 
       (.i(1'b0),
        .o(\ys[0].xs[0].conn_if_n\.packet[payload][data] [28]));
  (* KEEP_HIERARCHY = "true" *) 
  low_swing_rx__64 \ys[0].xs[0].conns_data[28].w_low_swing_rx 
       (.i(1'b0),
        .o(\ys[0].xs[0].conn_if_w\.packet[payload][data] [28]));
  (* KEEP_HIERARCHY = "true" *) 
  low_swing_rx__65 \ys[0].xs[0].conns_data[29].n_low_swing_rx 
       (.i(1'b0),
        .o(\ys[0].xs[0].conn_if_n\.packet[payload][data] [29]));
  (* KEEP_HIERARCHY = "true" *) 
  low_swing_rx__66 \ys[0].xs[0].conns_data[29].w_low_swing_rx 
       (.i(1'b0),
        .o(\ys[0].xs[0].conn_if_w\.packet[payload][data] [29]));
  (* KEEP_HIERARCHY = "true" *) 
  low_swing_rx__11 \ys[0].xs[0].conns_data[2].n_low_swing_rx 
       (.i(1'b0),
        .o(\ys[0].xs[0].conn_if_n\.packet[payload][data] [2]));
  (* KEEP_HIERARCHY = "true" *) 
  low_swing_rx__12 \ys[0].xs[0].conns_data[2].w_low_swing_rx 
       (.i(1'b0),
        .o(\ys[0].xs[0].conn_if_w\.packet[payload][data] [2]));
  (* KEEP_HIERARCHY = "true" *) 
  low_swing_rx__67 \ys[0].xs[0].conns_data[30].n_low_swing_rx 
       (.i(1'b0),
        .o(\ys[0].xs[0].conn_if_n\.packet[payload][data] [30]));
  (* KEEP_HIERARCHY = "true" *) 
  low_swing_rx__68 \ys[0].xs[0].conns_data[30].w_low_swing_rx 
       (.i(1'b0),
        .o(\ys[0].xs[0].conn_if_w\.packet[payload][data] [30]));
  (* KEEP_HIERARCHY = "true" *) 
  low_swing_rx__69 \ys[0].xs[0].conns_data[31].n_low_swing_rx 
       (.i(1'b0),
        .o(\ys[0].xs[0].conn_if_n\.packet[payload][data] [31]));
  (* KEEP_HIERARCHY = "true" *) 
  low_swing_rx__70 \ys[0].xs[0].conns_data[31].w_low_swing_rx 
       (.i(1'b0),
        .o(\ys[0].xs[0].conn_if_w\.packet[payload][data] [31]));
  (* KEEP_HIERARCHY = "true" *) 
  low_swing_rx__13 \ys[0].xs[0].conns_data[3].n_low_swing_rx 
       (.i(1'b0),
        .o(\ys[0].xs[0].conn_if_n\.packet[payload][data] [3]));
  (* KEEP_HIERARCHY = "true" *) 
  low_swing_rx__14 \ys[0].xs[0].conns_data[3].w_low_swing_rx 
       (.i(1'b0),
        .o(\ys[0].xs[0].conn_if_w\.packet[payload][data] [3]));
  (* KEEP_HIERARCHY = "true" *) 
  low_swing_rx__15 \ys[0].xs[0].conns_data[4].n_low_swing_rx 
       (.i(1'b0),
        .o(\ys[0].xs[0].conn_if_n\.packet[payload][data] [4]));
  (* KEEP_HIERARCHY = "true" *) 
  low_swing_rx__16 \ys[0].xs[0].conns_data[4].w_low_swing_rx 
       (.i(1'b0),
        .o(\ys[0].xs[0].conn_if_w\.packet[payload][data] [4]));
  (* KEEP_HIERARCHY = "true" *) 
  low_swing_rx__17 \ys[0].xs[0].conns_data[5].n_low_swing_rx 
       (.i(1'b0),
        .o(\ys[0].xs[0].conn_if_n\.packet[payload][data] [5]));
  (* KEEP_HIERARCHY = "true" *) 
  low_swing_rx__18 \ys[0].xs[0].conns_data[5].w_low_swing_rx 
       (.i(1'b0),
        .o(\ys[0].xs[0].conn_if_w\.packet[payload][data] [5]));
  (* KEEP_HIERARCHY = "true" *) 
  low_swing_rx__19 \ys[0].xs[0].conns_data[6].n_low_swing_rx 
       (.i(1'b0),
        .o(\ys[0].xs[0].conn_if_n\.packet[payload][data] [6]));
  (* KEEP_HIERARCHY = "true" *) 
  low_swing_rx__20 \ys[0].xs[0].conns_data[6].w_low_swing_rx 
       (.i(1'b0),
        .o(\ys[0].xs[0].conn_if_w\.packet[payload][data] [6]));
  (* KEEP_HIERARCHY = "true" *) 
  low_swing_rx__21 \ys[0].xs[0].conns_data[7].n_low_swing_rx 
       (.i(1'b0),
        .o(\ys[0].xs[0].conn_if_n\.packet[payload][data] [7]));
  (* KEEP_HIERARCHY = "true" *) 
  low_swing_rx__22 \ys[0].xs[0].conns_data[7].w_low_swing_rx 
       (.i(1'b0),
        .o(\ys[0].xs[0].conn_if_w\.packet[payload][data] [7]));
  (* KEEP_HIERARCHY = "true" *) 
  low_swing_rx__23 \ys[0].xs[0].conns_data[8].n_low_swing_rx 
       (.i(1'b0),
        .o(\ys[0].xs[0].conn_if_n\.packet[payload][data] [8]));
  (* KEEP_HIERARCHY = "true" *) 
  low_swing_rx__24 \ys[0].xs[0].conns_data[8].w_low_swing_rx 
       (.i(1'b0),
        .o(\ys[0].xs[0].conn_if_w\.packet[payload][data] [8]));
  (* KEEP_HIERARCHY = "true" *) 
  low_swing_rx__25 \ys[0].xs[0].conns_data[9].n_low_swing_rx 
       (.i(1'b0),
        .o(\ys[0].xs[0].conn_if_n\.packet[payload][data] [9]));
  (* KEEP_HIERARCHY = "true" *) 
  low_swing_rx__26 \ys[0].xs[0].conns_data[9].w_low_swing_rx 
       (.i(1'b0),
        .o(\ys[0].xs[0].conn_if_w\.packet[payload][data] [9]));
  (* KEEP_HIERARCHY = "true" *) 
  low_swing_rx__1 \ys[0].xs[0].conns_vc_info[0].n_low_swing_rx 
       (.i(1'b0),
        .o(\ys[0].xs[0].conn_if_n\.vc_target [0]));
  (* KEEP_HIERARCHY = "true" *) 
  low_swing_rx__2 \ys[0].xs[0].conns_vc_info[0].w_low_swing_rx 
       (.i(1'b0),
        .o(\ys[0].xs[0].conn_if_w\.vc_target [0]));
  (* KEEP_HIERARCHY = "true" *) 
  low_swing_rx__3 \ys[0].xs[0].conns_vc_info[1].n_low_swing_rx 
       (.i(1'b0),
        .o(\ys[0].xs[0].conn_if_n\.vc_target [1]));
  (* KEEP_HIERARCHY = "true" *) 
  low_swing_rx__4 \ys[0].xs[0].conns_vc_info[1].w_low_swing_rx 
       (.i(1'b0),
        .o(\ys[0].xs[0].conn_if_w\.vc_target [1]));
  (* KEEP_HIERARCHY = "true" *) 
  low_swing_rx__5 \ys[0].xs[0].conns_vc_info[2].n_low_swing_rx 
       (.i(1'b0),
        .o(\ys[0].xs[0].conn_if_n\.vc_target [2]));
  (* KEEP_HIERARCHY = "true" *) 
  low_swing_rx__6 \ys[0].xs[0].conns_vc_info[2].w_low_swing_rx 
       (.i(1'b0),
        .o(\ys[0].xs[0].conn_if_w\.vc_target [2]));
  client \ys[0].xs[0].i_client 
       (.Q(\i_vc[0][0] [1:0]),
        .clk(clk),
        .\i[0][0]_orig ({\client_b[0][0] [0],\i[0][0] [35:0]}),
        .\i_x_r_reg[0]_0 (\o_v[0][0] ),
        .\i_x_r_reg[1]_0 (\o_out[0][0] [35:0]),
        .inc_token00_in(\NLW_ys[0].xs[0].i_client_inc_token00_in_UNCONNECTED ),
        .out(\i_ack[0][0] ),
        .rst(rst));
  (* DEPTH = "32" *) 
  (* D_W = "32" *) 
  (* KEEP_HIERARCHY = "true" *) 
  (* VC_W = "3" *) 
  (* X = "0" *) 
  (* X_MAX = "4" *) 
  (* X_W = "2" *) 
  (* Y = "0" *) 
  (* Y_MAX = "4" *) 
  (* Y_W = "2" *) 
  torus_switch_credit \ys[0].xs[0].i_torus_switch 
       (.clk(clk),
        .done(\NLW_ys[0].xs[0].i_torus_switch_done_UNCONNECTED ),
        .\from_north_tx\.clk (\NLW_ys[0].xs[0].i_torus_switch_from_north_tx\.clk_UNCONNECTED ),
        .\from_north_tx\.packet[payload][data] (\ys[0].xs[0].conn_if_n\.packet[payload][data] ),
        .\from_north_tx\.packet[routeinfo][addr] (\ys[0].xs[0].conn_if_n\.packet[routeinfo][addr] ),
        .\from_north_tx\.rst (\NLW_ys[0].xs[0].i_torus_switch_from_north_tx\.rst_UNCONNECTED ),
        .\from_north_tx\.vc_credit_gnt (\NLW_ys[0].xs[0].i_torus_switch_from_north_tx\.vc_credit_gnt_UNCONNECTED [2:0]),
        .\from_north_tx\.vc_target (\ys[0].xs[0].conn_if_n\.vc_target ),
        .\from_west_tx\.clk (\NLW_ys[0].xs[0].i_torus_switch_from_west_tx\.clk_UNCONNECTED ),
        .\from_west_tx\.packet[payload][data] (\ys[0].xs[0].conn_if_w\.packet[payload][data] ),
        .\from_west_tx\.packet[routeinfo][addr] (\ys[0].xs[0].conn_if_w\.packet[routeinfo][addr] ),
        .\from_west_tx\.rst (\NLW_ys[0].xs[0].i_torus_switch_from_west_tx\.rst_UNCONNECTED ),
        .\from_west_tx\.vc_credit_gnt (\NLW_ys[0].xs[0].i_torus_switch_from_west_tx\.vc_credit_gnt_UNCONNECTED [2:0]),
        .\from_west_tx\.vc_target (\ys[0].xs[0].conn_if_w\.vc_target ),
        .i_ack(\i_ack[0][0] ),
        .i_b({\NLW_ys[0].xs[0].i_torus_switch_i_b_UNCONNECTED [2:1],\client_b[0][0] [0]}),
        .i_data(\i[0][0] [31:0]),
        .i_v(\NLW_ys[0].xs[0].i_torus_switch_i_v_UNCONNECTED ),
        .i_vc({\i_vc[0][0] [1],\i_vc[0][0] [1:0]}),
        .i_x(\i[0][0] [35:34]),
        .i_y(\i[0][0] [33:32]),
        .o_out_data(\o_out[0][0] [31:0]),
        .o_out_x(\o_out[0][0] [35:34]),
        .o_out_y(\o_out[0][0] [33:32]),
        .o_v(\o_v[0][0] ),
        .rst(rst),
        .\to_east_rx\.clk (\NLW_ys[0].xs[0].i_torus_switch_to_east_rx\.clk_UNCONNECTED ),
        .\to_east_rx\.packet[payload][data] (\NLW_ys[0].xs[0].i_torus_switch_to_east_rx\.packet[payload][data]_UNCONNECTED [31:0]),
        .\to_east_rx\.packet[routeinfo][addr] (\NLW_ys[0].xs[0].i_torus_switch_to_east_rx\.packet[routeinfo][addr]_UNCONNECTED [3:0]),
        .\to_east_rx\.rst (\NLW_ys[0].xs[0].i_torus_switch_to_east_rx\.rst_UNCONNECTED ),
        .\to_east_rx\.vc_credit_gnt (\NLW_ys[0].xs[0].i_torus_switch_to_east_rx\.vc_credit_gnt_UNCONNECTED [2:0]),
        .\to_east_rx\.vc_target (\NLW_ys[0].xs[0].i_torus_switch_to_east_rx\.vc_target_UNCONNECTED [2:0]),
        .\to_south_rx\.clk (\NLW_ys[0].xs[0].i_torus_switch_to_south_rx\.clk_UNCONNECTED ),
        .\to_south_rx\.packet[payload][data] (\NLW_ys[0].xs[0].i_torus_switch_to_south_rx\.packet[payload][data]_UNCONNECTED [31:0]),
        .\to_south_rx\.packet[routeinfo][addr] (\NLW_ys[0].xs[0].i_torus_switch_to_south_rx\.packet[routeinfo][addr]_UNCONNECTED [3:0]),
        .\to_south_rx\.rst (\NLW_ys[0].xs[0].i_torus_switch_to_south_rx\.rst_UNCONNECTED ),
        .\to_south_rx\.vc_credit_gnt (\NLW_ys[0].xs[0].i_torus_switch_to_south_rx\.vc_credit_gnt_UNCONNECTED [2:0]),
        .\to_south_rx\.vc_target (\NLW_ys[0].xs[0].i_torus_switch_to_south_rx\.vc_target_UNCONNECTED [2:0]));
endmodule

(* DEPTH = "32" *) (* D_W = "32" *) (* VC_W = "3" *) 
(* X = "0" *) (* X_MAX = "4" *) (* X_W = "2" *) 
(* Y = "0" *) (* Y_MAX = "4" *) (* Y_W = "2" *) 
module torus_switch_credit
   (\to_east_rx\.vc_target ,
    \to_east_rx\.packet[payload][data] ,
    \to_east_rx\.packet[routeinfo][addr] ,
    \to_east_rx\.vc_credit_gnt ,
    \to_east_rx\.clk ,
    \to_east_rx\.rst ,
    \from_west_tx\.vc_target ,
    \from_west_tx\.packet[payload][data] ,
    \from_west_tx\.packet[routeinfo][addr] ,
    \from_west_tx\.vc_credit_gnt ,
    \from_west_tx\.clk ,
    \from_west_tx\.rst ,
    \to_south_rx\.vc_target ,
    \to_south_rx\.packet[payload][data] ,
    \to_south_rx\.packet[routeinfo][addr] ,
    \to_south_rx\.vc_credit_gnt ,
    \to_south_rx\.clk ,
    \to_south_rx\.rst ,
    \from_north_tx\.vc_target ,
    \from_north_tx\.packet[payload][data] ,
    \from_north_tx\.packet[routeinfo][addr] ,
    \from_north_tx\.vc_credit_gnt ,
    \from_north_tx\.clk ,
    \from_north_tx\.rst ,
    clk,
    rst,
    i_v,
    i_x,
    i_y,
    i_data,
    i_vc,
    i_b,
    i_ack,
    o_v,
    o_out_x,
    o_out_y,
    o_out_data,
    done);
  output [2:0]\to_east_rx\.vc_target ;
  output [31:0]\to_east_rx\.packet[payload][data] ;
  output [3:0]\to_east_rx\.packet[routeinfo][addr] ;
  input [2:0]\to_east_rx\.vc_credit_gnt ;
  input \to_east_rx\.clk ;
  input \to_east_rx\.rst ;
  input [2:0]\from_west_tx\.vc_target ;
  input [31:0]\from_west_tx\.packet[payload][data] ;
  input [3:0]\from_west_tx\.packet[routeinfo][addr] ;
  output [2:0]\from_west_tx\.vc_credit_gnt ;
  input \from_west_tx\.clk ;
  input \from_west_tx\.rst ;
  output [2:0]\to_south_rx\.vc_target ;
  output [31:0]\to_south_rx\.packet[payload][data] ;
  output [3:0]\to_south_rx\.packet[routeinfo][addr] ;
  input [2:0]\to_south_rx\.vc_credit_gnt ;
  input \to_south_rx\.clk ;
  input \to_south_rx\.rst ;
  input [2:0]\from_north_tx\.vc_target ;
  input [31:0]\from_north_tx\.packet[payload][data] ;
  input [3:0]\from_north_tx\.packet[routeinfo][addr] ;
  output [2:0]\from_north_tx\.vc_credit_gnt ;
  input \from_north_tx\.clk ;
  input \from_north_tx\.rst ;
  input clk;
  input rst;
  input i_v;
  input [1:0]i_x;
  input [1:0]i_y;
  input [31:0]i_data;
  input [2:0]i_vc;
  input [2:0]i_b;
  output i_ack;
  output o_v;
  output [1:0]o_out_x;
  output [1:0]o_out_y;
  output [31:0]o_out_data;
  output done;

  wire clk;
  wire east_conn_tx_n_37;
  wire east_conn_tx_n_38;
  wire east_conn_tx_n_39;
  wire east_conn_tx_n_40;
  wire [31:0]\from_north_tx\.packet[payload][data] ;
  wire [3:0]\from_north_tx\.packet[routeinfo][addr] ;
  wire [2:0]\from_north_tx\.vc_target ;
  wire [31:0]\from_west_tx\.packet[payload][data] ;
  wire [3:0]\from_west_tx\.packet[routeinfo][addr] ;
  wire [2:0]\from_west_tx\.vc_target ;
  wire i_ack;
  wire [2:0]i_b;
  wire [31:0]i_data;
  wire [2:0]i_vc;
  wire [1:0]i_x;
  wire [1:0]i_y;
  wire north_conn_rx_n_43;
  wire north_conn_rx_n_44;
  wire north_conn_rx_n_48;
  wire north_conn_rx_n_50;
  wire north_conn_rx_n_51;
  wire north_conn_rx_n_52;
  wire north_conn_rx_n_53;
  wire north_conn_rx_n_57;
  wire north_conn_rx_n_58;
  wire north_conn_rx_n_60;
  wire north_conn_rx_n_61;
  wire north_conn_rx_n_63;
  wire north_conn_rx_n_64;
  wire north_conn_rx_n_65;
  wire north_conn_rx_n_66;
  wire north_conn_rx_n_67;
  wire north_conn_rx_n_68;
  wire north_conn_rx_n_69;
  wire north_conn_rx_n_70;
  wire north_conn_rx_n_71;
  wire north_conn_rx_n_72;
  wire north_conn_rx_n_73;
  wire north_conn_rx_n_74;
  wire north_conn_rx_n_75;
  wire north_conn_rx_n_76;
  wire north_conn_rx_n_77;
  wire north_conn_rx_n_78;
  wire north_conn_rx_n_79;
  wire north_conn_rx_n_80;
  wire north_conn_rx_n_81;
  wire north_conn_rx_n_82;
  wire north_conn_rx_n_83;
  wire north_conn_rx_n_84;
  wire north_conn_rx_n_85;
  wire north_conn_rx_n_86;
  wire north_conn_rx_n_87;
  wire north_conn_rx_n_88;
  wire north_conn_rx_n_89;
  wire north_conn_rx_n_90;
  wire north_conn_rx_n_91;
  wire north_conn_rx_n_92;
  wire north_conn_rx_n_93;
  wire north_conn_rx_n_94;
  wire north_conn_rx_n_95;
  wire north_conn_rx_n_96;
  wire north_conn_rx_n_97;
  wire o_v;
  wire rst;
  wire south_conn_tx_n_37;
  wire south_conn_tx_n_38;
  wire south_conn_tx_n_39;
  wire south_conn_tx_n_40;
  wire [31:0]\^to_south_rx\.packet[payload][data] ;
  wire [3:0]\^to_south_rx\.packet[routeinfo][addr] ;
  wire west_conn_rx_n_126;
  wire west_conn_rx_n_127;
  wire west_conn_rx_n_128;
  wire west_conn_rx_n_129;
  wire west_conn_rx_n_130;
  wire west_conn_rx_n_42;
  wire west_conn_rx_n_44;
  wire west_conn_rx_n_45;
  wire west_conn_rx_n_46;
  wire west_conn_rx_n_79;
  wire west_conn_rx_n_80;
  wire west_conn_rx_n_81;
  wire west_conn_rx_n_82;
  wire west_conn_rx_n_83;
  wire west_conn_rx_n_84;
  wire west_conn_rx_n_85;
  wire west_conn_rx_n_86;
  wire \NLW_north_conn_rx_grant_reg[1]_0_UNCONNECTED ;
  wire \NLW_north_conn_rx_i_vc_r_reg[2]_UNCONNECTED ;
  wire \NLW_north_conn_rx_i_vc_r_reg[2]_0_UNCONNECTED ;
  wire NLW_north_conn_rx_o_empty_reg_UNCONNECTED;
  wire NLW_north_conn_rx_p_2_in0_in_UNCONNECTED;
  wire [2:0]\NLW_north_conn_rx_from_north_tx\.vc_credit_gnt_UNCONNECTED ;
  wire [1:0]\NLW_north_conn_rx_from_west_tx\.vc_target_UNCONNECTED ;
  wire [2:1]NLW_north_conn_rx_i_b_UNCONNECTED;
  wire [2:0]\NLW_north_conn_rx_to_south_rx\.vc_credit_gnt_UNCONNECTED ;
  wire [2:0]\NLW_north_conn_rx_to_south_rx\.vc_target_UNCONNECTED ;
  wire NLW_west_conn_rx_done_UNCONNECTED;
  wire NLW_west_conn_rx_done_INST_0_UNCONNECTED;
  wire NLW_west_conn_rx_done_INST_0_i_1_UNCONNECTED;
  wire NLW_west_conn_rx_done_INST_0_i_1_0_UNCONNECTED;
  wire \NLW_west_conn_rx_fifo_tail_reg[4]_UNCONNECTED ;
  wire NLW_west_conn_rx_i_v_UNCONNECTED;
  wire NLW_west_conn_rx_p_2_in0_in_UNCONNECTED;
  wire [0:0]\NLW_west_conn_rx_from_north_tx\.vc_target_UNCONNECTED ;
  wire [2:0]\NLW_west_conn_rx_from_west_tx\.vc_credit_gnt_UNCONNECTED ;
  wire [2:1]NLW_west_conn_rx_i_b_UNCONNECTED;
  wire [1:0]NLW_west_conn_rx_i_x_UNCONNECTED;
  wire [31:0]\NLW_west_conn_rx_to_east_rx\.packet[payload][data]_UNCONNECTED ;
  wire [3:0]\NLW_west_conn_rx_to_east_rx\.packet[routeinfo][addr]_UNCONNECTED ;
  wire [2:0]\NLW_west_conn_rx_to_east_rx\.vc_credit_gnt_UNCONNECTED ;
  wire [2:0]\NLW_west_conn_rx_to_east_rx\.vc_target_UNCONNECTED ;

  assign o_out_data[31:0] = \^to_south_rx\.packet[payload][data] [31:0];
  assign o_out_x[1:0] = \^to_south_rx\.packet[routeinfo][addr] [3:2];
  assign o_out_y[1:0] = \^to_south_rx\.packet[routeinfo][addr] [1:0];
  credit_bp_tx__parameterized0_204 east_conn_tx
       (.E(west_conn_rx_n_130),
        .clk(clk),
        .\gen_vc_logic[0].credits_reg[0]_0 (east_conn_tx_n_40),
        .\gen_vc_logic[0].credits_reg[3]_0 (west_conn_rx_n_44),
        .\gen_vc_logic[1].credits_reg[0]_0 (west_conn_rx_n_128),
        .\gen_vc_logic[1].credits_reg[2]_0 (west_conn_rx_n_46),
        .\gen_vc_logic[1].credits_reg[4]_0 (east_conn_tx_n_39),
        .\gen_vc_logic[2].credits_reg[0]_0 (west_conn_rx_n_129),
        .\gen_vc_logic[2].credits_reg[2]_0 (west_conn_rx_n_45),
        .\gen_vc_logic[2].credits_reg[4]_0 (east_conn_tx_n_38),
        .i_ack_INST_0(west_conn_rx_n_79),
        .i_vc(i_vc),
        .i_x(i_x),
        .\i_x_r_reg[1] (east_conn_tx_n_37),
        .rst(rst),
        .\to_east_rx\.packet[payload][data][31]_INST_0_i_1 (west_conn_rx_n_85));
  credit_bp_rx_205 north_conn_rx
       (.E(north_conn_rx_n_95),
        .clk(clk),
        .\fifo_head_reg[0] (west_conn_rx_n_82),
        .\fifo_head_reg[0]_0 (south_conn_tx_n_37),
        .\fifo_head_reg[0]_1 (west_conn_rx_n_83),
        .\fifo_head_reg[0]_2 (west_conn_rx_n_85),
        .\fifo_tail_reg[4] (south_conn_tx_n_38),
        .\from_north_tx\.vc_credit_gnt (\NLW_north_conn_rx_from_north_tx\.vc_credit_gnt_UNCONNECTED [2:0]),
        .\from_north_tx\.vc_target (\from_north_tx\.vc_target ),
        .\from_west_tx\.vc_credit_gnt[1]_INST_0_i_1 (south_conn_tx_n_39),
        .\from_west_tx\.vc_credit_gnt[1]_INST_0_i_1_0 (west_conn_rx_n_126),
        .\from_west_tx\.vc_credit_gnt[1]_INST_0_i_1_1 (west_conn_rx_n_127),
        .\from_west_tx\.vc_credit_gnt[1]_INST_0_i_7 (north_conn_rx_n_52),
        .\from_west_tx\.vc_target (\NLW_north_conn_rx_from_west_tx\.vc_target_UNCONNECTED [1:0]),
        .\grant_reg[0] (north_conn_rx_n_53),
        .\grant_reg[1] (north_conn_rx_n_61),
        .\grant_reg[1]_0 (\NLW_north_conn_rx_grant_reg[1]_0_UNCONNECTED ),
        .\grant_reg[2] (north_conn_rx_n_43),
        .\grant_reg[2]_0 (north_conn_rx_n_57),
        .\grant_reg[2]_1 (north_conn_rx_n_58),
        .\grant_reg[2]_10 (north_conn_rx_n_70),
        .\grant_reg[2]_11 (north_conn_rx_n_71),
        .\grant_reg[2]_12 (north_conn_rx_n_72),
        .\grant_reg[2]_13 (north_conn_rx_n_73),
        .\grant_reg[2]_14 (north_conn_rx_n_74),
        .\grant_reg[2]_15 (north_conn_rx_n_75),
        .\grant_reg[2]_16 (north_conn_rx_n_76),
        .\grant_reg[2]_17 (north_conn_rx_n_77),
        .\grant_reg[2]_18 (north_conn_rx_n_78),
        .\grant_reg[2]_19 (north_conn_rx_n_79),
        .\grant_reg[2]_2 (north_conn_rx_n_60),
        .\grant_reg[2]_20 (north_conn_rx_n_80),
        .\grant_reg[2]_21 (north_conn_rx_n_81),
        .\grant_reg[2]_22 (north_conn_rx_n_82),
        .\grant_reg[2]_23 (north_conn_rx_n_83),
        .\grant_reg[2]_24 (north_conn_rx_n_84),
        .\grant_reg[2]_25 (north_conn_rx_n_85),
        .\grant_reg[2]_26 (north_conn_rx_n_86),
        .\grant_reg[2]_27 (north_conn_rx_n_87),
        .\grant_reg[2]_28 (north_conn_rx_n_88),
        .\grant_reg[2]_29 (north_conn_rx_n_89),
        .\grant_reg[2]_3 (north_conn_rx_n_63),
        .\grant_reg[2]_30 (north_conn_rx_n_90),
        .\grant_reg[2]_31 (north_conn_rx_n_91),
        .\grant_reg[2]_32 (north_conn_rx_n_92),
        .\grant_reg[2]_33 (north_conn_rx_n_93),
        .\grant_reg[2]_34 (north_conn_rx_n_94),
        .\grant_reg[2]_4 (north_conn_rx_n_64),
        .\grant_reg[2]_5 (north_conn_rx_n_65),
        .\grant_reg[2]_6 (north_conn_rx_n_66),
        .\grant_reg[2]_7 (north_conn_rx_n_67),
        .\grant_reg[2]_8 (north_conn_rx_n_68),
        .\grant_reg[2]_9 (north_conn_rx_n_69),
        .i_ack(i_ack),
        .i_b({NLW_north_conn_rx_i_b_UNCONNECTED[2:1],i_b[0]}),
        .i_vc(i_vc),
        .\i_vc_r_reg[0] (north_conn_rx_n_51),
        .\i_vc_r_reg[0]_0 (north_conn_rx_n_97),
        .\i_vc_r_reg[2] (\NLW_north_conn_rx_i_vc_r_reg[2]_UNCONNECTED ),
        .\i_vc_r_reg[2]_0 (\NLW_north_conn_rx_i_vc_r_reg[2]_0_UNCONNECTED ),
        .i_wdata({\from_north_tx\.packet[routeinfo][addr] ,\from_north_tx\.packet[payload][data] }),
        .i_x(i_x),
        .\i_x_r_reg[0] (west_conn_rx_n_42),
        .i_y(i_y),
        .o_empty_reg(NLW_north_conn_rx_o_empty_reg_UNCONNECTED),
        .o_empty_reg_0(north_conn_rx_n_48),
        .o_empty_reg_1(north_conn_rx_n_50),
        .o_empty_reg_2(north_conn_rx_n_96),
        .\o_out_data[31]_INST_0_i_5 (north_conn_rx_n_44),
        .o_v(o_v),
        .out_v(west_conn_rx_n_81),
        .p_2_in0_in(NLW_north_conn_rx_p_2_in0_in_UNCONNECTED),
        .rst(rst),
        .\to_south_rx\.packet[routeinfo][addr] (\^to_south_rx\.packet[routeinfo][addr] [3:2]),
        .\to_south_rx\.vc_credit_gnt (\NLW_north_conn_rx_to_south_rx\.vc_credit_gnt_UNCONNECTED [2:0]),
        .\to_south_rx\.vc_target (\NLW_north_conn_rx_to_south_rx\.vc_target_UNCONNECTED [2:0]),
        .\to_south_rx\.vc_target[2]_INST_0_i_1 (south_conn_tx_n_40),
        .\to_south_rx\.vc_target[2]_INST_0_i_1_0 (west_conn_rx_n_84),
        .waiting_for_ack_reg(east_conn_tx_n_37));
  credit_bp_tx_206 south_conn_tx
       (.E(north_conn_rx_n_97),
        .clk(clk),
        .\from_west_tx\.vc_credit_gnt[1]_INST_0_i_5 (north_conn_rx_n_53),
        .\from_west_tx\.vc_credit_gnt[1]_INST_0_i_5_0 (north_conn_rx_n_60),
        .\from_west_tx\.vc_credit_gnt[1]_INST_0_i_5_1 (north_conn_rx_n_61),
        .\from_west_tx\.vc_credit_gnt[1]_INST_0_i_5_2 (west_conn_rx_n_85),
        .\from_west_tx\.vc_credit_gnt[1]_INST_0_i_5_3 (west_conn_rx_n_80),
        .\from_west_tx\.vc_credit_gnt[1]_INST_0_i_5_4 (west_conn_rx_n_86),
        .\gen_vc_logic[0].credits_reg[1]_0 (south_conn_tx_n_38),
        .\gen_vc_logic[0].credits_reg[1]_1 (south_conn_tx_n_39),
        .\gen_vc_logic[0].credits_reg[2]_0 (north_conn_rx_n_51),
        .\gen_vc_logic[1].credits_reg[0]_0 (north_conn_rx_n_96),
        .\gen_vc_logic[1].credits_reg[2]_0 (north_conn_rx_n_50),
        .\gen_vc_logic[2].credits_reg[0]_0 (north_conn_rx_n_95),
        .\gen_vc_logic[2].credits_reg[2]_0 (north_conn_rx_n_48),
        .i_vc(i_vc),
        .\i_vc_r_reg[2] (south_conn_tx_n_40),
        .i_x(i_x),
        .i_y(i_y),
        .\o_out_data[31]_INST_0_i_4 (south_conn_tx_n_37),
        .rst(rst),
        .\to_south_rx\.vc_target[2]_INST_0_i_1 (north_conn_rx_n_43));
  credit_bp_rx__parameterized0_207 west_conn_rx
       (.E(west_conn_rx_n_130),
        .I16({\from_west_tx\.packet[routeinfo][addr] ,\from_west_tx\.packet[payload][data] }),
        .clk(clk),
        .done(NLW_west_conn_rx_done_UNCONNECTED),
        .done_INST_0(NLW_west_conn_rx_done_INST_0_UNCONNECTED),
        .done_INST_0_i_1(NLW_west_conn_rx_done_INST_0_i_1_UNCONNECTED),
        .done_INST_0_i_1_0(NLW_west_conn_rx_done_INST_0_i_1_0_UNCONNECTED),
        .\fifo_head_reg[4] (east_conn_tx_n_37),
        .\fifo_tail_reg[4] (\NLW_west_conn_rx_fifo_tail_reg[4]_UNCONNECTED ),
        .\fifo_tail_reg[4]_0 (north_conn_rx_n_52),
        .\fifo_tail_reg[4]_1 (east_conn_tx_n_38),
        .\fifo_tail_reg[4]_2 (east_conn_tx_n_40),
        .\fifo_tail_reg[4]_3 (east_conn_tx_n_39),
        .\from_north_tx\.vc_target (\NLW_west_conn_rx_from_north_tx\.vc_target_UNCONNECTED [0]),
        .\from_west_tx\.vc_credit_gnt (\NLW_west_conn_rx_from_west_tx\.vc_credit_gnt_UNCONNECTED [2:0]),
        .\from_west_tx\.vc_target (\from_west_tx\.vc_target ),
        .\gen_vc_logic[2].credits_reg[4] (west_conn_rx_n_79),
        .\grant_reg[2] (west_conn_rx_n_126),
        .\grant_reg[2]_0 (west_conn_rx_n_127),
        .i_b({NLW_west_conn_rx_i_b_UNCONNECTED[2:1],i_b[0]}),
        .i_data(i_data),
        .i_v(NLW_west_conn_rx_i_v_UNCONNECTED),
        .i_vc(i_vc),
        .\i_vc_r_reg[0] (west_conn_rx_n_42),
        .\i_vc_r_reg[2] (west_conn_rx_n_81),
        .\i_vc_r_reg[2]_0 (west_conn_rx_n_84),
        .i_x(NLW_west_conn_rx_i_x_UNCONNECTED[1:0]),
        .i_y(i_y),
        .\i_y_r_reg[0] (north_conn_rx_n_58),
        .\i_y_r_reg[1] (north_conn_rx_n_57),
        .o_empty_reg(west_conn_rx_n_44),
        .o_empty_reg_0(west_conn_rx_n_45),
        .o_empty_reg_1(west_conn_rx_n_46),
        .o_empty_reg_2(west_conn_rx_n_80),
        .o_empty_reg_3(west_conn_rx_n_82),
        .o_empty_reg_4(west_conn_rx_n_83),
        .o_empty_reg_5(west_conn_rx_n_85),
        .o_empty_reg_6(west_conn_rx_n_86),
        .o_empty_reg_7(west_conn_rx_n_128),
        .o_empty_reg_8(west_conn_rx_n_129),
        .\out[0] (north_conn_rx_n_44),
        .\out[0]_0 (north_conn_rx_n_94),
        .\out[10] (north_conn_rx_n_84),
        .\out[11] (north_conn_rx_n_83),
        .\out[12] (north_conn_rx_n_82),
        .\out[13] (north_conn_rx_n_81),
        .\out[14] (north_conn_rx_n_80),
        .\out[15] (north_conn_rx_n_79),
        .\out[16] (north_conn_rx_n_78),
        .\out[17] (north_conn_rx_n_77),
        .\out[18] (north_conn_rx_n_76),
        .\out[19] (north_conn_rx_n_75),
        .\out[1] (north_conn_rx_n_93),
        .\out[20] (north_conn_rx_n_74),
        .\out[21] (north_conn_rx_n_73),
        .\out[22] (north_conn_rx_n_72),
        .\out[23] (north_conn_rx_n_71),
        .\out[24] (north_conn_rx_n_70),
        .\out[25] (north_conn_rx_n_69),
        .\out[26] (north_conn_rx_n_68),
        .\out[27] (north_conn_rx_n_67),
        .\out[28] (north_conn_rx_n_66),
        .\out[29] (north_conn_rx_n_65),
        .\out[2] (north_conn_rx_n_92),
        .\out[30] (north_conn_rx_n_64),
        .\out[31] (north_conn_rx_n_63),
        .\out[3] (north_conn_rx_n_91),
        .\out[4] (north_conn_rx_n_90),
        .\out[5] (north_conn_rx_n_89),
        .\out[6] (north_conn_rx_n_88),
        .\out[7] (north_conn_rx_n_87),
        .\out[8] (north_conn_rx_n_86),
        .\out[9] (north_conn_rx_n_85),
        .p_2_in0_in(NLW_west_conn_rx_p_2_in0_in_UNCONNECTED),
        .rst(rst),
        .\to_east_rx\.packet[payload][data] (\NLW_west_conn_rx_to_east_rx\.packet[payload][data]_UNCONNECTED [31:0]),
        .\to_east_rx\.packet[routeinfo][addr] (\NLW_west_conn_rx_to_east_rx\.packet[routeinfo][addr]_UNCONNECTED [3:0]),
        .\to_east_rx\.vc_credit_gnt (\NLW_west_conn_rx_to_east_rx\.vc_credit_gnt_UNCONNECTED [2:0]),
        .\to_east_rx\.vc_target (\NLW_west_conn_rx_to_east_rx\.vc_target_UNCONNECTED [2:0]),
        .\to_south_rx\.packet[payload][data] (\^to_south_rx\.packet[payload][data] ),
        .\to_south_rx\.packet[routeinfo][addr] (\^to_south_rx\.packet[routeinfo][addr] [1:0]));
endmodule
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
