/////////////////////////////////////////////////////////////
// Created by: Synopsys DC Expert(TM) in wire load mode
// Version   : V-2023.12-SP2
// Date      : Fri Aug 15 04:47:23 2025
/////////////////////////////////////////////////////////////


module dor_X_W2_Y_W2_X0_Y0 ( n_x, n_y, n_v, w_x, w_y, w_v, i_x, i_y, i_v, e_v, 
        s_v, o_v, n2s, w2s, w2e, i_ack );
  input [1:0] n_x;
  input [1:0] n_y;
  input [1:0] w_x;
  input [1:0] w_y;
  input [1:0] i_x;
  input [1:0] i_y;
  input n_v, w_v, i_v;
  output e_v, s_v, o_v, n2s, w2s, w2e, i_ack;
  wire   i_v, n7, n8, n9, n10, n11, n12, n13, n14, n1, n2, n5, n6, n15, n16;
  assign i_ack = i_v;

  OR2D1 U10 ( .A1(w_y[0]), .A2(w_y[1]), .Z(n13) );
  OR2D1 U14 ( .A1(w_x[0]), .A2(w_x[1]), .Z(n14) );
  INVD1 U3 ( .I(n1), .ZN(w2s) );
  OR2D1 U4 ( .A1(n15), .A2(n14), .Z(n1) );
  OAI21D1 U5 ( .A1(n15), .A2(n2), .B(n7), .ZN(w2e) );
  OAI211D1 U6 ( .A1(n11), .A2(n5), .B(n7), .C(n2), .ZN(e_v) );
  INVD1 U7 ( .I(n2s), .ZN(n2) );
  NR4D0 U8 ( .A1(n_x[1]), .A2(n_x[0]), .A3(n_y[1]), .A4(n_y[0]), .ZN(n10) );
  OAI222D0 U9 ( .A1(n8), .A2(n1), .B1(n5), .B2(n9), .C1(n10), .C2(n2), .ZN(s_v) );
  NR2D1 U11 ( .A1(w_y[0]), .A2(w_y[1]), .ZN(n8) );
  ND2D1 U12 ( .A1(n11), .A2(n12), .ZN(n9) );
  OAI222D0 U13 ( .A1(n1), .A2(n13), .B1(n5), .B2(n12), .C1(n2), .C2(n16), .ZN(
        o_v) );
  INVD1 U15 ( .I(n10), .ZN(n16) );
  NR2D1 U16 ( .A1(i_x[1]), .A2(i_x[0]), .ZN(n11) );
  IND3D1 U17 ( .A1(i_y[1]), .B1(n11), .B2(n6), .ZN(n12) );
  INVD1 U18 ( .I(i_y[0]), .ZN(n6) );
  ND2D1 U19 ( .A1(w_v), .A2(n14), .ZN(n7) );
  INVD1 U20 ( .I(w_v), .ZN(n15) );
  low_swing_rx U21 ( .i(n_v), .o(n2s) );
  INVD1 U22 ( .I(i_v), .ZN(n5) );
endmodule


module torus_switch_X_W2_Y_W2_D_W32_X0_Y0 ( clk, rst, n_in_v, n_in_x, n_in_y, 
        n_in_data, w_in_v, w_in_x, w_in_y, w_in_data, i_v, i_x, i_y, i_data, 
        i_ack, o_v, s_out_v, s_out_x, s_out_y, s_out_data, e_out_v, e_out_x, 
        e_out_y, e_out_data, done );
  input [1:0] n_in_x;
  input [1:0] n_in_y;
  input [31:0] n_in_data;
  input [1:0] w_in_x;
  input [1:0] w_in_y;
  input [31:0] w_in_data;
  input [1:0] i_x;
  input [1:0] i_y;
  input [31:0] i_data;
  output [1:0] s_out_x;
  output [1:0] s_out_y;
  output [31:0] s_out_data;
  output [1:0] e_out_x;
  output [1:0] e_out_y;
  output [31:0] e_out_data;
  input clk, rst, n_in_v, w_in_v, i_v;
  output i_ack, o_v, s_out_v, e_out_v, done;
  wire   o_v_c, n2s, w2s, w2e, N109, N110, N111, N112, N113, N114, N115, N116,
         N117, N118, N119, N120, N121, N122, N123, N124, N125, N126, N127,
         N128, N129, N130, N131, N132, N133, N134, N135, N136, N137, N138,
         N139, N140, N141, N142, N143, N144, N145, N146, N147, N148, N149,
         N150, N151, net3432, n3, n4, n5, n1, n2, n6, n7, n8, n9, n10, n11,
         n12, n13, n14, n15, n16, n17, n18, n19, n20, n21;
  wire   [36:0] n;
  wire   [36:0] w;
  tri   [36:0] e;
  tri   [36:0] s;

  torus_xbar_1b \genblk1[0].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[0]), .p2e(
        net3432), .p2s(net3432), .pi(i_data[0]), .w2e(w2e), .w2s(w2s), .wi(
        w[0]), .eo(e[0]), .so(s[0]) );
  torus_xbar_1b \genblk1[1].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[1]), .p2e(
        net3432), .p2s(net3432), .pi(i_data[1]), .w2e(w2e), .w2s(w2s), .wi(
        w[1]), .eo(e[1]), .so(s[1]) );
  torus_xbar_1b \genblk1[2].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[2]), .p2e(
        net3432), .p2s(net3432), .pi(i_data[2]), .w2e(w2e), .w2s(w2s), .wi(
        w[2]), .eo(e[2]), .so(s[2]) );
  torus_xbar_1b \genblk1[3].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[3]), .p2e(
        net3432), .p2s(net3432), .pi(i_data[3]), .w2e(w2e), .w2s(w2s), .wi(
        w[3]), .eo(e[3]), .so(s[3]) );
  torus_xbar_1b \genblk1[4].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[4]), .p2e(
        net3432), .p2s(net3432), .pi(i_data[4]), .w2e(w2e), .w2s(w2s), .wi(
        w[4]), .eo(e[4]), .so(s[4]) );
  torus_xbar_1b \genblk1[5].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[5]), .p2e(
        net3432), .p2s(net3432), .pi(i_data[5]), .w2e(w2e), .w2s(w2s), .wi(
        w[5]), .eo(e[5]), .so(s[5]) );
  torus_xbar_1b \genblk1[6].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[6]), .p2e(
        net3432), .p2s(net3432), .pi(i_data[6]), .w2e(w2e), .w2s(w2s), .wi(
        w[6]), .eo(e[6]), .so(s[6]) );
  torus_xbar_1b \genblk1[7].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[7]), .p2e(
        net3432), .p2s(net3432), .pi(i_data[7]), .w2e(w2e), .w2s(w2s), .wi(
        w[7]), .eo(e[7]), .so(s[7]) );
  torus_xbar_1b \genblk1[8].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[8]), .p2e(
        net3432), .p2s(net3432), .pi(i_data[8]), .w2e(w2e), .w2s(w2s), .wi(
        w[8]), .eo(e[8]), .so(s[8]) );
  torus_xbar_1b \genblk1[9].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[9]), .p2e(
        net3432), .p2s(net3432), .pi(i_data[9]), .w2e(w2e), .w2s(w2s), .wi(
        w[9]), .eo(e[9]), .so(s[9]) );
  torus_xbar_1b \genblk1[10].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[10]), .p2e(
        net3432), .p2s(net3432), .pi(i_data[10]), .w2e(w2e), .w2s(w2s), .wi(
        w[10]), .eo(e[10]), .so(s[10]) );
  torus_xbar_1b \genblk1[11].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[11]), .p2e(
        net3432), .p2s(net3432), .pi(i_data[11]), .w2e(w2e), .w2s(w2s), .wi(
        w[11]), .eo(e[11]), .so(s[11]) );
  torus_xbar_1b \genblk1[12].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[12]), .p2e(
        net3432), .p2s(net3432), .pi(i_data[12]), .w2e(w2e), .w2s(w2s), .wi(
        w[12]), .eo(e[12]), .so(s[12]) );
  torus_xbar_1b \genblk1[13].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[13]), .p2e(
        net3432), .p2s(net3432), .pi(i_data[13]), .w2e(w2e), .w2s(w2s), .wi(
        w[13]), .eo(e[13]), .so(s[13]) );
  torus_xbar_1b \genblk1[14].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[14]), .p2e(
        net3432), .p2s(net3432), .pi(i_data[14]), .w2e(w2e), .w2s(w2s), .wi(
        w[14]), .eo(e[14]), .so(s[14]) );
  torus_xbar_1b \genblk1[15].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[15]), .p2e(
        net3432), .p2s(net3432), .pi(i_data[15]), .w2e(w2e), .w2s(w2s), .wi(
        w[15]), .eo(e[15]), .so(s[15]) );
  torus_xbar_1b \genblk1[16].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[16]), .p2e(
        net3432), .p2s(net3432), .pi(i_data[16]), .w2e(w2e), .w2s(w2s), .wi(
        w[16]), .eo(e[16]), .so(s[16]) );
  torus_xbar_1b \genblk1[17].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[17]), .p2e(
        net3432), .p2s(net3432), .pi(i_data[17]), .w2e(w2e), .w2s(w2s), .wi(
        w[17]), .eo(e[17]), .so(s[17]) );
  torus_xbar_1b \genblk1[18].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[18]), .p2e(
        net3432), .p2s(net3432), .pi(i_data[18]), .w2e(w2e), .w2s(w2s), .wi(
        w[18]), .eo(e[18]), .so(s[18]) );
  torus_xbar_1b \genblk1[19].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[19]), .p2e(
        net3432), .p2s(net3432), .pi(i_data[19]), .w2e(w2e), .w2s(w2s), .wi(
        w[19]), .eo(e[19]), .so(s[19]) );
  torus_xbar_1b \genblk1[20].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[20]), .p2e(
        net3432), .p2s(net3432), .pi(i_data[20]), .w2e(w2e), .w2s(w2s), .wi(
        w[20]), .eo(e[20]), .so(s[20]) );
  torus_xbar_1b \genblk1[21].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[21]), .p2e(
        net3432), .p2s(net3432), .pi(i_data[21]), .w2e(w2e), .w2s(w2s), .wi(
        w[21]), .eo(e[21]), .so(s[21]) );
  torus_xbar_1b \genblk1[22].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[22]), .p2e(
        net3432), .p2s(net3432), .pi(i_data[22]), .w2e(w2e), .w2s(w2s), .wi(
        w[22]), .eo(e[22]), .so(s[22]) );
  torus_xbar_1b \genblk1[23].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[23]), .p2e(
        net3432), .p2s(net3432), .pi(i_data[23]), .w2e(w2e), .w2s(w2s), .wi(
        w[23]), .eo(e[23]), .so(s[23]) );
  torus_xbar_1b \genblk1[24].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[24]), .p2e(
        net3432), .p2s(net3432), .pi(i_data[24]), .w2e(w2e), .w2s(w2s), .wi(
        w[24]), .eo(e[24]), .so(s[24]) );
  torus_xbar_1b \genblk1[25].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[25]), .p2e(
        net3432), .p2s(net3432), .pi(i_data[25]), .w2e(w2e), .w2s(w2s), .wi(
        w[25]), .eo(e[25]), .so(s[25]) );
  torus_xbar_1b \genblk1[26].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[26]), .p2e(
        net3432), .p2s(net3432), .pi(i_data[26]), .w2e(w2e), .w2s(w2s), .wi(
        w[26]), .eo(e[26]), .so(s[26]) );
  torus_xbar_1b \genblk1[27].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[27]), .p2e(
        net3432), .p2s(net3432), .pi(i_data[27]), .w2e(w2e), .w2s(w2s), .wi(
        w[27]), .eo(e[27]), .so(s[27]) );
  torus_xbar_1b \genblk1[28].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[28]), .p2e(
        net3432), .p2s(net3432), .pi(i_data[28]), .w2e(w2e), .w2s(w2s), .wi(
        w[28]), .eo(e[28]), .so(s[28]) );
  torus_xbar_1b \genblk1[29].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[29]), .p2e(
        net3432), .p2s(net3432), .pi(i_data[29]), .w2e(w2e), .w2s(w2s), .wi(
        w[29]), .eo(e[29]), .so(s[29]) );
  torus_xbar_1b \genblk1[30].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[30]), .p2e(
        net3432), .p2s(net3432), .pi(i_data[30]), .w2e(w2e), .w2s(w2s), .wi(
        w[30]), .eo(e[30]), .so(s[30]) );
  torus_xbar_1b \genblk1[31].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[31]), .p2e(
        net3432), .p2s(net3432), .pi(i_data[31]), .w2e(w2e), .w2s(w2s), .wi(
        w[31]), .eo(e[31]), .so(s[31]) );
  torus_xbar_1b \genblk1[32].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[32]), .p2e(
        net3432), .p2s(net3432), .pi(i_y[0]), .w2e(w2e), .w2s(w2s), .wi(w[32]), 
        .eo(e[32]), .so(s[32]) );
  torus_xbar_1b \genblk1[33].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[33]), .p2e(
        net3432), .p2s(net3432), .pi(i_y[1]), .w2e(w2e), .w2s(w2s), .wi(w[33]), 
        .eo(e[33]), .so(s[33]) );
  torus_xbar_1b \genblk1[34].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[34]), .p2e(
        net3432), .p2s(net3432), .pi(i_x[0]), .w2e(w2e), .w2s(w2s), .wi(w[34]), 
        .eo(e[34]), .so(s[34]) );
  torus_xbar_1b \genblk1[35].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[35]), .p2e(
        net3432), .p2s(net3432), .pi(i_x[1]), .w2e(w2e), .w2s(w2s), .wi(w[35]), 
        .eo(e[35]), .so(s[35]) );
  OR3D1 U4 ( .A1(n_in_v), .A2(n[36]), .A3(i_v), .Z(n4) );
  dor_X_W2_Y_W2_X0_Y0 u_dor ( .n_x(n[35:34]), .n_y(n[33:32]), .n_v(n[36]), 
        .w_x(w[35:34]), .w_y(w[33:32]), .w_v(w[36]), .i_x(i_x), .i_y(i_y), 
        .i_v(i_v), .e_v(e[36]), .s_v(s[36]), .o_v(o_v_c), .n2s(n2s), .w2s(w2s), 
        .w2e(w2e), .i_ack(i_ack) );
  DFQD1 o_v_reg ( .D(N151), .CP(clk), .Q(o_v) );
  DFQD1 \s_out_x_reg[0]  ( .D(N111), .CP(clk), .Q(s_out_x[0]) );
  DFQD1 \s_out_y_reg[1]  ( .D(N110), .CP(clk), .Q(s_out_y[1]) );
  DFQD1 \s_out_x_reg[1]  ( .D(N112), .CP(clk), .Q(s_out_x[1]) );
  DFQD1 \s_out_y_reg[0]  ( .D(N109), .CP(clk), .Q(s_out_y[0]) );
  DFQD1 s_out_v_reg ( .D(N113), .CP(clk), .Q(s_out_v) );
  DFQD1 \e_out_data_reg[31]  ( .D(N145), .CP(clk), .Q(e_out_data[31]) );
  DFQD1 \e_out_data_reg[30]  ( .D(N144), .CP(clk), .Q(e_out_data[30]) );
  DFQD1 \e_out_data_reg[29]  ( .D(N143), .CP(clk), .Q(e_out_data[29]) );
  DFQD1 \e_out_data_reg[28]  ( .D(N142), .CP(clk), .Q(e_out_data[28]) );
  DFQD1 \e_out_data_reg[27]  ( .D(N141), .CP(clk), .Q(e_out_data[27]) );
  DFQD1 \e_out_data_reg[26]  ( .D(N140), .CP(clk), .Q(e_out_data[26]) );
  DFQD1 \e_out_data_reg[25]  ( .D(N139), .CP(clk), .Q(e_out_data[25]) );
  DFQD1 \e_out_data_reg[24]  ( .D(N138), .CP(clk), .Q(e_out_data[24]) );
  DFQD1 \e_out_data_reg[23]  ( .D(N137), .CP(clk), .Q(e_out_data[23]) );
  DFQD1 \e_out_data_reg[22]  ( .D(N136), .CP(clk), .Q(e_out_data[22]) );
  DFQD1 \e_out_data_reg[21]  ( .D(N135), .CP(clk), .Q(e_out_data[21]) );
  DFQD1 \e_out_data_reg[20]  ( .D(N134), .CP(clk), .Q(e_out_data[20]) );
  DFQD1 \e_out_data_reg[19]  ( .D(N133), .CP(clk), .Q(e_out_data[19]) );
  DFQD1 \e_out_data_reg[18]  ( .D(N132), .CP(clk), .Q(e_out_data[18]) );
  DFQD1 \e_out_data_reg[17]  ( .D(N131), .CP(clk), .Q(e_out_data[17]) );
  DFQD1 \e_out_data_reg[16]  ( .D(N130), .CP(clk), .Q(e_out_data[16]) );
  DFQD1 \e_out_data_reg[15]  ( .D(N129), .CP(clk), .Q(e_out_data[15]) );
  DFQD1 \e_out_data_reg[14]  ( .D(N128), .CP(clk), .Q(e_out_data[14]) );
  DFQD1 \e_out_data_reg[13]  ( .D(N127), .CP(clk), .Q(e_out_data[13]) );
  DFQD1 \e_out_data_reg[12]  ( .D(N126), .CP(clk), .Q(e_out_data[12]) );
  DFQD1 \e_out_data_reg[11]  ( .D(N125), .CP(clk), .Q(e_out_data[11]) );
  DFQD1 \e_out_data_reg[10]  ( .D(N124), .CP(clk), .Q(e_out_data[10]) );
  DFQD1 \e_out_data_reg[9]  ( .D(N123), .CP(clk), .Q(e_out_data[9]) );
  DFQD1 \e_out_data_reg[8]  ( .D(N122), .CP(clk), .Q(e_out_data[8]) );
  DFQD1 \e_out_data_reg[7]  ( .D(N121), .CP(clk), .Q(e_out_data[7]) );
  DFQD1 \e_out_data_reg[6]  ( .D(N120), .CP(clk), .Q(e_out_data[6]) );
  DFQD1 \e_out_data_reg[5]  ( .D(N119), .CP(clk), .Q(e_out_data[5]) );
  DFQD1 \e_out_data_reg[4]  ( .D(N118), .CP(clk), .Q(e_out_data[4]) );
  DFQD1 \e_out_data_reg[3]  ( .D(N117), .CP(clk), .Q(e_out_data[3]) );
  DFQD1 \e_out_data_reg[2]  ( .D(N116), .CP(clk), .Q(e_out_data[2]) );
  DFQD1 \e_out_data_reg[1]  ( .D(N115), .CP(clk), .Q(e_out_data[1]) );
  DFQD1 \e_out_data_reg[0]  ( .D(N114), .CP(clk), .Q(e_out_data[0]) );
  DFQD1 \e_out_y_reg[1]  ( .D(N147), .CP(clk), .Q(e_out_y[1]) );
  DFQD1 \e_out_y_reg[0]  ( .D(N146), .CP(clk), .Q(e_out_y[0]) );
  DFQD1 \e_out_x_reg[1]  ( .D(N149), .CP(clk), .Q(e_out_x[1]) );
  DFQD1 \e_out_x_reg[0]  ( .D(N148), .CP(clk), .Q(e_out_x[0]) );
  DFQD1 e_out_v_reg ( .D(N150), .CP(clk), .Q(e_out_v) );
  DFKCNQD1 \s_out_data_reg[31]  ( .CN(n1), .D(s[31]), .CP(clk), .Q(
        s_out_data[31]) );
  DFKCNQD1 \s_out_data_reg[30]  ( .CN(n1), .D(s[30]), .CP(clk), .Q(
        s_out_data[30]) );
  DFKCNQD1 \s_out_data_reg[29]  ( .CN(n1), .D(s[29]), .CP(clk), .Q(
        s_out_data[29]) );
  DFKCNQD1 \s_out_data_reg[28]  ( .CN(n1), .D(s[28]), .CP(clk), .Q(
        s_out_data[28]) );
  DFKCNQD1 \s_out_data_reg[27]  ( .CN(n1), .D(s[27]), .CP(clk), .Q(
        s_out_data[27]) );
  DFKCNQD1 \s_out_data_reg[26]  ( .CN(n1), .D(s[26]), .CP(clk), .Q(
        s_out_data[26]) );
  DFKCNQD1 \s_out_data_reg[25]  ( .CN(n1), .D(s[25]), .CP(clk), .Q(
        s_out_data[25]) );
  DFKCNQD1 \s_out_data_reg[24]  ( .CN(n1), .D(s[24]), .CP(clk), .Q(
        s_out_data[24]) );
  DFKCNQD1 \s_out_data_reg[23]  ( .CN(n1), .D(s[23]), .CP(clk), .Q(
        s_out_data[23]) );
  DFKCNQD1 \s_out_data_reg[22]  ( .CN(n1), .D(s[22]), .CP(clk), .Q(
        s_out_data[22]) );
  DFKCNQD1 \s_out_data_reg[21]  ( .CN(n1), .D(s[21]), .CP(clk), .Q(
        s_out_data[21]) );
  DFKCNQD1 \s_out_data_reg[20]  ( .CN(n1), .D(s[20]), .CP(clk), .Q(
        s_out_data[20]) );
  DFKCNQD1 \s_out_data_reg[19]  ( .CN(n1), .D(s[19]), .CP(clk), .Q(
        s_out_data[19]) );
  DFKCNQD1 \s_out_data_reg[18]  ( .CN(n1), .D(s[18]), .CP(clk), .Q(
        s_out_data[18]) );
  DFKCNQD1 \s_out_data_reg[17]  ( .CN(n1), .D(s[17]), .CP(clk), .Q(
        s_out_data[17]) );
  DFKCNQD1 \s_out_data_reg[16]  ( .CN(n1), .D(s[16]), .CP(clk), .Q(
        s_out_data[16]) );
  DFKCNQD1 \s_out_data_reg[15]  ( .CN(n1), .D(s[15]), .CP(clk), .Q(
        s_out_data[15]) );
  DFKCNQD1 \s_out_data_reg[14]  ( .CN(n1), .D(s[14]), .CP(clk), .Q(
        s_out_data[14]) );
  DFKCNQD1 \s_out_data_reg[13]  ( .CN(n1), .D(s[13]), .CP(clk), .Q(
        s_out_data[13]) );
  DFKCNQD1 \s_out_data_reg[12]  ( .CN(n1), .D(s[12]), .CP(clk), .Q(
        s_out_data[12]) );
  DFKCNQD1 \s_out_data_reg[11]  ( .CN(n1), .D(s[11]), .CP(clk), .Q(
        s_out_data[11]) );
  DFKCNQD1 \s_out_data_reg[10]  ( .CN(n1), .D(s[10]), .CP(clk), .Q(
        s_out_data[10]) );
  DFKCNQD1 \s_out_data_reg[9]  ( .CN(n1), .D(s[9]), .CP(clk), .Q(s_out_data[9]) );
  DFKCNQD1 \s_out_data_reg[8]  ( .CN(n1), .D(s[8]), .CP(clk), .Q(s_out_data[8]) );
  DFKCNQD1 \s_out_data_reg[7]  ( .CN(n1), .D(s[7]), .CP(clk), .Q(s_out_data[7]) );
  DFKCNQD1 \s_out_data_reg[6]  ( .CN(n1), .D(s[6]), .CP(clk), .Q(s_out_data[6]) );
  DFKCNQD1 \s_out_data_reg[5]  ( .CN(n1), .D(s[5]), .CP(clk), .Q(s_out_data[5]) );
  DFKCNQD1 \s_out_data_reg[4]  ( .CN(n1), .D(s[4]), .CP(clk), .Q(s_out_data[4]) );
  DFKCNQD1 \s_out_data_reg[3]  ( .CN(n1), .D(s[3]), .CP(clk), .Q(s_out_data[3]) );
  DFKCNQD1 \s_out_data_reg[2]  ( .CN(n1), .D(s[2]), .CP(clk), .Q(s_out_data[2]) );
  DFKCNQD1 \s_out_data_reg[1]  ( .CN(n1), .D(s[1]), .CP(clk), .Q(s_out_data[1]) );
  DFKCNQD1 \s_out_data_reg[0]  ( .CN(n1), .D(s[0]), .CP(clk), .Q(s_out_data[0]) );
  DFKCNQD1 \w_reg[19]  ( .CN(n1), .D(w_in_data[19]), .CP(clk), .Q(w[19]) );
  DFKCNQD1 \w_reg[18]  ( .CN(n1), .D(w_in_data[18]), .CP(clk), .Q(w[18]) );
  DFKCNQD1 \w_reg[17]  ( .CN(n1), .D(w_in_data[17]), .CP(clk), .Q(w[17]) );
  DFKCNQD1 \w_reg[16]  ( .CN(n1), .D(w_in_data[16]), .CP(clk), .Q(w[16]) );
  DFKCNQD1 \w_reg[15]  ( .CN(n1), .D(w_in_data[15]), .CP(clk), .Q(w[15]) );
  DFKCNQD1 \w_reg[14]  ( .CN(n1), .D(w_in_data[14]), .CP(clk), .Q(w[14]) );
  DFKCNQD1 \w_reg[13]  ( .CN(n1), .D(w_in_data[13]), .CP(clk), .Q(w[13]) );
  DFKCNQD1 \w_reg[12]  ( .CN(n1), .D(w_in_data[12]), .CP(clk), .Q(w[12]) );
  DFKCNQD1 \w_reg[11]  ( .CN(n1), .D(w_in_data[11]), .CP(clk), .Q(w[11]) );
  DFKCNQD1 \w_reg[10]  ( .CN(n1), .D(w_in_data[10]), .CP(clk), .Q(w[10]) );
  DFKCNQD1 \w_reg[9]  ( .CN(n1), .D(w_in_data[9]), .CP(clk), .Q(w[9]) );
  DFKCNQD1 \w_reg[35]  ( .CN(n1), .D(w_in_x[1]), .CP(clk), .Q(w[35]) );
  DFKCNQD1 \w_reg[34]  ( .CN(n1), .D(w_in_x[0]), .CP(clk), .Q(w[34]) );
  DFKCNQD1 \w_reg[33]  ( .CN(n1), .D(w_in_y[1]), .CP(clk), .Q(w[33]) );
  DFKCNQD1 \w_reg[32]  ( .CN(n1), .D(w_in_y[0]), .CP(clk), .Q(w[32]) );
  DFKCNQD1 \w_reg[31]  ( .CN(n1), .D(w_in_data[31]), .CP(clk), .Q(w[31]) );
  DFKCNQD1 \w_reg[30]  ( .CN(n1), .D(w_in_data[30]), .CP(clk), .Q(w[30]) );
  DFKCNQD1 \w_reg[29]  ( .CN(n1), .D(w_in_data[29]), .CP(clk), .Q(w[29]) );
  DFKCNQD1 \w_reg[28]  ( .CN(n1), .D(w_in_data[28]), .CP(clk), .Q(w[28]) );
  DFKCNQD1 \w_reg[27]  ( .CN(n1), .D(w_in_data[27]), .CP(clk), .Q(w[27]) );
  DFKCNQD1 \w_reg[26]  ( .CN(n1), .D(w_in_data[26]), .CP(clk), .Q(w[26]) );
  DFKCNQD1 \w_reg[25]  ( .CN(n1), .D(w_in_data[25]), .CP(clk), .Q(w[25]) );
  DFKCNQD1 \w_reg[24]  ( .CN(n1), .D(w_in_data[24]), .CP(clk), .Q(w[24]) );
  DFKCNQD1 \w_reg[23]  ( .CN(n1), .D(w_in_data[23]), .CP(clk), .Q(w[23]) );
  DFKCNQD1 \w_reg[22]  ( .CN(n1), .D(w_in_data[22]), .CP(clk), .Q(w[22]) );
  DFKCNQD1 \w_reg[21]  ( .CN(n1), .D(w_in_data[21]), .CP(clk), .Q(w[21]) );
  DFKCNQD1 \w_reg[20]  ( .CN(n1), .D(w_in_data[20]), .CP(clk), .Q(w[20]) );
  DFKCNQD1 \w_reg[8]  ( .CN(n1), .D(w_in_data[8]), .CP(clk), .Q(w[8]) );
  DFKCNQD1 \w_reg[7]  ( .CN(n1), .D(w_in_data[7]), .CP(clk), .Q(w[7]) );
  DFKCNQD1 \w_reg[6]  ( .CN(n1), .D(w_in_data[6]), .CP(clk), .Q(w[6]) );
  DFKCNQD1 \w_reg[5]  ( .CN(n1), .D(w_in_data[5]), .CP(clk), .Q(w[5]) );
  DFKCNQD1 \w_reg[4]  ( .CN(n1), .D(w_in_data[4]), .CP(clk), .Q(w[4]) );
  DFKCNQD1 \w_reg[3]  ( .CN(n1), .D(w_in_data[3]), .CP(clk), .Q(w[3]) );
  DFKCNQD1 \w_reg[2]  ( .CN(n1), .D(w_in_data[2]), .CP(clk), .Q(w[2]) );
  DFKCNQD1 \w_reg[1]  ( .CN(n1), .D(w_in_data[1]), .CP(clk), .Q(w[1]) );
  DFKCNQD1 \w_reg[0]  ( .CN(n1), .D(w_in_data[0]), .CP(clk), .Q(w[0]) );
  DFKCNQD1 \n_reg[36]  ( .CN(n1), .D(n_in_v), .CP(clk), .Q(n[36]) );
  DFKCNQD1 \w_reg[36]  ( .CN(n1), .D(w_in_v), .CP(clk), .Q(w[36]) );
  DFKCNQD2 \n_reg[33]  ( .CN(n1), .D(n_in_y[1]), .CP(clk), .Q(n[33]) );
  DFKCNQD2 \n_reg[32]  ( .CN(n1), .D(n_in_y[0]), .CP(clk), .Q(n[32]) );
  DFKCNQD2 \n_reg[34]  ( .CN(n1), .D(n_in_x[0]), .CP(clk), .Q(n[34]) );
  DFKCNQD2 \n_reg[35]  ( .CN(n1), .D(n_in_x[1]), .CP(clk), .Q(n[35]) );
  DFKCNQD2 \n_reg[6]  ( .CN(n1), .D(n_in_data[6]), .CP(clk), .Q(n[6]) );
  DFKCNQD2 \n_reg[10]  ( .CN(n1), .D(n_in_data[10]), .CP(clk), .Q(n[10]) );
  DFKCNQD2 \n_reg[9]  ( .CN(n1), .D(n_in_data[9]), .CP(clk), .Q(n[9]) );
  DFKCNQD2 \n_reg[7]  ( .CN(n1), .D(n_in_data[7]), .CP(clk), .Q(n[7]) );
  DFKCNQD2 \n_reg[12]  ( .CN(n1), .D(n_in_data[12]), .CP(clk), .Q(n[12]) );
  DFKCNQD2 \n_reg[11]  ( .CN(n1), .D(n_in_data[11]), .CP(clk), .Q(n[11]) );
  DFKCNQD2 \n_reg[8]  ( .CN(n1), .D(n_in_data[8]), .CP(clk), .Q(n[8]) );
  DFKCNQD2 \n_reg[30]  ( .CN(n1), .D(n_in_data[30]), .CP(clk), .Q(n[30]) );
  DFKCNQD2 \n_reg[29]  ( .CN(n1), .D(n_in_data[29]), .CP(clk), .Q(n[29]) );
  DFKCNQD2 \n_reg[28]  ( .CN(n1), .D(n_in_data[28]), .CP(clk), .Q(n[28]) );
  DFKCNQD2 \n_reg[27]  ( .CN(n1), .D(n_in_data[27]), .CP(clk), .Q(n[27]) );
  DFKCNQD2 \n_reg[26]  ( .CN(n1), .D(n_in_data[26]), .CP(clk), .Q(n[26]) );
  DFKCNQD2 \n_reg[25]  ( .CN(n1), .D(n_in_data[25]), .CP(clk), .Q(n[25]) );
  DFKCNQD2 \n_reg[24]  ( .CN(n1), .D(n_in_data[24]), .CP(clk), .Q(n[24]) );
  DFKCNQD2 \n_reg[1]  ( .CN(n1), .D(n_in_data[1]), .CP(clk), .Q(n[1]) );
  DFKCNQD2 \n_reg[3]  ( .CN(n1), .D(n_in_data[3]), .CP(clk), .Q(n[3]) );
  DFKCNQD2 \n_reg[31]  ( .CN(n1), .D(n_in_data[31]), .CP(clk), .Q(n[31]) );
  DFKCNQD2 \n_reg[23]  ( .CN(n1), .D(n_in_data[23]), .CP(clk), .Q(n[23]) );
  DFKCNQD2 \n_reg[22]  ( .CN(n1), .D(n_in_data[22]), .CP(clk), .Q(n[22]) );
  DFKCNQD2 \n_reg[21]  ( .CN(n1), .D(n_in_data[21]), .CP(clk), .Q(n[21]) );
  DFKCNQD2 \n_reg[20]  ( .CN(n1), .D(n_in_data[20]), .CP(clk), .Q(n[20]) );
  DFKCNQD2 \n_reg[19]  ( .CN(n1), .D(n_in_data[19]), .CP(clk), .Q(n[19]) );
  DFKCNQD2 \n_reg[18]  ( .CN(n1), .D(n_in_data[18]), .CP(clk), .Q(n[18]) );
  DFKCNQD2 \n_reg[17]  ( .CN(n1), .D(n_in_data[17]), .CP(clk), .Q(n[17]) );
  DFKCNQD2 \n_reg[16]  ( .CN(n1), .D(n_in_data[16]), .CP(clk), .Q(n[16]) );
  DFKCNQD2 \n_reg[15]  ( .CN(n1), .D(n_in_data[15]), .CP(clk), .Q(n[15]) );
  DFKCNQD2 \n_reg[14]  ( .CN(n1), .D(n_in_data[14]), .CP(clk), .Q(n[14]) );
  DFKCNQD2 \n_reg[13]  ( .CN(n1), .D(n_in_data[13]), .CP(clk), .Q(n[13]) );
  DFKCNQD2 \n_reg[5]  ( .CN(n1), .D(n_in_data[5]), .CP(clk), .Q(n[5]) );
  DFKCNQD2 \n_reg[4]  ( .CN(n1), .D(n_in_data[4]), .CP(clk), .Q(n[4]) );
  DFKCNQD2 \n_reg[2]  ( .CN(n1), .D(n_in_data[2]), .CP(clk), .Q(n[2]) );
  DFKCNQD2 \n_reg[0]  ( .CN(n1), .D(n_in_data[0]), .CP(clk), .Q(n[0]) );
  INVD2 U3 ( .I(rst), .ZN(n1) );
  INR2D1 U5 ( .A1(e[36]), .B1(n18), .ZN(N150) );
  low_swing_rx U6 ( .i(n6), .o(n15) );
  low_swing_rx U7 ( .i(n6), .o(n16) );
  low_swing_rx U8 ( .i(n7), .o(n17) );
  low_swing_rx U9 ( .i(n8), .o(n18) );
  NR2D1 U10 ( .A1(n19), .A2(n20), .ZN(N113) );
  NR2D1 U11 ( .A1(n19), .A2(n21), .ZN(N151) );
  NR4D0 U12 ( .A1(n3), .A2(n4), .A3(e_out_v), .A4(e[36]), .ZN(done) );
  low_swing_rx U13 ( .i(n2), .o(n14) );
  low_swing_rx U14 ( .i(n2), .o(n13) );
  low_swing_rx U15 ( .i(n11), .o(n6) );
  low_swing_rx U16 ( .i(n11), .o(n7) );
  low_swing_rx U17 ( .i(n11), .o(n8) );
  low_swing_rx U18 ( .i(n9), .o(n19) );
  low_swing_rx U19 ( .i(n10), .o(n9) );
  INVD1 U20 ( .I(s[36]), .ZN(n20) );
  INVD1 U21 ( .I(o_v_c), .ZN(n21) );
  INR2D0 U22 ( .A1(e[34]), .B1(n18), .ZN(N148) );
  INR2D0 U23 ( .A1(e[35]), .B1(n18), .ZN(N149) );
  INR2D0 U24 ( .A1(e[0]), .B1(n14), .ZN(N114) );
  INR2D0 U25 ( .A1(e[1]), .B1(n14), .ZN(N115) );
  INR2D0 U26 ( .A1(e[2]), .B1(n14), .ZN(N116) );
  INR2D0 U27 ( .A1(e[3]), .B1(n13), .ZN(N117) );
  INR2D0 U28 ( .A1(e[4]), .B1(n14), .ZN(N118) );
  INR2D0 U29 ( .A1(e[5]), .B1(n13), .ZN(N119) );
  INR2D0 U30 ( .A1(e[6]), .B1(n13), .ZN(N120) );
  INR2D0 U31 ( .A1(e[7]), .B1(n13), .ZN(N121) );
  INR2D0 U32 ( .A1(e[8]), .B1(n13), .ZN(N122) );
  INR2D0 U33 ( .A1(e[9]), .B1(n13), .ZN(N123) );
  INR2D0 U34 ( .A1(e[10]), .B1(n13), .ZN(N124) );
  INR2D0 U35 ( .A1(e[11]), .B1(n13), .ZN(N125) );
  INR2D0 U36 ( .A1(e[12]), .B1(n17), .ZN(N126) );
  INR2D0 U37 ( .A1(e[13]), .B1(n17), .ZN(N127) );
  INR2D0 U38 ( .A1(e[14]), .B1(n16), .ZN(N128) );
  INR2D0 U39 ( .A1(e[15]), .B1(n17), .ZN(N129) );
  INR2D0 U40 ( .A1(e[16]), .B1(n16), .ZN(N130) );
  INR2D0 U41 ( .A1(e[17]), .B1(n16), .ZN(N131) );
  INR2D0 U42 ( .A1(e[18]), .B1(n16), .ZN(N132) );
  INR2D0 U43 ( .A1(e[19]), .B1(n16), .ZN(N133) );
  INR2D0 U44 ( .A1(e[20]), .B1(n16), .ZN(N134) );
  INR2D0 U45 ( .A1(e[21]), .B1(n16), .ZN(N135) );
  INR2D0 U46 ( .A1(e[22]), .B1(n16), .ZN(N136) );
  INR2D0 U47 ( .A1(e[23]), .B1(n16), .ZN(N137) );
  INR2D0 U48 ( .A1(e[24]), .B1(n16), .ZN(N138) );
  INR2D0 U49 ( .A1(e[25]), .B1(n15), .ZN(N139) );
  INR2D0 U50 ( .A1(e[26]), .B1(n15), .ZN(N140) );
  INR2D0 U51 ( .A1(e[27]), .B1(n15), .ZN(N141) );
  INR2D0 U52 ( .A1(e[28]), .B1(n15), .ZN(N142) );
  INR2D0 U53 ( .A1(e[29]), .B1(n15), .ZN(N143) );
  INR2D0 U54 ( .A1(e[30]), .B1(n15), .ZN(N144) );
  INR2D0 U55 ( .A1(e[31]), .B1(n15), .ZN(N145) );
  INR2D0 U56 ( .A1(e[33]), .B1(n15), .ZN(N147) );
  INR2D0 U57 ( .A1(e[32]), .B1(n15), .ZN(N146) );
  INR2D0 U58 ( .A1(s[34]), .B1(n14), .ZN(N111) );
  INR2D0 U59 ( .A1(s[32]), .B1(n14), .ZN(N109) );
  INR2D0 U60 ( .A1(s[33]), .B1(n14), .ZN(N110) );
  INR2D0 U61 ( .A1(s[35]), .B1(n14), .ZN(N112) );
  IND4D1 U62 ( .A1(o_v), .B1(n20), .B2(n21), .B3(n5), .ZN(n3) );
  NR3D0 U63 ( .A1(s_out_v), .A2(w_in_v), .A3(w[36]), .ZN(n5) );
  low_swing_rx U64 ( .i(n12), .o(n2) );
  low_swing_rx U65 ( .i(rst), .o(n12) );
  low_swing_rx U66 ( .i(rst), .o(n11) );
  low_swing_rx U67 ( .i(rst), .o(n10) );
  TIEL U68 ( .ZN(net3432) );
endmodule


module token_bucket_SIGMA3_RATE20_0 ( clk, rst, consume, token_available );
  input clk, rst, consume;
  output token_available;
  wire   N4, N5, N6, N7, N8, N9, N34, N35, N36, n4, n5, n6, n7, n8, n9, n10,
         \r62/carry[4] , \r62/carry[3] , \r62/carry[2] , n1, n2, n3, n11;
  wire   [4:0] rate_counter;
  wire   [1:0] number_tokens;

  OR2D1 U3 ( .A1(number_tokens[0]), .A2(number_tokens[1]), .Z(token_available)
         );
  CKXOR2D1 U6 ( .A1(n7), .A2(number_tokens[1]), .Z(n5) );
  XNR2D1 U11 ( .A1(number_tokens[0]), .A2(N9), .ZN(n8) );
  DFQD1 \number_tokens_reg[0]  ( .D(n10), .CP(clk), .Q(number_tokens[0]) );
  DFQD1 \number_tokens_reg[1]  ( .D(n9), .CP(clk), .Q(number_tokens[1]) );
  DFQD1 \rate_counter_reg[2]  ( .D(N36), .CP(clk), .Q(rate_counter[2]) );
  DFQD1 \rate_counter_reg[1]  ( .D(N35), .CP(clk), .Q(rate_counter[1]) );
  DFD1 \rate_counter_reg[0]  ( .D(N34), .CP(clk), .Q(rate_counter[0]), .QN(N4)
         );
  DFKCNQD1 \rate_counter_reg[3]  ( .CN(n1), .D(N7), .CP(clk), .Q(
        rate_counter[3]) );
  DFKCNQD1 \rate_counter_reg[4]  ( .CN(n1), .D(N8), .CP(clk), .Q(
        rate_counter[4]) );
  CKND0 U4 ( .I(rst), .ZN(n1) );
  ND2D1 U5 ( .A1(consume), .A2(n8), .ZN(n7) );
  OAI211D1 U7 ( .A1(consume), .A2(n8), .B(n7), .C(n6), .ZN(n10) );
  INVD1 U8 ( .I(n4), .ZN(n11) );
  INR2D1 U9 ( .A1(N6), .B1(n2), .ZN(N36) );
  INR2D1 U10 ( .A1(N5), .B1(n2), .ZN(N35) );
  INR2D1 U12 ( .A1(N4), .B1(n2), .ZN(N34) );
  OAI221D0 U13 ( .A1(consume), .A2(n4), .B1(n11), .B2(n5), .C(n6), .ZN(n9) );
  HA1D0 U14 ( .A(rate_counter[2]), .B(\r62/carry[2] ), .CO(\r62/carry[3] ), 
        .S(N6) );
  HA1D0 U15 ( .A(rate_counter[1]), .B(rate_counter[0]), .CO(\r62/carry[2] ), 
        .S(N5) );
  HA1D0 U16 ( .A(rate_counter[3]), .B(\r62/carry[3] ), .CO(\r62/carry[4] ), 
        .S(N7) );
  AOI21D1 U17 ( .A1(n11), .A2(number_tokens[1]), .B(n2), .ZN(n6) );
  ND2D1 U18 ( .A1(number_tokens[0]), .A2(N9), .ZN(n4) );
  low_swing_rx U19 ( .i(rst), .o(n2) );
  CKXOR2D0 U20 ( .A1(\r62/carry[4] ), .A2(rate_counter[4]), .Z(N8) );
  CKND2D0 U21 ( .A1(N8), .A2(N6), .ZN(n3) );
  NR4D0 U22 ( .A1(n3), .A2(N4), .A3(N7), .A4(N5), .ZN(N9) );
endmodule


module client_SIGMA3_RATE20_VC_W3_X_W2_Y_W2_X0_Y0_D_W32_N_PACKETS128 ( clk, 
        rst, i_ack, i_v, i_vc, i_x, i_y, i_data, i_b, done, o_v, o_x, o_y, 
        o_data );
  output [2:0] i_vc;
  output [1:0] i_x;
  output [1:0] i_y;
  output [31:0] i_data;
  output [2:0] i_b;
  input [1:0] o_x;
  input [1:0] o_y;
  input [31:0] o_data;
  input clk, rst, i_ack, o_v;
  output i_v, done;
  wire   \*Logic0* , i_v, token_avail, n9, n10, n11, n12, n13, n14, n15, n16,
         n17, n18, n19, n20, n21, n22, n23, n24, n25, n26, n27, n28, n29, n30,
         n31, n32, n33, n34, n35, n36, n37, n38, n39, n40, n41, n42, n43, n44,
         n45, n46, n47, n48, n49, n50, n51, n52, n53, n54, n55, n56, n57, n58,
         n59, n60, n61, n62, n1, n2, n3, n4, n5, n6, n7, n8;
  assign done = \*Logic0* ;
  assign i_b[1] = \*Logic0* ;
  assign i_b[2] = \*Logic0* ;
  assign i_b[0] = i_v;

  MOAI22D1 U3 ( .A1(n9), .A2(n8), .B1(i_y[0]), .B2(n10), .ZN(n23) );
  CKXOR2D1 U4 ( .A1(n11), .A2(o_y[0]), .Z(n9) );
  MOAI22D1 U5 ( .A1(n12), .A2(n8), .B1(i_y[1]), .B2(n10), .ZN(n24) );
  CKXOR2D1 U6 ( .A1(o_y[1]), .A2(n13), .Z(n12) );
  MOAI22D1 U10 ( .A1(n16), .A2(n8), .B1(i_x[1]), .B2(n10), .ZN(n26) );
  CKXOR2D1 U11 ( .A1(o_x[1]), .A2(n17), .Z(n16) );
  CKXOR2D1 U17 ( .A1(n7), .A2(o_data[0]), .Z(n18) );
  AN2XD1 U51 ( .A1(o_v), .A2(n14), .Z(n21) );
  AO21D1 U52 ( .A1(n7), .A2(n14), .B(n10), .Z(n62) );
  token_bucket_SIGMA3_RATE20_0 regulator ( .clk(clk), .rst(rst), .consume(n7), 
        .token_available(token_avail) );
  DFQD1 \i_vc_r_reg[2]  ( .D(n29), .CP(clk), .Q(i_vc[2]) );
  DFQD1 \i_vc_r_reg[1]  ( .D(n28), .CP(clk), .Q(i_vc[1]) );
  DFQD1 \i_vc_r_reg[0]  ( .D(n27), .CP(clk), .Q(i_vc[0]) );
  DFQD1 \i_d_r_reg[31]  ( .D(n30), .CP(clk), .Q(i_data[31]) );
  DFQD1 \i_d_r_reg[30]  ( .D(n31), .CP(clk), .Q(i_data[30]) );
  DFQD1 \i_d_r_reg[29]  ( .D(n32), .CP(clk), .Q(i_data[29]) );
  DFQD1 \i_d_r_reg[28]  ( .D(n33), .CP(clk), .Q(i_data[28]) );
  DFQD1 \i_d_r_reg[27]  ( .D(n34), .CP(clk), .Q(i_data[27]) );
  DFQD1 \i_d_r_reg[26]  ( .D(n35), .CP(clk), .Q(i_data[26]) );
  DFQD1 \i_d_r_reg[25]  ( .D(n36), .CP(clk), .Q(i_data[25]) );
  DFQD1 \i_d_r_reg[24]  ( .D(n37), .CP(clk), .Q(i_data[24]) );
  DFQD1 \i_d_r_reg[23]  ( .D(n38), .CP(clk), .Q(i_data[23]) );
  DFQD1 \i_d_r_reg[22]  ( .D(n39), .CP(clk), .Q(i_data[22]) );
  DFQD1 \i_d_r_reg[21]  ( .D(n40), .CP(clk), .Q(i_data[21]) );
  DFQD1 \i_d_r_reg[20]  ( .D(n41), .CP(clk), .Q(i_data[20]) );
  DFQD1 \i_d_r_reg[19]  ( .D(n42), .CP(clk), .Q(i_data[19]) );
  DFQD1 \i_d_r_reg[18]  ( .D(n43), .CP(clk), .Q(i_data[18]) );
  DFQD1 \i_d_r_reg[17]  ( .D(n44), .CP(clk), .Q(i_data[17]) );
  DFQD1 \i_d_r_reg[16]  ( .D(n45), .CP(clk), .Q(i_data[16]) );
  DFQD1 \i_d_r_reg[15]  ( .D(n46), .CP(clk), .Q(i_data[15]) );
  DFQD1 \i_d_r_reg[14]  ( .D(n47), .CP(clk), .Q(i_data[14]) );
  DFQD1 \i_d_r_reg[13]  ( .D(n48), .CP(clk), .Q(i_data[13]) );
  DFQD1 \i_d_r_reg[12]  ( .D(n49), .CP(clk), .Q(i_data[12]) );
  DFQD1 \i_d_r_reg[11]  ( .D(n50), .CP(clk), .Q(i_data[11]) );
  DFQD1 \i_d_r_reg[10]  ( .D(n51), .CP(clk), .Q(i_data[10]) );
  DFQD1 \i_d_r_reg[9]  ( .D(n52), .CP(clk), .Q(i_data[9]) );
  DFQD1 \i_d_r_reg[8]  ( .D(n53), .CP(clk), .Q(i_data[8]) );
  DFQD1 \i_d_r_reg[7]  ( .D(n54), .CP(clk), .Q(i_data[7]) );
  DFQD1 \i_d_r_reg[6]  ( .D(n55), .CP(clk), .Q(i_data[6]) );
  DFQD1 \i_d_r_reg[5]  ( .D(n56), .CP(clk), .Q(i_data[5]) );
  DFQD1 \i_d_r_reg[4]  ( .D(n57), .CP(clk), .Q(i_data[4]) );
  DFQD1 \i_d_r_reg[3]  ( .D(n58), .CP(clk), .Q(i_data[3]) );
  DFQD1 \i_d_r_reg[2]  ( .D(n59), .CP(clk), .Q(i_data[2]) );
  DFQD1 \i_d_r_reg[1]  ( .D(n60), .CP(clk), .Q(i_data[1]) );
  DFQD1 \i_d_r_reg[0]  ( .D(n61), .CP(clk), .Q(i_data[0]) );
  DFQD1 \i_y_r_reg[0]  ( .D(n23), .CP(clk), .Q(i_y[0]) );
  DFQD1 \i_y_r_reg[1]  ( .D(n24), .CP(clk), .Q(i_y[1]) );
  DFQD1 \i_x_r_reg[1]  ( .D(n26), .CP(clk), .Q(i_x[1]) );
  DFQD1 \i_x_r_reg[0]  ( .D(n25), .CP(clk), .Q(i_x[0]) );
  DFQD1 waiting_for_ack_reg ( .D(n62), .CP(clk), .Q(i_v) );
  low_swing_rx U7 ( .i(n21), .o(n1) );
  low_swing_rx U8 ( .i(n21), .o(n2) );
  low_swing_rx U9 ( .i(n21), .o(n3) );
  low_swing_rx U12 ( .i(n20), .o(n6) );
  low_swing_rx U13 ( .i(n20), .o(n5) );
  low_swing_rx U14 ( .i(n20), .o(n4) );
  INVD1 U15 ( .I(n11), .ZN(n7) );
  OAI21D1 U16 ( .A1(n7), .A2(n18), .B(n14), .ZN(n19) );
  INVD1 U18 ( .I(n14), .ZN(n8) );
  INR2D1 U19 ( .A1(n22), .B1(rst), .ZN(n14) );
  IND2D1 U20 ( .A1(i_ack), .B1(i_v), .ZN(n22) );
  AO22D0 U21 ( .A1(i_data[1]), .A2(n6), .B1(o_data[1]), .B2(n1), .Z(n60) );
  AO22D0 U22 ( .A1(i_data[2]), .A2(n6), .B1(o_data[2]), .B2(n1), .Z(n59) );
  AO22D0 U23 ( .A1(i_data[3]), .A2(n6), .B1(o_data[3]), .B2(n1), .Z(n58) );
  AO22D0 U24 ( .A1(i_data[4]), .A2(n6), .B1(o_data[4]), .B2(n1), .Z(n57) );
  AO22D0 U25 ( .A1(i_data[5]), .A2(n6), .B1(o_data[5]), .B2(n1), .Z(n56) );
  AO22D0 U26 ( .A1(i_data[6]), .A2(n6), .B1(o_data[6]), .B2(n1), .Z(n55) );
  AO22D0 U27 ( .A1(i_data[7]), .A2(n6), .B1(o_data[7]), .B2(n1), .Z(n54) );
  AO22D0 U28 ( .A1(i_data[8]), .A2(n5), .B1(o_data[8]), .B2(n1), .Z(n53) );
  AO22D0 U29 ( .A1(i_data[9]), .A2(n5), .B1(o_data[9]), .B2(n1), .Z(n52) );
  AO22D0 U30 ( .A1(i_data[10]), .A2(n5), .B1(o_data[10]), .B2(n1), .Z(n51) );
  AO22D0 U31 ( .A1(i_data[11]), .A2(n5), .B1(o_data[11]), .B2(n1), .Z(n50) );
  AO22D0 U32 ( .A1(i_data[12]), .A2(n5), .B1(o_data[12]), .B2(n1), .Z(n49) );
  AO22D0 U33 ( .A1(i_data[13]), .A2(n5), .B1(o_data[13]), .B2(n2), .Z(n48) );
  AO22D0 U34 ( .A1(i_data[14]), .A2(n5), .B1(o_data[14]), .B2(n2), .Z(n47) );
  AO22D0 U35 ( .A1(i_data[15]), .A2(n5), .B1(o_data[15]), .B2(n2), .Z(n46) );
  AO22D0 U36 ( .A1(i_data[16]), .A2(n5), .B1(o_data[16]), .B2(n2), .Z(n45) );
  AO22D0 U37 ( .A1(i_data[17]), .A2(n5), .B1(o_data[17]), .B2(n2), .Z(n44) );
  AO22D0 U38 ( .A1(i_data[18]), .A2(n5), .B1(o_data[18]), .B2(n2), .Z(n43) );
  AO22D0 U39 ( .A1(i_data[19]), .A2(n5), .B1(o_data[19]), .B2(n2), .Z(n42) );
  AO22D0 U40 ( .A1(i_data[20]), .A2(n4), .B1(o_data[20]), .B2(n2), .Z(n41) );
  AO22D0 U41 ( .A1(i_data[21]), .A2(n4), .B1(o_data[21]), .B2(n2), .Z(n40) );
  AO22D0 U42 ( .A1(i_data[22]), .A2(n4), .B1(o_data[22]), .B2(n2), .Z(n39) );
  AO22D0 U43 ( .A1(i_data[23]), .A2(n4), .B1(o_data[23]), .B2(n2), .Z(n38) );
  AO22D0 U44 ( .A1(i_data[24]), .A2(n4), .B1(o_data[24]), .B2(n2), .Z(n37) );
  AO22D0 U45 ( .A1(i_data[25]), .A2(n4), .B1(o_data[25]), .B2(n2), .Z(n36) );
  AO22D0 U46 ( .A1(i_data[26]), .A2(n4), .B1(o_data[26]), .B2(n3), .Z(n35) );
  AO22D0 U47 ( .A1(i_data[27]), .A2(n4), .B1(o_data[27]), .B2(n3), .Z(n34) );
  AO22D0 U48 ( .A1(i_data[28]), .A2(n4), .B1(o_data[28]), .B2(n3), .Z(n33) );
  AO22D0 U49 ( .A1(i_data[29]), .A2(n4), .B1(o_data[29]), .B2(n3), .Z(n32) );
  AO22D0 U50 ( .A1(i_data[30]), .A2(n4), .B1(o_data[30]), .B2(n3), .Z(n31) );
  AO22D0 U53 ( .A1(i_data[31]), .A2(n4), .B1(o_data[31]), .B2(n3), .Z(n30) );
  AO22D0 U54 ( .A1(o_data[0]), .A2(n1), .B1(i_data[0]), .B2(n6), .Z(n61) );
  NR2D1 U55 ( .A1(rst), .A2(n14), .ZN(n20) );
  ND2D1 U56 ( .A1(token_avail), .A2(n22), .ZN(n11) );
  ND2D1 U57 ( .A1(n7), .A2(o_y[0]), .ZN(n13) );
  IOA21D1 U58 ( .A1(i_vc[1]), .A2(n10), .B(n19), .ZN(n28) );
  IOA21D1 U59 ( .A1(i_vc[2]), .A2(n10), .B(n19), .ZN(n29) );
  AO22D0 U60 ( .A1(n18), .A2(n14), .B1(i_vc[0]), .B2(n10), .Z(n27) );
  AO22D0 U61 ( .A1(i_x[0]), .A2(n10), .B1(n14), .B2(n15), .Z(n25) );
  XOR3D1 U62 ( .A1(o_x[0]), .A2(o_v), .A3(i_ack), .Z(n15) );
  NR2D1 U63 ( .A1(n22), .A2(rst), .ZN(n10) );
  ND2D1 U64 ( .A1(i_ack), .A2(o_v), .ZN(n17) );
  TIEL U65 ( .ZN(\*Logic0* ) );
endmodule


module dor_X_W2_Y_W2_X1_Y0 ( n_x, n_y, n_v, w_x, w_y, w_v, i_x, i_y, i_v, e_v, 
        s_v, o_v, n2s, w2s, w2e, i_ack );
  input [1:0] n_x;
  input [1:0] n_y;
  input [1:0] w_x;
  input [1:0] w_y;
  input [1:0] i_x;
  input [1:0] i_y;
  input n_v, w_v, i_v;
  output e_v, s_v, o_v, n2s, w2s, w2e, i_ack;
  wire   i_v, n7, n8, n9, n10, n11, n12, n13, n14, n15, n1, n2, n5, n6, n16,
         n17;
  assign i_ack = i_v;

  OR2D1 U11 ( .A1(w_y[0]), .A2(w_y[1]), .Z(n13) );
  NR2D0 U3 ( .A1(n_y[1]), .A2(n_y[0]), .ZN(n14) );
  IND3D0 U4 ( .A1(n_x[1]), .B1(n_x[0]), .B2(n14), .ZN(n10) );
  INVD1 U5 ( .I(n1), .ZN(w2s) );
  ND2D1 U6 ( .A1(n11), .A2(n12), .ZN(n9) );
  OR2D1 U7 ( .A1(n16), .A2(n15), .Z(n1) );
  OAI21D1 U8 ( .A1(n16), .A2(n2), .B(n7), .ZN(w2e) );
  OAI211D1 U9 ( .A1(n11), .A2(n5), .B(n7), .C(n2), .ZN(e_v) );
  INVD1 U10 ( .I(n2s), .ZN(n2) );
  IND3D1 U12 ( .A1(i_y[1]), .B1(n11), .B2(n6), .ZN(n12) );
  INVD1 U13 ( .I(i_y[0]), .ZN(n6) );
  INR2D1 U14 ( .A1(i_x[0]), .B1(i_x[1]), .ZN(n11) );
  OAI222D0 U15 ( .A1(n8), .A2(n1), .B1(n5), .B2(n9), .C1(n17), .C2(n2), .ZN(
        s_v) );
  NR2D1 U16 ( .A1(w_y[0]), .A2(w_y[1]), .ZN(n8) );
  INVD1 U17 ( .I(n10), .ZN(n17) );
  OAI222D0 U18 ( .A1(n1), .A2(n13), .B1(n5), .B2(n12), .C1(n2), .C2(n10), .ZN(
        o_v) );
  IND2D1 U19 ( .A1(w_x[1]), .B1(w_x[0]), .ZN(n15) );
  INVD1 U20 ( .I(w_v), .ZN(n16) );
  ND2D1 U21 ( .A1(w_v), .A2(n15), .ZN(n7) );
  low_swing_rx U22 ( .i(n_v), .o(n2s) );
  INVD1 U23 ( .I(i_v), .ZN(n5) );
endmodule


module torus_switch_X_W2_Y_W2_D_W32_X1_Y0 ( clk, rst, n_in_v, n_in_x, n_in_y, 
        n_in_data, w_in_v, w_in_x, w_in_y, w_in_data, i_v, i_x, i_y, i_data, 
        i_ack, o_v, s_out_v, s_out_x, s_out_y, s_out_data, e_out_v, e_out_x, 
        e_out_y, e_out_data, done );
  input [1:0] n_in_x;
  input [1:0] n_in_y;
  input [31:0] n_in_data;
  input [1:0] w_in_x;
  input [1:0] w_in_y;
  input [31:0] w_in_data;
  input [1:0] i_x;
  input [1:0] i_y;
  input [31:0] i_data;
  output [1:0] s_out_x;
  output [1:0] s_out_y;
  output [31:0] s_out_data;
  output [1:0] e_out_x;
  output [1:0] e_out_y;
  output [31:0] e_out_data;
  input clk, rst, n_in_v, w_in_v, i_v;
  output i_ack, o_v, s_out_v, e_out_v, done;
  wire   o_v_c, n2s, w2s, w2e, N77, N78, N79, N80, N81, N82, N83, N84, N85,
         N86, N87, N88, N89, N90, N91, N92, N93, N94, N95, N96, N97, N98, N99,
         N100, N101, N102, N103, N104, N105, N106, N107, N108, N109, N110,
         N111, N112, N113, N114, N115, N116, N117, N118, N119, N120, N121,
         N122, N123, N124, N125, N126, N127, N128, N129, N130, N131, N132,
         N133, N134, N135, N136, N137, N138, N139, N140, N141, N142, N143,
         N144, N145, N146, N147, N148, N149, N150, N151, net3360, n3, n4, n5,
         n1, n2, n6, n7, n8, n9, n10, n11, n12, n13, n14, n15, n16, n17, n18,
         n19, n20, n21, n22, n23, n24;
  wire   [36:0] n;
  wire   [36:0] w;
  tri   [36:0] e;
  tri   [36:0] s;

  torus_xbar_1b \genblk1[0].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[0]), .p2e(
        net3360), .p2s(net3360), .pi(i_data[0]), .w2e(w2e), .w2s(w2s), .wi(
        w[0]), .eo(e[0]), .so(s[0]) );
  torus_xbar_1b \genblk1[1].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[1]), .p2e(
        net3360), .p2s(net3360), .pi(i_data[1]), .w2e(w2e), .w2s(w2s), .wi(
        w[1]), .eo(e[1]), .so(s[1]) );
  torus_xbar_1b \genblk1[2].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[2]), .p2e(
        net3360), .p2s(net3360), .pi(i_data[2]), .w2e(w2e), .w2s(w2s), .wi(
        w[2]), .eo(e[2]), .so(s[2]) );
  torus_xbar_1b \genblk1[3].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[3]), .p2e(
        net3360), .p2s(net3360), .pi(i_data[3]), .w2e(w2e), .w2s(w2s), .wi(
        w[3]), .eo(e[3]), .so(s[3]) );
  torus_xbar_1b \genblk1[4].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[4]), .p2e(
        net3360), .p2s(net3360), .pi(i_data[4]), .w2e(w2e), .w2s(w2s), .wi(
        w[4]), .eo(e[4]), .so(s[4]) );
  torus_xbar_1b \genblk1[5].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[5]), .p2e(
        net3360), .p2s(net3360), .pi(i_data[5]), .w2e(w2e), .w2s(w2s), .wi(
        w[5]), .eo(e[5]), .so(s[5]) );
  torus_xbar_1b \genblk1[6].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[6]), .p2e(
        net3360), .p2s(net3360), .pi(i_data[6]), .w2e(w2e), .w2s(w2s), .wi(
        w[6]), .eo(e[6]), .so(s[6]) );
  torus_xbar_1b \genblk1[7].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[7]), .p2e(
        net3360), .p2s(net3360), .pi(i_data[7]), .w2e(w2e), .w2s(w2s), .wi(
        w[7]), .eo(e[7]), .so(s[7]) );
  torus_xbar_1b \genblk1[8].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[8]), .p2e(
        net3360), .p2s(net3360), .pi(i_data[8]), .w2e(w2e), .w2s(w2s), .wi(
        w[8]), .eo(e[8]), .so(s[8]) );
  torus_xbar_1b \genblk1[9].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[9]), .p2e(
        net3360), .p2s(net3360), .pi(i_data[9]), .w2e(w2e), .w2s(w2s), .wi(
        w[9]), .eo(e[9]), .so(s[9]) );
  torus_xbar_1b \genblk1[10].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[10]), .p2e(
        net3360), .p2s(net3360), .pi(i_data[10]), .w2e(w2e), .w2s(w2s), .wi(
        w[10]), .eo(e[10]), .so(s[10]) );
  torus_xbar_1b \genblk1[11].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[11]), .p2e(
        net3360), .p2s(net3360), .pi(i_data[11]), .w2e(w2e), .w2s(w2s), .wi(
        w[11]), .eo(e[11]), .so(s[11]) );
  torus_xbar_1b \genblk1[12].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[12]), .p2e(
        net3360), .p2s(net3360), .pi(i_data[12]), .w2e(w2e), .w2s(w2s), .wi(
        w[12]), .eo(e[12]), .so(s[12]) );
  torus_xbar_1b \genblk1[13].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[13]), .p2e(
        net3360), .p2s(net3360), .pi(i_data[13]), .w2e(w2e), .w2s(w2s), .wi(
        w[13]), .eo(e[13]), .so(s[13]) );
  torus_xbar_1b \genblk1[14].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[14]), .p2e(
        net3360), .p2s(net3360), .pi(i_data[14]), .w2e(w2e), .w2s(w2s), .wi(
        w[14]), .eo(e[14]), .so(s[14]) );
  torus_xbar_1b \genblk1[15].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[15]), .p2e(
        net3360), .p2s(net3360), .pi(i_data[15]), .w2e(w2e), .w2s(w2s), .wi(
        w[15]), .eo(e[15]), .so(s[15]) );
  torus_xbar_1b \genblk1[16].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[16]), .p2e(
        net3360), .p2s(net3360), .pi(i_data[16]), .w2e(w2e), .w2s(w2s), .wi(
        w[16]), .eo(e[16]), .so(s[16]) );
  torus_xbar_1b \genblk1[17].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[17]), .p2e(
        net3360), .p2s(net3360), .pi(i_data[17]), .w2e(w2e), .w2s(w2s), .wi(
        w[17]), .eo(e[17]), .so(s[17]) );
  torus_xbar_1b \genblk1[18].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[18]), .p2e(
        net3360), .p2s(net3360), .pi(i_data[18]), .w2e(w2e), .w2s(w2s), .wi(
        w[18]), .eo(e[18]), .so(s[18]) );
  torus_xbar_1b \genblk1[19].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[19]), .p2e(
        net3360), .p2s(net3360), .pi(i_data[19]), .w2e(w2e), .w2s(w2s), .wi(
        w[19]), .eo(e[19]), .so(s[19]) );
  torus_xbar_1b \genblk1[20].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[20]), .p2e(
        net3360), .p2s(net3360), .pi(i_data[20]), .w2e(w2e), .w2s(w2s), .wi(
        w[20]), .eo(e[20]), .so(s[20]) );
  torus_xbar_1b \genblk1[21].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[21]), .p2e(
        net3360), .p2s(net3360), .pi(i_data[21]), .w2e(w2e), .w2s(w2s), .wi(
        w[21]), .eo(e[21]), .so(s[21]) );
  torus_xbar_1b \genblk1[22].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[22]), .p2e(
        net3360), .p2s(net3360), .pi(i_data[22]), .w2e(w2e), .w2s(w2s), .wi(
        w[22]), .eo(e[22]), .so(s[22]) );
  torus_xbar_1b \genblk1[23].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[23]), .p2e(
        net3360), .p2s(net3360), .pi(i_data[23]), .w2e(w2e), .w2s(w2s), .wi(
        w[23]), .eo(e[23]), .so(s[23]) );
  torus_xbar_1b \genblk1[24].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[24]), .p2e(
        net3360), .p2s(net3360), .pi(i_data[24]), .w2e(w2e), .w2s(w2s), .wi(
        w[24]), .eo(e[24]), .so(s[24]) );
  torus_xbar_1b \genblk1[25].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[25]), .p2e(
        net3360), .p2s(net3360), .pi(i_data[25]), .w2e(w2e), .w2s(w2s), .wi(
        w[25]), .eo(e[25]), .so(s[25]) );
  torus_xbar_1b \genblk1[26].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[26]), .p2e(
        net3360), .p2s(net3360), .pi(i_data[26]), .w2e(w2e), .w2s(w2s), .wi(
        w[26]), .eo(e[26]), .so(s[26]) );
  torus_xbar_1b \genblk1[27].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[27]), .p2e(
        net3360), .p2s(net3360), .pi(i_data[27]), .w2e(w2e), .w2s(w2s), .wi(
        w[27]), .eo(e[27]), .so(s[27]) );
  torus_xbar_1b \genblk1[28].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[28]), .p2e(
        net3360), .p2s(net3360), .pi(i_data[28]), .w2e(w2e), .w2s(w2s), .wi(
        w[28]), .eo(e[28]), .so(s[28]) );
  torus_xbar_1b \genblk1[29].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[29]), .p2e(
        net3360), .p2s(net3360), .pi(i_data[29]), .w2e(w2e), .w2s(w2s), .wi(
        w[29]), .eo(e[29]), .so(s[29]) );
  torus_xbar_1b \genblk1[30].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[30]), .p2e(
        net3360), .p2s(net3360), .pi(i_data[30]), .w2e(w2e), .w2s(w2s), .wi(
        w[30]), .eo(e[30]), .so(s[30]) );
  torus_xbar_1b \genblk1[31].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[31]), .p2e(
        net3360), .p2s(net3360), .pi(i_data[31]), .w2e(w2e), .w2s(w2s), .wi(
        w[31]), .eo(e[31]), .so(s[31]) );
  torus_xbar_1b \genblk1[32].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[32]), .p2e(
        net3360), .p2s(net3360), .pi(i_y[0]), .w2e(w2e), .w2s(w2s), .wi(w[32]), 
        .eo(e[32]), .so(s[32]) );
  torus_xbar_1b \genblk1[33].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[33]), .p2e(
        net3360), .p2s(net3360), .pi(i_y[1]), .w2e(w2e), .w2s(w2s), .wi(w[33]), 
        .eo(e[33]), .so(s[33]) );
  torus_xbar_1b \genblk1[34].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[34]), .p2e(
        net3360), .p2s(net3360), .pi(i_x[0]), .w2e(w2e), .w2s(w2s), .wi(w[34]), 
        .eo(e[34]), .so(s[34]) );
  torus_xbar_1b \genblk1[35].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[35]), .p2e(
        net3360), .p2s(net3360), .pi(i_x[1]), .w2e(w2e), .w2s(w2s), .wi(w[35]), 
        .eo(e[35]), .so(s[35]) );
  OR3D1 U4 ( .A1(n_in_v), .A2(n[36]), .A3(i_v), .Z(n4) );
  dor_X_W2_Y_W2_X1_Y0 u_dor ( .n_x(n[35:34]), .n_y(n[33:32]), .n_v(n[36]), 
        .w_x(w[35:34]), .w_y(w[33:32]), .w_v(w[36]), .i_x(i_x), .i_y(i_y), 
        .i_v(i_v), .e_v(e[36]), .s_v(s[36]), .o_v(o_v_c), .n2s(n2s), .w2s(w2s), 
        .w2e(w2e), .i_ack(i_ack) );
  DFQD1 o_v_reg ( .D(N151), .CP(clk), .Q(o_v) );
  DFQD1 \s_out_data_reg[6]  ( .D(N83), .CP(clk), .Q(s_out_data[6]) );
  DFQD1 \s_out_data_reg[31]  ( .D(N108), .CP(clk), .Q(s_out_data[31]) );
  DFQD1 \s_out_data_reg[30]  ( .D(N107), .CP(clk), .Q(s_out_data[30]) );
  DFQD1 \s_out_data_reg[29]  ( .D(N106), .CP(clk), .Q(s_out_data[29]) );
  DFQD1 \s_out_data_reg[28]  ( .D(N105), .CP(clk), .Q(s_out_data[28]) );
  DFQD1 \s_out_data_reg[27]  ( .D(N104), .CP(clk), .Q(s_out_data[27]) );
  DFQD1 \s_out_data_reg[26]  ( .D(N103), .CP(clk), .Q(s_out_data[26]) );
  DFQD1 \s_out_data_reg[25]  ( .D(N102), .CP(clk), .Q(s_out_data[25]) );
  DFQD1 \s_out_data_reg[24]  ( .D(N101), .CP(clk), .Q(s_out_data[24]) );
  DFQD1 \s_out_data_reg[23]  ( .D(N100), .CP(clk), .Q(s_out_data[23]) );
  DFQD1 \s_out_data_reg[22]  ( .D(N99), .CP(clk), .Q(s_out_data[22]) );
  DFQD1 \s_out_data_reg[21]  ( .D(N98), .CP(clk), .Q(s_out_data[21]) );
  DFQD1 \s_out_data_reg[20]  ( .D(N97), .CP(clk), .Q(s_out_data[20]) );
  DFQD1 \s_out_data_reg[19]  ( .D(N96), .CP(clk), .Q(s_out_data[19]) );
  DFQD1 \s_out_data_reg[18]  ( .D(N95), .CP(clk), .Q(s_out_data[18]) );
  DFQD1 \s_out_data_reg[17]  ( .D(N94), .CP(clk), .Q(s_out_data[17]) );
  DFQD1 \s_out_data_reg[16]  ( .D(N93), .CP(clk), .Q(s_out_data[16]) );
  DFQD1 \s_out_data_reg[15]  ( .D(N92), .CP(clk), .Q(s_out_data[15]) );
  DFQD1 \s_out_data_reg[14]  ( .D(N91), .CP(clk), .Q(s_out_data[14]) );
  DFQD1 \s_out_data_reg[13]  ( .D(N90), .CP(clk), .Q(s_out_data[13]) );
  DFQD1 \s_out_data_reg[12]  ( .D(N89), .CP(clk), .Q(s_out_data[12]) );
  DFQD1 \s_out_data_reg[11]  ( .D(N88), .CP(clk), .Q(s_out_data[11]) );
  DFQD1 \s_out_data_reg[10]  ( .D(N87), .CP(clk), .Q(s_out_data[10]) );
  DFQD1 \s_out_data_reg[9]  ( .D(N86), .CP(clk), .Q(s_out_data[9]) );
  DFQD1 \s_out_data_reg[8]  ( .D(N85), .CP(clk), .Q(s_out_data[8]) );
  DFQD1 \s_out_data_reg[7]  ( .D(N84), .CP(clk), .Q(s_out_data[7]) );
  DFQD1 \s_out_data_reg[5]  ( .D(N82), .CP(clk), .Q(s_out_data[5]) );
  DFQD1 \s_out_data_reg[4]  ( .D(N81), .CP(clk), .Q(s_out_data[4]) );
  DFQD1 \s_out_data_reg[3]  ( .D(N80), .CP(clk), .Q(s_out_data[3]) );
  DFQD1 \s_out_data_reg[2]  ( .D(N79), .CP(clk), .Q(s_out_data[2]) );
  DFQD1 \s_out_data_reg[1]  ( .D(N78), .CP(clk), .Q(s_out_data[1]) );
  DFQD1 \s_out_x_reg[0]  ( .D(N111), .CP(clk), .Q(s_out_x[0]) );
  DFQD1 \s_out_y_reg[1]  ( .D(N110), .CP(clk), .Q(s_out_y[1]) );
  DFQD1 \s_out_x_reg[1]  ( .D(N112), .CP(clk), .Q(s_out_x[1]) );
  DFQD1 \s_out_data_reg[0]  ( .D(N77), .CP(clk), .Q(s_out_data[0]) );
  DFQD1 \s_out_y_reg[0]  ( .D(N109), .CP(clk), .Q(s_out_y[0]) );
  DFQD1 s_out_v_reg ( .D(N113), .CP(clk), .Q(s_out_v) );
  DFQD1 \e_out_data_reg[31]  ( .D(N145), .CP(clk), .Q(e_out_data[31]) );
  DFQD1 \e_out_data_reg[30]  ( .D(N144), .CP(clk), .Q(e_out_data[30]) );
  DFQD1 \e_out_data_reg[29]  ( .D(N143), .CP(clk), .Q(e_out_data[29]) );
  DFQD1 \e_out_data_reg[28]  ( .D(N142), .CP(clk), .Q(e_out_data[28]) );
  DFQD1 \e_out_data_reg[27]  ( .D(N141), .CP(clk), .Q(e_out_data[27]) );
  DFQD1 \e_out_data_reg[26]  ( .D(N140), .CP(clk), .Q(e_out_data[26]) );
  DFQD1 \e_out_data_reg[25]  ( .D(N139), .CP(clk), .Q(e_out_data[25]) );
  DFQD1 \e_out_data_reg[24]  ( .D(N138), .CP(clk), .Q(e_out_data[24]) );
  DFQD1 \e_out_data_reg[23]  ( .D(N137), .CP(clk), .Q(e_out_data[23]) );
  DFQD1 \e_out_data_reg[22]  ( .D(N136), .CP(clk), .Q(e_out_data[22]) );
  DFQD1 \e_out_data_reg[21]  ( .D(N135), .CP(clk), .Q(e_out_data[21]) );
  DFQD1 \e_out_data_reg[20]  ( .D(N134), .CP(clk), .Q(e_out_data[20]) );
  DFQD1 \e_out_data_reg[19]  ( .D(N133), .CP(clk), .Q(e_out_data[19]) );
  DFQD1 \e_out_data_reg[18]  ( .D(N132), .CP(clk), .Q(e_out_data[18]) );
  DFQD1 \e_out_data_reg[17]  ( .D(N131), .CP(clk), .Q(e_out_data[17]) );
  DFQD1 \e_out_data_reg[16]  ( .D(N130), .CP(clk), .Q(e_out_data[16]) );
  DFQD1 \e_out_data_reg[15]  ( .D(N129), .CP(clk), .Q(e_out_data[15]) );
  DFQD1 \e_out_data_reg[14]  ( .D(N128), .CP(clk), .Q(e_out_data[14]) );
  DFQD1 \e_out_data_reg[13]  ( .D(N127), .CP(clk), .Q(e_out_data[13]) );
  DFQD1 \e_out_data_reg[12]  ( .D(N126), .CP(clk), .Q(e_out_data[12]) );
  DFQD1 \e_out_data_reg[11]  ( .D(N125), .CP(clk), .Q(e_out_data[11]) );
  DFQD1 \e_out_data_reg[10]  ( .D(N124), .CP(clk), .Q(e_out_data[10]) );
  DFQD1 \e_out_data_reg[9]  ( .D(N123), .CP(clk), .Q(e_out_data[9]) );
  DFQD1 \e_out_data_reg[8]  ( .D(N122), .CP(clk), .Q(e_out_data[8]) );
  DFQD1 \e_out_data_reg[7]  ( .D(N121), .CP(clk), .Q(e_out_data[7]) );
  DFQD1 \e_out_data_reg[6]  ( .D(N120), .CP(clk), .Q(e_out_data[6]) );
  DFQD1 \e_out_data_reg[5]  ( .D(N119), .CP(clk), .Q(e_out_data[5]) );
  DFQD1 \e_out_data_reg[4]  ( .D(N118), .CP(clk), .Q(e_out_data[4]) );
  DFQD1 \e_out_data_reg[3]  ( .D(N117), .CP(clk), .Q(e_out_data[3]) );
  DFQD1 \e_out_data_reg[2]  ( .D(N116), .CP(clk), .Q(e_out_data[2]) );
  DFQD1 \e_out_data_reg[1]  ( .D(N115), .CP(clk), .Q(e_out_data[1]) );
  DFQD1 \e_out_data_reg[0]  ( .D(N114), .CP(clk), .Q(e_out_data[0]) );
  DFQD1 \e_out_y_reg[1]  ( .D(N147), .CP(clk), .Q(e_out_y[1]) );
  DFQD1 \e_out_y_reg[0]  ( .D(N146), .CP(clk), .Q(e_out_y[0]) );
  DFQD1 \e_out_x_reg[1]  ( .D(N149), .CP(clk), .Q(e_out_x[1]) );
  DFQD1 \e_out_x_reg[0]  ( .D(N148), .CP(clk), .Q(e_out_x[0]) );
  DFQD1 e_out_v_reg ( .D(N150), .CP(clk), .Q(e_out_v) );
  DFKCNQD1 \w_reg[19]  ( .CN(n1), .D(w_in_data[19]), .CP(clk), .Q(w[19]) );
  DFKCNQD1 \w_reg[18]  ( .CN(n1), .D(w_in_data[18]), .CP(clk), .Q(w[18]) );
  DFKCNQD1 \w_reg[17]  ( .CN(n1), .D(w_in_data[17]), .CP(clk), .Q(w[17]) );
  DFKCNQD1 \w_reg[16]  ( .CN(n1), .D(w_in_data[16]), .CP(clk), .Q(w[16]) );
  DFKCNQD1 \w_reg[15]  ( .CN(n1), .D(w_in_data[15]), .CP(clk), .Q(w[15]) );
  DFKCNQD1 \w_reg[14]  ( .CN(n1), .D(w_in_data[14]), .CP(clk), .Q(w[14]) );
  DFKCNQD1 \w_reg[13]  ( .CN(n1), .D(w_in_data[13]), .CP(clk), .Q(w[13]) );
  DFKCNQD1 \w_reg[12]  ( .CN(n1), .D(w_in_data[12]), .CP(clk), .Q(w[12]) );
  DFKCNQD1 \w_reg[11]  ( .CN(n1), .D(w_in_data[11]), .CP(clk), .Q(w[11]) );
  DFKCNQD1 \w_reg[10]  ( .CN(n1), .D(w_in_data[10]), .CP(clk), .Q(w[10]) );
  DFKCNQD1 \w_reg[9]  ( .CN(n1), .D(w_in_data[9]), .CP(clk), .Q(w[9]) );
  DFKCNQD1 \w_reg[35]  ( .CN(n1), .D(w_in_x[1]), .CP(clk), .Q(w[35]) );
  DFKCNQD1 \w_reg[34]  ( .CN(n1), .D(w_in_x[0]), .CP(clk), .Q(w[34]) );
  DFKCNQD1 \w_reg[33]  ( .CN(n1), .D(w_in_y[1]), .CP(clk), .Q(w[33]) );
  DFKCNQD1 \w_reg[32]  ( .CN(n1), .D(w_in_y[0]), .CP(clk), .Q(w[32]) );
  DFKCNQD1 \w_reg[31]  ( .CN(n1), .D(w_in_data[31]), .CP(clk), .Q(w[31]) );
  DFKCNQD1 \w_reg[30]  ( .CN(n1), .D(w_in_data[30]), .CP(clk), .Q(w[30]) );
  DFKCNQD1 \w_reg[29]  ( .CN(n1), .D(w_in_data[29]), .CP(clk), .Q(w[29]) );
  DFKCNQD1 \w_reg[28]  ( .CN(n1), .D(w_in_data[28]), .CP(clk), .Q(w[28]) );
  DFKCNQD1 \w_reg[27]  ( .CN(n1), .D(w_in_data[27]), .CP(clk), .Q(w[27]) );
  DFKCNQD1 \w_reg[26]  ( .CN(n1), .D(w_in_data[26]), .CP(clk), .Q(w[26]) );
  DFKCNQD1 \w_reg[25]  ( .CN(n1), .D(w_in_data[25]), .CP(clk), .Q(w[25]) );
  DFKCNQD1 \w_reg[24]  ( .CN(n1), .D(w_in_data[24]), .CP(clk), .Q(w[24]) );
  DFKCNQD1 \w_reg[23]  ( .CN(n1), .D(w_in_data[23]), .CP(clk), .Q(w[23]) );
  DFKCNQD1 \w_reg[22]  ( .CN(n1), .D(w_in_data[22]), .CP(clk), .Q(w[22]) );
  DFKCNQD1 \w_reg[21]  ( .CN(n1), .D(w_in_data[21]), .CP(clk), .Q(w[21]) );
  DFKCNQD1 \w_reg[20]  ( .CN(n1), .D(w_in_data[20]), .CP(clk), .Q(w[20]) );
  DFKCNQD1 \w_reg[8]  ( .CN(n1), .D(w_in_data[8]), .CP(clk), .Q(w[8]) );
  DFKCNQD1 \w_reg[7]  ( .CN(n1), .D(w_in_data[7]), .CP(clk), .Q(w[7]) );
  DFKCNQD1 \w_reg[6]  ( .CN(n1), .D(w_in_data[6]), .CP(clk), .Q(w[6]) );
  DFKCNQD1 \w_reg[5]  ( .CN(n1), .D(w_in_data[5]), .CP(clk), .Q(w[5]) );
  DFKCNQD1 \w_reg[4]  ( .CN(n1), .D(w_in_data[4]), .CP(clk), .Q(w[4]) );
  DFKCNQD1 \w_reg[3]  ( .CN(n1), .D(w_in_data[3]), .CP(clk), .Q(w[3]) );
  DFKCNQD1 \w_reg[2]  ( .CN(n1), .D(w_in_data[2]), .CP(clk), .Q(w[2]) );
  DFKCNQD1 \w_reg[1]  ( .CN(n1), .D(w_in_data[1]), .CP(clk), .Q(w[1]) );
  DFKCNQD1 \w_reg[0]  ( .CN(n1), .D(w_in_data[0]), .CP(clk), .Q(w[0]) );
  DFKCNQD1 \n_reg[36]  ( .CN(n1), .D(n_in_v), .CP(clk), .Q(n[36]) );
  DFKCNQD1 \w_reg[36]  ( .CN(n1), .D(w_in_v), .CP(clk), .Q(w[36]) );
  DFKCNQD2 \n_reg[34]  ( .CN(n1), .D(n_in_x[0]), .CP(clk), .Q(n[34]) );
  DFKCNQD2 \n_reg[32]  ( .CN(n1), .D(n_in_y[0]), .CP(clk), .Q(n[32]) );
  DFKCNQD2 \n_reg[35]  ( .CN(n1), .D(n_in_x[1]), .CP(clk), .Q(n[35]) );
  DFKCNQD2 \n_reg[33]  ( .CN(n1), .D(n_in_y[1]), .CP(clk), .Q(n[33]) );
  DFKCNQD2 \n_reg[6]  ( .CN(n1), .D(n_in_data[6]), .CP(clk), .Q(n[6]) );
  DFKCNQD2 \n_reg[10]  ( .CN(n1), .D(n_in_data[10]), .CP(clk), .Q(n[10]) );
  DFKCNQD2 \n_reg[9]  ( .CN(n1), .D(n_in_data[9]), .CP(clk), .Q(n[9]) );
  DFKCNQD2 \n_reg[7]  ( .CN(n1), .D(n_in_data[7]), .CP(clk), .Q(n[7]) );
  DFKCNQD2 \n_reg[12]  ( .CN(n1), .D(n_in_data[12]), .CP(clk), .Q(n[12]) );
  DFKCNQD2 \n_reg[11]  ( .CN(n1), .D(n_in_data[11]), .CP(clk), .Q(n[11]) );
  DFKCNQD2 \n_reg[8]  ( .CN(n1), .D(n_in_data[8]), .CP(clk), .Q(n[8]) );
  DFKCNQD2 \n_reg[30]  ( .CN(n1), .D(n_in_data[30]), .CP(clk), .Q(n[30]) );
  DFKCNQD2 \n_reg[29]  ( .CN(n1), .D(n_in_data[29]), .CP(clk), .Q(n[29]) );
  DFKCNQD2 \n_reg[28]  ( .CN(n1), .D(n_in_data[28]), .CP(clk), .Q(n[28]) );
  DFKCNQD2 \n_reg[27]  ( .CN(n1), .D(n_in_data[27]), .CP(clk), .Q(n[27]) );
  DFKCNQD2 \n_reg[26]  ( .CN(n1), .D(n_in_data[26]), .CP(clk), .Q(n[26]) );
  DFKCNQD2 \n_reg[25]  ( .CN(n1), .D(n_in_data[25]), .CP(clk), .Q(n[25]) );
  DFKCNQD2 \n_reg[24]  ( .CN(n1), .D(n_in_data[24]), .CP(clk), .Q(n[24]) );
  DFKCNQD2 \n_reg[1]  ( .CN(n1), .D(n_in_data[1]), .CP(clk), .Q(n[1]) );
  DFKCNQD2 \n_reg[3]  ( .CN(n1), .D(n_in_data[3]), .CP(clk), .Q(n[3]) );
  DFKCNQD2 \n_reg[31]  ( .CN(n1), .D(n_in_data[31]), .CP(clk), .Q(n[31]) );
  DFKCNQD2 \n_reg[23]  ( .CN(n1), .D(n_in_data[23]), .CP(clk), .Q(n[23]) );
  DFKCNQD2 \n_reg[22]  ( .CN(n1), .D(n_in_data[22]), .CP(clk), .Q(n[22]) );
  DFKCNQD2 \n_reg[21]  ( .CN(n1), .D(n_in_data[21]), .CP(clk), .Q(n[21]) );
  DFKCNQD2 \n_reg[20]  ( .CN(n1), .D(n_in_data[20]), .CP(clk), .Q(n[20]) );
  DFKCNQD2 \n_reg[19]  ( .CN(n1), .D(n_in_data[19]), .CP(clk), .Q(n[19]) );
  DFKCNQD2 \n_reg[18]  ( .CN(n1), .D(n_in_data[18]), .CP(clk), .Q(n[18]) );
  DFKCNQD2 \n_reg[17]  ( .CN(n1), .D(n_in_data[17]), .CP(clk), .Q(n[17]) );
  DFKCNQD2 \n_reg[16]  ( .CN(n1), .D(n_in_data[16]), .CP(clk), .Q(n[16]) );
  DFKCNQD2 \n_reg[15]  ( .CN(n1), .D(n_in_data[15]), .CP(clk), .Q(n[15]) );
  DFKCNQD2 \n_reg[14]  ( .CN(n1), .D(n_in_data[14]), .CP(clk), .Q(n[14]) );
  DFKCNQD2 \n_reg[13]  ( .CN(n1), .D(n_in_data[13]), .CP(clk), .Q(n[13]) );
  DFKCNQD2 \n_reg[5]  ( .CN(n1), .D(n_in_data[5]), .CP(clk), .Q(n[5]) );
  DFKCNQD2 \n_reg[4]  ( .CN(n1), .D(n_in_data[4]), .CP(clk), .Q(n[4]) );
  DFKCNQD2 \n_reg[2]  ( .CN(n1), .D(n_in_data[2]), .CP(clk), .Q(n[2]) );
  DFKCNQD2 \n_reg[0]  ( .CN(n1), .D(n_in_data[0]), .CP(clk), .Q(n[0]) );
  INVD1 U3 ( .I(rst), .ZN(n1) );
  INR2D1 U5 ( .A1(e[36]), .B1(n19), .ZN(N150) );
  low_swing_rx U6 ( .i(n6), .o(n16) );
  low_swing_rx U7 ( .i(n9), .o(n21) );
  low_swing_rx U8 ( .i(n6), .o(n17) );
  low_swing_rx U9 ( .i(n7), .o(n18) );
  low_swing_rx U10 ( .i(n8), .o(n19) );
  low_swing_rx U11 ( .i(n9), .o(n20) );
  NR2D1 U12 ( .A1(n22), .A2(n23), .ZN(N113) );
  NR2D1 U13 ( .A1(n22), .A2(n24), .ZN(N151) );
  NR4D0 U14 ( .A1(n3), .A2(n4), .A3(e_out_v), .A4(e[36]), .ZN(done) );
  low_swing_rx U15 ( .i(n2), .o(n15) );
  low_swing_rx U16 ( .i(n2), .o(n14) );
  low_swing_rx U17 ( .i(n12), .o(n6) );
  low_swing_rx U18 ( .i(n12), .o(n7) );
  low_swing_rx U19 ( .i(n12), .o(n8) );
  low_swing_rx U20 ( .i(n11), .o(n9) );
  low_swing_rx U21 ( .i(n10), .o(n22) );
  low_swing_rx U22 ( .i(n11), .o(n10) );
  INVD1 U23 ( .I(s[36]), .ZN(n23) );
  INVD1 U24 ( .I(o_v_c), .ZN(n24) );
  INR2D0 U25 ( .A1(s[0]), .B1(n13), .ZN(N77) );
  INR2D0 U26 ( .A1(s[1]), .B1(n14), .ZN(N78) );
  INR2D0 U27 ( .A1(s[2]), .B1(n22), .ZN(N79) );
  INR2D0 U28 ( .A1(s[3]), .B1(n22), .ZN(N80) );
  INR2D0 U29 ( .A1(s[4]), .B1(n21), .ZN(N81) );
  INR2D0 U30 ( .A1(s[5]), .B1(n21), .ZN(N82) );
  INR2D0 U31 ( .A1(s[6]), .B1(n21), .ZN(N83) );
  INR2D0 U32 ( .A1(s[7]), .B1(n21), .ZN(N84) );
  INR2D0 U33 ( .A1(s[8]), .B1(n21), .ZN(N85) );
  INR2D0 U34 ( .A1(s[9]), .B1(n21), .ZN(N86) );
  INR2D0 U35 ( .A1(s[10]), .B1(n21), .ZN(N87) );
  INR2D0 U36 ( .A1(s[11]), .B1(n21), .ZN(N88) );
  INR2D0 U37 ( .A1(s[12]), .B1(n21), .ZN(N89) );
  INR2D0 U38 ( .A1(s[13]), .B1(n21), .ZN(N90) );
  INR2D0 U39 ( .A1(s[14]), .B1(n21), .ZN(N91) );
  INR2D0 U40 ( .A1(s[15]), .B1(n20), .ZN(N92) );
  INR2D0 U41 ( .A1(s[16]), .B1(n20), .ZN(N93) );
  INR2D0 U42 ( .A1(s[17]), .B1(n20), .ZN(N94) );
  INR2D0 U43 ( .A1(s[18]), .B1(n20), .ZN(N95) );
  INR2D0 U44 ( .A1(s[19]), .B1(n20), .ZN(N96) );
  INR2D0 U45 ( .A1(s[20]), .B1(n20), .ZN(N97) );
  INR2D0 U46 ( .A1(s[21]), .B1(n20), .ZN(N98) );
  INR2D0 U47 ( .A1(s[22]), .B1(n18), .ZN(N99) );
  INR2D0 U48 ( .A1(s[23]), .B1(n19), .ZN(N100) );
  INR2D0 U49 ( .A1(s[24]), .B1(n14), .ZN(N101) );
  INR2D0 U50 ( .A1(s[25]), .B1(n16), .ZN(N102) );
  INR2D0 U51 ( .A1(s[26]), .B1(n14), .ZN(N103) );
  INR2D0 U52 ( .A1(s[27]), .B1(n15), .ZN(N104) );
  INR2D0 U53 ( .A1(s[28]), .B1(n16), .ZN(N105) );
  INR2D0 U54 ( .A1(s[29]), .B1(n15), .ZN(N106) );
  INR2D0 U55 ( .A1(s[30]), .B1(n16), .ZN(N107) );
  INR2D0 U56 ( .A1(s[31]), .B1(n15), .ZN(N108) );
  INR2D0 U57 ( .A1(s[34]), .B1(n15), .ZN(N111) );
  INR2D0 U58 ( .A1(s[32]), .B1(n15), .ZN(N109) );
  INR2D0 U59 ( .A1(s[35]), .B1(n15), .ZN(N112) );
  INR2D0 U60 ( .A1(s[33]), .B1(n15), .ZN(N110) );
  INR2D0 U61 ( .A1(e[0]), .B1(n15), .ZN(N114) );
  INR2D0 U62 ( .A1(e[1]), .B1(n15), .ZN(N115) );
  INR2D0 U63 ( .A1(e[2]), .B1(n15), .ZN(N116) );
  INR2D0 U64 ( .A1(e[3]), .B1(n14), .ZN(N117) );
  INR2D0 U65 ( .A1(e[4]), .B1(n15), .ZN(N118) );
  INR2D0 U66 ( .A1(e[5]), .B1(n14), .ZN(N119) );
  INR2D0 U67 ( .A1(e[6]), .B1(n14), .ZN(N120) );
  INR2D0 U68 ( .A1(e[7]), .B1(n14), .ZN(N121) );
  INR2D0 U69 ( .A1(e[8]), .B1(n14), .ZN(N122) );
  INR2D0 U70 ( .A1(e[9]), .B1(n14), .ZN(N123) );
  INR2D0 U71 ( .A1(e[10]), .B1(n14), .ZN(N124) );
  INR2D0 U72 ( .A1(e[11]), .B1(n14), .ZN(N125) );
  INR2D0 U73 ( .A1(e[12]), .B1(n18), .ZN(N126) );
  INR2D0 U74 ( .A1(e[13]), .B1(n18), .ZN(N127) );
  INR2D0 U75 ( .A1(e[14]), .B1(n17), .ZN(N128) );
  INR2D0 U76 ( .A1(e[15]), .B1(n18), .ZN(N129) );
  INR2D0 U77 ( .A1(e[16]), .B1(n17), .ZN(N130) );
  INR2D0 U78 ( .A1(e[17]), .B1(n17), .ZN(N131) );
  INR2D0 U79 ( .A1(e[18]), .B1(n17), .ZN(N132) );
  INR2D0 U80 ( .A1(e[19]), .B1(n17), .ZN(N133) );
  INR2D0 U81 ( .A1(e[20]), .B1(n17), .ZN(N134) );
  INR2D0 U82 ( .A1(e[21]), .B1(n17), .ZN(N135) );
  INR2D0 U83 ( .A1(e[22]), .B1(n17), .ZN(N136) );
  INR2D0 U84 ( .A1(e[23]), .B1(n17), .ZN(N137) );
  INR2D0 U85 ( .A1(e[24]), .B1(n17), .ZN(N138) );
  INR2D0 U86 ( .A1(e[25]), .B1(n16), .ZN(N139) );
  INR2D0 U87 ( .A1(e[26]), .B1(n16), .ZN(N140) );
  INR2D0 U88 ( .A1(e[27]), .B1(n16), .ZN(N141) );
  INR2D0 U89 ( .A1(e[28]), .B1(n16), .ZN(N142) );
  INR2D0 U90 ( .A1(e[29]), .B1(n16), .ZN(N143) );
  INR2D0 U91 ( .A1(e[30]), .B1(n16), .ZN(N144) );
  INR2D0 U92 ( .A1(e[31]), .B1(n16), .ZN(N145) );
  INR2D0 U93 ( .A1(e[35]), .B1(n19), .ZN(N149) );
  INR2D0 U94 ( .A1(e[33]), .B1(n16), .ZN(N147) );
  INR2D0 U95 ( .A1(e[34]), .B1(n19), .ZN(N148) );
  INR2D0 U96 ( .A1(e[32]), .B1(n16), .ZN(N146) );
  IND4D1 U97 ( .A1(o_v), .B1(n23), .B2(n24), .B3(n5), .ZN(n3) );
  NR3D0 U98 ( .A1(s_out_v), .A2(w_in_v), .A3(w[36]), .ZN(n5) );
  low_swing_rx U99 ( .i(n13), .o(n2) );
  low_swing_rx U100 ( .i(rst), .o(n13) );
  low_swing_rx U101 ( .i(rst), .o(n12) );
  low_swing_rx U102 ( .i(rst), .o(n11) );
  TIEL U103 ( .ZN(net3360) );
endmodule


module token_bucket_SIGMA3_RATE20_15 ( clk, rst, consume, token_available );
  input clk, rst, consume;
  output token_available;
  wire   N4, N5, N6, N7, N8, N9, N34, N35, N36, N37, \r62/carry[4] ,
         \r62/carry[3] , \r62/carry[2] , n1, n2, n3, n11, n12, n13, n14, n15,
         n16, n17, n18;
  wire   [4:0] rate_counter;
  wire   [1:0] number_tokens;

  OR2D1 U3 ( .A1(number_tokens[0]), .A2(number_tokens[1]), .Z(token_available)
         );
  CKXOR2D1 U6 ( .A1(n15), .A2(number_tokens[1]), .Z(n17) );
  XNR2D1 U11 ( .A1(number_tokens[0]), .A2(N9), .ZN(n14) );
  DFQD1 \number_tokens_reg[0]  ( .D(n12), .CP(clk), .Q(number_tokens[0]) );
  DFQD1 \number_tokens_reg[1]  ( .D(n13), .CP(clk), .Q(number_tokens[1]) );
  DFQD1 \rate_counter_reg[3]  ( .D(N37), .CP(clk), .Q(rate_counter[3]) );
  DFQD1 \rate_counter_reg[2]  ( .D(N36), .CP(clk), .Q(rate_counter[2]) );
  DFQD1 \rate_counter_reg[1]  ( .D(N35), .CP(clk), .Q(rate_counter[1]) );
  DFQD1 \rate_counter_reg[0]  ( .D(N34), .CP(clk), .Q(rate_counter[0]) );
  DFKCNQD1 \rate_counter_reg[4]  ( .CN(n1), .D(N8), .CP(clk), .Q(
        rate_counter[4]) );
  CKND0 U4 ( .I(rst), .ZN(n1) );
  ND2D1 U5 ( .A1(consume), .A2(n14), .ZN(n15) );
  OAI211D1 U7 ( .A1(consume), .A2(n14), .B(n15), .C(n16), .ZN(n12) );
  INVD1 U8 ( .I(n18), .ZN(n11) );
  INR2D1 U9 ( .A1(N7), .B1(n2), .ZN(N37) );
  INR2D1 U10 ( .A1(N6), .B1(n2), .ZN(N36) );
  INR2D1 U12 ( .A1(N5), .B1(n2), .ZN(N35) );
  INR2D1 U13 ( .A1(N4), .B1(n2), .ZN(N34) );
  OAI221D0 U14 ( .A1(consume), .A2(n18), .B1(n11), .B2(n17), .C(n16), .ZN(n13)
         );
  HA1D0 U15 ( .A(rate_counter[2]), .B(\r62/carry[2] ), .CO(\r62/carry[3] ), 
        .S(N6) );
  HA1D0 U16 ( .A(rate_counter[1]), .B(rate_counter[0]), .CO(\r62/carry[2] ), 
        .S(N5) );
  HA1D0 U17 ( .A(rate_counter[3]), .B(\r62/carry[3] ), .CO(\r62/carry[4] ), 
        .S(N7) );
  AOI21D1 U18 ( .A1(n11), .A2(number_tokens[1]), .B(n2), .ZN(n16) );
  ND2D1 U19 ( .A1(number_tokens[0]), .A2(N9), .ZN(n18) );
  INVD1 U20 ( .I(rate_counter[0]), .ZN(N4) );
  low_swing_rx U21 ( .i(rst), .o(n2) );
  CKXOR2D0 U22 ( .A1(\r62/carry[4] ), .A2(rate_counter[4]), .Z(N8) );
  CKND2D0 U23 ( .A1(N8), .A2(N6), .ZN(n3) );
  NR4D0 U24 ( .A1(n3), .A2(N4), .A3(N7), .A4(N5), .ZN(N9) );
endmodule


module client_SIGMA3_RATE20_VC_W3_X_W2_Y_W2_X1_Y0_D_W32_N_PACKETS128 ( clk, 
        rst, i_ack, i_v, i_vc, i_x, i_y, i_data, i_b, done, o_v, o_x, o_y, 
        o_data );
  output [2:0] i_vc;
  output [1:0] i_x;
  output [1:0] i_y;
  output [31:0] i_data;
  output [2:0] i_b;
  input [1:0] o_x;
  input [1:0] o_y;
  input [31:0] o_data;
  input clk, rst, i_ack, o_v;
  output i_v, done;
  wire   \*Logic0* , i_v, token_avail, n9, n10, n11, n12, n13, n14, n15, n16,
         n17, n18, n19, n20, n21, n22, n23, n24, n25, n26, n27, n28, n29, n30,
         n31, n32, n33, n34, n35, n36, n37, n38, n39, n40, n41, n42, n43, n44,
         n45, n46, n47, n48, n49, n50, n51, n52, n53, n54, n55, n56, n57, n58,
         n59, n60, n61, n62, n1, n2, n3, n4, n5, n6, n7, n8;
  assign done = \*Logic0* ;
  assign i_b[1] = \*Logic0* ;
  assign i_b[2] = \*Logic0* ;
  assign i_b[0] = i_v;

  MOAI22D1 U3 ( .A1(n9), .A2(n8), .B1(i_y[0]), .B2(n10), .ZN(n23) );
  CKXOR2D1 U4 ( .A1(n11), .A2(o_y[0]), .Z(n9) );
  MOAI22D1 U5 ( .A1(n12), .A2(n8), .B1(i_y[1]), .B2(n10), .ZN(n24) );
  CKXOR2D1 U6 ( .A1(o_y[1]), .A2(n13), .Z(n12) );
  MOAI22D1 U10 ( .A1(n16), .A2(n8), .B1(i_x[1]), .B2(n10), .ZN(n26) );
  CKXOR2D1 U11 ( .A1(o_x[1]), .A2(n17), .Z(n16) );
  CKXOR2D1 U17 ( .A1(n7), .A2(o_data[0]), .Z(n18) );
  AN2XD1 U51 ( .A1(o_v), .A2(n14), .Z(n21) );
  AO21D1 U52 ( .A1(n7), .A2(n14), .B(n10), .Z(n62) );
  token_bucket_SIGMA3_RATE20_15 regulator ( .clk(clk), .rst(rst), .consume(n7), 
        .token_available(token_avail) );
  DFQD1 \i_vc_r_reg[2]  ( .D(n29), .CP(clk), .Q(i_vc[2]) );
  DFQD1 \i_vc_r_reg[1]  ( .D(n28), .CP(clk), .Q(i_vc[1]) );
  DFQD1 \i_vc_r_reg[0]  ( .D(n27), .CP(clk), .Q(i_vc[0]) );
  DFQD1 \i_d_r_reg[31]  ( .D(n30), .CP(clk), .Q(i_data[31]) );
  DFQD1 \i_d_r_reg[30]  ( .D(n31), .CP(clk), .Q(i_data[30]) );
  DFQD1 \i_d_r_reg[29]  ( .D(n32), .CP(clk), .Q(i_data[29]) );
  DFQD1 \i_d_r_reg[28]  ( .D(n33), .CP(clk), .Q(i_data[28]) );
  DFQD1 \i_d_r_reg[27]  ( .D(n34), .CP(clk), .Q(i_data[27]) );
  DFQD1 \i_d_r_reg[26]  ( .D(n35), .CP(clk), .Q(i_data[26]) );
  DFQD1 \i_d_r_reg[25]  ( .D(n36), .CP(clk), .Q(i_data[25]) );
  DFQD1 \i_d_r_reg[24]  ( .D(n37), .CP(clk), .Q(i_data[24]) );
  DFQD1 \i_d_r_reg[23]  ( .D(n38), .CP(clk), .Q(i_data[23]) );
  DFQD1 \i_d_r_reg[22]  ( .D(n39), .CP(clk), .Q(i_data[22]) );
  DFQD1 \i_d_r_reg[21]  ( .D(n40), .CP(clk), .Q(i_data[21]) );
  DFQD1 \i_d_r_reg[20]  ( .D(n41), .CP(clk), .Q(i_data[20]) );
  DFQD1 \i_d_r_reg[19]  ( .D(n42), .CP(clk), .Q(i_data[19]) );
  DFQD1 \i_d_r_reg[18]  ( .D(n43), .CP(clk), .Q(i_data[18]) );
  DFQD1 \i_d_r_reg[17]  ( .D(n44), .CP(clk), .Q(i_data[17]) );
  DFQD1 \i_d_r_reg[16]  ( .D(n45), .CP(clk), .Q(i_data[16]) );
  DFQD1 \i_d_r_reg[15]  ( .D(n46), .CP(clk), .Q(i_data[15]) );
  DFQD1 \i_d_r_reg[14]  ( .D(n47), .CP(clk), .Q(i_data[14]) );
  DFQD1 \i_d_r_reg[13]  ( .D(n48), .CP(clk), .Q(i_data[13]) );
  DFQD1 \i_d_r_reg[12]  ( .D(n49), .CP(clk), .Q(i_data[12]) );
  DFQD1 \i_d_r_reg[11]  ( .D(n50), .CP(clk), .Q(i_data[11]) );
  DFQD1 \i_d_r_reg[10]  ( .D(n51), .CP(clk), .Q(i_data[10]) );
  DFQD1 \i_d_r_reg[9]  ( .D(n52), .CP(clk), .Q(i_data[9]) );
  DFQD1 \i_d_r_reg[8]  ( .D(n53), .CP(clk), .Q(i_data[8]) );
  DFQD1 \i_d_r_reg[7]  ( .D(n54), .CP(clk), .Q(i_data[7]) );
  DFQD1 \i_d_r_reg[6]  ( .D(n55), .CP(clk), .Q(i_data[6]) );
  DFQD1 \i_d_r_reg[5]  ( .D(n56), .CP(clk), .Q(i_data[5]) );
  DFQD1 \i_d_r_reg[4]  ( .D(n57), .CP(clk), .Q(i_data[4]) );
  DFQD1 \i_d_r_reg[3]  ( .D(n58), .CP(clk), .Q(i_data[3]) );
  DFQD1 \i_d_r_reg[2]  ( .D(n59), .CP(clk), .Q(i_data[2]) );
  DFQD1 \i_d_r_reg[1]  ( .D(n60), .CP(clk), .Q(i_data[1]) );
  DFQD1 \i_d_r_reg[0]  ( .D(n61), .CP(clk), .Q(i_data[0]) );
  DFQD1 \i_y_r_reg[0]  ( .D(n23), .CP(clk), .Q(i_y[0]) );
  DFQD1 \i_x_r_reg[1]  ( .D(n26), .CP(clk), .Q(i_x[1]) );
  DFQD1 \i_y_r_reg[1]  ( .D(n24), .CP(clk), .Q(i_y[1]) );
  DFQD1 \i_x_r_reg[0]  ( .D(n25), .CP(clk), .Q(i_x[0]) );
  DFQD1 waiting_for_ack_reg ( .D(n62), .CP(clk), .Q(i_v) );
  low_swing_rx U7 ( .i(n21), .o(n1) );
  low_swing_rx U8 ( .i(n21), .o(n2) );
  low_swing_rx U9 ( .i(n21), .o(n3) );
  low_swing_rx U12 ( .i(n20), .o(n6) );
  low_swing_rx U13 ( .i(n20), .o(n5) );
  low_swing_rx U14 ( .i(n20), .o(n4) );
  INVD1 U15 ( .I(n11), .ZN(n7) );
  OAI21D1 U16 ( .A1(n7), .A2(n18), .B(n14), .ZN(n19) );
  INVD1 U18 ( .I(n14), .ZN(n8) );
  INR2D1 U19 ( .A1(n22), .B1(rst), .ZN(n14) );
  IND2D1 U20 ( .A1(i_ack), .B1(i_v), .ZN(n22) );
  AO22D0 U21 ( .A1(i_data[1]), .A2(n6), .B1(o_data[1]), .B2(n1), .Z(n60) );
  AO22D0 U22 ( .A1(i_data[2]), .A2(n6), .B1(o_data[2]), .B2(n1), .Z(n59) );
  AO22D0 U23 ( .A1(i_data[3]), .A2(n6), .B1(o_data[3]), .B2(n1), .Z(n58) );
  AO22D0 U24 ( .A1(i_data[4]), .A2(n6), .B1(o_data[4]), .B2(n1), .Z(n57) );
  AO22D0 U25 ( .A1(i_data[5]), .A2(n6), .B1(o_data[5]), .B2(n1), .Z(n56) );
  AO22D0 U26 ( .A1(i_data[6]), .A2(n6), .B1(o_data[6]), .B2(n1), .Z(n55) );
  AO22D0 U27 ( .A1(i_data[7]), .A2(n6), .B1(o_data[7]), .B2(n1), .Z(n54) );
  AO22D0 U28 ( .A1(i_data[8]), .A2(n5), .B1(o_data[8]), .B2(n1), .Z(n53) );
  AO22D0 U29 ( .A1(i_data[9]), .A2(n5), .B1(o_data[9]), .B2(n1), .Z(n52) );
  AO22D0 U30 ( .A1(i_data[10]), .A2(n5), .B1(o_data[10]), .B2(n1), .Z(n51) );
  AO22D0 U31 ( .A1(i_data[11]), .A2(n5), .B1(o_data[11]), .B2(n1), .Z(n50) );
  AO22D0 U32 ( .A1(i_data[12]), .A2(n5), .B1(o_data[12]), .B2(n1), .Z(n49) );
  AO22D0 U33 ( .A1(i_data[13]), .A2(n5), .B1(o_data[13]), .B2(n2), .Z(n48) );
  AO22D0 U34 ( .A1(i_data[14]), .A2(n5), .B1(o_data[14]), .B2(n2), .Z(n47) );
  AO22D0 U35 ( .A1(i_data[15]), .A2(n5), .B1(o_data[15]), .B2(n2), .Z(n46) );
  AO22D0 U36 ( .A1(i_data[16]), .A2(n5), .B1(o_data[16]), .B2(n2), .Z(n45) );
  AO22D0 U37 ( .A1(i_data[17]), .A2(n5), .B1(o_data[17]), .B2(n2), .Z(n44) );
  AO22D0 U38 ( .A1(i_data[18]), .A2(n5), .B1(o_data[18]), .B2(n2), .Z(n43) );
  AO22D0 U39 ( .A1(i_data[19]), .A2(n5), .B1(o_data[19]), .B2(n2), .Z(n42) );
  AO22D0 U40 ( .A1(i_data[20]), .A2(n4), .B1(o_data[20]), .B2(n2), .Z(n41) );
  AO22D0 U41 ( .A1(i_data[21]), .A2(n4), .B1(o_data[21]), .B2(n2), .Z(n40) );
  AO22D0 U42 ( .A1(i_data[22]), .A2(n4), .B1(o_data[22]), .B2(n2), .Z(n39) );
  AO22D0 U43 ( .A1(i_data[23]), .A2(n4), .B1(o_data[23]), .B2(n2), .Z(n38) );
  AO22D0 U44 ( .A1(i_data[24]), .A2(n4), .B1(o_data[24]), .B2(n2), .Z(n37) );
  AO22D0 U45 ( .A1(i_data[25]), .A2(n4), .B1(o_data[25]), .B2(n2), .Z(n36) );
  AO22D0 U46 ( .A1(i_data[26]), .A2(n4), .B1(o_data[26]), .B2(n3), .Z(n35) );
  AO22D0 U47 ( .A1(i_data[27]), .A2(n4), .B1(o_data[27]), .B2(n3), .Z(n34) );
  AO22D0 U48 ( .A1(i_data[28]), .A2(n4), .B1(o_data[28]), .B2(n3), .Z(n33) );
  AO22D0 U49 ( .A1(i_data[29]), .A2(n4), .B1(o_data[29]), .B2(n3), .Z(n32) );
  AO22D0 U50 ( .A1(i_data[30]), .A2(n4), .B1(o_data[30]), .B2(n3), .Z(n31) );
  AO22D0 U53 ( .A1(i_data[31]), .A2(n4), .B1(o_data[31]), .B2(n3), .Z(n30) );
  AO22D0 U54 ( .A1(o_data[0]), .A2(n1), .B1(i_data[0]), .B2(n6), .Z(n61) );
  NR2D1 U55 ( .A1(rst), .A2(n14), .ZN(n20) );
  ND2D1 U56 ( .A1(token_avail), .A2(n22), .ZN(n11) );
  ND2D1 U57 ( .A1(n7), .A2(o_y[0]), .ZN(n13) );
  IOA21D1 U58 ( .A1(i_vc[1]), .A2(n10), .B(n19), .ZN(n28) );
  IOA21D1 U59 ( .A1(i_vc[2]), .A2(n10), .B(n19), .ZN(n29) );
  AO22D0 U60 ( .A1(n18), .A2(n14), .B1(i_vc[0]), .B2(n10), .Z(n27) );
  AO22D0 U61 ( .A1(i_x[0]), .A2(n10), .B1(n14), .B2(n15), .Z(n25) );
  XOR3D1 U62 ( .A1(o_x[0]), .A2(o_v), .A3(i_ack), .Z(n15) );
  NR2D1 U63 ( .A1(n22), .A2(rst), .ZN(n10) );
  ND2D1 U64 ( .A1(i_ack), .A2(o_v), .ZN(n17) );
  TIEL U65 ( .ZN(\*Logic0* ) );
endmodule


module dor_X_W2_Y_W2_X2_Y0 ( n_x, n_y, n_v, w_x, w_y, w_v, i_x, i_y, i_v, e_v, 
        s_v, o_v, n2s, w2s, w2e, i_ack );
  input [1:0] n_x;
  input [1:0] n_y;
  input [1:0] w_x;
  input [1:0] w_y;
  input [1:0] i_x;
  input [1:0] i_y;
  input n_v, w_v, i_v;
  output e_v, s_v, o_v, n2s, w2s, w2e, i_ack;
  wire   i_v, n7, n8, n9, n10, n11, n12, n13, n14, n15, n1, n2, n5, n6, n16,
         n17;
  assign i_ack = i_v;

  OR2D1 U11 ( .A1(w_y[0]), .A2(w_y[1]), .Z(n13) );
  NR2D0 U3 ( .A1(n_y[1]), .A2(n_y[0]), .ZN(n14) );
  IND3D0 U4 ( .A1(n_x[0]), .B1(n_x[1]), .B2(n14), .ZN(n10) );
  INVD1 U5 ( .I(n1), .ZN(w2s) );
  ND2D1 U6 ( .A1(n11), .A2(n12), .ZN(n9) );
  OR2D1 U7 ( .A1(n16), .A2(n15), .Z(n1) );
  OAI21D1 U8 ( .A1(n16), .A2(n2), .B(n7), .ZN(w2e) );
  OAI211D1 U9 ( .A1(n11), .A2(n5), .B(n7), .C(n2), .ZN(e_v) );
  INVD1 U10 ( .I(n2s), .ZN(n2) );
  IND3D1 U12 ( .A1(i_y[1]), .B1(n11), .B2(n6), .ZN(n12) );
  INVD1 U13 ( .I(i_y[0]), .ZN(n6) );
  INR2D1 U14 ( .A1(i_x[1]), .B1(i_x[0]), .ZN(n11) );
  OAI222D0 U15 ( .A1(n8), .A2(n1), .B1(n5), .B2(n9), .C1(n17), .C2(n2), .ZN(
        s_v) );
  NR2D1 U16 ( .A1(w_y[0]), .A2(w_y[1]), .ZN(n8) );
  INVD1 U17 ( .I(n10), .ZN(n17) );
  OAI222D0 U18 ( .A1(n1), .A2(n13), .B1(n5), .B2(n12), .C1(n2), .C2(n10), .ZN(
        o_v) );
  IND2D1 U19 ( .A1(w_x[0]), .B1(w_x[1]), .ZN(n15) );
  INVD1 U20 ( .I(w_v), .ZN(n16) );
  ND2D1 U21 ( .A1(w_v), .A2(n15), .ZN(n7) );
  low_swing_rx U22 ( .i(n_v), .o(n2s) );
  INVD1 U23 ( .I(i_v), .ZN(n5) );
endmodule


module torus_switch_X_W2_Y_W2_D_W32_X2_Y0 ( clk, rst, n_in_v, n_in_x, n_in_y, 
        n_in_data, w_in_v, w_in_x, w_in_y, w_in_data, i_v, i_x, i_y, i_data, 
        i_ack, o_v, s_out_v, s_out_x, s_out_y, s_out_data, e_out_v, e_out_x, 
        e_out_y, e_out_data, done );
  input [1:0] n_in_x;
  input [1:0] n_in_y;
  input [31:0] n_in_data;
  input [1:0] w_in_x;
  input [1:0] w_in_y;
  input [31:0] w_in_data;
  input [1:0] i_x;
  input [1:0] i_y;
  input [31:0] i_data;
  output [1:0] s_out_x;
  output [1:0] s_out_y;
  output [31:0] s_out_data;
  output [1:0] e_out_x;
  output [1:0] e_out_y;
  output [31:0] e_out_data;
  input clk, rst, n_in_v, w_in_v, i_v;
  output i_ack, o_v, s_out_v, e_out_v, done;
  wire   o_v_c, n2s, w2s, w2e, N77, N78, N79, N80, N81, N82, N83, N84, N85,
         N86, N87, N88, N89, N90, N91, N92, N93, N94, N95, N96, N97, N98, N99,
         N100, N101, N102, N103, N104, N105, N106, N107, N108, N109, N110,
         N111, N112, N113, N114, N115, N116, N117, N118, N119, N120, N121,
         N122, N123, N124, N125, N126, N127, N128, N129, N130, N131, N132,
         N133, N134, N135, N136, N137, N138, N139, N140, N141, N142, N143,
         N144, N145, N146, N147, N148, N149, N150, N151, net3288, n3, n4, n5,
         n1, n2, n6, n7, n8, n9, n10, n11, n12, n13, n14, n15, n16, n17, n18,
         n19, n20, n21, n22, n23, n24;
  wire   [36:0] n;
  wire   [36:0] w;
  tri   [36:0] e;
  tri   [36:0] s;

  torus_xbar_1b \genblk1[0].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[0]), .p2e(
        net3288), .p2s(net3288), .pi(i_data[0]), .w2e(w2e), .w2s(w2s), .wi(
        w[0]), .eo(e[0]), .so(s[0]) );
  torus_xbar_1b \genblk1[1].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[1]), .p2e(
        net3288), .p2s(net3288), .pi(i_data[1]), .w2e(w2e), .w2s(w2s), .wi(
        w[1]), .eo(e[1]), .so(s[1]) );
  torus_xbar_1b \genblk1[2].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[2]), .p2e(
        net3288), .p2s(net3288), .pi(i_data[2]), .w2e(w2e), .w2s(w2s), .wi(
        w[2]), .eo(e[2]), .so(s[2]) );
  torus_xbar_1b \genblk1[3].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[3]), .p2e(
        net3288), .p2s(net3288), .pi(i_data[3]), .w2e(w2e), .w2s(w2s), .wi(
        w[3]), .eo(e[3]), .so(s[3]) );
  torus_xbar_1b \genblk1[4].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[4]), .p2e(
        net3288), .p2s(net3288), .pi(i_data[4]), .w2e(w2e), .w2s(w2s), .wi(
        w[4]), .eo(e[4]), .so(s[4]) );
  torus_xbar_1b \genblk1[5].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[5]), .p2e(
        net3288), .p2s(net3288), .pi(i_data[5]), .w2e(w2e), .w2s(w2s), .wi(
        w[5]), .eo(e[5]), .so(s[5]) );
  torus_xbar_1b \genblk1[6].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[6]), .p2e(
        net3288), .p2s(net3288), .pi(i_data[6]), .w2e(w2e), .w2s(w2s), .wi(
        w[6]), .eo(e[6]), .so(s[6]) );
  torus_xbar_1b \genblk1[7].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[7]), .p2e(
        net3288), .p2s(net3288), .pi(i_data[7]), .w2e(w2e), .w2s(w2s), .wi(
        w[7]), .eo(e[7]), .so(s[7]) );
  torus_xbar_1b \genblk1[8].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[8]), .p2e(
        net3288), .p2s(net3288), .pi(i_data[8]), .w2e(w2e), .w2s(w2s), .wi(
        w[8]), .eo(e[8]), .so(s[8]) );
  torus_xbar_1b \genblk1[9].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[9]), .p2e(
        net3288), .p2s(net3288), .pi(i_data[9]), .w2e(w2e), .w2s(w2s), .wi(
        w[9]), .eo(e[9]), .so(s[9]) );
  torus_xbar_1b \genblk1[10].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[10]), .p2e(
        net3288), .p2s(net3288), .pi(i_data[10]), .w2e(w2e), .w2s(w2s), .wi(
        w[10]), .eo(e[10]), .so(s[10]) );
  torus_xbar_1b \genblk1[11].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[11]), .p2e(
        net3288), .p2s(net3288), .pi(i_data[11]), .w2e(w2e), .w2s(w2s), .wi(
        w[11]), .eo(e[11]), .so(s[11]) );
  torus_xbar_1b \genblk1[12].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[12]), .p2e(
        net3288), .p2s(net3288), .pi(i_data[12]), .w2e(w2e), .w2s(w2s), .wi(
        w[12]), .eo(e[12]), .so(s[12]) );
  torus_xbar_1b \genblk1[13].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[13]), .p2e(
        net3288), .p2s(net3288), .pi(i_data[13]), .w2e(w2e), .w2s(w2s), .wi(
        w[13]), .eo(e[13]), .so(s[13]) );
  torus_xbar_1b \genblk1[14].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[14]), .p2e(
        net3288), .p2s(net3288), .pi(i_data[14]), .w2e(w2e), .w2s(w2s), .wi(
        w[14]), .eo(e[14]), .so(s[14]) );
  torus_xbar_1b \genblk1[15].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[15]), .p2e(
        net3288), .p2s(net3288), .pi(i_data[15]), .w2e(w2e), .w2s(w2s), .wi(
        w[15]), .eo(e[15]), .so(s[15]) );
  torus_xbar_1b \genblk1[16].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[16]), .p2e(
        net3288), .p2s(net3288), .pi(i_data[16]), .w2e(w2e), .w2s(w2s), .wi(
        w[16]), .eo(e[16]), .so(s[16]) );
  torus_xbar_1b \genblk1[17].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[17]), .p2e(
        net3288), .p2s(net3288), .pi(i_data[17]), .w2e(w2e), .w2s(w2s), .wi(
        w[17]), .eo(e[17]), .so(s[17]) );
  torus_xbar_1b \genblk1[18].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[18]), .p2e(
        net3288), .p2s(net3288), .pi(i_data[18]), .w2e(w2e), .w2s(w2s), .wi(
        w[18]), .eo(e[18]), .so(s[18]) );
  torus_xbar_1b \genblk1[19].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[19]), .p2e(
        net3288), .p2s(net3288), .pi(i_data[19]), .w2e(w2e), .w2s(w2s), .wi(
        w[19]), .eo(e[19]), .so(s[19]) );
  torus_xbar_1b \genblk1[20].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[20]), .p2e(
        net3288), .p2s(net3288), .pi(i_data[20]), .w2e(w2e), .w2s(w2s), .wi(
        w[20]), .eo(e[20]), .so(s[20]) );
  torus_xbar_1b \genblk1[21].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[21]), .p2e(
        net3288), .p2s(net3288), .pi(i_data[21]), .w2e(w2e), .w2s(w2s), .wi(
        w[21]), .eo(e[21]), .so(s[21]) );
  torus_xbar_1b \genblk1[22].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[22]), .p2e(
        net3288), .p2s(net3288), .pi(i_data[22]), .w2e(w2e), .w2s(w2s), .wi(
        w[22]), .eo(e[22]), .so(s[22]) );
  torus_xbar_1b \genblk1[23].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[23]), .p2e(
        net3288), .p2s(net3288), .pi(i_data[23]), .w2e(w2e), .w2s(w2s), .wi(
        w[23]), .eo(e[23]), .so(s[23]) );
  torus_xbar_1b \genblk1[24].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[24]), .p2e(
        net3288), .p2s(net3288), .pi(i_data[24]), .w2e(w2e), .w2s(w2s), .wi(
        w[24]), .eo(e[24]), .so(s[24]) );
  torus_xbar_1b \genblk1[25].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[25]), .p2e(
        net3288), .p2s(net3288), .pi(i_data[25]), .w2e(w2e), .w2s(w2s), .wi(
        w[25]), .eo(e[25]), .so(s[25]) );
  torus_xbar_1b \genblk1[26].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[26]), .p2e(
        net3288), .p2s(net3288), .pi(i_data[26]), .w2e(w2e), .w2s(w2s), .wi(
        w[26]), .eo(e[26]), .so(s[26]) );
  torus_xbar_1b \genblk1[27].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[27]), .p2e(
        net3288), .p2s(net3288), .pi(i_data[27]), .w2e(w2e), .w2s(w2s), .wi(
        w[27]), .eo(e[27]), .so(s[27]) );
  torus_xbar_1b \genblk1[28].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[28]), .p2e(
        net3288), .p2s(net3288), .pi(i_data[28]), .w2e(w2e), .w2s(w2s), .wi(
        w[28]), .eo(e[28]), .so(s[28]) );
  torus_xbar_1b \genblk1[29].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[29]), .p2e(
        net3288), .p2s(net3288), .pi(i_data[29]), .w2e(w2e), .w2s(w2s), .wi(
        w[29]), .eo(e[29]), .so(s[29]) );
  torus_xbar_1b \genblk1[30].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[30]), .p2e(
        net3288), .p2s(net3288), .pi(i_data[30]), .w2e(w2e), .w2s(w2s), .wi(
        w[30]), .eo(e[30]), .so(s[30]) );
  torus_xbar_1b \genblk1[31].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[31]), .p2e(
        net3288), .p2s(net3288), .pi(i_data[31]), .w2e(w2e), .w2s(w2s), .wi(
        w[31]), .eo(e[31]), .so(s[31]) );
  torus_xbar_1b \genblk1[32].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[32]), .p2e(
        net3288), .p2s(net3288), .pi(i_y[0]), .w2e(w2e), .w2s(w2s), .wi(w[32]), 
        .eo(e[32]), .so(s[32]) );
  torus_xbar_1b \genblk1[33].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[33]), .p2e(
        net3288), .p2s(net3288), .pi(i_y[1]), .w2e(w2e), .w2s(w2s), .wi(w[33]), 
        .eo(e[33]), .so(s[33]) );
  torus_xbar_1b \genblk1[34].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[34]), .p2e(
        net3288), .p2s(net3288), .pi(i_x[0]), .w2e(w2e), .w2s(w2s), .wi(w[34]), 
        .eo(e[34]), .so(s[34]) );
  torus_xbar_1b \genblk1[35].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[35]), .p2e(
        net3288), .p2s(net3288), .pi(i_x[1]), .w2e(w2e), .w2s(w2s), .wi(w[35]), 
        .eo(e[35]), .so(s[35]) );
  OR3D1 U4 ( .A1(n_in_v), .A2(n[36]), .A3(i_v), .Z(n4) );
  dor_X_W2_Y_W2_X2_Y0 u_dor ( .n_x(n[35:34]), .n_y(n[33:32]), .n_v(n[36]), 
        .w_x(w[35:34]), .w_y(w[33:32]), .w_v(w[36]), .i_x(i_x), .i_y(i_y), 
        .i_v(i_v), .e_v(e[36]), .s_v(s[36]), .o_v(o_v_c), .n2s(n2s), .w2s(w2s), 
        .w2e(w2e), .i_ack(i_ack) );
  DFQD1 o_v_reg ( .D(N151), .CP(clk), .Q(o_v) );
  DFQD1 \s_out_data_reg[6]  ( .D(N83), .CP(clk), .Q(s_out_data[6]) );
  DFQD1 \s_out_data_reg[31]  ( .D(N108), .CP(clk), .Q(s_out_data[31]) );
  DFQD1 \s_out_data_reg[30]  ( .D(N107), .CP(clk), .Q(s_out_data[30]) );
  DFQD1 \s_out_data_reg[29]  ( .D(N106), .CP(clk), .Q(s_out_data[29]) );
  DFQD1 \s_out_data_reg[28]  ( .D(N105), .CP(clk), .Q(s_out_data[28]) );
  DFQD1 \s_out_data_reg[27]  ( .D(N104), .CP(clk), .Q(s_out_data[27]) );
  DFQD1 \s_out_data_reg[26]  ( .D(N103), .CP(clk), .Q(s_out_data[26]) );
  DFQD1 \s_out_data_reg[25]  ( .D(N102), .CP(clk), .Q(s_out_data[25]) );
  DFQD1 \s_out_data_reg[24]  ( .D(N101), .CP(clk), .Q(s_out_data[24]) );
  DFQD1 \s_out_data_reg[23]  ( .D(N100), .CP(clk), .Q(s_out_data[23]) );
  DFQD1 \s_out_data_reg[22]  ( .D(N99), .CP(clk), .Q(s_out_data[22]) );
  DFQD1 \s_out_data_reg[21]  ( .D(N98), .CP(clk), .Q(s_out_data[21]) );
  DFQD1 \s_out_data_reg[20]  ( .D(N97), .CP(clk), .Q(s_out_data[20]) );
  DFQD1 \s_out_data_reg[19]  ( .D(N96), .CP(clk), .Q(s_out_data[19]) );
  DFQD1 \s_out_data_reg[18]  ( .D(N95), .CP(clk), .Q(s_out_data[18]) );
  DFQD1 \s_out_data_reg[17]  ( .D(N94), .CP(clk), .Q(s_out_data[17]) );
  DFQD1 \s_out_data_reg[16]  ( .D(N93), .CP(clk), .Q(s_out_data[16]) );
  DFQD1 \s_out_data_reg[15]  ( .D(N92), .CP(clk), .Q(s_out_data[15]) );
  DFQD1 \s_out_data_reg[14]  ( .D(N91), .CP(clk), .Q(s_out_data[14]) );
  DFQD1 \s_out_data_reg[13]  ( .D(N90), .CP(clk), .Q(s_out_data[13]) );
  DFQD1 \s_out_data_reg[12]  ( .D(N89), .CP(clk), .Q(s_out_data[12]) );
  DFQD1 \s_out_data_reg[11]  ( .D(N88), .CP(clk), .Q(s_out_data[11]) );
  DFQD1 \s_out_data_reg[10]  ( .D(N87), .CP(clk), .Q(s_out_data[10]) );
  DFQD1 \s_out_data_reg[9]  ( .D(N86), .CP(clk), .Q(s_out_data[9]) );
  DFQD1 \s_out_data_reg[8]  ( .D(N85), .CP(clk), .Q(s_out_data[8]) );
  DFQD1 \s_out_data_reg[7]  ( .D(N84), .CP(clk), .Q(s_out_data[7]) );
  DFQD1 \s_out_data_reg[5]  ( .D(N82), .CP(clk), .Q(s_out_data[5]) );
  DFQD1 \s_out_data_reg[4]  ( .D(N81), .CP(clk), .Q(s_out_data[4]) );
  DFQD1 \s_out_data_reg[3]  ( .D(N80), .CP(clk), .Q(s_out_data[3]) );
  DFQD1 \s_out_data_reg[2]  ( .D(N79), .CP(clk), .Q(s_out_data[2]) );
  DFQD1 \s_out_data_reg[1]  ( .D(N78), .CP(clk), .Q(s_out_data[1]) );
  DFQD1 \s_out_x_reg[0]  ( .D(N111), .CP(clk), .Q(s_out_x[0]) );
  DFQD1 \s_out_y_reg[1]  ( .D(N110), .CP(clk), .Q(s_out_y[1]) );
  DFQD1 \s_out_x_reg[1]  ( .D(N112), .CP(clk), .Q(s_out_x[1]) );
  DFQD1 \s_out_data_reg[0]  ( .D(N77), .CP(clk), .Q(s_out_data[0]) );
  DFQD1 \s_out_y_reg[0]  ( .D(N109), .CP(clk), .Q(s_out_y[0]) );
  DFQD1 s_out_v_reg ( .D(N113), .CP(clk), .Q(s_out_v) );
  DFQD1 \e_out_data_reg[31]  ( .D(N145), .CP(clk), .Q(e_out_data[31]) );
  DFQD1 \e_out_data_reg[30]  ( .D(N144), .CP(clk), .Q(e_out_data[30]) );
  DFQD1 \e_out_data_reg[29]  ( .D(N143), .CP(clk), .Q(e_out_data[29]) );
  DFQD1 \e_out_data_reg[28]  ( .D(N142), .CP(clk), .Q(e_out_data[28]) );
  DFQD1 \e_out_data_reg[27]  ( .D(N141), .CP(clk), .Q(e_out_data[27]) );
  DFQD1 \e_out_data_reg[26]  ( .D(N140), .CP(clk), .Q(e_out_data[26]) );
  DFQD1 \e_out_data_reg[25]  ( .D(N139), .CP(clk), .Q(e_out_data[25]) );
  DFQD1 \e_out_data_reg[24]  ( .D(N138), .CP(clk), .Q(e_out_data[24]) );
  DFQD1 \e_out_data_reg[23]  ( .D(N137), .CP(clk), .Q(e_out_data[23]) );
  DFQD1 \e_out_data_reg[22]  ( .D(N136), .CP(clk), .Q(e_out_data[22]) );
  DFQD1 \e_out_data_reg[21]  ( .D(N135), .CP(clk), .Q(e_out_data[21]) );
  DFQD1 \e_out_data_reg[20]  ( .D(N134), .CP(clk), .Q(e_out_data[20]) );
  DFQD1 \e_out_data_reg[19]  ( .D(N133), .CP(clk), .Q(e_out_data[19]) );
  DFQD1 \e_out_data_reg[18]  ( .D(N132), .CP(clk), .Q(e_out_data[18]) );
  DFQD1 \e_out_data_reg[17]  ( .D(N131), .CP(clk), .Q(e_out_data[17]) );
  DFQD1 \e_out_data_reg[16]  ( .D(N130), .CP(clk), .Q(e_out_data[16]) );
  DFQD1 \e_out_data_reg[15]  ( .D(N129), .CP(clk), .Q(e_out_data[15]) );
  DFQD1 \e_out_data_reg[14]  ( .D(N128), .CP(clk), .Q(e_out_data[14]) );
  DFQD1 \e_out_data_reg[13]  ( .D(N127), .CP(clk), .Q(e_out_data[13]) );
  DFQD1 \e_out_data_reg[12]  ( .D(N126), .CP(clk), .Q(e_out_data[12]) );
  DFQD1 \e_out_data_reg[11]  ( .D(N125), .CP(clk), .Q(e_out_data[11]) );
  DFQD1 \e_out_data_reg[10]  ( .D(N124), .CP(clk), .Q(e_out_data[10]) );
  DFQD1 \e_out_data_reg[9]  ( .D(N123), .CP(clk), .Q(e_out_data[9]) );
  DFQD1 \e_out_data_reg[8]  ( .D(N122), .CP(clk), .Q(e_out_data[8]) );
  DFQD1 \e_out_data_reg[7]  ( .D(N121), .CP(clk), .Q(e_out_data[7]) );
  DFQD1 \e_out_data_reg[6]  ( .D(N120), .CP(clk), .Q(e_out_data[6]) );
  DFQD1 \e_out_data_reg[5]  ( .D(N119), .CP(clk), .Q(e_out_data[5]) );
  DFQD1 \e_out_data_reg[4]  ( .D(N118), .CP(clk), .Q(e_out_data[4]) );
  DFQD1 \e_out_data_reg[3]  ( .D(N117), .CP(clk), .Q(e_out_data[3]) );
  DFQD1 \e_out_data_reg[2]  ( .D(N116), .CP(clk), .Q(e_out_data[2]) );
  DFQD1 \e_out_data_reg[1]  ( .D(N115), .CP(clk), .Q(e_out_data[1]) );
  DFQD1 \e_out_data_reg[0]  ( .D(N114), .CP(clk), .Q(e_out_data[0]) );
  DFQD1 \e_out_y_reg[1]  ( .D(N147), .CP(clk), .Q(e_out_y[1]) );
  DFQD1 \e_out_y_reg[0]  ( .D(N146), .CP(clk), .Q(e_out_y[0]) );
  DFQD1 \e_out_x_reg[1]  ( .D(N149), .CP(clk), .Q(e_out_x[1]) );
  DFQD1 \e_out_x_reg[0]  ( .D(N148), .CP(clk), .Q(e_out_x[0]) );
  DFQD1 e_out_v_reg ( .D(N150), .CP(clk), .Q(e_out_v) );
  DFKCNQD1 \w_reg[19]  ( .CN(n1), .D(w_in_data[19]), .CP(clk), .Q(w[19]) );
  DFKCNQD1 \w_reg[18]  ( .CN(n1), .D(w_in_data[18]), .CP(clk), .Q(w[18]) );
  DFKCNQD1 \w_reg[17]  ( .CN(n1), .D(w_in_data[17]), .CP(clk), .Q(w[17]) );
  DFKCNQD1 \w_reg[16]  ( .CN(n1), .D(w_in_data[16]), .CP(clk), .Q(w[16]) );
  DFKCNQD1 \w_reg[15]  ( .CN(n1), .D(w_in_data[15]), .CP(clk), .Q(w[15]) );
  DFKCNQD1 \w_reg[14]  ( .CN(n1), .D(w_in_data[14]), .CP(clk), .Q(w[14]) );
  DFKCNQD1 \w_reg[13]  ( .CN(n1), .D(w_in_data[13]), .CP(clk), .Q(w[13]) );
  DFKCNQD1 \w_reg[12]  ( .CN(n1), .D(w_in_data[12]), .CP(clk), .Q(w[12]) );
  DFKCNQD1 \w_reg[11]  ( .CN(n1), .D(w_in_data[11]), .CP(clk), .Q(w[11]) );
  DFKCNQD1 \w_reg[10]  ( .CN(n1), .D(w_in_data[10]), .CP(clk), .Q(w[10]) );
  DFKCNQD1 \w_reg[9]  ( .CN(n1), .D(w_in_data[9]), .CP(clk), .Q(w[9]) );
  DFKCNQD1 \w_reg[35]  ( .CN(n1), .D(w_in_x[1]), .CP(clk), .Q(w[35]) );
  DFKCNQD1 \w_reg[34]  ( .CN(n1), .D(w_in_x[0]), .CP(clk), .Q(w[34]) );
  DFKCNQD1 \w_reg[33]  ( .CN(n1), .D(w_in_y[1]), .CP(clk), .Q(w[33]) );
  DFKCNQD1 \w_reg[32]  ( .CN(n1), .D(w_in_y[0]), .CP(clk), .Q(w[32]) );
  DFKCNQD1 \w_reg[31]  ( .CN(n1), .D(w_in_data[31]), .CP(clk), .Q(w[31]) );
  DFKCNQD1 \w_reg[30]  ( .CN(n1), .D(w_in_data[30]), .CP(clk), .Q(w[30]) );
  DFKCNQD1 \w_reg[29]  ( .CN(n1), .D(w_in_data[29]), .CP(clk), .Q(w[29]) );
  DFKCNQD1 \w_reg[28]  ( .CN(n1), .D(w_in_data[28]), .CP(clk), .Q(w[28]) );
  DFKCNQD1 \w_reg[27]  ( .CN(n1), .D(w_in_data[27]), .CP(clk), .Q(w[27]) );
  DFKCNQD1 \w_reg[26]  ( .CN(n1), .D(w_in_data[26]), .CP(clk), .Q(w[26]) );
  DFKCNQD1 \w_reg[25]  ( .CN(n1), .D(w_in_data[25]), .CP(clk), .Q(w[25]) );
  DFKCNQD1 \w_reg[24]  ( .CN(n1), .D(w_in_data[24]), .CP(clk), .Q(w[24]) );
  DFKCNQD1 \w_reg[23]  ( .CN(n1), .D(w_in_data[23]), .CP(clk), .Q(w[23]) );
  DFKCNQD1 \w_reg[22]  ( .CN(n1), .D(w_in_data[22]), .CP(clk), .Q(w[22]) );
  DFKCNQD1 \w_reg[21]  ( .CN(n1), .D(w_in_data[21]), .CP(clk), .Q(w[21]) );
  DFKCNQD1 \w_reg[20]  ( .CN(n1), .D(w_in_data[20]), .CP(clk), .Q(w[20]) );
  DFKCNQD1 \w_reg[8]  ( .CN(n1), .D(w_in_data[8]), .CP(clk), .Q(w[8]) );
  DFKCNQD1 \w_reg[7]  ( .CN(n1), .D(w_in_data[7]), .CP(clk), .Q(w[7]) );
  DFKCNQD1 \w_reg[6]  ( .CN(n1), .D(w_in_data[6]), .CP(clk), .Q(w[6]) );
  DFKCNQD1 \w_reg[5]  ( .CN(n1), .D(w_in_data[5]), .CP(clk), .Q(w[5]) );
  DFKCNQD1 \w_reg[4]  ( .CN(n1), .D(w_in_data[4]), .CP(clk), .Q(w[4]) );
  DFKCNQD1 \w_reg[3]  ( .CN(n1), .D(w_in_data[3]), .CP(clk), .Q(w[3]) );
  DFKCNQD1 \w_reg[2]  ( .CN(n1), .D(w_in_data[2]), .CP(clk), .Q(w[2]) );
  DFKCNQD1 \w_reg[1]  ( .CN(n1), .D(w_in_data[1]), .CP(clk), .Q(w[1]) );
  DFKCNQD1 \w_reg[0]  ( .CN(n1), .D(w_in_data[0]), .CP(clk), .Q(w[0]) );
  DFKCNQD1 \n_reg[36]  ( .CN(n1), .D(n_in_v), .CP(clk), .Q(n[36]) );
  DFKCNQD1 \w_reg[36]  ( .CN(n1), .D(w_in_v), .CP(clk), .Q(w[36]) );
  DFKCNQD2 \n_reg[35]  ( .CN(n1), .D(n_in_x[1]), .CP(clk), .Q(n[35]) );
  DFKCNQD2 \n_reg[32]  ( .CN(n1), .D(n_in_y[0]), .CP(clk), .Q(n[32]) );
  DFKCNQD2 \n_reg[34]  ( .CN(n1), .D(n_in_x[0]), .CP(clk), .Q(n[34]) );
  DFKCNQD2 \n_reg[33]  ( .CN(n1), .D(n_in_y[1]), .CP(clk), .Q(n[33]) );
  DFKCNQD2 \n_reg[6]  ( .CN(n1), .D(n_in_data[6]), .CP(clk), .Q(n[6]) );
  DFKCNQD2 \n_reg[10]  ( .CN(n1), .D(n_in_data[10]), .CP(clk), .Q(n[10]) );
  DFKCNQD2 \n_reg[9]  ( .CN(n1), .D(n_in_data[9]), .CP(clk), .Q(n[9]) );
  DFKCNQD2 \n_reg[7]  ( .CN(n1), .D(n_in_data[7]), .CP(clk), .Q(n[7]) );
  DFKCNQD2 \n_reg[12]  ( .CN(n1), .D(n_in_data[12]), .CP(clk), .Q(n[12]) );
  DFKCNQD2 \n_reg[11]  ( .CN(n1), .D(n_in_data[11]), .CP(clk), .Q(n[11]) );
  DFKCNQD2 \n_reg[8]  ( .CN(n1), .D(n_in_data[8]), .CP(clk), .Q(n[8]) );
  DFKCNQD2 \n_reg[30]  ( .CN(n1), .D(n_in_data[30]), .CP(clk), .Q(n[30]) );
  DFKCNQD2 \n_reg[29]  ( .CN(n1), .D(n_in_data[29]), .CP(clk), .Q(n[29]) );
  DFKCNQD2 \n_reg[28]  ( .CN(n1), .D(n_in_data[28]), .CP(clk), .Q(n[28]) );
  DFKCNQD2 \n_reg[27]  ( .CN(n1), .D(n_in_data[27]), .CP(clk), .Q(n[27]) );
  DFKCNQD2 \n_reg[26]  ( .CN(n1), .D(n_in_data[26]), .CP(clk), .Q(n[26]) );
  DFKCNQD2 \n_reg[25]  ( .CN(n1), .D(n_in_data[25]), .CP(clk), .Q(n[25]) );
  DFKCNQD2 \n_reg[24]  ( .CN(n1), .D(n_in_data[24]), .CP(clk), .Q(n[24]) );
  DFKCNQD2 \n_reg[1]  ( .CN(n1), .D(n_in_data[1]), .CP(clk), .Q(n[1]) );
  DFKCNQD2 \n_reg[3]  ( .CN(n1), .D(n_in_data[3]), .CP(clk), .Q(n[3]) );
  DFKCNQD2 \n_reg[31]  ( .CN(n1), .D(n_in_data[31]), .CP(clk), .Q(n[31]) );
  DFKCNQD2 \n_reg[23]  ( .CN(n1), .D(n_in_data[23]), .CP(clk), .Q(n[23]) );
  DFKCNQD2 \n_reg[22]  ( .CN(n1), .D(n_in_data[22]), .CP(clk), .Q(n[22]) );
  DFKCNQD2 \n_reg[21]  ( .CN(n1), .D(n_in_data[21]), .CP(clk), .Q(n[21]) );
  DFKCNQD2 \n_reg[20]  ( .CN(n1), .D(n_in_data[20]), .CP(clk), .Q(n[20]) );
  DFKCNQD2 \n_reg[19]  ( .CN(n1), .D(n_in_data[19]), .CP(clk), .Q(n[19]) );
  DFKCNQD2 \n_reg[18]  ( .CN(n1), .D(n_in_data[18]), .CP(clk), .Q(n[18]) );
  DFKCNQD2 \n_reg[17]  ( .CN(n1), .D(n_in_data[17]), .CP(clk), .Q(n[17]) );
  DFKCNQD2 \n_reg[16]  ( .CN(n1), .D(n_in_data[16]), .CP(clk), .Q(n[16]) );
  DFKCNQD2 \n_reg[15]  ( .CN(n1), .D(n_in_data[15]), .CP(clk), .Q(n[15]) );
  DFKCNQD2 \n_reg[14]  ( .CN(n1), .D(n_in_data[14]), .CP(clk), .Q(n[14]) );
  DFKCNQD2 \n_reg[13]  ( .CN(n1), .D(n_in_data[13]), .CP(clk), .Q(n[13]) );
  DFKCNQD2 \n_reg[5]  ( .CN(n1), .D(n_in_data[5]), .CP(clk), .Q(n[5]) );
  DFKCNQD2 \n_reg[4]  ( .CN(n1), .D(n_in_data[4]), .CP(clk), .Q(n[4]) );
  DFKCNQD2 \n_reg[2]  ( .CN(n1), .D(n_in_data[2]), .CP(clk), .Q(n[2]) );
  DFKCNQD2 \n_reg[0]  ( .CN(n1), .D(n_in_data[0]), .CP(clk), .Q(n[0]) );
  INVD1 U3 ( .I(rst), .ZN(n1) );
  INR2D1 U5 ( .A1(e[36]), .B1(n19), .ZN(N150) );
  low_swing_rx U6 ( .i(n6), .o(n16) );
  low_swing_rx U7 ( .i(n9), .o(n21) );
  low_swing_rx U8 ( .i(n6), .o(n17) );
  low_swing_rx U9 ( .i(n7), .o(n18) );
  low_swing_rx U10 ( .i(n8), .o(n19) );
  low_swing_rx U11 ( .i(n9), .o(n20) );
  NR2D1 U12 ( .A1(n22), .A2(n23), .ZN(N113) );
  NR2D1 U13 ( .A1(n22), .A2(n24), .ZN(N151) );
  NR4D0 U14 ( .A1(n3), .A2(n4), .A3(e_out_v), .A4(e[36]), .ZN(done) );
  low_swing_rx U15 ( .i(n2), .o(n15) );
  low_swing_rx U16 ( .i(n2), .o(n14) );
  low_swing_rx U17 ( .i(n12), .o(n6) );
  low_swing_rx U18 ( .i(n12), .o(n7) );
  low_swing_rx U19 ( .i(n12), .o(n8) );
  low_swing_rx U20 ( .i(n11), .o(n9) );
  low_swing_rx U21 ( .i(n10), .o(n22) );
  low_swing_rx U22 ( .i(n11), .o(n10) );
  INVD1 U23 ( .I(s[36]), .ZN(n23) );
  INVD1 U24 ( .I(o_v_c), .ZN(n24) );
  INR2D0 U25 ( .A1(s[0]), .B1(n13), .ZN(N77) );
  INR2D0 U26 ( .A1(s[1]), .B1(n14), .ZN(N78) );
  INR2D0 U27 ( .A1(s[2]), .B1(n22), .ZN(N79) );
  INR2D0 U28 ( .A1(s[3]), .B1(n22), .ZN(N80) );
  INR2D0 U29 ( .A1(s[4]), .B1(n21), .ZN(N81) );
  INR2D0 U30 ( .A1(s[5]), .B1(n21), .ZN(N82) );
  INR2D0 U31 ( .A1(s[6]), .B1(n21), .ZN(N83) );
  INR2D0 U32 ( .A1(s[7]), .B1(n21), .ZN(N84) );
  INR2D0 U33 ( .A1(s[8]), .B1(n21), .ZN(N85) );
  INR2D0 U34 ( .A1(s[9]), .B1(n21), .ZN(N86) );
  INR2D0 U35 ( .A1(s[10]), .B1(n21), .ZN(N87) );
  INR2D0 U36 ( .A1(s[11]), .B1(n21), .ZN(N88) );
  INR2D0 U37 ( .A1(s[12]), .B1(n21), .ZN(N89) );
  INR2D0 U38 ( .A1(s[13]), .B1(n21), .ZN(N90) );
  INR2D0 U39 ( .A1(s[14]), .B1(n21), .ZN(N91) );
  INR2D0 U40 ( .A1(s[15]), .B1(n20), .ZN(N92) );
  INR2D0 U41 ( .A1(s[16]), .B1(n20), .ZN(N93) );
  INR2D0 U42 ( .A1(s[17]), .B1(n20), .ZN(N94) );
  INR2D0 U43 ( .A1(s[18]), .B1(n20), .ZN(N95) );
  INR2D0 U44 ( .A1(s[19]), .B1(n20), .ZN(N96) );
  INR2D0 U45 ( .A1(s[20]), .B1(n20), .ZN(N97) );
  INR2D0 U46 ( .A1(s[21]), .B1(n20), .ZN(N98) );
  INR2D0 U47 ( .A1(s[22]), .B1(n18), .ZN(N99) );
  INR2D0 U48 ( .A1(s[23]), .B1(n19), .ZN(N100) );
  INR2D0 U49 ( .A1(s[24]), .B1(n14), .ZN(N101) );
  INR2D0 U50 ( .A1(s[25]), .B1(n16), .ZN(N102) );
  INR2D0 U51 ( .A1(s[26]), .B1(n14), .ZN(N103) );
  INR2D0 U52 ( .A1(s[27]), .B1(n15), .ZN(N104) );
  INR2D0 U53 ( .A1(s[28]), .B1(n16), .ZN(N105) );
  INR2D0 U54 ( .A1(s[29]), .B1(n15), .ZN(N106) );
  INR2D0 U55 ( .A1(s[30]), .B1(n16), .ZN(N107) );
  INR2D0 U56 ( .A1(s[31]), .B1(n15), .ZN(N108) );
  INR2D0 U57 ( .A1(s[35]), .B1(n15), .ZN(N112) );
  INR2D0 U58 ( .A1(s[32]), .B1(n15), .ZN(N109) );
  INR2D0 U59 ( .A1(s[34]), .B1(n15), .ZN(N111) );
  INR2D0 U60 ( .A1(s[33]), .B1(n15), .ZN(N110) );
  INR2D0 U61 ( .A1(e[0]), .B1(n15), .ZN(N114) );
  INR2D0 U62 ( .A1(e[1]), .B1(n15), .ZN(N115) );
  INR2D0 U63 ( .A1(e[2]), .B1(n15), .ZN(N116) );
  INR2D0 U64 ( .A1(e[3]), .B1(n14), .ZN(N117) );
  INR2D0 U65 ( .A1(e[4]), .B1(n15), .ZN(N118) );
  INR2D0 U66 ( .A1(e[5]), .B1(n14), .ZN(N119) );
  INR2D0 U67 ( .A1(e[6]), .B1(n14), .ZN(N120) );
  INR2D0 U68 ( .A1(e[7]), .B1(n14), .ZN(N121) );
  INR2D0 U69 ( .A1(e[8]), .B1(n14), .ZN(N122) );
  INR2D0 U70 ( .A1(e[9]), .B1(n14), .ZN(N123) );
  INR2D0 U71 ( .A1(e[10]), .B1(n14), .ZN(N124) );
  INR2D0 U72 ( .A1(e[11]), .B1(n14), .ZN(N125) );
  INR2D0 U73 ( .A1(e[12]), .B1(n18), .ZN(N126) );
  INR2D0 U74 ( .A1(e[13]), .B1(n18), .ZN(N127) );
  INR2D0 U75 ( .A1(e[14]), .B1(n17), .ZN(N128) );
  INR2D0 U76 ( .A1(e[15]), .B1(n18), .ZN(N129) );
  INR2D0 U77 ( .A1(e[16]), .B1(n17), .ZN(N130) );
  INR2D0 U78 ( .A1(e[17]), .B1(n17), .ZN(N131) );
  INR2D0 U79 ( .A1(e[18]), .B1(n17), .ZN(N132) );
  INR2D0 U80 ( .A1(e[19]), .B1(n17), .ZN(N133) );
  INR2D0 U81 ( .A1(e[20]), .B1(n17), .ZN(N134) );
  INR2D0 U82 ( .A1(e[21]), .B1(n17), .ZN(N135) );
  INR2D0 U83 ( .A1(e[22]), .B1(n17), .ZN(N136) );
  INR2D0 U84 ( .A1(e[23]), .B1(n17), .ZN(N137) );
  INR2D0 U85 ( .A1(e[24]), .B1(n17), .ZN(N138) );
  INR2D0 U86 ( .A1(e[25]), .B1(n16), .ZN(N139) );
  INR2D0 U87 ( .A1(e[26]), .B1(n16), .ZN(N140) );
  INR2D0 U88 ( .A1(e[27]), .B1(n16), .ZN(N141) );
  INR2D0 U89 ( .A1(e[28]), .B1(n16), .ZN(N142) );
  INR2D0 U90 ( .A1(e[29]), .B1(n16), .ZN(N143) );
  INR2D0 U91 ( .A1(e[30]), .B1(n16), .ZN(N144) );
  INR2D0 U92 ( .A1(e[31]), .B1(n16), .ZN(N145) );
  INR2D0 U93 ( .A1(e[32]), .B1(n16), .ZN(N146) );
  INR2D0 U94 ( .A1(e[34]), .B1(n19), .ZN(N148) );
  INR2D0 U95 ( .A1(e[33]), .B1(n16), .ZN(N147) );
  INR2D0 U96 ( .A1(e[35]), .B1(n19), .ZN(N149) );
  IND4D1 U97 ( .A1(o_v), .B1(n23), .B2(n24), .B3(n5), .ZN(n3) );
  NR3D0 U98 ( .A1(s_out_v), .A2(w_in_v), .A3(w[36]), .ZN(n5) );
  low_swing_rx U99 ( .i(n13), .o(n2) );
  low_swing_rx U100 ( .i(rst), .o(n13) );
  low_swing_rx U101 ( .i(rst), .o(n12) );
  low_swing_rx U102 ( .i(rst), .o(n11) );
  TIEL U103 ( .ZN(net3288) );
endmodule


module token_bucket_SIGMA3_RATE20_14 ( clk, rst, consume, token_available );
  input clk, rst, consume;
  output token_available;
  wire   N4, N5, N6, N7, N8, N9, N34, N35, N36, N37, \r62/carry[4] ,
         \r62/carry[3] , \r62/carry[2] , n1, n2, n3, n11, n12, n13, n14, n15,
         n16, n17, n18;
  wire   [4:0] rate_counter;
  wire   [1:0] number_tokens;

  OR2D1 U3 ( .A1(number_tokens[0]), .A2(number_tokens[1]), .Z(token_available)
         );
  CKXOR2D1 U6 ( .A1(n15), .A2(number_tokens[1]), .Z(n17) );
  XNR2D1 U11 ( .A1(number_tokens[0]), .A2(N9), .ZN(n14) );
  DFQD1 \number_tokens_reg[0]  ( .D(n12), .CP(clk), .Q(number_tokens[0]) );
  DFQD1 \number_tokens_reg[1]  ( .D(n13), .CP(clk), .Q(number_tokens[1]) );
  DFQD1 \rate_counter_reg[3]  ( .D(N37), .CP(clk), .Q(rate_counter[3]) );
  DFQD1 \rate_counter_reg[2]  ( .D(N36), .CP(clk), .Q(rate_counter[2]) );
  DFQD1 \rate_counter_reg[1]  ( .D(N35), .CP(clk), .Q(rate_counter[1]) );
  DFQD1 \rate_counter_reg[0]  ( .D(N34), .CP(clk), .Q(rate_counter[0]) );
  DFKCNQD1 \rate_counter_reg[4]  ( .CN(n1), .D(N8), .CP(clk), .Q(
        rate_counter[4]) );
  CKND0 U4 ( .I(rst), .ZN(n1) );
  ND2D1 U5 ( .A1(consume), .A2(n14), .ZN(n15) );
  OAI211D1 U7 ( .A1(consume), .A2(n14), .B(n15), .C(n16), .ZN(n12) );
  INVD1 U8 ( .I(n18), .ZN(n11) );
  INR2D1 U9 ( .A1(N7), .B1(n2), .ZN(N37) );
  INR2D1 U10 ( .A1(N6), .B1(n2), .ZN(N36) );
  INR2D1 U12 ( .A1(N5), .B1(n2), .ZN(N35) );
  INR2D1 U13 ( .A1(N4), .B1(n2), .ZN(N34) );
  OAI221D0 U14 ( .A1(consume), .A2(n18), .B1(n11), .B2(n17), .C(n16), .ZN(n13)
         );
  HA1D0 U15 ( .A(rate_counter[2]), .B(\r62/carry[2] ), .CO(\r62/carry[3] ), 
        .S(N6) );
  HA1D0 U16 ( .A(rate_counter[1]), .B(rate_counter[0]), .CO(\r62/carry[2] ), 
        .S(N5) );
  HA1D0 U17 ( .A(rate_counter[3]), .B(\r62/carry[3] ), .CO(\r62/carry[4] ), 
        .S(N7) );
  AOI21D1 U18 ( .A1(n11), .A2(number_tokens[1]), .B(n2), .ZN(n16) );
  ND2D1 U19 ( .A1(number_tokens[0]), .A2(N9), .ZN(n18) );
  INVD1 U20 ( .I(rate_counter[0]), .ZN(N4) );
  low_swing_rx U21 ( .i(rst), .o(n2) );
  CKXOR2D0 U22 ( .A1(\r62/carry[4] ), .A2(rate_counter[4]), .Z(N8) );
  CKND2D0 U23 ( .A1(N8), .A2(N6), .ZN(n3) );
  NR4D0 U24 ( .A1(n3), .A2(N4), .A3(N7), .A4(N5), .ZN(N9) );
endmodule


module client_SIGMA3_RATE20_VC_W3_X_W2_Y_W2_X2_Y0_D_W32_N_PACKETS128 ( clk, 
        rst, i_ack, i_v, i_vc, i_x, i_y, i_data, i_b, done, o_v, o_x, o_y, 
        o_data );
  output [2:0] i_vc;
  output [1:0] i_x;
  output [1:0] i_y;
  output [31:0] i_data;
  output [2:0] i_b;
  input [1:0] o_x;
  input [1:0] o_y;
  input [31:0] o_data;
  input clk, rst, i_ack, o_v;
  output i_v, done;
  wire   \*Logic0* , i_v, token_avail, n9, n10, n11, n12, n13, n14, n15, n16,
         n17, n18, n19, n20, n21, n22, n23, n24, n25, n26, n27, n28, n29, n30,
         n31, n32, n33, n34, n35, n36, n37, n38, n39, n40, n41, n42, n43, n44,
         n45, n46, n47, n48, n49, n50, n51, n52, n53, n54, n55, n56, n57, n58,
         n59, n60, n61, n62, n1, n2, n3, n4, n5, n6, n7, n8;
  assign done = \*Logic0* ;
  assign i_b[1] = \*Logic0* ;
  assign i_b[2] = \*Logic0* ;
  assign i_b[0] = i_v;

  MOAI22D1 U3 ( .A1(n9), .A2(n8), .B1(i_y[0]), .B2(n10), .ZN(n23) );
  CKXOR2D1 U4 ( .A1(n11), .A2(o_y[0]), .Z(n9) );
  MOAI22D1 U5 ( .A1(n12), .A2(n8), .B1(i_y[1]), .B2(n10), .ZN(n24) );
  CKXOR2D1 U6 ( .A1(o_y[1]), .A2(n13), .Z(n12) );
  MOAI22D1 U10 ( .A1(n16), .A2(n8), .B1(i_x[1]), .B2(n10), .ZN(n26) );
  CKXOR2D1 U11 ( .A1(o_x[1]), .A2(n17), .Z(n16) );
  CKXOR2D1 U17 ( .A1(n7), .A2(o_data[0]), .Z(n18) );
  AN2XD1 U51 ( .A1(o_v), .A2(n14), .Z(n21) );
  AO21D1 U52 ( .A1(n7), .A2(n14), .B(n10), .Z(n62) );
  token_bucket_SIGMA3_RATE20_14 regulator ( .clk(clk), .rst(rst), .consume(n7), 
        .token_available(token_avail) );
  DFQD1 \i_vc_r_reg[2]  ( .D(n29), .CP(clk), .Q(i_vc[2]) );
  DFQD1 \i_vc_r_reg[1]  ( .D(n28), .CP(clk), .Q(i_vc[1]) );
  DFQD1 \i_vc_r_reg[0]  ( .D(n27), .CP(clk), .Q(i_vc[0]) );
  DFQD1 \i_d_r_reg[31]  ( .D(n30), .CP(clk), .Q(i_data[31]) );
  DFQD1 \i_d_r_reg[30]  ( .D(n31), .CP(clk), .Q(i_data[30]) );
  DFQD1 \i_d_r_reg[29]  ( .D(n32), .CP(clk), .Q(i_data[29]) );
  DFQD1 \i_d_r_reg[28]  ( .D(n33), .CP(clk), .Q(i_data[28]) );
  DFQD1 \i_d_r_reg[27]  ( .D(n34), .CP(clk), .Q(i_data[27]) );
  DFQD1 \i_d_r_reg[26]  ( .D(n35), .CP(clk), .Q(i_data[26]) );
  DFQD1 \i_d_r_reg[25]  ( .D(n36), .CP(clk), .Q(i_data[25]) );
  DFQD1 \i_d_r_reg[24]  ( .D(n37), .CP(clk), .Q(i_data[24]) );
  DFQD1 \i_d_r_reg[23]  ( .D(n38), .CP(clk), .Q(i_data[23]) );
  DFQD1 \i_d_r_reg[22]  ( .D(n39), .CP(clk), .Q(i_data[22]) );
  DFQD1 \i_d_r_reg[21]  ( .D(n40), .CP(clk), .Q(i_data[21]) );
  DFQD1 \i_d_r_reg[20]  ( .D(n41), .CP(clk), .Q(i_data[20]) );
  DFQD1 \i_d_r_reg[19]  ( .D(n42), .CP(clk), .Q(i_data[19]) );
  DFQD1 \i_d_r_reg[18]  ( .D(n43), .CP(clk), .Q(i_data[18]) );
  DFQD1 \i_d_r_reg[17]  ( .D(n44), .CP(clk), .Q(i_data[17]) );
  DFQD1 \i_d_r_reg[16]  ( .D(n45), .CP(clk), .Q(i_data[16]) );
  DFQD1 \i_d_r_reg[15]  ( .D(n46), .CP(clk), .Q(i_data[15]) );
  DFQD1 \i_d_r_reg[14]  ( .D(n47), .CP(clk), .Q(i_data[14]) );
  DFQD1 \i_d_r_reg[13]  ( .D(n48), .CP(clk), .Q(i_data[13]) );
  DFQD1 \i_d_r_reg[12]  ( .D(n49), .CP(clk), .Q(i_data[12]) );
  DFQD1 \i_d_r_reg[11]  ( .D(n50), .CP(clk), .Q(i_data[11]) );
  DFQD1 \i_d_r_reg[10]  ( .D(n51), .CP(clk), .Q(i_data[10]) );
  DFQD1 \i_d_r_reg[9]  ( .D(n52), .CP(clk), .Q(i_data[9]) );
  DFQD1 \i_d_r_reg[8]  ( .D(n53), .CP(clk), .Q(i_data[8]) );
  DFQD1 \i_d_r_reg[7]  ( .D(n54), .CP(clk), .Q(i_data[7]) );
  DFQD1 \i_d_r_reg[6]  ( .D(n55), .CP(clk), .Q(i_data[6]) );
  DFQD1 \i_d_r_reg[5]  ( .D(n56), .CP(clk), .Q(i_data[5]) );
  DFQD1 \i_d_r_reg[4]  ( .D(n57), .CP(clk), .Q(i_data[4]) );
  DFQD1 \i_d_r_reg[3]  ( .D(n58), .CP(clk), .Q(i_data[3]) );
  DFQD1 \i_d_r_reg[2]  ( .D(n59), .CP(clk), .Q(i_data[2]) );
  DFQD1 \i_d_r_reg[1]  ( .D(n60), .CP(clk), .Q(i_data[1]) );
  DFQD1 \i_d_r_reg[0]  ( .D(n61), .CP(clk), .Q(i_data[0]) );
  DFQD1 \i_y_r_reg[0]  ( .D(n23), .CP(clk), .Q(i_y[0]) );
  DFQD1 \i_x_r_reg[0]  ( .D(n25), .CP(clk), .Q(i_x[0]) );
  DFQD1 \i_y_r_reg[1]  ( .D(n24), .CP(clk), .Q(i_y[1]) );
  DFQD1 \i_x_r_reg[1]  ( .D(n26), .CP(clk), .Q(i_x[1]) );
  DFQD1 waiting_for_ack_reg ( .D(n62), .CP(clk), .Q(i_v) );
  low_swing_rx U7 ( .i(n21), .o(n1) );
  low_swing_rx U8 ( .i(n21), .o(n2) );
  low_swing_rx U9 ( .i(n21), .o(n3) );
  low_swing_rx U12 ( .i(n20), .o(n6) );
  low_swing_rx U13 ( .i(n20), .o(n5) );
  low_swing_rx U14 ( .i(n20), .o(n4) );
  INVD1 U15 ( .I(n11), .ZN(n7) );
  OAI21D1 U16 ( .A1(n7), .A2(n18), .B(n14), .ZN(n19) );
  INVD1 U18 ( .I(n14), .ZN(n8) );
  INR2D1 U19 ( .A1(n22), .B1(rst), .ZN(n14) );
  IND2D1 U20 ( .A1(i_ack), .B1(i_v), .ZN(n22) );
  AO22D0 U21 ( .A1(i_data[1]), .A2(n6), .B1(o_data[1]), .B2(n1), .Z(n60) );
  AO22D0 U22 ( .A1(i_data[2]), .A2(n6), .B1(o_data[2]), .B2(n1), .Z(n59) );
  AO22D0 U23 ( .A1(i_data[3]), .A2(n6), .B1(o_data[3]), .B2(n1), .Z(n58) );
  AO22D0 U24 ( .A1(i_data[4]), .A2(n6), .B1(o_data[4]), .B2(n1), .Z(n57) );
  AO22D0 U25 ( .A1(i_data[5]), .A2(n6), .B1(o_data[5]), .B2(n1), .Z(n56) );
  AO22D0 U26 ( .A1(i_data[6]), .A2(n6), .B1(o_data[6]), .B2(n1), .Z(n55) );
  AO22D0 U27 ( .A1(i_data[7]), .A2(n6), .B1(o_data[7]), .B2(n1), .Z(n54) );
  AO22D0 U28 ( .A1(i_data[8]), .A2(n5), .B1(o_data[8]), .B2(n1), .Z(n53) );
  AO22D0 U29 ( .A1(i_data[9]), .A2(n5), .B1(o_data[9]), .B2(n1), .Z(n52) );
  AO22D0 U30 ( .A1(i_data[10]), .A2(n5), .B1(o_data[10]), .B2(n1), .Z(n51) );
  AO22D0 U31 ( .A1(i_data[11]), .A2(n5), .B1(o_data[11]), .B2(n1), .Z(n50) );
  AO22D0 U32 ( .A1(i_data[12]), .A2(n5), .B1(o_data[12]), .B2(n1), .Z(n49) );
  AO22D0 U33 ( .A1(i_data[13]), .A2(n5), .B1(o_data[13]), .B2(n2), .Z(n48) );
  AO22D0 U34 ( .A1(i_data[14]), .A2(n5), .B1(o_data[14]), .B2(n2), .Z(n47) );
  AO22D0 U35 ( .A1(i_data[15]), .A2(n5), .B1(o_data[15]), .B2(n2), .Z(n46) );
  AO22D0 U36 ( .A1(i_data[16]), .A2(n5), .B1(o_data[16]), .B2(n2), .Z(n45) );
  AO22D0 U37 ( .A1(i_data[17]), .A2(n5), .B1(o_data[17]), .B2(n2), .Z(n44) );
  AO22D0 U38 ( .A1(i_data[18]), .A2(n5), .B1(o_data[18]), .B2(n2), .Z(n43) );
  AO22D0 U39 ( .A1(i_data[19]), .A2(n5), .B1(o_data[19]), .B2(n2), .Z(n42) );
  AO22D0 U40 ( .A1(i_data[20]), .A2(n4), .B1(o_data[20]), .B2(n2), .Z(n41) );
  AO22D0 U41 ( .A1(i_data[21]), .A2(n4), .B1(o_data[21]), .B2(n2), .Z(n40) );
  AO22D0 U42 ( .A1(i_data[22]), .A2(n4), .B1(o_data[22]), .B2(n2), .Z(n39) );
  AO22D0 U43 ( .A1(i_data[23]), .A2(n4), .B1(o_data[23]), .B2(n2), .Z(n38) );
  AO22D0 U44 ( .A1(i_data[24]), .A2(n4), .B1(o_data[24]), .B2(n2), .Z(n37) );
  AO22D0 U45 ( .A1(i_data[25]), .A2(n4), .B1(o_data[25]), .B2(n2), .Z(n36) );
  AO22D0 U46 ( .A1(i_data[26]), .A2(n4), .B1(o_data[26]), .B2(n3), .Z(n35) );
  AO22D0 U47 ( .A1(i_data[27]), .A2(n4), .B1(o_data[27]), .B2(n3), .Z(n34) );
  AO22D0 U48 ( .A1(i_data[28]), .A2(n4), .B1(o_data[28]), .B2(n3), .Z(n33) );
  AO22D0 U49 ( .A1(i_data[29]), .A2(n4), .B1(o_data[29]), .B2(n3), .Z(n32) );
  AO22D0 U50 ( .A1(i_data[30]), .A2(n4), .B1(o_data[30]), .B2(n3), .Z(n31) );
  AO22D0 U53 ( .A1(i_data[31]), .A2(n4), .B1(o_data[31]), .B2(n3), .Z(n30) );
  AO22D0 U54 ( .A1(o_data[0]), .A2(n1), .B1(i_data[0]), .B2(n6), .Z(n61) );
  NR2D1 U55 ( .A1(rst), .A2(n14), .ZN(n20) );
  ND2D1 U56 ( .A1(token_avail), .A2(n22), .ZN(n11) );
  ND2D1 U57 ( .A1(n7), .A2(o_y[0]), .ZN(n13) );
  IOA21D1 U58 ( .A1(i_vc[1]), .A2(n10), .B(n19), .ZN(n28) );
  IOA21D1 U59 ( .A1(i_vc[2]), .A2(n10), .B(n19), .ZN(n29) );
  AO22D0 U60 ( .A1(n18), .A2(n14), .B1(i_vc[0]), .B2(n10), .Z(n27) );
  AO22D0 U61 ( .A1(i_x[0]), .A2(n10), .B1(n14), .B2(n15), .Z(n25) );
  XOR3D1 U62 ( .A1(o_x[0]), .A2(o_v), .A3(i_ack), .Z(n15) );
  NR2D1 U63 ( .A1(n22), .A2(rst), .ZN(n10) );
  ND2D1 U64 ( .A1(i_ack), .A2(o_v), .ZN(n17) );
  TIEL U65 ( .ZN(\*Logic0* ) );
endmodule


module dor_X_W2_Y_W2_X3_Y0 ( n_x, n_y, n_v, w_x, w_y, w_v, i_x, i_y, i_v, e_v, 
        s_v, o_v, n2s, w2s, w2e, i_ack );
  input [1:0] n_x;
  input [1:0] n_y;
  input [1:0] w_x;
  input [1:0] w_y;
  input [1:0] i_x;
  input [1:0] i_y;
  input n_v, w_v, i_v;
  output e_v, s_v, o_v, n2s, w2s, w2e, i_ack;
  wire   i_v, n7, n8, n9, n10, n11, n12, n13, n14, n1, n2, n5, n6, n15, n16;
  assign i_ack = i_v;

  OR3D1 U9 ( .A1(i_y[1]), .A2(i_y[0]), .A3(n13), .Z(n11) );
  OR2D1 U10 ( .A1(w_y[0]), .A2(w_y[1]), .Z(n12) );
  IINR4D0 U3 ( .A1(n_x[1]), .A2(n_x[0]), .B1(n_y[1]), .B2(n_y[0]), .ZN(n10) );
  INVD1 U4 ( .I(n1), .ZN(w2s) );
  OR2D1 U5 ( .A1(n15), .A2(n14), .Z(n1) );
  INVD1 U6 ( .I(n13), .ZN(n6) );
  OAI211D1 U7 ( .A1(n6), .A2(n5), .B(n7), .C(n2), .ZN(e_v) );
  INVD1 U8 ( .I(n2s), .ZN(n2) );
  OAI21D1 U11 ( .A1(n15), .A2(n2), .B(n7), .ZN(w2e) );
  OAI222D0 U12 ( .A1(n1), .A2(n12), .B1(n5), .B2(n11), .C1(n2), .C2(n16), .ZN(
        o_v) );
  INVD1 U13 ( .I(n10), .ZN(n16) );
  OAI222D0 U14 ( .A1(n8), .A2(n1), .B1(n5), .B2(n9), .C1(n10), .C2(n2), .ZN(
        s_v) );
  NR2D1 U15 ( .A1(w_y[0]), .A2(w_y[1]), .ZN(n8) );
  ND2D1 U16 ( .A1(n6), .A2(n11), .ZN(n9) );
  ND2D1 U17 ( .A1(i_x[1]), .A2(i_x[0]), .ZN(n13) );
  ND2D1 U18 ( .A1(w_x[1]), .A2(w_x[0]), .ZN(n14) );
  INVD1 U19 ( .I(w_v), .ZN(n15) );
  ND2D1 U20 ( .A1(w_v), .A2(n14), .ZN(n7) );
  low_swing_rx U21 ( .i(n_v), .o(n2s) );
  INVD1 U22 ( .I(i_v), .ZN(n5) );
endmodule


module torus_switch_X_W2_Y_W2_D_W32_X3_Y0 ( clk, rst, n_in_v, n_in_x, n_in_y, 
        n_in_data, w_in_v, w_in_x, w_in_y, w_in_data, i_v, i_x, i_y, i_data, 
        i_ack, o_v, s_out_v, s_out_x, s_out_y, s_out_data, e_out_v, e_out_x, 
        e_out_y, e_out_data, done );
  input [1:0] n_in_x;
  input [1:0] n_in_y;
  input [31:0] n_in_data;
  input [1:0] w_in_x;
  input [1:0] w_in_y;
  input [31:0] w_in_data;
  input [1:0] i_x;
  input [1:0] i_y;
  input [31:0] i_data;
  output [1:0] s_out_x;
  output [1:0] s_out_y;
  output [31:0] s_out_data;
  output [1:0] e_out_x;
  output [1:0] e_out_y;
  output [31:0] e_out_data;
  input clk, rst, n_in_v, w_in_v, i_v;
  output i_ack, o_v, s_out_v, e_out_v, done;
  wire   o_v_c, n2s, w2s, w2e, N77, N78, N79, N80, N81, N82, N83, N84, N85,
         N86, N87, N88, N89, N90, N91, N92, N93, N94, N95, N96, N97, N98, N99,
         N100, N101, N102, N103, N104, N105, N106, N107, N108, N109, N110,
         N111, N112, N113, N150, N151, net3216, n3, n4, n5, n1, n2, n6, n7, n8,
         n9, n10, n11, n12, n13, n14, n15, n16, n17, n18, n19, n20, n21, n22,
         n23;
  wire   [36:0] n;
  wire   [36:0] w;
  tri   [36:0] e;
  tri   [36:0] s;

  torus_xbar_1b \genblk1[0].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[0]), .p2e(
        net3216), .p2s(net3216), .pi(i_data[0]), .w2e(w2e), .w2s(w2s), .wi(
        w[0]), .eo(e[0]), .so(s[0]) );
  torus_xbar_1b \genblk1[1].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[1]), .p2e(
        net3216), .p2s(net3216), .pi(i_data[1]), .w2e(w2e), .w2s(w2s), .wi(
        w[1]), .eo(e[1]), .so(s[1]) );
  torus_xbar_1b \genblk1[2].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[2]), .p2e(
        net3216), .p2s(net3216), .pi(i_data[2]), .w2e(w2e), .w2s(w2s), .wi(
        w[2]), .eo(e[2]), .so(s[2]) );
  torus_xbar_1b \genblk1[3].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[3]), .p2e(
        net3216), .p2s(net3216), .pi(i_data[3]), .w2e(w2e), .w2s(w2s), .wi(
        w[3]), .eo(e[3]), .so(s[3]) );
  torus_xbar_1b \genblk1[4].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[4]), .p2e(
        net3216), .p2s(net3216), .pi(i_data[4]), .w2e(w2e), .w2s(w2s), .wi(
        w[4]), .eo(e[4]), .so(s[4]) );
  torus_xbar_1b \genblk1[5].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[5]), .p2e(
        net3216), .p2s(net3216), .pi(i_data[5]), .w2e(w2e), .w2s(w2s), .wi(
        w[5]), .eo(e[5]), .so(s[5]) );
  torus_xbar_1b \genblk1[6].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[6]), .p2e(
        net3216), .p2s(net3216), .pi(i_data[6]), .w2e(w2e), .w2s(w2s), .wi(
        w[6]), .eo(e[6]), .so(s[6]) );
  torus_xbar_1b \genblk1[7].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[7]), .p2e(
        net3216), .p2s(net3216), .pi(i_data[7]), .w2e(w2e), .w2s(w2s), .wi(
        w[7]), .eo(e[7]), .so(s[7]) );
  torus_xbar_1b \genblk1[8].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[8]), .p2e(
        net3216), .p2s(net3216), .pi(i_data[8]), .w2e(w2e), .w2s(w2s), .wi(
        w[8]), .eo(e[8]), .so(s[8]) );
  torus_xbar_1b \genblk1[9].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[9]), .p2e(
        net3216), .p2s(net3216), .pi(i_data[9]), .w2e(w2e), .w2s(w2s), .wi(
        w[9]), .eo(e[9]), .so(s[9]) );
  torus_xbar_1b \genblk1[10].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[10]), .p2e(
        net3216), .p2s(net3216), .pi(i_data[10]), .w2e(w2e), .w2s(w2s), .wi(
        w[10]), .eo(e[10]), .so(s[10]) );
  torus_xbar_1b \genblk1[11].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[11]), .p2e(
        net3216), .p2s(net3216), .pi(i_data[11]), .w2e(w2e), .w2s(w2s), .wi(
        w[11]), .eo(e[11]), .so(s[11]) );
  torus_xbar_1b \genblk1[12].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[12]), .p2e(
        net3216), .p2s(net3216), .pi(i_data[12]), .w2e(w2e), .w2s(w2s), .wi(
        w[12]), .eo(e[12]), .so(s[12]) );
  torus_xbar_1b \genblk1[13].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[13]), .p2e(
        net3216), .p2s(net3216), .pi(i_data[13]), .w2e(w2e), .w2s(w2s), .wi(
        w[13]), .eo(e[13]), .so(s[13]) );
  torus_xbar_1b \genblk1[14].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[14]), .p2e(
        net3216), .p2s(net3216), .pi(i_data[14]), .w2e(w2e), .w2s(w2s), .wi(
        w[14]), .eo(e[14]), .so(s[14]) );
  torus_xbar_1b \genblk1[15].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[15]), .p2e(
        net3216), .p2s(net3216), .pi(i_data[15]), .w2e(w2e), .w2s(w2s), .wi(
        w[15]), .eo(e[15]), .so(s[15]) );
  torus_xbar_1b \genblk1[16].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[16]), .p2e(
        net3216), .p2s(net3216), .pi(i_data[16]), .w2e(w2e), .w2s(w2s), .wi(
        w[16]), .eo(e[16]), .so(s[16]) );
  torus_xbar_1b \genblk1[17].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[17]), .p2e(
        net3216), .p2s(net3216), .pi(i_data[17]), .w2e(w2e), .w2s(w2s), .wi(
        w[17]), .eo(e[17]), .so(s[17]) );
  torus_xbar_1b \genblk1[18].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[18]), .p2e(
        net3216), .p2s(net3216), .pi(i_data[18]), .w2e(w2e), .w2s(w2s), .wi(
        w[18]), .eo(e[18]), .so(s[18]) );
  torus_xbar_1b \genblk1[19].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[19]), .p2e(
        net3216), .p2s(net3216), .pi(i_data[19]), .w2e(w2e), .w2s(w2s), .wi(
        w[19]), .eo(e[19]), .so(s[19]) );
  torus_xbar_1b \genblk1[20].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[20]), .p2e(
        net3216), .p2s(net3216), .pi(i_data[20]), .w2e(w2e), .w2s(w2s), .wi(
        w[20]), .eo(e[20]), .so(s[20]) );
  torus_xbar_1b \genblk1[21].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[21]), .p2e(
        net3216), .p2s(net3216), .pi(i_data[21]), .w2e(w2e), .w2s(w2s), .wi(
        w[21]), .eo(e[21]), .so(s[21]) );
  torus_xbar_1b \genblk1[22].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[22]), .p2e(
        net3216), .p2s(net3216), .pi(i_data[22]), .w2e(w2e), .w2s(w2s), .wi(
        w[22]), .eo(e[22]), .so(s[22]) );
  torus_xbar_1b \genblk1[23].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[23]), .p2e(
        net3216), .p2s(net3216), .pi(i_data[23]), .w2e(w2e), .w2s(w2s), .wi(
        w[23]), .eo(e[23]), .so(s[23]) );
  torus_xbar_1b \genblk1[24].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[24]), .p2e(
        net3216), .p2s(net3216), .pi(i_data[24]), .w2e(w2e), .w2s(w2s), .wi(
        w[24]), .eo(e[24]), .so(s[24]) );
  torus_xbar_1b \genblk1[25].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[25]), .p2e(
        net3216), .p2s(net3216), .pi(i_data[25]), .w2e(w2e), .w2s(w2s), .wi(
        w[25]), .eo(e[25]), .so(s[25]) );
  torus_xbar_1b \genblk1[26].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[26]), .p2e(
        net3216), .p2s(net3216), .pi(i_data[26]), .w2e(w2e), .w2s(w2s), .wi(
        w[26]), .eo(e[26]), .so(s[26]) );
  torus_xbar_1b \genblk1[27].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[27]), .p2e(
        net3216), .p2s(net3216), .pi(i_data[27]), .w2e(w2e), .w2s(w2s), .wi(
        w[27]), .eo(e[27]), .so(s[27]) );
  torus_xbar_1b \genblk1[28].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[28]), .p2e(
        net3216), .p2s(net3216), .pi(i_data[28]), .w2e(w2e), .w2s(w2s), .wi(
        w[28]), .eo(e[28]), .so(s[28]) );
  torus_xbar_1b \genblk1[29].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[29]), .p2e(
        net3216), .p2s(net3216), .pi(i_data[29]), .w2e(w2e), .w2s(w2s), .wi(
        w[29]), .eo(e[29]), .so(s[29]) );
  torus_xbar_1b \genblk1[30].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[30]), .p2e(
        net3216), .p2s(net3216), .pi(i_data[30]), .w2e(w2e), .w2s(w2s), .wi(
        w[30]), .eo(e[30]), .so(s[30]) );
  torus_xbar_1b \genblk1[31].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[31]), .p2e(
        net3216), .p2s(net3216), .pi(i_data[31]), .w2e(w2e), .w2s(w2s), .wi(
        w[31]), .eo(e[31]), .so(s[31]) );
  torus_xbar_1b \genblk1[32].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[32]), .p2e(
        net3216), .p2s(net3216), .pi(i_y[0]), .w2e(w2e), .w2s(w2s), .wi(w[32]), 
        .eo(e[32]), .so(s[32]) );
  torus_xbar_1b \genblk1[33].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[33]), .p2e(
        net3216), .p2s(net3216), .pi(i_y[1]), .w2e(w2e), .w2s(w2s), .wi(w[33]), 
        .eo(e[33]), .so(s[33]) );
  torus_xbar_1b \genblk1[34].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[34]), .p2e(
        net3216), .p2s(net3216), .pi(i_x[0]), .w2e(w2e), .w2s(w2s), .wi(w[34]), 
        .eo(e[34]), .so(s[34]) );
  torus_xbar_1b \genblk1[35].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[35]), .p2e(
        net3216), .p2s(net3216), .pi(i_x[1]), .w2e(w2e), .w2s(w2s), .wi(w[35]), 
        .eo(e[35]), .so(s[35]) );
  OR3D1 U4 ( .A1(n_in_v), .A2(n[36]), .A3(i_v), .Z(n4) );
  dor_X_W2_Y_W2_X3_Y0 u_dor ( .n_x(n[35:34]), .n_y(n[33:32]), .n_v(n[36]), 
        .w_x(w[35:34]), .w_y(w[33:32]), .w_v(w[36]), .i_x(i_x), .i_y(i_y), 
        .i_v(i_v), .e_v(e[36]), .s_v(s[36]), .o_v(o_v_c), .n2s(n2s), .w2s(w2s), 
        .w2e(w2e), .i_ack(i_ack) );
  DFQD1 o_v_reg ( .D(N151), .CP(clk), .Q(o_v) );
  DFQD1 \s_out_data_reg[6]  ( .D(N83), .CP(clk), .Q(s_out_data[6]) );
  DFQD1 \s_out_data_reg[31]  ( .D(N108), .CP(clk), .Q(s_out_data[31]) );
  DFQD1 \s_out_data_reg[30]  ( .D(N107), .CP(clk), .Q(s_out_data[30]) );
  DFQD1 \s_out_data_reg[29]  ( .D(N106), .CP(clk), .Q(s_out_data[29]) );
  DFQD1 \s_out_data_reg[28]  ( .D(N105), .CP(clk), .Q(s_out_data[28]) );
  DFQD1 \s_out_data_reg[27]  ( .D(N104), .CP(clk), .Q(s_out_data[27]) );
  DFQD1 \s_out_data_reg[26]  ( .D(N103), .CP(clk), .Q(s_out_data[26]) );
  DFQD1 \s_out_data_reg[25]  ( .D(N102), .CP(clk), .Q(s_out_data[25]) );
  DFQD1 \s_out_data_reg[24]  ( .D(N101), .CP(clk), .Q(s_out_data[24]) );
  DFQD1 \s_out_data_reg[23]  ( .D(N100), .CP(clk), .Q(s_out_data[23]) );
  DFQD1 \s_out_data_reg[22]  ( .D(N99), .CP(clk), .Q(s_out_data[22]) );
  DFQD1 \s_out_data_reg[21]  ( .D(N98), .CP(clk), .Q(s_out_data[21]) );
  DFQD1 \s_out_data_reg[20]  ( .D(N97), .CP(clk), .Q(s_out_data[20]) );
  DFQD1 \s_out_data_reg[19]  ( .D(N96), .CP(clk), .Q(s_out_data[19]) );
  DFQD1 \s_out_data_reg[18]  ( .D(N95), .CP(clk), .Q(s_out_data[18]) );
  DFQD1 \s_out_data_reg[17]  ( .D(N94), .CP(clk), .Q(s_out_data[17]) );
  DFQD1 \s_out_data_reg[16]  ( .D(N93), .CP(clk), .Q(s_out_data[16]) );
  DFQD1 \s_out_data_reg[15]  ( .D(N92), .CP(clk), .Q(s_out_data[15]) );
  DFQD1 \s_out_data_reg[14]  ( .D(N91), .CP(clk), .Q(s_out_data[14]) );
  DFQD1 \s_out_data_reg[13]  ( .D(N90), .CP(clk), .Q(s_out_data[13]) );
  DFQD1 \s_out_data_reg[12]  ( .D(N89), .CP(clk), .Q(s_out_data[12]) );
  DFQD1 \s_out_data_reg[11]  ( .D(N88), .CP(clk), .Q(s_out_data[11]) );
  DFQD1 \s_out_data_reg[10]  ( .D(N87), .CP(clk), .Q(s_out_data[10]) );
  DFQD1 \s_out_data_reg[9]  ( .D(N86), .CP(clk), .Q(s_out_data[9]) );
  DFQD1 \s_out_data_reg[8]  ( .D(N85), .CP(clk), .Q(s_out_data[8]) );
  DFQD1 \s_out_data_reg[7]  ( .D(N84), .CP(clk), .Q(s_out_data[7]) );
  DFQD1 \s_out_data_reg[5]  ( .D(N82), .CP(clk), .Q(s_out_data[5]) );
  DFQD1 \s_out_data_reg[4]  ( .D(N81), .CP(clk), .Q(s_out_data[4]) );
  DFQD1 \s_out_data_reg[3]  ( .D(N80), .CP(clk), .Q(s_out_data[3]) );
  DFQD1 \s_out_data_reg[2]  ( .D(N79), .CP(clk), .Q(s_out_data[2]) );
  DFQD1 \s_out_data_reg[1]  ( .D(N78), .CP(clk), .Q(s_out_data[1]) );
  DFQD1 \s_out_x_reg[0]  ( .D(N111), .CP(clk), .Q(s_out_x[0]) );
  DFQD1 \s_out_y_reg[1]  ( .D(N110), .CP(clk), .Q(s_out_y[1]) );
  DFQD1 \s_out_x_reg[1]  ( .D(N112), .CP(clk), .Q(s_out_x[1]) );
  DFQD1 \s_out_data_reg[0]  ( .D(N77), .CP(clk), .Q(s_out_data[0]) );
  DFQD1 \s_out_y_reg[0]  ( .D(N109), .CP(clk), .Q(s_out_y[0]) );
  DFQD1 s_out_v_reg ( .D(N113), .CP(clk), .Q(s_out_v) );
  DFQD1 e_out_v_reg ( .D(N150), .CP(clk), .Q(e_out_v) );
  DFKCNQD1 \e_out_y_reg[1]  ( .CN(n1), .D(e[33]), .CP(clk), .Q(e_out_y[1]) );
  DFKCNQD1 \e_out_y_reg[0]  ( .CN(n1), .D(e[32]), .CP(clk), .Q(e_out_y[0]) );
  DFKCNQD1 \e_out_x_reg[0]  ( .CN(n1), .D(e[34]), .CP(clk), .Q(e_out_x[0]) );
  DFKCNQD1 \e_out_x_reg[1]  ( .CN(n1), .D(e[35]), .CP(clk), .Q(e_out_x[1]) );
  DFKCNQD1 \e_out_data_reg[31]  ( .CN(n1), .D(e[31]), .CP(clk), .Q(
        e_out_data[31]) );
  DFKCNQD1 \e_out_data_reg[30]  ( .CN(n1), .D(e[30]), .CP(clk), .Q(
        e_out_data[30]) );
  DFKCNQD1 \e_out_data_reg[29]  ( .CN(n1), .D(e[29]), .CP(clk), .Q(
        e_out_data[29]) );
  DFKCNQD1 \e_out_data_reg[28]  ( .CN(n1), .D(e[28]), .CP(clk), .Q(
        e_out_data[28]) );
  DFKCNQD1 \e_out_data_reg[27]  ( .CN(n1), .D(e[27]), .CP(clk), .Q(
        e_out_data[27]) );
  DFKCNQD1 \e_out_data_reg[26]  ( .CN(n1), .D(e[26]), .CP(clk), .Q(
        e_out_data[26]) );
  DFKCNQD1 \e_out_data_reg[25]  ( .CN(n1), .D(e[25]), .CP(clk), .Q(
        e_out_data[25]) );
  DFKCNQD1 \e_out_data_reg[24]  ( .CN(n1), .D(e[24]), .CP(clk), .Q(
        e_out_data[24]) );
  DFKCNQD1 \e_out_data_reg[23]  ( .CN(n1), .D(e[23]), .CP(clk), .Q(
        e_out_data[23]) );
  DFKCNQD1 \e_out_data_reg[22]  ( .CN(n1), .D(e[22]), .CP(clk), .Q(
        e_out_data[22]) );
  DFKCNQD1 \e_out_data_reg[21]  ( .CN(n1), .D(e[21]), .CP(clk), .Q(
        e_out_data[21]) );
  DFKCNQD1 \e_out_data_reg[20]  ( .CN(n1), .D(e[20]), .CP(clk), .Q(
        e_out_data[20]) );
  DFKCNQD1 \e_out_data_reg[19]  ( .CN(n1), .D(e[19]), .CP(clk), .Q(
        e_out_data[19]) );
  DFKCNQD1 \e_out_data_reg[18]  ( .CN(n1), .D(e[18]), .CP(clk), .Q(
        e_out_data[18]) );
  DFKCNQD1 \e_out_data_reg[17]  ( .CN(n1), .D(e[17]), .CP(clk), .Q(
        e_out_data[17]) );
  DFKCNQD1 \e_out_data_reg[16]  ( .CN(n1), .D(e[16]), .CP(clk), .Q(
        e_out_data[16]) );
  DFKCNQD1 \e_out_data_reg[15]  ( .CN(n1), .D(e[15]), .CP(clk), .Q(
        e_out_data[15]) );
  DFKCNQD1 \e_out_data_reg[14]  ( .CN(n1), .D(e[14]), .CP(clk), .Q(
        e_out_data[14]) );
  DFKCNQD1 \e_out_data_reg[13]  ( .CN(n1), .D(e[13]), .CP(clk), .Q(
        e_out_data[13]) );
  DFKCNQD1 \e_out_data_reg[12]  ( .CN(n1), .D(e[12]), .CP(clk), .Q(
        e_out_data[12]) );
  DFKCNQD1 \e_out_data_reg[11]  ( .CN(n1), .D(e[11]), .CP(clk), .Q(
        e_out_data[11]) );
  DFKCNQD1 \e_out_data_reg[10]  ( .CN(n1), .D(e[10]), .CP(clk), .Q(
        e_out_data[10]) );
  DFKCNQD1 \e_out_data_reg[9]  ( .CN(n1), .D(e[9]), .CP(clk), .Q(e_out_data[9]) );
  DFKCNQD1 \e_out_data_reg[8]  ( .CN(n1), .D(e[8]), .CP(clk), .Q(e_out_data[8]) );
  DFKCNQD1 \e_out_data_reg[7]  ( .CN(n1), .D(e[7]), .CP(clk), .Q(e_out_data[7]) );
  DFKCNQD1 \e_out_data_reg[6]  ( .CN(n1), .D(e[6]), .CP(clk), .Q(e_out_data[6]) );
  DFKCNQD1 \e_out_data_reg[5]  ( .CN(n1), .D(e[5]), .CP(clk), .Q(e_out_data[5]) );
  DFKCNQD1 \e_out_data_reg[4]  ( .CN(n1), .D(e[4]), .CP(clk), .Q(e_out_data[4]) );
  DFKCNQD1 \e_out_data_reg[3]  ( .CN(n1), .D(e[3]), .CP(clk), .Q(e_out_data[3]) );
  DFKCNQD1 \e_out_data_reg[2]  ( .CN(n1), .D(e[2]), .CP(clk), .Q(e_out_data[2]) );
  DFKCNQD1 \e_out_data_reg[1]  ( .CN(n1), .D(e[1]), .CP(clk), .Q(e_out_data[1]) );
  DFKCNQD1 \e_out_data_reg[0]  ( .CN(n1), .D(e[0]), .CP(clk), .Q(e_out_data[0]) );
  DFKCNQD1 \w_reg[19]  ( .CN(n1), .D(w_in_data[19]), .CP(clk), .Q(w[19]) );
  DFKCNQD1 \w_reg[18]  ( .CN(n1), .D(w_in_data[18]), .CP(clk), .Q(w[18]) );
  DFKCNQD1 \w_reg[17]  ( .CN(n1), .D(w_in_data[17]), .CP(clk), .Q(w[17]) );
  DFKCNQD1 \w_reg[16]  ( .CN(n1), .D(w_in_data[16]), .CP(clk), .Q(w[16]) );
  DFKCNQD1 \w_reg[15]  ( .CN(n1), .D(w_in_data[15]), .CP(clk), .Q(w[15]) );
  DFKCNQD1 \w_reg[14]  ( .CN(n1), .D(w_in_data[14]), .CP(clk), .Q(w[14]) );
  DFKCNQD1 \w_reg[13]  ( .CN(n1), .D(w_in_data[13]), .CP(clk), .Q(w[13]) );
  DFKCNQD1 \w_reg[12]  ( .CN(n1), .D(w_in_data[12]), .CP(clk), .Q(w[12]) );
  DFKCNQD1 \w_reg[11]  ( .CN(n1), .D(w_in_data[11]), .CP(clk), .Q(w[11]) );
  DFKCNQD1 \w_reg[10]  ( .CN(n1), .D(w_in_data[10]), .CP(clk), .Q(w[10]) );
  DFKCNQD1 \w_reg[9]  ( .CN(n1), .D(w_in_data[9]), .CP(clk), .Q(w[9]) );
  DFKCNQD1 \w_reg[35]  ( .CN(n1), .D(w_in_x[1]), .CP(clk), .Q(w[35]) );
  DFKCNQD1 \w_reg[34]  ( .CN(n1), .D(w_in_x[0]), .CP(clk), .Q(w[34]) );
  DFKCNQD1 \w_reg[33]  ( .CN(n1), .D(w_in_y[1]), .CP(clk), .Q(w[33]) );
  DFKCNQD1 \w_reg[32]  ( .CN(n1), .D(w_in_y[0]), .CP(clk), .Q(w[32]) );
  DFKCNQD1 \w_reg[31]  ( .CN(n1), .D(w_in_data[31]), .CP(clk), .Q(w[31]) );
  DFKCNQD1 \w_reg[30]  ( .CN(n1), .D(w_in_data[30]), .CP(clk), .Q(w[30]) );
  DFKCNQD1 \w_reg[29]  ( .CN(n1), .D(w_in_data[29]), .CP(clk), .Q(w[29]) );
  DFKCNQD1 \w_reg[28]  ( .CN(n1), .D(w_in_data[28]), .CP(clk), .Q(w[28]) );
  DFKCNQD1 \w_reg[27]  ( .CN(n1), .D(w_in_data[27]), .CP(clk), .Q(w[27]) );
  DFKCNQD1 \w_reg[26]  ( .CN(n1), .D(w_in_data[26]), .CP(clk), .Q(w[26]) );
  DFKCNQD1 \w_reg[25]  ( .CN(n1), .D(w_in_data[25]), .CP(clk), .Q(w[25]) );
  DFKCNQD1 \w_reg[24]  ( .CN(n1), .D(w_in_data[24]), .CP(clk), .Q(w[24]) );
  DFKCNQD1 \w_reg[23]  ( .CN(n1), .D(w_in_data[23]), .CP(clk), .Q(w[23]) );
  DFKCNQD1 \w_reg[22]  ( .CN(n1), .D(w_in_data[22]), .CP(clk), .Q(w[22]) );
  DFKCNQD1 \w_reg[21]  ( .CN(n1), .D(w_in_data[21]), .CP(clk), .Q(w[21]) );
  DFKCNQD1 \w_reg[20]  ( .CN(n1), .D(w_in_data[20]), .CP(clk), .Q(w[20]) );
  DFKCNQD1 \w_reg[8]  ( .CN(n1), .D(w_in_data[8]), .CP(clk), .Q(w[8]) );
  DFKCNQD1 \w_reg[7]  ( .CN(n1), .D(w_in_data[7]), .CP(clk), .Q(w[7]) );
  DFKCNQD1 \w_reg[6]  ( .CN(n1), .D(w_in_data[6]), .CP(clk), .Q(w[6]) );
  DFKCNQD1 \w_reg[5]  ( .CN(n1), .D(w_in_data[5]), .CP(clk), .Q(w[5]) );
  DFKCNQD1 \w_reg[4]  ( .CN(n1), .D(w_in_data[4]), .CP(clk), .Q(w[4]) );
  DFKCNQD1 \w_reg[3]  ( .CN(n1), .D(w_in_data[3]), .CP(clk), .Q(w[3]) );
  DFKCNQD1 \w_reg[2]  ( .CN(n1), .D(w_in_data[2]), .CP(clk), .Q(w[2]) );
  DFKCNQD1 \w_reg[1]  ( .CN(n1), .D(w_in_data[1]), .CP(clk), .Q(w[1]) );
  DFKCNQD1 \w_reg[0]  ( .CN(n1), .D(w_in_data[0]), .CP(clk), .Q(w[0]) );
  DFKCNQD1 \n_reg[36]  ( .CN(n1), .D(n_in_v), .CP(clk), .Q(n[36]) );
  DFKCNQD1 \w_reg[36]  ( .CN(n1), .D(w_in_v), .CP(clk), .Q(w[36]) );
  DFKCNQD2 \n_reg[34]  ( .CN(n1), .D(n_in_x[0]), .CP(clk), .Q(n[34]) );
  DFKCNQD2 \n_reg[33]  ( .CN(n1), .D(n_in_y[1]), .CP(clk), .Q(n[33]) );
  DFKCNQD2 \n_reg[32]  ( .CN(n1), .D(n_in_y[0]), .CP(clk), .Q(n[32]) );
  DFKCNQD2 \n_reg[35]  ( .CN(n1), .D(n_in_x[1]), .CP(clk), .Q(n[35]) );
  DFKCNQD2 \n_reg[6]  ( .CN(n1), .D(n_in_data[6]), .CP(clk), .Q(n[6]) );
  DFKCNQD2 \n_reg[10]  ( .CN(n1), .D(n_in_data[10]), .CP(clk), .Q(n[10]) );
  DFKCNQD2 \n_reg[9]  ( .CN(n1), .D(n_in_data[9]), .CP(clk), .Q(n[9]) );
  DFKCNQD2 \n_reg[7]  ( .CN(n1), .D(n_in_data[7]), .CP(clk), .Q(n[7]) );
  DFKCNQD2 \n_reg[12]  ( .CN(n1), .D(n_in_data[12]), .CP(clk), .Q(n[12]) );
  DFKCNQD2 \n_reg[11]  ( .CN(n1), .D(n_in_data[11]), .CP(clk), .Q(n[11]) );
  DFKCNQD2 \n_reg[8]  ( .CN(n1), .D(n_in_data[8]), .CP(clk), .Q(n[8]) );
  DFKCNQD2 \n_reg[30]  ( .CN(n1), .D(n_in_data[30]), .CP(clk), .Q(n[30]) );
  DFKCNQD2 \n_reg[29]  ( .CN(n1), .D(n_in_data[29]), .CP(clk), .Q(n[29]) );
  DFKCNQD2 \n_reg[28]  ( .CN(n1), .D(n_in_data[28]), .CP(clk), .Q(n[28]) );
  DFKCNQD2 \n_reg[27]  ( .CN(n1), .D(n_in_data[27]), .CP(clk), .Q(n[27]) );
  DFKCNQD2 \n_reg[26]  ( .CN(n1), .D(n_in_data[26]), .CP(clk), .Q(n[26]) );
  DFKCNQD2 \n_reg[25]  ( .CN(n1), .D(n_in_data[25]), .CP(clk), .Q(n[25]) );
  DFKCNQD2 \n_reg[24]  ( .CN(n1), .D(n_in_data[24]), .CP(clk), .Q(n[24]) );
  DFKCNQD2 \n_reg[1]  ( .CN(n1), .D(n_in_data[1]), .CP(clk), .Q(n[1]) );
  DFKCNQD2 \n_reg[3]  ( .CN(n1), .D(n_in_data[3]), .CP(clk), .Q(n[3]) );
  DFKCNQD2 \n_reg[31]  ( .CN(n1), .D(n_in_data[31]), .CP(clk), .Q(n[31]) );
  DFKCNQD2 \n_reg[23]  ( .CN(n1), .D(n_in_data[23]), .CP(clk), .Q(n[23]) );
  DFKCNQD2 \n_reg[22]  ( .CN(n1), .D(n_in_data[22]), .CP(clk), .Q(n[22]) );
  DFKCNQD2 \n_reg[21]  ( .CN(n1), .D(n_in_data[21]), .CP(clk), .Q(n[21]) );
  DFKCNQD2 \n_reg[20]  ( .CN(n1), .D(n_in_data[20]), .CP(clk), .Q(n[20]) );
  DFKCNQD2 \n_reg[19]  ( .CN(n1), .D(n_in_data[19]), .CP(clk), .Q(n[19]) );
  DFKCNQD2 \n_reg[18]  ( .CN(n1), .D(n_in_data[18]), .CP(clk), .Q(n[18]) );
  DFKCNQD2 \n_reg[17]  ( .CN(n1), .D(n_in_data[17]), .CP(clk), .Q(n[17]) );
  DFKCNQD2 \n_reg[16]  ( .CN(n1), .D(n_in_data[16]), .CP(clk), .Q(n[16]) );
  DFKCNQD2 \n_reg[15]  ( .CN(n1), .D(n_in_data[15]), .CP(clk), .Q(n[15]) );
  DFKCNQD2 \n_reg[14]  ( .CN(n1), .D(n_in_data[14]), .CP(clk), .Q(n[14]) );
  DFKCNQD2 \n_reg[13]  ( .CN(n1), .D(n_in_data[13]), .CP(clk), .Q(n[13]) );
  DFKCNQD2 \n_reg[5]  ( .CN(n1), .D(n_in_data[5]), .CP(clk), .Q(n[5]) );
  DFKCNQD2 \n_reg[4]  ( .CN(n1), .D(n_in_data[4]), .CP(clk), .Q(n[4]) );
  DFKCNQD2 \n_reg[2]  ( .CN(n1), .D(n_in_data[2]), .CP(clk), .Q(n[2]) );
  DFKCNQD2 \n_reg[0]  ( .CN(n1), .D(n_in_data[0]), .CP(clk), .Q(n[0]) );
  INVD2 U3 ( .I(rst), .ZN(n1) );
  INR2D1 U5 ( .A1(e[36]), .B1(n17), .ZN(N150) );
  low_swing_rx U6 ( .i(n6), .o(n16) );
  low_swing_rx U7 ( .i(n9), .o(n20) );
  low_swing_rx U8 ( .i(n7), .o(n17) );
  low_swing_rx U9 ( .i(n9), .o(n19) );
  low_swing_rx U10 ( .i(n8), .o(n18) );
  NR2D1 U11 ( .A1(n21), .A2(n23), .ZN(N151) );
  NR2D1 U12 ( .A1(n21), .A2(n22), .ZN(N113) );
  NR4D0 U13 ( .A1(n3), .A2(n4), .A3(e_out_v), .A4(e[36]), .ZN(done) );
  low_swing_rx U14 ( .i(n2), .o(n15) );
  low_swing_rx U15 ( .i(n2), .o(n14) );
  low_swing_rx U16 ( .i(n12), .o(n6) );
  low_swing_rx U17 ( .i(n12), .o(n7) );
  low_swing_rx U18 ( .i(n11), .o(n9) );
  low_swing_rx U19 ( .i(n11), .o(n8) );
  low_swing_rx U20 ( .i(n10), .o(n21) );
  low_swing_rx U21 ( .i(n11), .o(n10) );
  INVD1 U22 ( .I(o_v_c), .ZN(n23) );
  INVD1 U23 ( .I(s[36]), .ZN(n22) );
  INR2D0 U24 ( .A1(s[34]), .B1(n15), .ZN(N111) );
  INR2D0 U25 ( .A1(s[35]), .B1(n15), .ZN(N112) );
  INR2D0 U26 ( .A1(s[0]), .B1(n18), .ZN(N77) );
  INR2D0 U27 ( .A1(s[1]), .B1(n14), .ZN(N78) );
  INR2D0 U28 ( .A1(s[2]), .B1(n21), .ZN(N79) );
  INR2D0 U29 ( .A1(s[3]), .B1(n21), .ZN(N80) );
  INR2D0 U30 ( .A1(s[4]), .B1(n20), .ZN(N81) );
  INR2D0 U31 ( .A1(s[5]), .B1(n20), .ZN(N82) );
  INR2D0 U32 ( .A1(s[6]), .B1(n20), .ZN(N83) );
  INR2D0 U33 ( .A1(s[7]), .B1(n20), .ZN(N84) );
  INR2D0 U34 ( .A1(s[8]), .B1(n20), .ZN(N85) );
  INR2D0 U35 ( .A1(s[9]), .B1(n20), .ZN(N86) );
  INR2D0 U36 ( .A1(s[10]), .B1(n20), .ZN(N87) );
  INR2D0 U37 ( .A1(s[11]), .B1(n20), .ZN(N88) );
  INR2D0 U38 ( .A1(s[12]), .B1(n20), .ZN(N89) );
  INR2D0 U39 ( .A1(s[13]), .B1(n20), .ZN(N90) );
  INR2D0 U40 ( .A1(s[14]), .B1(n20), .ZN(N91) );
  INR2D0 U41 ( .A1(s[15]), .B1(n19), .ZN(N92) );
  INR2D0 U42 ( .A1(s[16]), .B1(n19), .ZN(N93) );
  INR2D0 U43 ( .A1(s[17]), .B1(n19), .ZN(N94) );
  INR2D0 U44 ( .A1(s[18]), .B1(n19), .ZN(N95) );
  INR2D0 U45 ( .A1(s[19]), .B1(n19), .ZN(N96) );
  INR2D0 U46 ( .A1(s[20]), .B1(n19), .ZN(N97) );
  INR2D0 U47 ( .A1(s[21]), .B1(n19), .ZN(N98) );
  INR2D0 U48 ( .A1(s[22]), .B1(n18), .ZN(N99) );
  INR2D0 U49 ( .A1(s[23]), .B1(n17), .ZN(N100) );
  INR2D0 U50 ( .A1(s[24]), .B1(n14), .ZN(N101) );
  INR2D0 U51 ( .A1(s[25]), .B1(n16), .ZN(N102) );
  INR2D0 U52 ( .A1(s[26]), .B1(n14), .ZN(N103) );
  INR2D0 U53 ( .A1(s[27]), .B1(n15), .ZN(N104) );
  INR2D0 U54 ( .A1(s[28]), .B1(n16), .ZN(N105) );
  INR2D0 U55 ( .A1(s[29]), .B1(n15), .ZN(N106) );
  INR2D0 U56 ( .A1(s[30]), .B1(n16), .ZN(N107) );
  INR2D0 U57 ( .A1(s[31]), .B1(n15), .ZN(N108) );
  INR2D0 U58 ( .A1(s[32]), .B1(n15), .ZN(N109) );
  INR2D0 U59 ( .A1(s[33]), .B1(n15), .ZN(N110) );
  IND4D1 U60 ( .A1(o_v), .B1(n22), .B2(n23), .B3(n5), .ZN(n3) );
  NR3D0 U61 ( .A1(s_out_v), .A2(w_in_v), .A3(w[36]), .ZN(n5) );
  low_swing_rx U62 ( .i(n13), .o(n2) );
  low_swing_rx U63 ( .i(rst), .o(n13) );
  low_swing_rx U64 ( .i(rst), .o(n12) );
  low_swing_rx U65 ( .i(rst), .o(n11) );
  TIEL U66 ( .ZN(net3216) );
endmodule


module token_bucket_SIGMA3_RATE20_13 ( clk, rst, consume, token_available );
  input clk, rst, consume;
  output token_available;
  wire   N4, N5, N6, N7, N8, N9, N34, N35, N36, N37, \r62/carry[4] ,
         \r62/carry[3] , \r62/carry[2] , n1, n2, n3, n11, n12, n13, n14, n15,
         n16, n17, n18;
  wire   [4:0] rate_counter;
  wire   [1:0] number_tokens;

  OR2D1 U3 ( .A1(number_tokens[0]), .A2(number_tokens[1]), .Z(token_available)
         );
  CKXOR2D1 U6 ( .A1(n15), .A2(number_tokens[1]), .Z(n17) );
  XNR2D1 U11 ( .A1(number_tokens[0]), .A2(N9), .ZN(n14) );
  DFQD1 \number_tokens_reg[0]  ( .D(n12), .CP(clk), .Q(number_tokens[0]) );
  DFQD1 \number_tokens_reg[1]  ( .D(n13), .CP(clk), .Q(number_tokens[1]) );
  DFQD1 \rate_counter_reg[3]  ( .D(N37), .CP(clk), .Q(rate_counter[3]) );
  DFQD1 \rate_counter_reg[2]  ( .D(N36), .CP(clk), .Q(rate_counter[2]) );
  DFQD1 \rate_counter_reg[1]  ( .D(N35), .CP(clk), .Q(rate_counter[1]) );
  DFQD1 \rate_counter_reg[0]  ( .D(N34), .CP(clk), .Q(rate_counter[0]) );
  DFKCNQD1 \rate_counter_reg[4]  ( .CN(n1), .D(N8), .CP(clk), .Q(
        rate_counter[4]) );
  CKND0 U4 ( .I(rst), .ZN(n1) );
  ND2D1 U5 ( .A1(consume), .A2(n14), .ZN(n15) );
  OAI211D1 U7 ( .A1(consume), .A2(n14), .B(n15), .C(n16), .ZN(n12) );
  INVD1 U8 ( .I(n18), .ZN(n11) );
  INR2D1 U9 ( .A1(N7), .B1(n2), .ZN(N37) );
  INR2D1 U10 ( .A1(N6), .B1(n2), .ZN(N36) );
  INR2D1 U12 ( .A1(N5), .B1(n2), .ZN(N35) );
  INR2D1 U13 ( .A1(N4), .B1(n2), .ZN(N34) );
  OAI221D0 U14 ( .A1(consume), .A2(n18), .B1(n11), .B2(n17), .C(n16), .ZN(n13)
         );
  HA1D0 U15 ( .A(rate_counter[2]), .B(\r62/carry[2] ), .CO(\r62/carry[3] ), 
        .S(N6) );
  HA1D0 U16 ( .A(rate_counter[1]), .B(rate_counter[0]), .CO(\r62/carry[2] ), 
        .S(N5) );
  HA1D0 U17 ( .A(rate_counter[3]), .B(\r62/carry[3] ), .CO(\r62/carry[4] ), 
        .S(N7) );
  AOI21D1 U18 ( .A1(n11), .A2(number_tokens[1]), .B(n2), .ZN(n16) );
  ND2D1 U19 ( .A1(number_tokens[0]), .A2(N9), .ZN(n18) );
  INVD1 U20 ( .I(rate_counter[0]), .ZN(N4) );
  low_swing_rx U21 ( .i(rst), .o(n2) );
  CKXOR2D0 U22 ( .A1(\r62/carry[4] ), .A2(rate_counter[4]), .Z(N8) );
  CKND2D0 U23 ( .A1(N8), .A2(N6), .ZN(n3) );
  NR4D0 U24 ( .A1(n3), .A2(N4), .A3(N7), .A4(N5), .ZN(N9) );
endmodule


module client_SIGMA3_RATE20_VC_W3_X_W2_Y_W2_X3_Y0_D_W32_N_PACKETS128 ( clk, 
        rst, i_ack, i_v, i_vc, i_x, i_y, i_data, i_b, done, o_v, o_x, o_y, 
        o_data );
  output [2:0] i_vc;
  output [1:0] i_x;
  output [1:0] i_y;
  output [31:0] i_data;
  output [2:0] i_b;
  input [1:0] o_x;
  input [1:0] o_y;
  input [31:0] o_data;
  input clk, rst, i_ack, o_v;
  output i_v, done;
  wire   \*Logic0* , i_v, token_avail, n9, n10, n11, n12, n13, n14, n15, n16,
         n17, n18, n19, n20, n21, n22, n23, n24, n25, n26, n27, n28, n29, n30,
         n31, n32, n33, n34, n35, n36, n37, n38, n39, n40, n41, n42, n43, n44,
         n45, n46, n47, n48, n49, n50, n51, n52, n53, n54, n55, n56, n57, n58,
         n59, n60, n61, n62, n1, n2, n3, n4, n5, n6, n7, n8;
  assign done = \*Logic0* ;
  assign i_b[1] = \*Logic0* ;
  assign i_b[2] = \*Logic0* ;
  assign i_b[0] = i_v;

  MOAI22D1 U3 ( .A1(n9), .A2(n8), .B1(i_y[0]), .B2(n10), .ZN(n23) );
  CKXOR2D1 U4 ( .A1(n11), .A2(o_y[0]), .Z(n9) );
  MOAI22D1 U5 ( .A1(n12), .A2(n8), .B1(i_y[1]), .B2(n10), .ZN(n24) );
  CKXOR2D1 U6 ( .A1(o_y[1]), .A2(n13), .Z(n12) );
  MOAI22D1 U10 ( .A1(n16), .A2(n8), .B1(i_x[1]), .B2(n10), .ZN(n26) );
  CKXOR2D1 U11 ( .A1(o_x[1]), .A2(n17), .Z(n16) );
  CKXOR2D1 U17 ( .A1(n7), .A2(o_data[0]), .Z(n18) );
  AN2XD1 U51 ( .A1(o_v), .A2(n14), .Z(n21) );
  AO21D1 U52 ( .A1(n7), .A2(n14), .B(n10), .Z(n62) );
  token_bucket_SIGMA3_RATE20_13 regulator ( .clk(clk), .rst(rst), .consume(n7), 
        .token_available(token_avail) );
  DFQD1 \i_vc_r_reg[2]  ( .D(n29), .CP(clk), .Q(i_vc[2]) );
  DFQD1 \i_vc_r_reg[1]  ( .D(n28), .CP(clk), .Q(i_vc[1]) );
  DFQD1 \i_vc_r_reg[0]  ( .D(n27), .CP(clk), .Q(i_vc[0]) );
  DFQD1 \i_d_r_reg[31]  ( .D(n30), .CP(clk), .Q(i_data[31]) );
  DFQD1 \i_d_r_reg[30]  ( .D(n31), .CP(clk), .Q(i_data[30]) );
  DFQD1 \i_d_r_reg[29]  ( .D(n32), .CP(clk), .Q(i_data[29]) );
  DFQD1 \i_d_r_reg[28]  ( .D(n33), .CP(clk), .Q(i_data[28]) );
  DFQD1 \i_d_r_reg[27]  ( .D(n34), .CP(clk), .Q(i_data[27]) );
  DFQD1 \i_d_r_reg[26]  ( .D(n35), .CP(clk), .Q(i_data[26]) );
  DFQD1 \i_d_r_reg[25]  ( .D(n36), .CP(clk), .Q(i_data[25]) );
  DFQD1 \i_d_r_reg[24]  ( .D(n37), .CP(clk), .Q(i_data[24]) );
  DFQD1 \i_d_r_reg[23]  ( .D(n38), .CP(clk), .Q(i_data[23]) );
  DFQD1 \i_d_r_reg[22]  ( .D(n39), .CP(clk), .Q(i_data[22]) );
  DFQD1 \i_d_r_reg[21]  ( .D(n40), .CP(clk), .Q(i_data[21]) );
  DFQD1 \i_d_r_reg[20]  ( .D(n41), .CP(clk), .Q(i_data[20]) );
  DFQD1 \i_d_r_reg[19]  ( .D(n42), .CP(clk), .Q(i_data[19]) );
  DFQD1 \i_d_r_reg[18]  ( .D(n43), .CP(clk), .Q(i_data[18]) );
  DFQD1 \i_d_r_reg[17]  ( .D(n44), .CP(clk), .Q(i_data[17]) );
  DFQD1 \i_d_r_reg[16]  ( .D(n45), .CP(clk), .Q(i_data[16]) );
  DFQD1 \i_d_r_reg[15]  ( .D(n46), .CP(clk), .Q(i_data[15]) );
  DFQD1 \i_d_r_reg[14]  ( .D(n47), .CP(clk), .Q(i_data[14]) );
  DFQD1 \i_d_r_reg[13]  ( .D(n48), .CP(clk), .Q(i_data[13]) );
  DFQD1 \i_d_r_reg[12]  ( .D(n49), .CP(clk), .Q(i_data[12]) );
  DFQD1 \i_d_r_reg[11]  ( .D(n50), .CP(clk), .Q(i_data[11]) );
  DFQD1 \i_d_r_reg[10]  ( .D(n51), .CP(clk), .Q(i_data[10]) );
  DFQD1 \i_d_r_reg[9]  ( .D(n52), .CP(clk), .Q(i_data[9]) );
  DFQD1 \i_d_r_reg[8]  ( .D(n53), .CP(clk), .Q(i_data[8]) );
  DFQD1 \i_d_r_reg[7]  ( .D(n54), .CP(clk), .Q(i_data[7]) );
  DFQD1 \i_d_r_reg[6]  ( .D(n55), .CP(clk), .Q(i_data[6]) );
  DFQD1 \i_d_r_reg[5]  ( .D(n56), .CP(clk), .Q(i_data[5]) );
  DFQD1 \i_d_r_reg[4]  ( .D(n57), .CP(clk), .Q(i_data[4]) );
  DFQD1 \i_d_r_reg[3]  ( .D(n58), .CP(clk), .Q(i_data[3]) );
  DFQD1 \i_d_r_reg[2]  ( .D(n59), .CP(clk), .Q(i_data[2]) );
  DFQD1 \i_d_r_reg[1]  ( .D(n60), .CP(clk), .Q(i_data[1]) );
  DFQD1 \i_d_r_reg[0]  ( .D(n61), .CP(clk), .Q(i_data[0]) );
  DFQD1 \i_y_r_reg[0]  ( .D(n23), .CP(clk), .Q(i_y[0]) );
  DFQD1 \i_y_r_reg[1]  ( .D(n24), .CP(clk), .Q(i_y[1]) );
  DFQD1 \i_x_r_reg[1]  ( .D(n26), .CP(clk), .Q(i_x[1]) );
  DFQD1 \i_x_r_reg[0]  ( .D(n25), .CP(clk), .Q(i_x[0]) );
  DFQD1 waiting_for_ack_reg ( .D(n62), .CP(clk), .Q(i_v) );
  low_swing_rx U7 ( .i(n21), .o(n1) );
  low_swing_rx U8 ( .i(n21), .o(n2) );
  low_swing_rx U9 ( .i(n21), .o(n3) );
  low_swing_rx U12 ( .i(n20), .o(n6) );
  low_swing_rx U13 ( .i(n20), .o(n5) );
  low_swing_rx U14 ( .i(n20), .o(n4) );
  INVD1 U15 ( .I(n11), .ZN(n7) );
  OAI21D1 U16 ( .A1(n7), .A2(n18), .B(n14), .ZN(n19) );
  INVD1 U18 ( .I(n14), .ZN(n8) );
  INR2D1 U19 ( .A1(n22), .B1(rst), .ZN(n14) );
  IND2D1 U20 ( .A1(i_ack), .B1(i_v), .ZN(n22) );
  AO22D0 U21 ( .A1(i_data[1]), .A2(n6), .B1(o_data[1]), .B2(n1), .Z(n60) );
  AO22D0 U22 ( .A1(i_data[2]), .A2(n6), .B1(o_data[2]), .B2(n1), .Z(n59) );
  AO22D0 U23 ( .A1(i_data[3]), .A2(n6), .B1(o_data[3]), .B2(n1), .Z(n58) );
  AO22D0 U24 ( .A1(i_data[4]), .A2(n6), .B1(o_data[4]), .B2(n1), .Z(n57) );
  AO22D0 U25 ( .A1(i_data[5]), .A2(n6), .B1(o_data[5]), .B2(n1), .Z(n56) );
  AO22D0 U26 ( .A1(i_data[6]), .A2(n6), .B1(o_data[6]), .B2(n1), .Z(n55) );
  AO22D0 U27 ( .A1(i_data[7]), .A2(n6), .B1(o_data[7]), .B2(n1), .Z(n54) );
  AO22D0 U28 ( .A1(i_data[8]), .A2(n5), .B1(o_data[8]), .B2(n1), .Z(n53) );
  AO22D0 U29 ( .A1(i_data[9]), .A2(n5), .B1(o_data[9]), .B2(n1), .Z(n52) );
  AO22D0 U30 ( .A1(i_data[10]), .A2(n5), .B1(o_data[10]), .B2(n1), .Z(n51) );
  AO22D0 U31 ( .A1(i_data[11]), .A2(n5), .B1(o_data[11]), .B2(n1), .Z(n50) );
  AO22D0 U32 ( .A1(i_data[12]), .A2(n5), .B1(o_data[12]), .B2(n1), .Z(n49) );
  AO22D0 U33 ( .A1(i_data[13]), .A2(n5), .B1(o_data[13]), .B2(n2), .Z(n48) );
  AO22D0 U34 ( .A1(i_data[14]), .A2(n5), .B1(o_data[14]), .B2(n2), .Z(n47) );
  AO22D0 U35 ( .A1(i_data[15]), .A2(n5), .B1(o_data[15]), .B2(n2), .Z(n46) );
  AO22D0 U36 ( .A1(i_data[16]), .A2(n5), .B1(o_data[16]), .B2(n2), .Z(n45) );
  AO22D0 U37 ( .A1(i_data[17]), .A2(n5), .B1(o_data[17]), .B2(n2), .Z(n44) );
  AO22D0 U38 ( .A1(i_data[18]), .A2(n5), .B1(o_data[18]), .B2(n2), .Z(n43) );
  AO22D0 U39 ( .A1(i_data[19]), .A2(n5), .B1(o_data[19]), .B2(n2), .Z(n42) );
  AO22D0 U40 ( .A1(i_data[20]), .A2(n4), .B1(o_data[20]), .B2(n2), .Z(n41) );
  AO22D0 U41 ( .A1(i_data[21]), .A2(n4), .B1(o_data[21]), .B2(n2), .Z(n40) );
  AO22D0 U42 ( .A1(i_data[22]), .A2(n4), .B1(o_data[22]), .B2(n2), .Z(n39) );
  AO22D0 U43 ( .A1(i_data[23]), .A2(n4), .B1(o_data[23]), .B2(n2), .Z(n38) );
  AO22D0 U44 ( .A1(i_data[24]), .A2(n4), .B1(o_data[24]), .B2(n2), .Z(n37) );
  AO22D0 U45 ( .A1(i_data[25]), .A2(n4), .B1(o_data[25]), .B2(n2), .Z(n36) );
  AO22D0 U46 ( .A1(i_data[26]), .A2(n4), .B1(o_data[26]), .B2(n3), .Z(n35) );
  AO22D0 U47 ( .A1(i_data[27]), .A2(n4), .B1(o_data[27]), .B2(n3), .Z(n34) );
  AO22D0 U48 ( .A1(i_data[28]), .A2(n4), .B1(o_data[28]), .B2(n3), .Z(n33) );
  AO22D0 U49 ( .A1(i_data[29]), .A2(n4), .B1(o_data[29]), .B2(n3), .Z(n32) );
  AO22D0 U50 ( .A1(i_data[30]), .A2(n4), .B1(o_data[30]), .B2(n3), .Z(n31) );
  AO22D0 U53 ( .A1(i_data[31]), .A2(n4), .B1(o_data[31]), .B2(n3), .Z(n30) );
  AO22D0 U54 ( .A1(o_data[0]), .A2(n1), .B1(i_data[0]), .B2(n6), .Z(n61) );
  NR2D1 U55 ( .A1(rst), .A2(n14), .ZN(n20) );
  ND2D1 U56 ( .A1(token_avail), .A2(n22), .ZN(n11) );
  ND2D1 U57 ( .A1(n7), .A2(o_y[0]), .ZN(n13) );
  IOA21D1 U58 ( .A1(i_vc[1]), .A2(n10), .B(n19), .ZN(n28) );
  IOA21D1 U59 ( .A1(i_vc[2]), .A2(n10), .B(n19), .ZN(n29) );
  AO22D0 U60 ( .A1(n18), .A2(n14), .B1(i_vc[0]), .B2(n10), .Z(n27) );
  AO22D0 U61 ( .A1(i_x[0]), .A2(n10), .B1(n14), .B2(n15), .Z(n25) );
  XOR3D1 U62 ( .A1(o_x[0]), .A2(o_v), .A3(i_ack), .Z(n15) );
  NR2D1 U63 ( .A1(n22), .A2(rst), .ZN(n10) );
  ND2D1 U64 ( .A1(i_ack), .A2(o_v), .ZN(n17) );
  TIEL U65 ( .ZN(\*Logic0* ) );
endmodule


module dor_X_W2_Y_W2_X0_Y1 ( n_x, n_y, n_v, w_x, w_y, w_v, i_x, i_y, i_v, e_v, 
        s_v, o_v, n2s, w2s, w2e, i_ack );
  input [1:0] n_x;
  input [1:0] n_y;
  input [1:0] w_x;
  input [1:0] w_y;
  input [1:0] i_x;
  input [1:0] i_y;
  input n_v, w_v, i_v;
  output e_v, s_v, o_v, n2s, w2s, w2e, i_ack;
  wire   i_v, n6, n7, n8, n9, n10, n11, n12, n13, n14, n1, n2, n5, n15, n16;
  assign i_ack = i_v;

  OR2D1 U15 ( .A1(w_x[0]), .A2(w_x[1]), .Z(n14) );
  NR2D0 U3 ( .A1(n_y[1]), .A2(n_x[1]), .ZN(n13) );
  IND3D0 U4 ( .A1(n_x[0]), .B1(n_y[0]), .B2(n13), .ZN(n9) );
  INVD1 U5 ( .I(n1), .ZN(w2s) );
  OR2D1 U6 ( .A1(n15), .A2(n14), .Z(n1) );
  INVD1 U7 ( .I(n9), .ZN(n16) );
  OAI21D1 U8 ( .A1(n15), .A2(n2), .B(n6), .ZN(w2e) );
  OAI211D1 U9 ( .A1(n10), .A2(n5), .B(n6), .C(n2), .ZN(e_v) );
  INVD1 U10 ( .I(n2s), .ZN(n2) );
  OAI222D0 U11 ( .A1(n7), .A2(n1), .B1(n5), .B2(n8), .C1(n16), .C2(n2), .ZN(
        s_v) );
  INR2D1 U12 ( .A1(w_y[0]), .B1(w_y[1]), .ZN(n7) );
  ND2D1 U13 ( .A1(n10), .A2(n11), .ZN(n8) );
  OAI222D0 U14 ( .A1(n1), .A2(n12), .B1(n5), .B2(n11), .C1(n2), .C2(n9), .ZN(
        o_v) );
  IND2D1 U16 ( .A1(w_y[1]), .B1(w_y[0]), .ZN(n12) );
  IND3D1 U17 ( .A1(i_y[1]), .B1(n10), .B2(i_y[0]), .ZN(n11) );
  NR2D1 U18 ( .A1(i_x[1]), .A2(i_x[0]), .ZN(n10) );
  ND2D1 U19 ( .A1(w_v), .A2(n14), .ZN(n6) );
  INVD1 U20 ( .I(w_v), .ZN(n15) );
  low_swing_rx U21 ( .i(n_v), .o(n2s) );
  INVD1 U22 ( .I(i_v), .ZN(n5) );
endmodule


module torus_switch_X_W2_Y_W2_D_W32_X0_Y1 ( clk, rst, n_in_v, n_in_x, n_in_y, 
        n_in_data, w_in_v, w_in_x, w_in_y, w_in_data, i_v, i_x, i_y, i_data, 
        i_ack, o_v, s_out_v, s_out_x, s_out_y, s_out_data, e_out_v, e_out_x, 
        e_out_y, e_out_data, done );
  input [1:0] n_in_x;
  input [1:0] n_in_y;
  input [31:0] n_in_data;
  input [1:0] w_in_x;
  input [1:0] w_in_y;
  input [31:0] w_in_data;
  input [1:0] i_x;
  input [1:0] i_y;
  input [31:0] i_data;
  output [1:0] s_out_x;
  output [1:0] s_out_y;
  output [31:0] s_out_data;
  output [1:0] e_out_x;
  output [1:0] e_out_y;
  output [31:0] e_out_data;
  input clk, rst, n_in_v, w_in_v, i_v;
  output i_ack, o_v, s_out_v, e_out_v, done;
  wire   o_v_c, n2s, w2s, w2e, N109, N110, N111, N112, N113, N114, N115, N116,
         N117, N118, N119, N120, N121, N122, N123, N124, N125, N126, N127,
         N128, N129, N130, N131, N132, N133, N134, N135, N136, N137, N138,
         N139, N140, N141, N142, N143, N144, N145, N146, N147, N148, N149,
         N150, N151, net3144, n3, n4, n5, n1, n2, n6, n7, n8, n9, n10, n11,
         n12, n13, n14, n15, n16, n17, n18, n19, n20, n21;
  wire   [36:0] n;
  wire   [36:0] w;
  tri   [36:0] e;
  tri   [36:0] s;

  torus_xbar_1b \genblk1[0].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[0]), .p2e(
        net3144), .p2s(net3144), .pi(i_data[0]), .w2e(w2e), .w2s(w2s), .wi(
        w[0]), .eo(e[0]), .so(s[0]) );
  torus_xbar_1b \genblk1[1].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[1]), .p2e(
        net3144), .p2s(net3144), .pi(i_data[1]), .w2e(w2e), .w2s(w2s), .wi(
        w[1]), .eo(e[1]), .so(s[1]) );
  torus_xbar_1b \genblk1[2].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[2]), .p2e(
        net3144), .p2s(net3144), .pi(i_data[2]), .w2e(w2e), .w2s(w2s), .wi(
        w[2]), .eo(e[2]), .so(s[2]) );
  torus_xbar_1b \genblk1[3].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[3]), .p2e(
        net3144), .p2s(net3144), .pi(i_data[3]), .w2e(w2e), .w2s(w2s), .wi(
        w[3]), .eo(e[3]), .so(s[3]) );
  torus_xbar_1b \genblk1[4].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[4]), .p2e(
        net3144), .p2s(net3144), .pi(i_data[4]), .w2e(w2e), .w2s(w2s), .wi(
        w[4]), .eo(e[4]), .so(s[4]) );
  torus_xbar_1b \genblk1[5].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[5]), .p2e(
        net3144), .p2s(net3144), .pi(i_data[5]), .w2e(w2e), .w2s(w2s), .wi(
        w[5]), .eo(e[5]), .so(s[5]) );
  torus_xbar_1b \genblk1[6].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[6]), .p2e(
        net3144), .p2s(net3144), .pi(i_data[6]), .w2e(w2e), .w2s(w2s), .wi(
        w[6]), .eo(e[6]), .so(s[6]) );
  torus_xbar_1b \genblk1[7].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[7]), .p2e(
        net3144), .p2s(net3144), .pi(i_data[7]), .w2e(w2e), .w2s(w2s), .wi(
        w[7]), .eo(e[7]), .so(s[7]) );
  torus_xbar_1b \genblk1[8].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[8]), .p2e(
        net3144), .p2s(net3144), .pi(i_data[8]), .w2e(w2e), .w2s(w2s), .wi(
        w[8]), .eo(e[8]), .so(s[8]) );
  torus_xbar_1b \genblk1[9].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[9]), .p2e(
        net3144), .p2s(net3144), .pi(i_data[9]), .w2e(w2e), .w2s(w2s), .wi(
        w[9]), .eo(e[9]), .so(s[9]) );
  torus_xbar_1b \genblk1[10].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[10]), .p2e(
        net3144), .p2s(net3144), .pi(i_data[10]), .w2e(w2e), .w2s(w2s), .wi(
        w[10]), .eo(e[10]), .so(s[10]) );
  torus_xbar_1b \genblk1[11].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[11]), .p2e(
        net3144), .p2s(net3144), .pi(i_data[11]), .w2e(w2e), .w2s(w2s), .wi(
        w[11]), .eo(e[11]), .so(s[11]) );
  torus_xbar_1b \genblk1[12].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[12]), .p2e(
        net3144), .p2s(net3144), .pi(i_data[12]), .w2e(w2e), .w2s(w2s), .wi(
        w[12]), .eo(e[12]), .so(s[12]) );
  torus_xbar_1b \genblk1[13].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[13]), .p2e(
        net3144), .p2s(net3144), .pi(i_data[13]), .w2e(w2e), .w2s(w2s), .wi(
        w[13]), .eo(e[13]), .so(s[13]) );
  torus_xbar_1b \genblk1[14].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[14]), .p2e(
        net3144), .p2s(net3144), .pi(i_data[14]), .w2e(w2e), .w2s(w2s), .wi(
        w[14]), .eo(e[14]), .so(s[14]) );
  torus_xbar_1b \genblk1[15].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[15]), .p2e(
        net3144), .p2s(net3144), .pi(i_data[15]), .w2e(w2e), .w2s(w2s), .wi(
        w[15]), .eo(e[15]), .so(s[15]) );
  torus_xbar_1b \genblk1[16].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[16]), .p2e(
        net3144), .p2s(net3144), .pi(i_data[16]), .w2e(w2e), .w2s(w2s), .wi(
        w[16]), .eo(e[16]), .so(s[16]) );
  torus_xbar_1b \genblk1[17].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[17]), .p2e(
        net3144), .p2s(net3144), .pi(i_data[17]), .w2e(w2e), .w2s(w2s), .wi(
        w[17]), .eo(e[17]), .so(s[17]) );
  torus_xbar_1b \genblk1[18].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[18]), .p2e(
        net3144), .p2s(net3144), .pi(i_data[18]), .w2e(w2e), .w2s(w2s), .wi(
        w[18]), .eo(e[18]), .so(s[18]) );
  torus_xbar_1b \genblk1[19].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[19]), .p2e(
        net3144), .p2s(net3144), .pi(i_data[19]), .w2e(w2e), .w2s(w2s), .wi(
        w[19]), .eo(e[19]), .so(s[19]) );
  torus_xbar_1b \genblk1[20].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[20]), .p2e(
        net3144), .p2s(net3144), .pi(i_data[20]), .w2e(w2e), .w2s(w2s), .wi(
        w[20]), .eo(e[20]), .so(s[20]) );
  torus_xbar_1b \genblk1[21].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[21]), .p2e(
        net3144), .p2s(net3144), .pi(i_data[21]), .w2e(w2e), .w2s(w2s), .wi(
        w[21]), .eo(e[21]), .so(s[21]) );
  torus_xbar_1b \genblk1[22].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[22]), .p2e(
        net3144), .p2s(net3144), .pi(i_data[22]), .w2e(w2e), .w2s(w2s), .wi(
        w[22]), .eo(e[22]), .so(s[22]) );
  torus_xbar_1b \genblk1[23].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[23]), .p2e(
        net3144), .p2s(net3144), .pi(i_data[23]), .w2e(w2e), .w2s(w2s), .wi(
        w[23]), .eo(e[23]), .so(s[23]) );
  torus_xbar_1b \genblk1[24].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[24]), .p2e(
        net3144), .p2s(net3144), .pi(i_data[24]), .w2e(w2e), .w2s(w2s), .wi(
        w[24]), .eo(e[24]), .so(s[24]) );
  torus_xbar_1b \genblk1[25].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[25]), .p2e(
        net3144), .p2s(net3144), .pi(i_data[25]), .w2e(w2e), .w2s(w2s), .wi(
        w[25]), .eo(e[25]), .so(s[25]) );
  torus_xbar_1b \genblk1[26].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[26]), .p2e(
        net3144), .p2s(net3144), .pi(i_data[26]), .w2e(w2e), .w2s(w2s), .wi(
        w[26]), .eo(e[26]), .so(s[26]) );
  torus_xbar_1b \genblk1[27].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[27]), .p2e(
        net3144), .p2s(net3144), .pi(i_data[27]), .w2e(w2e), .w2s(w2s), .wi(
        w[27]), .eo(e[27]), .so(s[27]) );
  torus_xbar_1b \genblk1[28].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[28]), .p2e(
        net3144), .p2s(net3144), .pi(i_data[28]), .w2e(w2e), .w2s(w2s), .wi(
        w[28]), .eo(e[28]), .so(s[28]) );
  torus_xbar_1b \genblk1[29].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[29]), .p2e(
        net3144), .p2s(net3144), .pi(i_data[29]), .w2e(w2e), .w2s(w2s), .wi(
        w[29]), .eo(e[29]), .so(s[29]) );
  torus_xbar_1b \genblk1[30].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[30]), .p2e(
        net3144), .p2s(net3144), .pi(i_data[30]), .w2e(w2e), .w2s(w2s), .wi(
        w[30]), .eo(e[30]), .so(s[30]) );
  torus_xbar_1b \genblk1[31].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[31]), .p2e(
        net3144), .p2s(net3144), .pi(i_data[31]), .w2e(w2e), .w2s(w2s), .wi(
        w[31]), .eo(e[31]), .so(s[31]) );
  torus_xbar_1b \genblk1[32].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[32]), .p2e(
        net3144), .p2s(net3144), .pi(i_y[0]), .w2e(w2e), .w2s(w2s), .wi(w[32]), 
        .eo(e[32]), .so(s[32]) );
  torus_xbar_1b \genblk1[33].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[33]), .p2e(
        net3144), .p2s(net3144), .pi(i_y[1]), .w2e(w2e), .w2s(w2s), .wi(w[33]), 
        .eo(e[33]), .so(s[33]) );
  torus_xbar_1b \genblk1[34].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[34]), .p2e(
        net3144), .p2s(net3144), .pi(i_x[0]), .w2e(w2e), .w2s(w2s), .wi(w[34]), 
        .eo(e[34]), .so(s[34]) );
  torus_xbar_1b \genblk1[35].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[35]), .p2e(
        net3144), .p2s(net3144), .pi(i_x[1]), .w2e(w2e), .w2s(w2s), .wi(w[35]), 
        .eo(e[35]), .so(s[35]) );
  OR3D1 U4 ( .A1(n_in_v), .A2(n[36]), .A3(i_v), .Z(n4) );
  dor_X_W2_Y_W2_X0_Y1 u_dor ( .n_x(n[35:34]), .n_y(n[33:32]), .n_v(n[36]), 
        .w_x(w[35:34]), .w_y(w[33:32]), .w_v(w[36]), .i_x(i_x), .i_y(i_y), 
        .i_v(i_v), .e_v(e[36]), .s_v(s[36]), .o_v(o_v_c), .n2s(n2s), .w2s(w2s), 
        .w2e(w2e), .i_ack(i_ack) );
  DFQD1 o_v_reg ( .D(N151), .CP(clk), .Q(o_v) );
  DFQD1 \s_out_x_reg[0]  ( .D(N111), .CP(clk), .Q(s_out_x[0]) );
  DFQD1 \s_out_y_reg[1]  ( .D(N110), .CP(clk), .Q(s_out_y[1]) );
  DFQD1 \s_out_x_reg[1]  ( .D(N112), .CP(clk), .Q(s_out_x[1]) );
  DFQD1 \s_out_y_reg[0]  ( .D(N109), .CP(clk), .Q(s_out_y[0]) );
  DFQD1 s_out_v_reg ( .D(N113), .CP(clk), .Q(s_out_v) );
  DFQD1 \e_out_data_reg[31]  ( .D(N145), .CP(clk), .Q(e_out_data[31]) );
  DFQD1 \e_out_data_reg[30]  ( .D(N144), .CP(clk), .Q(e_out_data[30]) );
  DFQD1 \e_out_data_reg[29]  ( .D(N143), .CP(clk), .Q(e_out_data[29]) );
  DFQD1 \e_out_data_reg[28]  ( .D(N142), .CP(clk), .Q(e_out_data[28]) );
  DFQD1 \e_out_data_reg[27]  ( .D(N141), .CP(clk), .Q(e_out_data[27]) );
  DFQD1 \e_out_data_reg[26]  ( .D(N140), .CP(clk), .Q(e_out_data[26]) );
  DFQD1 \e_out_data_reg[25]  ( .D(N139), .CP(clk), .Q(e_out_data[25]) );
  DFQD1 \e_out_data_reg[24]  ( .D(N138), .CP(clk), .Q(e_out_data[24]) );
  DFQD1 \e_out_data_reg[23]  ( .D(N137), .CP(clk), .Q(e_out_data[23]) );
  DFQD1 \e_out_data_reg[22]  ( .D(N136), .CP(clk), .Q(e_out_data[22]) );
  DFQD1 \e_out_data_reg[21]  ( .D(N135), .CP(clk), .Q(e_out_data[21]) );
  DFQD1 \e_out_data_reg[20]  ( .D(N134), .CP(clk), .Q(e_out_data[20]) );
  DFQD1 \e_out_data_reg[19]  ( .D(N133), .CP(clk), .Q(e_out_data[19]) );
  DFQD1 \e_out_data_reg[18]  ( .D(N132), .CP(clk), .Q(e_out_data[18]) );
  DFQD1 \e_out_data_reg[17]  ( .D(N131), .CP(clk), .Q(e_out_data[17]) );
  DFQD1 \e_out_data_reg[16]  ( .D(N130), .CP(clk), .Q(e_out_data[16]) );
  DFQD1 \e_out_data_reg[15]  ( .D(N129), .CP(clk), .Q(e_out_data[15]) );
  DFQD1 \e_out_data_reg[14]  ( .D(N128), .CP(clk), .Q(e_out_data[14]) );
  DFQD1 \e_out_data_reg[13]  ( .D(N127), .CP(clk), .Q(e_out_data[13]) );
  DFQD1 \e_out_data_reg[12]  ( .D(N126), .CP(clk), .Q(e_out_data[12]) );
  DFQD1 \e_out_data_reg[11]  ( .D(N125), .CP(clk), .Q(e_out_data[11]) );
  DFQD1 \e_out_data_reg[10]  ( .D(N124), .CP(clk), .Q(e_out_data[10]) );
  DFQD1 \e_out_data_reg[9]  ( .D(N123), .CP(clk), .Q(e_out_data[9]) );
  DFQD1 \e_out_data_reg[8]  ( .D(N122), .CP(clk), .Q(e_out_data[8]) );
  DFQD1 \e_out_data_reg[7]  ( .D(N121), .CP(clk), .Q(e_out_data[7]) );
  DFQD1 \e_out_data_reg[6]  ( .D(N120), .CP(clk), .Q(e_out_data[6]) );
  DFQD1 \e_out_data_reg[5]  ( .D(N119), .CP(clk), .Q(e_out_data[5]) );
  DFQD1 \e_out_data_reg[4]  ( .D(N118), .CP(clk), .Q(e_out_data[4]) );
  DFQD1 \e_out_data_reg[3]  ( .D(N117), .CP(clk), .Q(e_out_data[3]) );
  DFQD1 \e_out_data_reg[2]  ( .D(N116), .CP(clk), .Q(e_out_data[2]) );
  DFQD1 \e_out_data_reg[1]  ( .D(N115), .CP(clk), .Q(e_out_data[1]) );
  DFQD1 \e_out_data_reg[0]  ( .D(N114), .CP(clk), .Q(e_out_data[0]) );
  DFQD1 \e_out_y_reg[1]  ( .D(N147), .CP(clk), .Q(e_out_y[1]) );
  DFQD1 \e_out_y_reg[0]  ( .D(N146), .CP(clk), .Q(e_out_y[0]) );
  DFQD1 \e_out_x_reg[1]  ( .D(N149), .CP(clk), .Q(e_out_x[1]) );
  DFQD1 \e_out_x_reg[0]  ( .D(N148), .CP(clk), .Q(e_out_x[0]) );
  DFQD1 e_out_v_reg ( .D(N150), .CP(clk), .Q(e_out_v) );
  DFKCNQD1 \s_out_data_reg[31]  ( .CN(n1), .D(s[31]), .CP(clk), .Q(
        s_out_data[31]) );
  DFKCNQD1 \s_out_data_reg[30]  ( .CN(n1), .D(s[30]), .CP(clk), .Q(
        s_out_data[30]) );
  DFKCNQD1 \s_out_data_reg[29]  ( .CN(n1), .D(s[29]), .CP(clk), .Q(
        s_out_data[29]) );
  DFKCNQD1 \s_out_data_reg[28]  ( .CN(n1), .D(s[28]), .CP(clk), .Q(
        s_out_data[28]) );
  DFKCNQD1 \s_out_data_reg[27]  ( .CN(n1), .D(s[27]), .CP(clk), .Q(
        s_out_data[27]) );
  DFKCNQD1 \s_out_data_reg[26]  ( .CN(n1), .D(s[26]), .CP(clk), .Q(
        s_out_data[26]) );
  DFKCNQD1 \s_out_data_reg[25]  ( .CN(n1), .D(s[25]), .CP(clk), .Q(
        s_out_data[25]) );
  DFKCNQD1 \s_out_data_reg[24]  ( .CN(n1), .D(s[24]), .CP(clk), .Q(
        s_out_data[24]) );
  DFKCNQD1 \s_out_data_reg[23]  ( .CN(n1), .D(s[23]), .CP(clk), .Q(
        s_out_data[23]) );
  DFKCNQD1 \s_out_data_reg[22]  ( .CN(n1), .D(s[22]), .CP(clk), .Q(
        s_out_data[22]) );
  DFKCNQD1 \s_out_data_reg[21]  ( .CN(n1), .D(s[21]), .CP(clk), .Q(
        s_out_data[21]) );
  DFKCNQD1 \s_out_data_reg[20]  ( .CN(n1), .D(s[20]), .CP(clk), .Q(
        s_out_data[20]) );
  DFKCNQD1 \s_out_data_reg[19]  ( .CN(n1), .D(s[19]), .CP(clk), .Q(
        s_out_data[19]) );
  DFKCNQD1 \s_out_data_reg[18]  ( .CN(n1), .D(s[18]), .CP(clk), .Q(
        s_out_data[18]) );
  DFKCNQD1 \s_out_data_reg[17]  ( .CN(n1), .D(s[17]), .CP(clk), .Q(
        s_out_data[17]) );
  DFKCNQD1 \s_out_data_reg[16]  ( .CN(n1), .D(s[16]), .CP(clk), .Q(
        s_out_data[16]) );
  DFKCNQD1 \s_out_data_reg[15]  ( .CN(n1), .D(s[15]), .CP(clk), .Q(
        s_out_data[15]) );
  DFKCNQD1 \s_out_data_reg[14]  ( .CN(n1), .D(s[14]), .CP(clk), .Q(
        s_out_data[14]) );
  DFKCNQD1 \s_out_data_reg[13]  ( .CN(n1), .D(s[13]), .CP(clk), .Q(
        s_out_data[13]) );
  DFKCNQD1 \s_out_data_reg[12]  ( .CN(n1), .D(s[12]), .CP(clk), .Q(
        s_out_data[12]) );
  DFKCNQD1 \s_out_data_reg[11]  ( .CN(n1), .D(s[11]), .CP(clk), .Q(
        s_out_data[11]) );
  DFKCNQD1 \s_out_data_reg[10]  ( .CN(n1), .D(s[10]), .CP(clk), .Q(
        s_out_data[10]) );
  DFKCNQD1 \s_out_data_reg[9]  ( .CN(n1), .D(s[9]), .CP(clk), .Q(s_out_data[9]) );
  DFKCNQD1 \s_out_data_reg[8]  ( .CN(n1), .D(s[8]), .CP(clk), .Q(s_out_data[8]) );
  DFKCNQD1 \s_out_data_reg[7]  ( .CN(n1), .D(s[7]), .CP(clk), .Q(s_out_data[7]) );
  DFKCNQD1 \s_out_data_reg[6]  ( .CN(n1), .D(s[6]), .CP(clk), .Q(s_out_data[6]) );
  DFKCNQD1 \s_out_data_reg[5]  ( .CN(n1), .D(s[5]), .CP(clk), .Q(s_out_data[5]) );
  DFKCNQD1 \s_out_data_reg[4]  ( .CN(n1), .D(s[4]), .CP(clk), .Q(s_out_data[4]) );
  DFKCNQD1 \s_out_data_reg[3]  ( .CN(n1), .D(s[3]), .CP(clk), .Q(s_out_data[3]) );
  DFKCNQD1 \s_out_data_reg[2]  ( .CN(n1), .D(s[2]), .CP(clk), .Q(s_out_data[2]) );
  DFKCNQD1 \s_out_data_reg[1]  ( .CN(n1), .D(s[1]), .CP(clk), .Q(s_out_data[1]) );
  DFKCNQD1 \s_out_data_reg[0]  ( .CN(n1), .D(s[0]), .CP(clk), .Q(s_out_data[0]) );
  DFKCNQD1 \w_reg[19]  ( .CN(n1), .D(w_in_data[19]), .CP(clk), .Q(w[19]) );
  DFKCNQD1 \w_reg[18]  ( .CN(n1), .D(w_in_data[18]), .CP(clk), .Q(w[18]) );
  DFKCNQD1 \w_reg[17]  ( .CN(n1), .D(w_in_data[17]), .CP(clk), .Q(w[17]) );
  DFKCNQD1 \w_reg[16]  ( .CN(n1), .D(w_in_data[16]), .CP(clk), .Q(w[16]) );
  DFKCNQD1 \w_reg[15]  ( .CN(n1), .D(w_in_data[15]), .CP(clk), .Q(w[15]) );
  DFKCNQD1 \w_reg[14]  ( .CN(n1), .D(w_in_data[14]), .CP(clk), .Q(w[14]) );
  DFKCNQD1 \w_reg[13]  ( .CN(n1), .D(w_in_data[13]), .CP(clk), .Q(w[13]) );
  DFKCNQD1 \w_reg[12]  ( .CN(n1), .D(w_in_data[12]), .CP(clk), .Q(w[12]) );
  DFKCNQD1 \w_reg[11]  ( .CN(n1), .D(w_in_data[11]), .CP(clk), .Q(w[11]) );
  DFKCNQD1 \w_reg[10]  ( .CN(n1), .D(w_in_data[10]), .CP(clk), .Q(w[10]) );
  DFKCNQD1 \w_reg[9]  ( .CN(n1), .D(w_in_data[9]), .CP(clk), .Q(w[9]) );
  DFKCNQD1 \w_reg[35]  ( .CN(n1), .D(w_in_x[1]), .CP(clk), .Q(w[35]) );
  DFKCNQD1 \w_reg[34]  ( .CN(n1), .D(w_in_x[0]), .CP(clk), .Q(w[34]) );
  DFKCNQD1 \w_reg[33]  ( .CN(n1), .D(w_in_y[1]), .CP(clk), .Q(w[33]) );
  DFKCNQD1 \w_reg[32]  ( .CN(n1), .D(w_in_y[0]), .CP(clk), .Q(w[32]) );
  DFKCNQD1 \w_reg[31]  ( .CN(n1), .D(w_in_data[31]), .CP(clk), .Q(w[31]) );
  DFKCNQD1 \w_reg[30]  ( .CN(n1), .D(w_in_data[30]), .CP(clk), .Q(w[30]) );
  DFKCNQD1 \w_reg[29]  ( .CN(n1), .D(w_in_data[29]), .CP(clk), .Q(w[29]) );
  DFKCNQD1 \w_reg[28]  ( .CN(n1), .D(w_in_data[28]), .CP(clk), .Q(w[28]) );
  DFKCNQD1 \w_reg[27]  ( .CN(n1), .D(w_in_data[27]), .CP(clk), .Q(w[27]) );
  DFKCNQD1 \w_reg[26]  ( .CN(n1), .D(w_in_data[26]), .CP(clk), .Q(w[26]) );
  DFKCNQD1 \w_reg[25]  ( .CN(n1), .D(w_in_data[25]), .CP(clk), .Q(w[25]) );
  DFKCNQD1 \w_reg[24]  ( .CN(n1), .D(w_in_data[24]), .CP(clk), .Q(w[24]) );
  DFKCNQD1 \w_reg[23]  ( .CN(n1), .D(w_in_data[23]), .CP(clk), .Q(w[23]) );
  DFKCNQD1 \w_reg[22]  ( .CN(n1), .D(w_in_data[22]), .CP(clk), .Q(w[22]) );
  DFKCNQD1 \w_reg[21]  ( .CN(n1), .D(w_in_data[21]), .CP(clk), .Q(w[21]) );
  DFKCNQD1 \w_reg[20]  ( .CN(n1), .D(w_in_data[20]), .CP(clk), .Q(w[20]) );
  DFKCNQD1 \w_reg[8]  ( .CN(n1), .D(w_in_data[8]), .CP(clk), .Q(w[8]) );
  DFKCNQD1 \w_reg[7]  ( .CN(n1), .D(w_in_data[7]), .CP(clk), .Q(w[7]) );
  DFKCNQD1 \w_reg[6]  ( .CN(n1), .D(w_in_data[6]), .CP(clk), .Q(w[6]) );
  DFKCNQD1 \w_reg[5]  ( .CN(n1), .D(w_in_data[5]), .CP(clk), .Q(w[5]) );
  DFKCNQD1 \w_reg[4]  ( .CN(n1), .D(w_in_data[4]), .CP(clk), .Q(w[4]) );
  DFKCNQD1 \w_reg[3]  ( .CN(n1), .D(w_in_data[3]), .CP(clk), .Q(w[3]) );
  DFKCNQD1 \w_reg[2]  ( .CN(n1), .D(w_in_data[2]), .CP(clk), .Q(w[2]) );
  DFKCNQD1 \w_reg[1]  ( .CN(n1), .D(w_in_data[1]), .CP(clk), .Q(w[1]) );
  DFKCNQD1 \w_reg[0]  ( .CN(n1), .D(w_in_data[0]), .CP(clk), .Q(w[0]) );
  DFKCNQD1 \n_reg[36]  ( .CN(n1), .D(n_in_v), .CP(clk), .Q(n[36]) );
  DFKCNQD1 \w_reg[36]  ( .CN(n1), .D(w_in_v), .CP(clk), .Q(w[36]) );
  DFKCNQD2 \n_reg[32]  ( .CN(n1), .D(n_in_y[0]), .CP(clk), .Q(n[32]) );
  DFKCNQD2 \n_reg[35]  ( .CN(n1), .D(n_in_x[1]), .CP(clk), .Q(n[35]) );
  DFKCNQD2 \n_reg[34]  ( .CN(n1), .D(n_in_x[0]), .CP(clk), .Q(n[34]) );
  DFKCNQD2 \n_reg[33]  ( .CN(n1), .D(n_in_y[1]), .CP(clk), .Q(n[33]) );
  DFKCNQD2 \n_reg[6]  ( .CN(n1), .D(n_in_data[6]), .CP(clk), .Q(n[6]) );
  DFKCNQD2 \n_reg[10]  ( .CN(n1), .D(n_in_data[10]), .CP(clk), .Q(n[10]) );
  DFKCNQD2 \n_reg[9]  ( .CN(n1), .D(n_in_data[9]), .CP(clk), .Q(n[9]) );
  DFKCNQD2 \n_reg[7]  ( .CN(n1), .D(n_in_data[7]), .CP(clk), .Q(n[7]) );
  DFKCNQD2 \n_reg[12]  ( .CN(n1), .D(n_in_data[12]), .CP(clk), .Q(n[12]) );
  DFKCNQD2 \n_reg[11]  ( .CN(n1), .D(n_in_data[11]), .CP(clk), .Q(n[11]) );
  DFKCNQD2 \n_reg[8]  ( .CN(n1), .D(n_in_data[8]), .CP(clk), .Q(n[8]) );
  DFKCNQD2 \n_reg[30]  ( .CN(n1), .D(n_in_data[30]), .CP(clk), .Q(n[30]) );
  DFKCNQD2 \n_reg[29]  ( .CN(n1), .D(n_in_data[29]), .CP(clk), .Q(n[29]) );
  DFKCNQD2 \n_reg[28]  ( .CN(n1), .D(n_in_data[28]), .CP(clk), .Q(n[28]) );
  DFKCNQD2 \n_reg[27]  ( .CN(n1), .D(n_in_data[27]), .CP(clk), .Q(n[27]) );
  DFKCNQD2 \n_reg[26]  ( .CN(n1), .D(n_in_data[26]), .CP(clk), .Q(n[26]) );
  DFKCNQD2 \n_reg[25]  ( .CN(n1), .D(n_in_data[25]), .CP(clk), .Q(n[25]) );
  DFKCNQD2 \n_reg[24]  ( .CN(n1), .D(n_in_data[24]), .CP(clk), .Q(n[24]) );
  DFKCNQD2 \n_reg[1]  ( .CN(n1), .D(n_in_data[1]), .CP(clk), .Q(n[1]) );
  DFKCNQD2 \n_reg[3]  ( .CN(n1), .D(n_in_data[3]), .CP(clk), .Q(n[3]) );
  DFKCNQD2 \n_reg[31]  ( .CN(n1), .D(n_in_data[31]), .CP(clk), .Q(n[31]) );
  DFKCNQD2 \n_reg[23]  ( .CN(n1), .D(n_in_data[23]), .CP(clk), .Q(n[23]) );
  DFKCNQD2 \n_reg[22]  ( .CN(n1), .D(n_in_data[22]), .CP(clk), .Q(n[22]) );
  DFKCNQD2 \n_reg[21]  ( .CN(n1), .D(n_in_data[21]), .CP(clk), .Q(n[21]) );
  DFKCNQD2 \n_reg[20]  ( .CN(n1), .D(n_in_data[20]), .CP(clk), .Q(n[20]) );
  DFKCNQD2 \n_reg[19]  ( .CN(n1), .D(n_in_data[19]), .CP(clk), .Q(n[19]) );
  DFKCNQD2 \n_reg[18]  ( .CN(n1), .D(n_in_data[18]), .CP(clk), .Q(n[18]) );
  DFKCNQD2 \n_reg[17]  ( .CN(n1), .D(n_in_data[17]), .CP(clk), .Q(n[17]) );
  DFKCNQD2 \n_reg[16]  ( .CN(n1), .D(n_in_data[16]), .CP(clk), .Q(n[16]) );
  DFKCNQD2 \n_reg[15]  ( .CN(n1), .D(n_in_data[15]), .CP(clk), .Q(n[15]) );
  DFKCNQD2 \n_reg[14]  ( .CN(n1), .D(n_in_data[14]), .CP(clk), .Q(n[14]) );
  DFKCNQD2 \n_reg[13]  ( .CN(n1), .D(n_in_data[13]), .CP(clk), .Q(n[13]) );
  DFKCNQD2 \n_reg[5]  ( .CN(n1), .D(n_in_data[5]), .CP(clk), .Q(n[5]) );
  DFKCNQD2 \n_reg[4]  ( .CN(n1), .D(n_in_data[4]), .CP(clk), .Q(n[4]) );
  DFKCNQD2 \n_reg[2]  ( .CN(n1), .D(n_in_data[2]), .CP(clk), .Q(n[2]) );
  DFKCNQD2 \n_reg[0]  ( .CN(n1), .D(n_in_data[0]), .CP(clk), .Q(n[0]) );
  INVD2 U3 ( .I(rst), .ZN(n1) );
  INR2D1 U5 ( .A1(e[36]), .B1(n18), .ZN(N150) );
  low_swing_rx U6 ( .i(n6), .o(n15) );
  low_swing_rx U7 ( .i(n6), .o(n16) );
  low_swing_rx U8 ( .i(n7), .o(n17) );
  low_swing_rx U9 ( .i(n8), .o(n18) );
  NR2D1 U10 ( .A1(n19), .A2(n20), .ZN(N113) );
  NR2D1 U11 ( .A1(n19), .A2(n21), .ZN(N151) );
  NR4D0 U12 ( .A1(n3), .A2(n4), .A3(e_out_v), .A4(e[36]), .ZN(done) );
  low_swing_rx U13 ( .i(n2), .o(n14) );
  low_swing_rx U14 ( .i(n2), .o(n13) );
  low_swing_rx U15 ( .i(n11), .o(n6) );
  low_swing_rx U16 ( .i(n11), .o(n7) );
  low_swing_rx U17 ( .i(n11), .o(n8) );
  low_swing_rx U18 ( .i(n9), .o(n19) );
  low_swing_rx U19 ( .i(n10), .o(n9) );
  INVD1 U20 ( .I(s[36]), .ZN(n20) );
  INVD1 U21 ( .I(o_v_c), .ZN(n21) );
  INR2D0 U22 ( .A1(e[34]), .B1(n18), .ZN(N148) );
  INR2D0 U23 ( .A1(e[35]), .B1(n18), .ZN(N149) );
  INR2D0 U24 ( .A1(e[0]), .B1(n14), .ZN(N114) );
  INR2D0 U25 ( .A1(e[1]), .B1(n14), .ZN(N115) );
  INR2D0 U26 ( .A1(e[2]), .B1(n14), .ZN(N116) );
  INR2D0 U27 ( .A1(e[3]), .B1(n13), .ZN(N117) );
  INR2D0 U28 ( .A1(e[4]), .B1(n14), .ZN(N118) );
  INR2D0 U29 ( .A1(e[5]), .B1(n13), .ZN(N119) );
  INR2D0 U30 ( .A1(e[6]), .B1(n13), .ZN(N120) );
  INR2D0 U31 ( .A1(e[7]), .B1(n13), .ZN(N121) );
  INR2D0 U32 ( .A1(e[8]), .B1(n13), .ZN(N122) );
  INR2D0 U33 ( .A1(e[9]), .B1(n13), .ZN(N123) );
  INR2D0 U34 ( .A1(e[10]), .B1(n13), .ZN(N124) );
  INR2D0 U35 ( .A1(e[11]), .B1(n13), .ZN(N125) );
  INR2D0 U36 ( .A1(e[12]), .B1(n17), .ZN(N126) );
  INR2D0 U37 ( .A1(e[13]), .B1(n17), .ZN(N127) );
  INR2D0 U38 ( .A1(e[14]), .B1(n16), .ZN(N128) );
  INR2D0 U39 ( .A1(e[15]), .B1(n17), .ZN(N129) );
  INR2D0 U40 ( .A1(e[16]), .B1(n16), .ZN(N130) );
  INR2D0 U41 ( .A1(e[17]), .B1(n16), .ZN(N131) );
  INR2D0 U42 ( .A1(e[18]), .B1(n16), .ZN(N132) );
  INR2D0 U43 ( .A1(e[19]), .B1(n16), .ZN(N133) );
  INR2D0 U44 ( .A1(e[20]), .B1(n16), .ZN(N134) );
  INR2D0 U45 ( .A1(e[21]), .B1(n16), .ZN(N135) );
  INR2D0 U46 ( .A1(e[22]), .B1(n16), .ZN(N136) );
  INR2D0 U47 ( .A1(e[23]), .B1(n16), .ZN(N137) );
  INR2D0 U48 ( .A1(e[24]), .B1(n16), .ZN(N138) );
  INR2D0 U49 ( .A1(e[25]), .B1(n15), .ZN(N139) );
  INR2D0 U50 ( .A1(e[26]), .B1(n15), .ZN(N140) );
  INR2D0 U51 ( .A1(e[27]), .B1(n15), .ZN(N141) );
  INR2D0 U52 ( .A1(e[28]), .B1(n15), .ZN(N142) );
  INR2D0 U53 ( .A1(e[29]), .B1(n15), .ZN(N143) );
  INR2D0 U54 ( .A1(e[30]), .B1(n15), .ZN(N144) );
  INR2D0 U55 ( .A1(e[31]), .B1(n15), .ZN(N145) );
  INR2D0 U56 ( .A1(e[33]), .B1(n15), .ZN(N147) );
  INR2D0 U57 ( .A1(e[32]), .B1(n15), .ZN(N146) );
  INR2D0 U58 ( .A1(s[32]), .B1(n14), .ZN(N109) );
  INR2D0 U59 ( .A1(s[35]), .B1(n14), .ZN(N112) );
  INR2D0 U60 ( .A1(s[34]), .B1(n14), .ZN(N111) );
  INR2D0 U61 ( .A1(s[33]), .B1(n14), .ZN(N110) );
  IND4D1 U62 ( .A1(o_v), .B1(n20), .B2(n21), .B3(n5), .ZN(n3) );
  NR3D0 U63 ( .A1(s_out_v), .A2(w_in_v), .A3(w[36]), .ZN(n5) );
  low_swing_rx U64 ( .i(n12), .o(n2) );
  low_swing_rx U65 ( .i(rst), .o(n12) );
  low_swing_rx U66 ( .i(rst), .o(n11) );
  low_swing_rx U67 ( .i(rst), .o(n10) );
  TIEL U68 ( .ZN(net3144) );
endmodule


module token_bucket_SIGMA3_RATE20_12 ( clk, rst, consume, token_available );
  input clk, rst, consume;
  output token_available;
  wire   N4, N5, N6, N7, N8, N9, N34, N35, N36, N37, \r62/carry[4] ,
         \r62/carry[3] , \r62/carry[2] , n1, n2, n3, n11, n12, n13, n14, n15,
         n16, n17, n18;
  wire   [4:0] rate_counter;
  wire   [1:0] number_tokens;

  OR2D1 U3 ( .A1(number_tokens[0]), .A2(number_tokens[1]), .Z(token_available)
         );
  CKXOR2D1 U6 ( .A1(n15), .A2(number_tokens[1]), .Z(n17) );
  XNR2D1 U11 ( .A1(number_tokens[0]), .A2(N9), .ZN(n14) );
  DFQD1 \number_tokens_reg[0]  ( .D(n12), .CP(clk), .Q(number_tokens[0]) );
  DFQD1 \number_tokens_reg[1]  ( .D(n13), .CP(clk), .Q(number_tokens[1]) );
  DFQD1 \rate_counter_reg[3]  ( .D(N37), .CP(clk), .Q(rate_counter[3]) );
  DFQD1 \rate_counter_reg[2]  ( .D(N36), .CP(clk), .Q(rate_counter[2]) );
  DFQD1 \rate_counter_reg[1]  ( .D(N35), .CP(clk), .Q(rate_counter[1]) );
  DFQD1 \rate_counter_reg[0]  ( .D(N34), .CP(clk), .Q(rate_counter[0]) );
  DFKCNQD1 \rate_counter_reg[4]  ( .CN(n1), .D(N8), .CP(clk), .Q(
        rate_counter[4]) );
  CKND0 U4 ( .I(rst), .ZN(n1) );
  ND2D1 U5 ( .A1(consume), .A2(n14), .ZN(n15) );
  OAI211D1 U7 ( .A1(consume), .A2(n14), .B(n15), .C(n16), .ZN(n12) );
  INVD1 U8 ( .I(n18), .ZN(n11) );
  INR2D1 U9 ( .A1(N7), .B1(n2), .ZN(N37) );
  INR2D1 U10 ( .A1(N6), .B1(n2), .ZN(N36) );
  INR2D1 U12 ( .A1(N5), .B1(n2), .ZN(N35) );
  INR2D1 U13 ( .A1(N4), .B1(n2), .ZN(N34) );
  OAI221D0 U14 ( .A1(consume), .A2(n18), .B1(n11), .B2(n17), .C(n16), .ZN(n13)
         );
  HA1D0 U15 ( .A(rate_counter[2]), .B(\r62/carry[2] ), .CO(\r62/carry[3] ), 
        .S(N6) );
  HA1D0 U16 ( .A(rate_counter[1]), .B(rate_counter[0]), .CO(\r62/carry[2] ), 
        .S(N5) );
  HA1D0 U17 ( .A(rate_counter[3]), .B(\r62/carry[3] ), .CO(\r62/carry[4] ), 
        .S(N7) );
  AOI21D1 U18 ( .A1(n11), .A2(number_tokens[1]), .B(n2), .ZN(n16) );
  ND2D1 U19 ( .A1(number_tokens[0]), .A2(N9), .ZN(n18) );
  INVD1 U20 ( .I(rate_counter[0]), .ZN(N4) );
  low_swing_rx U21 ( .i(rst), .o(n2) );
  CKXOR2D0 U22 ( .A1(\r62/carry[4] ), .A2(rate_counter[4]), .Z(N8) );
  CKND2D0 U23 ( .A1(N8), .A2(N6), .ZN(n3) );
  NR4D0 U24 ( .A1(n3), .A2(N4), .A3(N7), .A4(N5), .ZN(N9) );
endmodule


module client_SIGMA3_RATE20_VC_W3_X_W2_Y_W2_X0_Y1_D_W32_N_PACKETS128 ( clk, 
        rst, i_ack, i_v, i_vc, i_x, i_y, i_data, i_b, done, o_v, o_x, o_y, 
        o_data );
  output [2:0] i_vc;
  output [1:0] i_x;
  output [1:0] i_y;
  output [31:0] i_data;
  output [2:0] i_b;
  input [1:0] o_x;
  input [1:0] o_y;
  input [31:0] o_data;
  input clk, rst, i_ack, o_v;
  output i_v, done;
  wire   \*Logic0* , i_v, token_avail, n9, n10, n11, n12, n13, n14, n15, n16,
         n17, n18, n19, n20, n21, n22, n23, n24, n25, n26, n27, n28, n29, n30,
         n31, n32, n33, n34, n35, n36, n37, n38, n39, n40, n41, n42, n43, n44,
         n45, n46, n47, n48, n49, n50, n51, n52, n53, n54, n55, n56, n57, n58,
         n59, n60, n61, n62, n1, n2, n3, n4, n5, n6, n7, n8;
  assign done = \*Logic0* ;
  assign i_b[1] = \*Logic0* ;
  assign i_b[2] = \*Logic0* ;
  assign i_b[0] = i_v;

  MOAI22D1 U3 ( .A1(n9), .A2(n8), .B1(i_y[0]), .B2(n10), .ZN(n23) );
  CKXOR2D1 U4 ( .A1(n11), .A2(o_y[0]), .Z(n9) );
  MOAI22D1 U5 ( .A1(n12), .A2(n8), .B1(i_y[1]), .B2(n10), .ZN(n24) );
  CKXOR2D1 U6 ( .A1(o_y[1]), .A2(n13), .Z(n12) );
  MOAI22D1 U10 ( .A1(n16), .A2(n8), .B1(i_x[1]), .B2(n10), .ZN(n26) );
  CKXOR2D1 U11 ( .A1(o_x[1]), .A2(n17), .Z(n16) );
  CKXOR2D1 U17 ( .A1(n7), .A2(o_data[0]), .Z(n18) );
  AN2XD1 U51 ( .A1(o_v), .A2(n14), .Z(n21) );
  AO21D1 U52 ( .A1(n7), .A2(n14), .B(n10), .Z(n62) );
  token_bucket_SIGMA3_RATE20_12 regulator ( .clk(clk), .rst(rst), .consume(n7), 
        .token_available(token_avail) );
  DFQD1 \i_vc_r_reg[2]  ( .D(n29), .CP(clk), .Q(i_vc[2]) );
  DFQD1 \i_vc_r_reg[1]  ( .D(n28), .CP(clk), .Q(i_vc[1]) );
  DFQD1 \i_vc_r_reg[0]  ( .D(n27), .CP(clk), .Q(i_vc[0]) );
  DFQD1 \i_d_r_reg[31]  ( .D(n30), .CP(clk), .Q(i_data[31]) );
  DFQD1 \i_d_r_reg[30]  ( .D(n31), .CP(clk), .Q(i_data[30]) );
  DFQD1 \i_d_r_reg[29]  ( .D(n32), .CP(clk), .Q(i_data[29]) );
  DFQD1 \i_d_r_reg[28]  ( .D(n33), .CP(clk), .Q(i_data[28]) );
  DFQD1 \i_d_r_reg[27]  ( .D(n34), .CP(clk), .Q(i_data[27]) );
  DFQD1 \i_d_r_reg[26]  ( .D(n35), .CP(clk), .Q(i_data[26]) );
  DFQD1 \i_d_r_reg[25]  ( .D(n36), .CP(clk), .Q(i_data[25]) );
  DFQD1 \i_d_r_reg[24]  ( .D(n37), .CP(clk), .Q(i_data[24]) );
  DFQD1 \i_d_r_reg[23]  ( .D(n38), .CP(clk), .Q(i_data[23]) );
  DFQD1 \i_d_r_reg[22]  ( .D(n39), .CP(clk), .Q(i_data[22]) );
  DFQD1 \i_d_r_reg[21]  ( .D(n40), .CP(clk), .Q(i_data[21]) );
  DFQD1 \i_d_r_reg[20]  ( .D(n41), .CP(clk), .Q(i_data[20]) );
  DFQD1 \i_d_r_reg[19]  ( .D(n42), .CP(clk), .Q(i_data[19]) );
  DFQD1 \i_d_r_reg[18]  ( .D(n43), .CP(clk), .Q(i_data[18]) );
  DFQD1 \i_d_r_reg[17]  ( .D(n44), .CP(clk), .Q(i_data[17]) );
  DFQD1 \i_d_r_reg[16]  ( .D(n45), .CP(clk), .Q(i_data[16]) );
  DFQD1 \i_d_r_reg[15]  ( .D(n46), .CP(clk), .Q(i_data[15]) );
  DFQD1 \i_d_r_reg[14]  ( .D(n47), .CP(clk), .Q(i_data[14]) );
  DFQD1 \i_d_r_reg[13]  ( .D(n48), .CP(clk), .Q(i_data[13]) );
  DFQD1 \i_d_r_reg[12]  ( .D(n49), .CP(clk), .Q(i_data[12]) );
  DFQD1 \i_d_r_reg[11]  ( .D(n50), .CP(clk), .Q(i_data[11]) );
  DFQD1 \i_d_r_reg[10]  ( .D(n51), .CP(clk), .Q(i_data[10]) );
  DFQD1 \i_d_r_reg[9]  ( .D(n52), .CP(clk), .Q(i_data[9]) );
  DFQD1 \i_d_r_reg[8]  ( .D(n53), .CP(clk), .Q(i_data[8]) );
  DFQD1 \i_d_r_reg[7]  ( .D(n54), .CP(clk), .Q(i_data[7]) );
  DFQD1 \i_d_r_reg[6]  ( .D(n55), .CP(clk), .Q(i_data[6]) );
  DFQD1 \i_d_r_reg[5]  ( .D(n56), .CP(clk), .Q(i_data[5]) );
  DFQD1 \i_d_r_reg[4]  ( .D(n57), .CP(clk), .Q(i_data[4]) );
  DFQD1 \i_d_r_reg[3]  ( .D(n58), .CP(clk), .Q(i_data[3]) );
  DFQD1 \i_d_r_reg[2]  ( .D(n59), .CP(clk), .Q(i_data[2]) );
  DFQD1 \i_d_r_reg[1]  ( .D(n60), .CP(clk), .Q(i_data[1]) );
  DFQD1 \i_d_r_reg[0]  ( .D(n61), .CP(clk), .Q(i_data[0]) );
  DFQD1 \i_y_r_reg[0]  ( .D(n23), .CP(clk), .Q(i_y[0]) );
  DFQD1 \i_y_r_reg[1]  ( .D(n24), .CP(clk), .Q(i_y[1]) );
  DFQD1 \i_x_r_reg[1]  ( .D(n26), .CP(clk), .Q(i_x[1]) );
  DFQD1 \i_x_r_reg[0]  ( .D(n25), .CP(clk), .Q(i_x[0]) );
  DFQD1 waiting_for_ack_reg ( .D(n62), .CP(clk), .Q(i_v) );
  low_swing_rx U7 ( .i(n21), .o(n1) );
  low_swing_rx U8 ( .i(n21), .o(n2) );
  low_swing_rx U9 ( .i(n21), .o(n3) );
  low_swing_rx U12 ( .i(n20), .o(n6) );
  low_swing_rx U13 ( .i(n20), .o(n5) );
  low_swing_rx U14 ( .i(n20), .o(n4) );
  INVD1 U15 ( .I(n11), .ZN(n7) );
  OAI21D1 U16 ( .A1(n7), .A2(n18), .B(n14), .ZN(n19) );
  INVD1 U18 ( .I(n14), .ZN(n8) );
  INR2D1 U19 ( .A1(n22), .B1(rst), .ZN(n14) );
  IND2D1 U20 ( .A1(i_ack), .B1(i_v), .ZN(n22) );
  AO22D0 U21 ( .A1(i_data[1]), .A2(n6), .B1(o_data[1]), .B2(n1), .Z(n60) );
  AO22D0 U22 ( .A1(i_data[2]), .A2(n6), .B1(o_data[2]), .B2(n1), .Z(n59) );
  AO22D0 U23 ( .A1(i_data[3]), .A2(n6), .B1(o_data[3]), .B2(n1), .Z(n58) );
  AO22D0 U24 ( .A1(i_data[4]), .A2(n6), .B1(o_data[4]), .B2(n1), .Z(n57) );
  AO22D0 U25 ( .A1(i_data[5]), .A2(n6), .B1(o_data[5]), .B2(n1), .Z(n56) );
  AO22D0 U26 ( .A1(i_data[6]), .A2(n6), .B1(o_data[6]), .B2(n1), .Z(n55) );
  AO22D0 U27 ( .A1(i_data[7]), .A2(n6), .B1(o_data[7]), .B2(n1), .Z(n54) );
  AO22D0 U28 ( .A1(i_data[8]), .A2(n5), .B1(o_data[8]), .B2(n1), .Z(n53) );
  AO22D0 U29 ( .A1(i_data[9]), .A2(n5), .B1(o_data[9]), .B2(n1), .Z(n52) );
  AO22D0 U30 ( .A1(i_data[10]), .A2(n5), .B1(o_data[10]), .B2(n1), .Z(n51) );
  AO22D0 U31 ( .A1(i_data[11]), .A2(n5), .B1(o_data[11]), .B2(n1), .Z(n50) );
  AO22D0 U32 ( .A1(i_data[12]), .A2(n5), .B1(o_data[12]), .B2(n1), .Z(n49) );
  AO22D0 U33 ( .A1(i_data[13]), .A2(n5), .B1(o_data[13]), .B2(n2), .Z(n48) );
  AO22D0 U34 ( .A1(i_data[14]), .A2(n5), .B1(o_data[14]), .B2(n2), .Z(n47) );
  AO22D0 U35 ( .A1(i_data[15]), .A2(n5), .B1(o_data[15]), .B2(n2), .Z(n46) );
  AO22D0 U36 ( .A1(i_data[16]), .A2(n5), .B1(o_data[16]), .B2(n2), .Z(n45) );
  AO22D0 U37 ( .A1(i_data[17]), .A2(n5), .B1(o_data[17]), .B2(n2), .Z(n44) );
  AO22D0 U38 ( .A1(i_data[18]), .A2(n5), .B1(o_data[18]), .B2(n2), .Z(n43) );
  AO22D0 U39 ( .A1(i_data[19]), .A2(n5), .B1(o_data[19]), .B2(n2), .Z(n42) );
  AO22D0 U40 ( .A1(i_data[20]), .A2(n4), .B1(o_data[20]), .B2(n2), .Z(n41) );
  AO22D0 U41 ( .A1(i_data[21]), .A2(n4), .B1(o_data[21]), .B2(n2), .Z(n40) );
  AO22D0 U42 ( .A1(i_data[22]), .A2(n4), .B1(o_data[22]), .B2(n2), .Z(n39) );
  AO22D0 U43 ( .A1(i_data[23]), .A2(n4), .B1(o_data[23]), .B2(n2), .Z(n38) );
  AO22D0 U44 ( .A1(i_data[24]), .A2(n4), .B1(o_data[24]), .B2(n2), .Z(n37) );
  AO22D0 U45 ( .A1(i_data[25]), .A2(n4), .B1(o_data[25]), .B2(n2), .Z(n36) );
  AO22D0 U46 ( .A1(i_data[26]), .A2(n4), .B1(o_data[26]), .B2(n3), .Z(n35) );
  AO22D0 U47 ( .A1(i_data[27]), .A2(n4), .B1(o_data[27]), .B2(n3), .Z(n34) );
  AO22D0 U48 ( .A1(i_data[28]), .A2(n4), .B1(o_data[28]), .B2(n3), .Z(n33) );
  AO22D0 U49 ( .A1(i_data[29]), .A2(n4), .B1(o_data[29]), .B2(n3), .Z(n32) );
  AO22D0 U50 ( .A1(i_data[30]), .A2(n4), .B1(o_data[30]), .B2(n3), .Z(n31) );
  AO22D0 U53 ( .A1(i_data[31]), .A2(n4), .B1(o_data[31]), .B2(n3), .Z(n30) );
  AO22D0 U54 ( .A1(o_data[0]), .A2(n1), .B1(i_data[0]), .B2(n6), .Z(n61) );
  NR2D1 U55 ( .A1(rst), .A2(n14), .ZN(n20) );
  ND2D1 U56 ( .A1(token_avail), .A2(n22), .ZN(n11) );
  ND2D1 U57 ( .A1(n7), .A2(o_y[0]), .ZN(n13) );
  IOA21D1 U58 ( .A1(i_vc[1]), .A2(n10), .B(n19), .ZN(n28) );
  IOA21D1 U59 ( .A1(i_vc[2]), .A2(n10), .B(n19), .ZN(n29) );
  AO22D0 U60 ( .A1(n18), .A2(n14), .B1(i_vc[0]), .B2(n10), .Z(n27) );
  AO22D0 U61 ( .A1(i_x[0]), .A2(n10), .B1(n14), .B2(n15), .Z(n25) );
  XOR3D1 U62 ( .A1(o_x[0]), .A2(o_v), .A3(i_ack), .Z(n15) );
  NR2D1 U63 ( .A1(n22), .A2(rst), .ZN(n10) );
  ND2D1 U64 ( .A1(i_ack), .A2(o_v), .ZN(n17) );
  TIEL U65 ( .ZN(\*Logic0* ) );
endmodule


module dor_X_W2_Y_W2_X1_Y1 ( n_x, n_y, n_v, w_x, w_y, w_v, i_x, i_y, i_v, e_v, 
        s_v, o_v, n2s, w2s, w2e, i_ack );
  input [1:0] n_x;
  input [1:0] n_y;
  input [1:0] w_x;
  input [1:0] w_y;
  input [1:0] i_x;
  input [1:0] i_y;
  input n_v, w_v, i_v;
  output e_v, s_v, o_v, n2s, w2s, w2e, i_ack;
  wire   i_v, n6, n7, n8, n9, n10, n11, n12, n13, n1, n2, n5, n14, n15;
  assign i_ack = i_v;

  IIND4D0 U3 ( .A1(n_y[1]), .A2(n_x[1]), .B1(n_y[0]), .B2(n_x[0]), .ZN(n9) );
  INVD1 U4 ( .I(n1), .ZN(w2s) );
  ND2D1 U5 ( .A1(n10), .A2(n11), .ZN(n8) );
  OR2D1 U6 ( .A1(n14), .A2(n13), .Z(n1) );
  OAI21D1 U7 ( .A1(n14), .A2(n2), .B(n6), .ZN(w2e) );
  OAI211D1 U8 ( .A1(n10), .A2(n5), .B(n6), .C(n2), .ZN(e_v) );
  INVD1 U9 ( .I(n2s), .ZN(n2) );
  IND3D1 U10 ( .A1(i_y[1]), .B1(n10), .B2(i_y[0]), .ZN(n11) );
  INR2D1 U11 ( .A1(i_x[0]), .B1(i_x[1]), .ZN(n10) );
  OAI222D0 U12 ( .A1(n7), .A2(n1), .B1(n5), .B2(n8), .C1(n15), .C2(n2), .ZN(
        s_v) );
  INR2D1 U13 ( .A1(w_y[0]), .B1(w_y[1]), .ZN(n7) );
  INVD1 U14 ( .I(n9), .ZN(n15) );
  OAI222D0 U15 ( .A1(n1), .A2(n12), .B1(n5), .B2(n11), .C1(n2), .C2(n9), .ZN(
        o_v) );
  IND2D1 U16 ( .A1(w_y[1]), .B1(w_y[0]), .ZN(n12) );
  IND2D1 U17 ( .A1(w_x[1]), .B1(w_x[0]), .ZN(n13) );
  INVD1 U18 ( .I(w_v), .ZN(n14) );
  ND2D1 U19 ( .A1(w_v), .A2(n13), .ZN(n6) );
  low_swing_rx U20 ( .i(n_v), .o(n2s) );
  INVD1 U21 ( .I(i_v), .ZN(n5) );
endmodule


module torus_switch_X_W2_Y_W2_D_W32_X1_Y1 ( clk, rst, n_in_v, n_in_x, n_in_y, 
        n_in_data, w_in_v, w_in_x, w_in_y, w_in_data, i_v, i_x, i_y, i_data, 
        i_ack, o_v, s_out_v, s_out_x, s_out_y, s_out_data, e_out_v, e_out_x, 
        e_out_y, e_out_data, done );
  input [1:0] n_in_x;
  input [1:0] n_in_y;
  input [31:0] n_in_data;
  input [1:0] w_in_x;
  input [1:0] w_in_y;
  input [31:0] w_in_data;
  input [1:0] i_x;
  input [1:0] i_y;
  input [31:0] i_data;
  output [1:0] s_out_x;
  output [1:0] s_out_y;
  output [31:0] s_out_data;
  output [1:0] e_out_x;
  output [1:0] e_out_y;
  output [31:0] e_out_data;
  input clk, rst, n_in_v, w_in_v, i_v;
  output i_ack, o_v, s_out_v, e_out_v, done;
  wire   o_v_c, n2s, w2s, w2e, N77, N78, N79, N80, N81, N82, N83, N84, N85,
         N86, N87, N88, N89, N90, N91, N92, N93, N94, N95, N96, N97, N98, N99,
         N100, N101, N102, N103, N104, N105, N106, N107, N108, N109, N110,
         N111, N112, N113, N114, N115, N116, N117, N118, N119, N120, N121,
         N122, N123, N124, N125, N126, N127, N128, N129, N130, N131, N132,
         N133, N134, N135, N136, N137, N138, N139, N140, N141, N142, N143,
         N144, N145, N146, N147, N148, N149, N150, N151, net3072, n3, n4, n5,
         n1, n2, n6, n7, n8, n9, n10, n11, n12, n13, n14, n15, n16, n17, n18,
         n19, n20, n21, n22, n23, n24;
  wire   [36:0] n;
  wire   [36:0] w;
  tri   [36:0] e;
  tri   [36:0] s;

  torus_xbar_1b \genblk1[0].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[0]), .p2e(
        net3072), .p2s(net3072), .pi(i_data[0]), .w2e(w2e), .w2s(w2s), .wi(
        w[0]), .eo(e[0]), .so(s[0]) );
  torus_xbar_1b \genblk1[1].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[1]), .p2e(
        net3072), .p2s(net3072), .pi(i_data[1]), .w2e(w2e), .w2s(w2s), .wi(
        w[1]), .eo(e[1]), .so(s[1]) );
  torus_xbar_1b \genblk1[2].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[2]), .p2e(
        net3072), .p2s(net3072), .pi(i_data[2]), .w2e(w2e), .w2s(w2s), .wi(
        w[2]), .eo(e[2]), .so(s[2]) );
  torus_xbar_1b \genblk1[3].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[3]), .p2e(
        net3072), .p2s(net3072), .pi(i_data[3]), .w2e(w2e), .w2s(w2s), .wi(
        w[3]), .eo(e[3]), .so(s[3]) );
  torus_xbar_1b \genblk1[4].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[4]), .p2e(
        net3072), .p2s(net3072), .pi(i_data[4]), .w2e(w2e), .w2s(w2s), .wi(
        w[4]), .eo(e[4]), .so(s[4]) );
  torus_xbar_1b \genblk1[5].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[5]), .p2e(
        net3072), .p2s(net3072), .pi(i_data[5]), .w2e(w2e), .w2s(w2s), .wi(
        w[5]), .eo(e[5]), .so(s[5]) );
  torus_xbar_1b \genblk1[6].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[6]), .p2e(
        net3072), .p2s(net3072), .pi(i_data[6]), .w2e(w2e), .w2s(w2s), .wi(
        w[6]), .eo(e[6]), .so(s[6]) );
  torus_xbar_1b \genblk1[7].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[7]), .p2e(
        net3072), .p2s(net3072), .pi(i_data[7]), .w2e(w2e), .w2s(w2s), .wi(
        w[7]), .eo(e[7]), .so(s[7]) );
  torus_xbar_1b \genblk1[8].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[8]), .p2e(
        net3072), .p2s(net3072), .pi(i_data[8]), .w2e(w2e), .w2s(w2s), .wi(
        w[8]), .eo(e[8]), .so(s[8]) );
  torus_xbar_1b \genblk1[9].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[9]), .p2e(
        net3072), .p2s(net3072), .pi(i_data[9]), .w2e(w2e), .w2s(w2s), .wi(
        w[9]), .eo(e[9]), .so(s[9]) );
  torus_xbar_1b \genblk1[10].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[10]), .p2e(
        net3072), .p2s(net3072), .pi(i_data[10]), .w2e(w2e), .w2s(w2s), .wi(
        w[10]), .eo(e[10]), .so(s[10]) );
  torus_xbar_1b \genblk1[11].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[11]), .p2e(
        net3072), .p2s(net3072), .pi(i_data[11]), .w2e(w2e), .w2s(w2s), .wi(
        w[11]), .eo(e[11]), .so(s[11]) );
  torus_xbar_1b \genblk1[12].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[12]), .p2e(
        net3072), .p2s(net3072), .pi(i_data[12]), .w2e(w2e), .w2s(w2s), .wi(
        w[12]), .eo(e[12]), .so(s[12]) );
  torus_xbar_1b \genblk1[13].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[13]), .p2e(
        net3072), .p2s(net3072), .pi(i_data[13]), .w2e(w2e), .w2s(w2s), .wi(
        w[13]), .eo(e[13]), .so(s[13]) );
  torus_xbar_1b \genblk1[14].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[14]), .p2e(
        net3072), .p2s(net3072), .pi(i_data[14]), .w2e(w2e), .w2s(w2s), .wi(
        w[14]), .eo(e[14]), .so(s[14]) );
  torus_xbar_1b \genblk1[15].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[15]), .p2e(
        net3072), .p2s(net3072), .pi(i_data[15]), .w2e(w2e), .w2s(w2s), .wi(
        w[15]), .eo(e[15]), .so(s[15]) );
  torus_xbar_1b \genblk1[16].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[16]), .p2e(
        net3072), .p2s(net3072), .pi(i_data[16]), .w2e(w2e), .w2s(w2s), .wi(
        w[16]), .eo(e[16]), .so(s[16]) );
  torus_xbar_1b \genblk1[17].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[17]), .p2e(
        net3072), .p2s(net3072), .pi(i_data[17]), .w2e(w2e), .w2s(w2s), .wi(
        w[17]), .eo(e[17]), .so(s[17]) );
  torus_xbar_1b \genblk1[18].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[18]), .p2e(
        net3072), .p2s(net3072), .pi(i_data[18]), .w2e(w2e), .w2s(w2s), .wi(
        w[18]), .eo(e[18]), .so(s[18]) );
  torus_xbar_1b \genblk1[19].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[19]), .p2e(
        net3072), .p2s(net3072), .pi(i_data[19]), .w2e(w2e), .w2s(w2s), .wi(
        w[19]), .eo(e[19]), .so(s[19]) );
  torus_xbar_1b \genblk1[20].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[20]), .p2e(
        net3072), .p2s(net3072), .pi(i_data[20]), .w2e(w2e), .w2s(w2s), .wi(
        w[20]), .eo(e[20]), .so(s[20]) );
  torus_xbar_1b \genblk1[21].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[21]), .p2e(
        net3072), .p2s(net3072), .pi(i_data[21]), .w2e(w2e), .w2s(w2s), .wi(
        w[21]), .eo(e[21]), .so(s[21]) );
  torus_xbar_1b \genblk1[22].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[22]), .p2e(
        net3072), .p2s(net3072), .pi(i_data[22]), .w2e(w2e), .w2s(w2s), .wi(
        w[22]), .eo(e[22]), .so(s[22]) );
  torus_xbar_1b \genblk1[23].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[23]), .p2e(
        net3072), .p2s(net3072), .pi(i_data[23]), .w2e(w2e), .w2s(w2s), .wi(
        w[23]), .eo(e[23]), .so(s[23]) );
  torus_xbar_1b \genblk1[24].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[24]), .p2e(
        net3072), .p2s(net3072), .pi(i_data[24]), .w2e(w2e), .w2s(w2s), .wi(
        w[24]), .eo(e[24]), .so(s[24]) );
  torus_xbar_1b \genblk1[25].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[25]), .p2e(
        net3072), .p2s(net3072), .pi(i_data[25]), .w2e(w2e), .w2s(w2s), .wi(
        w[25]), .eo(e[25]), .so(s[25]) );
  torus_xbar_1b \genblk1[26].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[26]), .p2e(
        net3072), .p2s(net3072), .pi(i_data[26]), .w2e(w2e), .w2s(w2s), .wi(
        w[26]), .eo(e[26]), .so(s[26]) );
  torus_xbar_1b \genblk1[27].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[27]), .p2e(
        net3072), .p2s(net3072), .pi(i_data[27]), .w2e(w2e), .w2s(w2s), .wi(
        w[27]), .eo(e[27]), .so(s[27]) );
  torus_xbar_1b \genblk1[28].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[28]), .p2e(
        net3072), .p2s(net3072), .pi(i_data[28]), .w2e(w2e), .w2s(w2s), .wi(
        w[28]), .eo(e[28]), .so(s[28]) );
  torus_xbar_1b \genblk1[29].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[29]), .p2e(
        net3072), .p2s(net3072), .pi(i_data[29]), .w2e(w2e), .w2s(w2s), .wi(
        w[29]), .eo(e[29]), .so(s[29]) );
  torus_xbar_1b \genblk1[30].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[30]), .p2e(
        net3072), .p2s(net3072), .pi(i_data[30]), .w2e(w2e), .w2s(w2s), .wi(
        w[30]), .eo(e[30]), .so(s[30]) );
  torus_xbar_1b \genblk1[31].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[31]), .p2e(
        net3072), .p2s(net3072), .pi(i_data[31]), .w2e(w2e), .w2s(w2s), .wi(
        w[31]), .eo(e[31]), .so(s[31]) );
  torus_xbar_1b \genblk1[32].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[32]), .p2e(
        net3072), .p2s(net3072), .pi(i_y[0]), .w2e(w2e), .w2s(w2s), .wi(w[32]), 
        .eo(e[32]), .so(s[32]) );
  torus_xbar_1b \genblk1[33].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[33]), .p2e(
        net3072), .p2s(net3072), .pi(i_y[1]), .w2e(w2e), .w2s(w2s), .wi(w[33]), 
        .eo(e[33]), .so(s[33]) );
  torus_xbar_1b \genblk1[34].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[34]), .p2e(
        net3072), .p2s(net3072), .pi(i_x[0]), .w2e(w2e), .w2s(w2s), .wi(w[34]), 
        .eo(e[34]), .so(s[34]) );
  torus_xbar_1b \genblk1[35].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[35]), .p2e(
        net3072), .p2s(net3072), .pi(i_x[1]), .w2e(w2e), .w2s(w2s), .wi(w[35]), 
        .eo(e[35]), .so(s[35]) );
  OR3D1 U4 ( .A1(n_in_v), .A2(n[36]), .A3(i_v), .Z(n4) );
  dor_X_W2_Y_W2_X1_Y1 u_dor ( .n_x(n[35:34]), .n_y(n[33:32]), .n_v(n[36]), 
        .w_x(w[35:34]), .w_y(w[33:32]), .w_v(w[36]), .i_x(i_x), .i_y(i_y), 
        .i_v(i_v), .e_v(e[36]), .s_v(s[36]), .o_v(o_v_c), .n2s(n2s), .w2s(w2s), 
        .w2e(w2e), .i_ack(i_ack) );
  DFQD1 o_v_reg ( .D(N151), .CP(clk), .Q(o_v) );
  DFQD1 \s_out_data_reg[6]  ( .D(N83), .CP(clk), .Q(s_out_data[6]) );
  DFQD1 \s_out_data_reg[31]  ( .D(N108), .CP(clk), .Q(s_out_data[31]) );
  DFQD1 \s_out_data_reg[30]  ( .D(N107), .CP(clk), .Q(s_out_data[30]) );
  DFQD1 \s_out_data_reg[29]  ( .D(N106), .CP(clk), .Q(s_out_data[29]) );
  DFQD1 \s_out_data_reg[28]  ( .D(N105), .CP(clk), .Q(s_out_data[28]) );
  DFQD1 \s_out_data_reg[27]  ( .D(N104), .CP(clk), .Q(s_out_data[27]) );
  DFQD1 \s_out_data_reg[26]  ( .D(N103), .CP(clk), .Q(s_out_data[26]) );
  DFQD1 \s_out_data_reg[25]  ( .D(N102), .CP(clk), .Q(s_out_data[25]) );
  DFQD1 \s_out_data_reg[24]  ( .D(N101), .CP(clk), .Q(s_out_data[24]) );
  DFQD1 \s_out_data_reg[23]  ( .D(N100), .CP(clk), .Q(s_out_data[23]) );
  DFQD1 \s_out_data_reg[22]  ( .D(N99), .CP(clk), .Q(s_out_data[22]) );
  DFQD1 \s_out_data_reg[21]  ( .D(N98), .CP(clk), .Q(s_out_data[21]) );
  DFQD1 \s_out_data_reg[20]  ( .D(N97), .CP(clk), .Q(s_out_data[20]) );
  DFQD1 \s_out_data_reg[19]  ( .D(N96), .CP(clk), .Q(s_out_data[19]) );
  DFQD1 \s_out_data_reg[18]  ( .D(N95), .CP(clk), .Q(s_out_data[18]) );
  DFQD1 \s_out_data_reg[17]  ( .D(N94), .CP(clk), .Q(s_out_data[17]) );
  DFQD1 \s_out_data_reg[16]  ( .D(N93), .CP(clk), .Q(s_out_data[16]) );
  DFQD1 \s_out_data_reg[15]  ( .D(N92), .CP(clk), .Q(s_out_data[15]) );
  DFQD1 \s_out_data_reg[14]  ( .D(N91), .CP(clk), .Q(s_out_data[14]) );
  DFQD1 \s_out_data_reg[13]  ( .D(N90), .CP(clk), .Q(s_out_data[13]) );
  DFQD1 \s_out_data_reg[12]  ( .D(N89), .CP(clk), .Q(s_out_data[12]) );
  DFQD1 \s_out_data_reg[11]  ( .D(N88), .CP(clk), .Q(s_out_data[11]) );
  DFQD1 \s_out_data_reg[10]  ( .D(N87), .CP(clk), .Q(s_out_data[10]) );
  DFQD1 \s_out_data_reg[9]  ( .D(N86), .CP(clk), .Q(s_out_data[9]) );
  DFQD1 \s_out_data_reg[8]  ( .D(N85), .CP(clk), .Q(s_out_data[8]) );
  DFQD1 \s_out_data_reg[7]  ( .D(N84), .CP(clk), .Q(s_out_data[7]) );
  DFQD1 \s_out_data_reg[5]  ( .D(N82), .CP(clk), .Q(s_out_data[5]) );
  DFQD1 \s_out_data_reg[4]  ( .D(N81), .CP(clk), .Q(s_out_data[4]) );
  DFQD1 \s_out_data_reg[3]  ( .D(N80), .CP(clk), .Q(s_out_data[3]) );
  DFQD1 \s_out_data_reg[2]  ( .D(N79), .CP(clk), .Q(s_out_data[2]) );
  DFQD1 \s_out_data_reg[1]  ( .D(N78), .CP(clk), .Q(s_out_data[1]) );
  DFQD1 \s_out_x_reg[0]  ( .D(N111), .CP(clk), .Q(s_out_x[0]) );
  DFQD1 \s_out_y_reg[1]  ( .D(N110), .CP(clk), .Q(s_out_y[1]) );
  DFQD1 \s_out_x_reg[1]  ( .D(N112), .CP(clk), .Q(s_out_x[1]) );
  DFQD1 \s_out_data_reg[0]  ( .D(N77), .CP(clk), .Q(s_out_data[0]) );
  DFQD1 \s_out_y_reg[0]  ( .D(N109), .CP(clk), .Q(s_out_y[0]) );
  DFQD1 s_out_v_reg ( .D(N113), .CP(clk), .Q(s_out_v) );
  DFQD1 \e_out_data_reg[31]  ( .D(N145), .CP(clk), .Q(e_out_data[31]) );
  DFQD1 \e_out_data_reg[30]  ( .D(N144), .CP(clk), .Q(e_out_data[30]) );
  DFQD1 \e_out_data_reg[29]  ( .D(N143), .CP(clk), .Q(e_out_data[29]) );
  DFQD1 \e_out_data_reg[28]  ( .D(N142), .CP(clk), .Q(e_out_data[28]) );
  DFQD1 \e_out_data_reg[27]  ( .D(N141), .CP(clk), .Q(e_out_data[27]) );
  DFQD1 \e_out_data_reg[26]  ( .D(N140), .CP(clk), .Q(e_out_data[26]) );
  DFQD1 \e_out_data_reg[25]  ( .D(N139), .CP(clk), .Q(e_out_data[25]) );
  DFQD1 \e_out_data_reg[24]  ( .D(N138), .CP(clk), .Q(e_out_data[24]) );
  DFQD1 \e_out_data_reg[23]  ( .D(N137), .CP(clk), .Q(e_out_data[23]) );
  DFQD1 \e_out_data_reg[22]  ( .D(N136), .CP(clk), .Q(e_out_data[22]) );
  DFQD1 \e_out_data_reg[21]  ( .D(N135), .CP(clk), .Q(e_out_data[21]) );
  DFQD1 \e_out_data_reg[20]  ( .D(N134), .CP(clk), .Q(e_out_data[20]) );
  DFQD1 \e_out_data_reg[19]  ( .D(N133), .CP(clk), .Q(e_out_data[19]) );
  DFQD1 \e_out_data_reg[18]  ( .D(N132), .CP(clk), .Q(e_out_data[18]) );
  DFQD1 \e_out_data_reg[17]  ( .D(N131), .CP(clk), .Q(e_out_data[17]) );
  DFQD1 \e_out_data_reg[16]  ( .D(N130), .CP(clk), .Q(e_out_data[16]) );
  DFQD1 \e_out_data_reg[15]  ( .D(N129), .CP(clk), .Q(e_out_data[15]) );
  DFQD1 \e_out_data_reg[14]  ( .D(N128), .CP(clk), .Q(e_out_data[14]) );
  DFQD1 \e_out_data_reg[13]  ( .D(N127), .CP(clk), .Q(e_out_data[13]) );
  DFQD1 \e_out_data_reg[12]  ( .D(N126), .CP(clk), .Q(e_out_data[12]) );
  DFQD1 \e_out_data_reg[11]  ( .D(N125), .CP(clk), .Q(e_out_data[11]) );
  DFQD1 \e_out_data_reg[10]  ( .D(N124), .CP(clk), .Q(e_out_data[10]) );
  DFQD1 \e_out_data_reg[9]  ( .D(N123), .CP(clk), .Q(e_out_data[9]) );
  DFQD1 \e_out_data_reg[8]  ( .D(N122), .CP(clk), .Q(e_out_data[8]) );
  DFQD1 \e_out_data_reg[7]  ( .D(N121), .CP(clk), .Q(e_out_data[7]) );
  DFQD1 \e_out_data_reg[6]  ( .D(N120), .CP(clk), .Q(e_out_data[6]) );
  DFQD1 \e_out_data_reg[5]  ( .D(N119), .CP(clk), .Q(e_out_data[5]) );
  DFQD1 \e_out_data_reg[4]  ( .D(N118), .CP(clk), .Q(e_out_data[4]) );
  DFQD1 \e_out_data_reg[3]  ( .D(N117), .CP(clk), .Q(e_out_data[3]) );
  DFQD1 \e_out_data_reg[2]  ( .D(N116), .CP(clk), .Q(e_out_data[2]) );
  DFQD1 \e_out_data_reg[1]  ( .D(N115), .CP(clk), .Q(e_out_data[1]) );
  DFQD1 \e_out_data_reg[0]  ( .D(N114), .CP(clk), .Q(e_out_data[0]) );
  DFQD1 \e_out_y_reg[1]  ( .D(N147), .CP(clk), .Q(e_out_y[1]) );
  DFQD1 \e_out_y_reg[0]  ( .D(N146), .CP(clk), .Q(e_out_y[0]) );
  DFQD1 \e_out_x_reg[1]  ( .D(N149), .CP(clk), .Q(e_out_x[1]) );
  DFQD1 \e_out_x_reg[0]  ( .D(N148), .CP(clk), .Q(e_out_x[0]) );
  DFQD1 e_out_v_reg ( .D(N150), .CP(clk), .Q(e_out_v) );
  DFKCNQD1 \w_reg[19]  ( .CN(n1), .D(w_in_data[19]), .CP(clk), .Q(w[19]) );
  DFKCNQD1 \w_reg[18]  ( .CN(n1), .D(w_in_data[18]), .CP(clk), .Q(w[18]) );
  DFKCNQD1 \w_reg[17]  ( .CN(n1), .D(w_in_data[17]), .CP(clk), .Q(w[17]) );
  DFKCNQD1 \w_reg[16]  ( .CN(n1), .D(w_in_data[16]), .CP(clk), .Q(w[16]) );
  DFKCNQD1 \w_reg[15]  ( .CN(n1), .D(w_in_data[15]), .CP(clk), .Q(w[15]) );
  DFKCNQD1 \w_reg[14]  ( .CN(n1), .D(w_in_data[14]), .CP(clk), .Q(w[14]) );
  DFKCNQD1 \w_reg[13]  ( .CN(n1), .D(w_in_data[13]), .CP(clk), .Q(w[13]) );
  DFKCNQD1 \w_reg[12]  ( .CN(n1), .D(w_in_data[12]), .CP(clk), .Q(w[12]) );
  DFKCNQD1 \w_reg[11]  ( .CN(n1), .D(w_in_data[11]), .CP(clk), .Q(w[11]) );
  DFKCNQD1 \w_reg[10]  ( .CN(n1), .D(w_in_data[10]), .CP(clk), .Q(w[10]) );
  DFKCNQD1 \w_reg[9]  ( .CN(n1), .D(w_in_data[9]), .CP(clk), .Q(w[9]) );
  DFKCNQD1 \w_reg[35]  ( .CN(n1), .D(w_in_x[1]), .CP(clk), .Q(w[35]) );
  DFKCNQD1 \w_reg[34]  ( .CN(n1), .D(w_in_x[0]), .CP(clk), .Q(w[34]) );
  DFKCNQD1 \w_reg[33]  ( .CN(n1), .D(w_in_y[1]), .CP(clk), .Q(w[33]) );
  DFKCNQD1 \w_reg[32]  ( .CN(n1), .D(w_in_y[0]), .CP(clk), .Q(w[32]) );
  DFKCNQD1 \w_reg[31]  ( .CN(n1), .D(w_in_data[31]), .CP(clk), .Q(w[31]) );
  DFKCNQD1 \w_reg[30]  ( .CN(n1), .D(w_in_data[30]), .CP(clk), .Q(w[30]) );
  DFKCNQD1 \w_reg[29]  ( .CN(n1), .D(w_in_data[29]), .CP(clk), .Q(w[29]) );
  DFKCNQD1 \w_reg[28]  ( .CN(n1), .D(w_in_data[28]), .CP(clk), .Q(w[28]) );
  DFKCNQD1 \w_reg[27]  ( .CN(n1), .D(w_in_data[27]), .CP(clk), .Q(w[27]) );
  DFKCNQD1 \w_reg[26]  ( .CN(n1), .D(w_in_data[26]), .CP(clk), .Q(w[26]) );
  DFKCNQD1 \w_reg[25]  ( .CN(n1), .D(w_in_data[25]), .CP(clk), .Q(w[25]) );
  DFKCNQD1 \w_reg[24]  ( .CN(n1), .D(w_in_data[24]), .CP(clk), .Q(w[24]) );
  DFKCNQD1 \w_reg[23]  ( .CN(n1), .D(w_in_data[23]), .CP(clk), .Q(w[23]) );
  DFKCNQD1 \w_reg[22]  ( .CN(n1), .D(w_in_data[22]), .CP(clk), .Q(w[22]) );
  DFKCNQD1 \w_reg[21]  ( .CN(n1), .D(w_in_data[21]), .CP(clk), .Q(w[21]) );
  DFKCNQD1 \w_reg[20]  ( .CN(n1), .D(w_in_data[20]), .CP(clk), .Q(w[20]) );
  DFKCNQD1 \w_reg[8]  ( .CN(n1), .D(w_in_data[8]), .CP(clk), .Q(w[8]) );
  DFKCNQD1 \w_reg[7]  ( .CN(n1), .D(w_in_data[7]), .CP(clk), .Q(w[7]) );
  DFKCNQD1 \w_reg[6]  ( .CN(n1), .D(w_in_data[6]), .CP(clk), .Q(w[6]) );
  DFKCNQD1 \w_reg[5]  ( .CN(n1), .D(w_in_data[5]), .CP(clk), .Q(w[5]) );
  DFKCNQD1 \w_reg[4]  ( .CN(n1), .D(w_in_data[4]), .CP(clk), .Q(w[4]) );
  DFKCNQD1 \w_reg[3]  ( .CN(n1), .D(w_in_data[3]), .CP(clk), .Q(w[3]) );
  DFKCNQD1 \w_reg[2]  ( .CN(n1), .D(w_in_data[2]), .CP(clk), .Q(w[2]) );
  DFKCNQD1 \w_reg[1]  ( .CN(n1), .D(w_in_data[1]), .CP(clk), .Q(w[1]) );
  DFKCNQD1 \w_reg[0]  ( .CN(n1), .D(w_in_data[0]), .CP(clk), .Q(w[0]) );
  DFKCNQD1 \n_reg[36]  ( .CN(n1), .D(n_in_v), .CP(clk), .Q(n[36]) );
  DFKCNQD1 \w_reg[36]  ( .CN(n1), .D(w_in_v), .CP(clk), .Q(w[36]) );
  DFKCNQD2 \n_reg[34]  ( .CN(n1), .D(n_in_x[0]), .CP(clk), .Q(n[34]) );
  DFKCNQD2 \n_reg[33]  ( .CN(n1), .D(n_in_y[1]), .CP(clk), .Q(n[33]) );
  DFKCNQD2 \n_reg[35]  ( .CN(n1), .D(n_in_x[1]), .CP(clk), .Q(n[35]) );
  DFKCNQD2 \n_reg[32]  ( .CN(n1), .D(n_in_y[0]), .CP(clk), .Q(n[32]) );
  DFKCNQD2 \n_reg[6]  ( .CN(n1), .D(n_in_data[6]), .CP(clk), .Q(n[6]) );
  DFKCNQD2 \n_reg[10]  ( .CN(n1), .D(n_in_data[10]), .CP(clk), .Q(n[10]) );
  DFKCNQD2 \n_reg[9]  ( .CN(n1), .D(n_in_data[9]), .CP(clk), .Q(n[9]) );
  DFKCNQD2 \n_reg[7]  ( .CN(n1), .D(n_in_data[7]), .CP(clk), .Q(n[7]) );
  DFKCNQD2 \n_reg[12]  ( .CN(n1), .D(n_in_data[12]), .CP(clk), .Q(n[12]) );
  DFKCNQD2 \n_reg[11]  ( .CN(n1), .D(n_in_data[11]), .CP(clk), .Q(n[11]) );
  DFKCNQD2 \n_reg[8]  ( .CN(n1), .D(n_in_data[8]), .CP(clk), .Q(n[8]) );
  DFKCNQD2 \n_reg[30]  ( .CN(n1), .D(n_in_data[30]), .CP(clk), .Q(n[30]) );
  DFKCNQD2 \n_reg[29]  ( .CN(n1), .D(n_in_data[29]), .CP(clk), .Q(n[29]) );
  DFKCNQD2 \n_reg[28]  ( .CN(n1), .D(n_in_data[28]), .CP(clk), .Q(n[28]) );
  DFKCNQD2 \n_reg[27]  ( .CN(n1), .D(n_in_data[27]), .CP(clk), .Q(n[27]) );
  DFKCNQD2 \n_reg[26]  ( .CN(n1), .D(n_in_data[26]), .CP(clk), .Q(n[26]) );
  DFKCNQD2 \n_reg[25]  ( .CN(n1), .D(n_in_data[25]), .CP(clk), .Q(n[25]) );
  DFKCNQD2 \n_reg[24]  ( .CN(n1), .D(n_in_data[24]), .CP(clk), .Q(n[24]) );
  DFKCNQD2 \n_reg[1]  ( .CN(n1), .D(n_in_data[1]), .CP(clk), .Q(n[1]) );
  DFKCNQD2 \n_reg[3]  ( .CN(n1), .D(n_in_data[3]), .CP(clk), .Q(n[3]) );
  DFKCNQD2 \n_reg[31]  ( .CN(n1), .D(n_in_data[31]), .CP(clk), .Q(n[31]) );
  DFKCNQD2 \n_reg[23]  ( .CN(n1), .D(n_in_data[23]), .CP(clk), .Q(n[23]) );
  DFKCNQD2 \n_reg[22]  ( .CN(n1), .D(n_in_data[22]), .CP(clk), .Q(n[22]) );
  DFKCNQD2 \n_reg[21]  ( .CN(n1), .D(n_in_data[21]), .CP(clk), .Q(n[21]) );
  DFKCNQD2 \n_reg[20]  ( .CN(n1), .D(n_in_data[20]), .CP(clk), .Q(n[20]) );
  DFKCNQD2 \n_reg[19]  ( .CN(n1), .D(n_in_data[19]), .CP(clk), .Q(n[19]) );
  DFKCNQD2 \n_reg[18]  ( .CN(n1), .D(n_in_data[18]), .CP(clk), .Q(n[18]) );
  DFKCNQD2 \n_reg[17]  ( .CN(n1), .D(n_in_data[17]), .CP(clk), .Q(n[17]) );
  DFKCNQD2 \n_reg[16]  ( .CN(n1), .D(n_in_data[16]), .CP(clk), .Q(n[16]) );
  DFKCNQD2 \n_reg[15]  ( .CN(n1), .D(n_in_data[15]), .CP(clk), .Q(n[15]) );
  DFKCNQD2 \n_reg[14]  ( .CN(n1), .D(n_in_data[14]), .CP(clk), .Q(n[14]) );
  DFKCNQD2 \n_reg[13]  ( .CN(n1), .D(n_in_data[13]), .CP(clk), .Q(n[13]) );
  DFKCNQD2 \n_reg[5]  ( .CN(n1), .D(n_in_data[5]), .CP(clk), .Q(n[5]) );
  DFKCNQD2 \n_reg[4]  ( .CN(n1), .D(n_in_data[4]), .CP(clk), .Q(n[4]) );
  DFKCNQD2 \n_reg[2]  ( .CN(n1), .D(n_in_data[2]), .CP(clk), .Q(n[2]) );
  DFKCNQD2 \n_reg[0]  ( .CN(n1), .D(n_in_data[0]), .CP(clk), .Q(n[0]) );
  INVD1 U3 ( .I(rst), .ZN(n1) );
  INR2D1 U5 ( .A1(e[36]), .B1(n19), .ZN(N150) );
  low_swing_rx U6 ( .i(n6), .o(n16) );
  low_swing_rx U7 ( .i(n9), .o(n21) );
  low_swing_rx U8 ( .i(n6), .o(n17) );
  low_swing_rx U9 ( .i(n7), .o(n18) );
  low_swing_rx U10 ( .i(n8), .o(n19) );
  low_swing_rx U11 ( .i(n9), .o(n20) );
  NR2D1 U12 ( .A1(n22), .A2(n23), .ZN(N113) );
  NR2D1 U13 ( .A1(n22), .A2(n24), .ZN(N151) );
  NR4D0 U14 ( .A1(n3), .A2(n4), .A3(e_out_v), .A4(e[36]), .ZN(done) );
  low_swing_rx U15 ( .i(n2), .o(n15) );
  low_swing_rx U16 ( .i(n2), .o(n14) );
  low_swing_rx U17 ( .i(n12), .o(n6) );
  low_swing_rx U18 ( .i(n12), .o(n7) );
  low_swing_rx U19 ( .i(n12), .o(n8) );
  low_swing_rx U20 ( .i(n11), .o(n9) );
  low_swing_rx U21 ( .i(n10), .o(n22) );
  low_swing_rx U22 ( .i(n11), .o(n10) );
  INVD1 U23 ( .I(s[36]), .ZN(n23) );
  INVD1 U24 ( .I(o_v_c), .ZN(n24) );
  INR2D0 U25 ( .A1(s[0]), .B1(n13), .ZN(N77) );
  INR2D0 U26 ( .A1(s[1]), .B1(n14), .ZN(N78) );
  INR2D0 U27 ( .A1(s[2]), .B1(n22), .ZN(N79) );
  INR2D0 U28 ( .A1(s[3]), .B1(n22), .ZN(N80) );
  INR2D0 U29 ( .A1(s[4]), .B1(n21), .ZN(N81) );
  INR2D0 U30 ( .A1(s[5]), .B1(n21), .ZN(N82) );
  INR2D0 U31 ( .A1(s[6]), .B1(n21), .ZN(N83) );
  INR2D0 U32 ( .A1(s[7]), .B1(n21), .ZN(N84) );
  INR2D0 U33 ( .A1(s[8]), .B1(n21), .ZN(N85) );
  INR2D0 U34 ( .A1(s[9]), .B1(n21), .ZN(N86) );
  INR2D0 U35 ( .A1(s[10]), .B1(n21), .ZN(N87) );
  INR2D0 U36 ( .A1(s[11]), .B1(n21), .ZN(N88) );
  INR2D0 U37 ( .A1(s[12]), .B1(n21), .ZN(N89) );
  INR2D0 U38 ( .A1(s[13]), .B1(n21), .ZN(N90) );
  INR2D0 U39 ( .A1(s[14]), .B1(n21), .ZN(N91) );
  INR2D0 U40 ( .A1(s[15]), .B1(n20), .ZN(N92) );
  INR2D0 U41 ( .A1(s[16]), .B1(n20), .ZN(N93) );
  INR2D0 U42 ( .A1(s[17]), .B1(n20), .ZN(N94) );
  INR2D0 U43 ( .A1(s[18]), .B1(n20), .ZN(N95) );
  INR2D0 U44 ( .A1(s[19]), .B1(n20), .ZN(N96) );
  INR2D0 U45 ( .A1(s[20]), .B1(n20), .ZN(N97) );
  INR2D0 U46 ( .A1(s[21]), .B1(n20), .ZN(N98) );
  INR2D0 U47 ( .A1(s[22]), .B1(n18), .ZN(N99) );
  INR2D0 U48 ( .A1(s[23]), .B1(n19), .ZN(N100) );
  INR2D0 U49 ( .A1(s[24]), .B1(n14), .ZN(N101) );
  INR2D0 U50 ( .A1(s[25]), .B1(n16), .ZN(N102) );
  INR2D0 U51 ( .A1(s[26]), .B1(n14), .ZN(N103) );
  INR2D0 U52 ( .A1(s[27]), .B1(n15), .ZN(N104) );
  INR2D0 U53 ( .A1(s[28]), .B1(n16), .ZN(N105) );
  INR2D0 U54 ( .A1(s[29]), .B1(n15), .ZN(N106) );
  INR2D0 U55 ( .A1(s[30]), .B1(n16), .ZN(N107) );
  INR2D0 U56 ( .A1(s[31]), .B1(n15), .ZN(N108) );
  INR2D0 U57 ( .A1(s[33]), .B1(n15), .ZN(N110) );
  INR2D0 U58 ( .A1(s[35]), .B1(n15), .ZN(N112) );
  INR2D0 U59 ( .A1(s[34]), .B1(n15), .ZN(N111) );
  INR2D0 U60 ( .A1(s[32]), .B1(n15), .ZN(N109) );
  INR2D0 U61 ( .A1(e[0]), .B1(n15), .ZN(N114) );
  INR2D0 U62 ( .A1(e[1]), .B1(n15), .ZN(N115) );
  INR2D0 U63 ( .A1(e[2]), .B1(n15), .ZN(N116) );
  INR2D0 U64 ( .A1(e[3]), .B1(n14), .ZN(N117) );
  INR2D0 U65 ( .A1(e[4]), .B1(n15), .ZN(N118) );
  INR2D0 U66 ( .A1(e[5]), .B1(n14), .ZN(N119) );
  INR2D0 U67 ( .A1(e[6]), .B1(n14), .ZN(N120) );
  INR2D0 U68 ( .A1(e[7]), .B1(n14), .ZN(N121) );
  INR2D0 U69 ( .A1(e[8]), .B1(n14), .ZN(N122) );
  INR2D0 U70 ( .A1(e[9]), .B1(n14), .ZN(N123) );
  INR2D0 U71 ( .A1(e[10]), .B1(n14), .ZN(N124) );
  INR2D0 U72 ( .A1(e[11]), .B1(n14), .ZN(N125) );
  INR2D0 U73 ( .A1(e[12]), .B1(n18), .ZN(N126) );
  INR2D0 U74 ( .A1(e[13]), .B1(n18), .ZN(N127) );
  INR2D0 U75 ( .A1(e[14]), .B1(n17), .ZN(N128) );
  INR2D0 U76 ( .A1(e[15]), .B1(n18), .ZN(N129) );
  INR2D0 U77 ( .A1(e[16]), .B1(n17), .ZN(N130) );
  INR2D0 U78 ( .A1(e[17]), .B1(n17), .ZN(N131) );
  INR2D0 U79 ( .A1(e[18]), .B1(n17), .ZN(N132) );
  INR2D0 U80 ( .A1(e[19]), .B1(n17), .ZN(N133) );
  INR2D0 U81 ( .A1(e[20]), .B1(n17), .ZN(N134) );
  INR2D0 U82 ( .A1(e[21]), .B1(n17), .ZN(N135) );
  INR2D0 U83 ( .A1(e[22]), .B1(n17), .ZN(N136) );
  INR2D0 U84 ( .A1(e[23]), .B1(n17), .ZN(N137) );
  INR2D0 U85 ( .A1(e[24]), .B1(n17), .ZN(N138) );
  INR2D0 U86 ( .A1(e[25]), .B1(n16), .ZN(N139) );
  INR2D0 U87 ( .A1(e[26]), .B1(n16), .ZN(N140) );
  INR2D0 U88 ( .A1(e[27]), .B1(n16), .ZN(N141) );
  INR2D0 U89 ( .A1(e[28]), .B1(n16), .ZN(N142) );
  INR2D0 U90 ( .A1(e[29]), .B1(n16), .ZN(N143) );
  INR2D0 U91 ( .A1(e[30]), .B1(n16), .ZN(N144) );
  INR2D0 U92 ( .A1(e[31]), .B1(n16), .ZN(N145) );
  INR2D0 U93 ( .A1(e[35]), .B1(n19), .ZN(N149) );
  INR2D0 U94 ( .A1(e[34]), .B1(n19), .ZN(N148) );
  INR2D0 U95 ( .A1(e[33]), .B1(n16), .ZN(N147) );
  INR2D0 U96 ( .A1(e[32]), .B1(n16), .ZN(N146) );
  IND4D1 U97 ( .A1(o_v), .B1(n23), .B2(n24), .B3(n5), .ZN(n3) );
  NR3D0 U98 ( .A1(s_out_v), .A2(w_in_v), .A3(w[36]), .ZN(n5) );
  low_swing_rx U99 ( .i(n13), .o(n2) );
  low_swing_rx U100 ( .i(rst), .o(n13) );
  low_swing_rx U101 ( .i(rst), .o(n12) );
  low_swing_rx U102 ( .i(rst), .o(n11) );
  TIEL U103 ( .ZN(net3072) );
endmodule


module token_bucket_SIGMA3_RATE20_11 ( clk, rst, consume, token_available );
  input clk, rst, consume;
  output token_available;
  wire   N4, N5, N6, N7, N8, N9, N34, N35, N36, N37, \r62/carry[4] ,
         \r62/carry[3] , \r62/carry[2] , n1, n2, n3, n11, n12, n13, n14, n15,
         n16, n17, n18;
  wire   [4:0] rate_counter;
  wire   [1:0] number_tokens;

  OR2D1 U3 ( .A1(number_tokens[0]), .A2(number_tokens[1]), .Z(token_available)
         );
  CKXOR2D1 U6 ( .A1(n15), .A2(number_tokens[1]), .Z(n17) );
  XNR2D1 U11 ( .A1(number_tokens[0]), .A2(N9), .ZN(n14) );
  DFQD1 \number_tokens_reg[0]  ( .D(n12), .CP(clk), .Q(number_tokens[0]) );
  DFQD1 \number_tokens_reg[1]  ( .D(n13), .CP(clk), .Q(number_tokens[1]) );
  DFQD1 \rate_counter_reg[3]  ( .D(N37), .CP(clk), .Q(rate_counter[3]) );
  DFQD1 \rate_counter_reg[2]  ( .D(N36), .CP(clk), .Q(rate_counter[2]) );
  DFQD1 \rate_counter_reg[1]  ( .D(N35), .CP(clk), .Q(rate_counter[1]) );
  DFQD1 \rate_counter_reg[0]  ( .D(N34), .CP(clk), .Q(rate_counter[0]) );
  DFKCNQD1 \rate_counter_reg[4]  ( .CN(n1), .D(N8), .CP(clk), .Q(
        rate_counter[4]) );
  CKND0 U4 ( .I(rst), .ZN(n1) );
  ND2D1 U5 ( .A1(consume), .A2(n14), .ZN(n15) );
  OAI211D1 U7 ( .A1(consume), .A2(n14), .B(n15), .C(n16), .ZN(n12) );
  INVD1 U8 ( .I(n18), .ZN(n11) );
  INR2D1 U9 ( .A1(N7), .B1(n2), .ZN(N37) );
  INR2D1 U10 ( .A1(N6), .B1(n2), .ZN(N36) );
  INR2D1 U12 ( .A1(N5), .B1(n2), .ZN(N35) );
  INR2D1 U13 ( .A1(N4), .B1(n2), .ZN(N34) );
  OAI221D0 U14 ( .A1(consume), .A2(n18), .B1(n11), .B2(n17), .C(n16), .ZN(n13)
         );
  HA1D0 U15 ( .A(rate_counter[2]), .B(\r62/carry[2] ), .CO(\r62/carry[3] ), 
        .S(N6) );
  HA1D0 U16 ( .A(rate_counter[1]), .B(rate_counter[0]), .CO(\r62/carry[2] ), 
        .S(N5) );
  HA1D0 U17 ( .A(rate_counter[3]), .B(\r62/carry[3] ), .CO(\r62/carry[4] ), 
        .S(N7) );
  AOI21D1 U18 ( .A1(n11), .A2(number_tokens[1]), .B(n2), .ZN(n16) );
  ND2D1 U19 ( .A1(number_tokens[0]), .A2(N9), .ZN(n18) );
  INVD1 U20 ( .I(rate_counter[0]), .ZN(N4) );
  low_swing_rx U21 ( .i(rst), .o(n2) );
  CKXOR2D0 U22 ( .A1(\r62/carry[4] ), .A2(rate_counter[4]), .Z(N8) );
  CKND2D0 U23 ( .A1(N8), .A2(N6), .ZN(n3) );
  NR4D0 U24 ( .A1(n3), .A2(N4), .A3(N7), .A4(N5), .ZN(N9) );
endmodule


module client_SIGMA3_RATE20_VC_W3_X_W2_Y_W2_X1_Y1_D_W32_N_PACKETS128 ( clk, 
        rst, i_ack, i_v, i_vc, i_x, i_y, i_data, i_b, done, o_v, o_x, o_y, 
        o_data );
  output [2:0] i_vc;
  output [1:0] i_x;
  output [1:0] i_y;
  output [31:0] i_data;
  output [2:0] i_b;
  input [1:0] o_x;
  input [1:0] o_y;
  input [31:0] o_data;
  input clk, rst, i_ack, o_v;
  output i_v, done;
  wire   \*Logic0* , i_v, token_avail, n9, n10, n11, n12, n13, n14, n15, n16,
         n17, n18, n19, n20, n21, n22, n23, n24, n25, n26, n27, n28, n29, n30,
         n31, n32, n33, n34, n35, n36, n37, n38, n39, n40, n41, n42, n43, n44,
         n45, n46, n47, n48, n49, n50, n51, n52, n53, n54, n55, n56, n57, n58,
         n59, n60, n61, n62, n1, n2, n3, n4, n5, n6, n7, n8;
  assign done = \*Logic0* ;
  assign i_b[1] = \*Logic0* ;
  assign i_b[2] = \*Logic0* ;
  assign i_b[0] = i_v;

  MOAI22D1 U3 ( .A1(n9), .A2(n8), .B1(i_y[0]), .B2(n10), .ZN(n23) );
  CKXOR2D1 U4 ( .A1(n11), .A2(o_y[0]), .Z(n9) );
  MOAI22D1 U5 ( .A1(n12), .A2(n8), .B1(i_y[1]), .B2(n10), .ZN(n24) );
  CKXOR2D1 U6 ( .A1(o_y[1]), .A2(n13), .Z(n12) );
  MOAI22D1 U10 ( .A1(n16), .A2(n8), .B1(i_x[1]), .B2(n10), .ZN(n26) );
  CKXOR2D1 U11 ( .A1(o_x[1]), .A2(n17), .Z(n16) );
  CKXOR2D1 U17 ( .A1(n7), .A2(o_data[0]), .Z(n18) );
  AN2XD1 U51 ( .A1(o_v), .A2(n14), .Z(n21) );
  AO21D1 U52 ( .A1(n7), .A2(n14), .B(n10), .Z(n62) );
  token_bucket_SIGMA3_RATE20_11 regulator ( .clk(clk), .rst(rst), .consume(n7), 
        .token_available(token_avail) );
  DFQD1 \i_vc_r_reg[2]  ( .D(n29), .CP(clk), .Q(i_vc[2]) );
  DFQD1 \i_vc_r_reg[1]  ( .D(n28), .CP(clk), .Q(i_vc[1]) );
  DFQD1 \i_vc_r_reg[0]  ( .D(n27), .CP(clk), .Q(i_vc[0]) );
  DFQD1 \i_d_r_reg[31]  ( .D(n30), .CP(clk), .Q(i_data[31]) );
  DFQD1 \i_d_r_reg[30]  ( .D(n31), .CP(clk), .Q(i_data[30]) );
  DFQD1 \i_d_r_reg[29]  ( .D(n32), .CP(clk), .Q(i_data[29]) );
  DFQD1 \i_d_r_reg[28]  ( .D(n33), .CP(clk), .Q(i_data[28]) );
  DFQD1 \i_d_r_reg[27]  ( .D(n34), .CP(clk), .Q(i_data[27]) );
  DFQD1 \i_d_r_reg[26]  ( .D(n35), .CP(clk), .Q(i_data[26]) );
  DFQD1 \i_d_r_reg[25]  ( .D(n36), .CP(clk), .Q(i_data[25]) );
  DFQD1 \i_d_r_reg[24]  ( .D(n37), .CP(clk), .Q(i_data[24]) );
  DFQD1 \i_d_r_reg[23]  ( .D(n38), .CP(clk), .Q(i_data[23]) );
  DFQD1 \i_d_r_reg[22]  ( .D(n39), .CP(clk), .Q(i_data[22]) );
  DFQD1 \i_d_r_reg[21]  ( .D(n40), .CP(clk), .Q(i_data[21]) );
  DFQD1 \i_d_r_reg[20]  ( .D(n41), .CP(clk), .Q(i_data[20]) );
  DFQD1 \i_d_r_reg[19]  ( .D(n42), .CP(clk), .Q(i_data[19]) );
  DFQD1 \i_d_r_reg[18]  ( .D(n43), .CP(clk), .Q(i_data[18]) );
  DFQD1 \i_d_r_reg[17]  ( .D(n44), .CP(clk), .Q(i_data[17]) );
  DFQD1 \i_d_r_reg[16]  ( .D(n45), .CP(clk), .Q(i_data[16]) );
  DFQD1 \i_d_r_reg[15]  ( .D(n46), .CP(clk), .Q(i_data[15]) );
  DFQD1 \i_d_r_reg[14]  ( .D(n47), .CP(clk), .Q(i_data[14]) );
  DFQD1 \i_d_r_reg[13]  ( .D(n48), .CP(clk), .Q(i_data[13]) );
  DFQD1 \i_d_r_reg[12]  ( .D(n49), .CP(clk), .Q(i_data[12]) );
  DFQD1 \i_d_r_reg[11]  ( .D(n50), .CP(clk), .Q(i_data[11]) );
  DFQD1 \i_d_r_reg[10]  ( .D(n51), .CP(clk), .Q(i_data[10]) );
  DFQD1 \i_d_r_reg[9]  ( .D(n52), .CP(clk), .Q(i_data[9]) );
  DFQD1 \i_d_r_reg[8]  ( .D(n53), .CP(clk), .Q(i_data[8]) );
  DFQD1 \i_d_r_reg[7]  ( .D(n54), .CP(clk), .Q(i_data[7]) );
  DFQD1 \i_d_r_reg[6]  ( .D(n55), .CP(clk), .Q(i_data[6]) );
  DFQD1 \i_d_r_reg[5]  ( .D(n56), .CP(clk), .Q(i_data[5]) );
  DFQD1 \i_d_r_reg[4]  ( .D(n57), .CP(clk), .Q(i_data[4]) );
  DFQD1 \i_d_r_reg[3]  ( .D(n58), .CP(clk), .Q(i_data[3]) );
  DFQD1 \i_d_r_reg[2]  ( .D(n59), .CP(clk), .Q(i_data[2]) );
  DFQD1 \i_d_r_reg[1]  ( .D(n60), .CP(clk), .Q(i_data[1]) );
  DFQD1 \i_d_r_reg[0]  ( .D(n61), .CP(clk), .Q(i_data[0]) );
  DFQD1 \i_x_r_reg[1]  ( .D(n26), .CP(clk), .Q(i_x[1]) );
  DFQD1 \i_y_r_reg[0]  ( .D(n23), .CP(clk), .Q(i_y[0]) );
  DFQD1 \i_y_r_reg[1]  ( .D(n24), .CP(clk), .Q(i_y[1]) );
  DFQD1 \i_x_r_reg[0]  ( .D(n25), .CP(clk), .Q(i_x[0]) );
  DFQD1 waiting_for_ack_reg ( .D(n62), .CP(clk), .Q(i_v) );
  low_swing_rx U7 ( .i(n21), .o(n1) );
  low_swing_rx U8 ( .i(n21), .o(n2) );
  low_swing_rx U9 ( .i(n21), .o(n3) );
  low_swing_rx U12 ( .i(n20), .o(n6) );
  low_swing_rx U13 ( .i(n20), .o(n5) );
  low_swing_rx U14 ( .i(n20), .o(n4) );
  INVD1 U15 ( .I(n11), .ZN(n7) );
  OAI21D1 U16 ( .A1(n7), .A2(n18), .B(n14), .ZN(n19) );
  INVD1 U18 ( .I(n14), .ZN(n8) );
  INR2D1 U19 ( .A1(n22), .B1(rst), .ZN(n14) );
  IND2D1 U20 ( .A1(i_ack), .B1(i_v), .ZN(n22) );
  AO22D0 U21 ( .A1(i_data[1]), .A2(n6), .B1(o_data[1]), .B2(n1), .Z(n60) );
  AO22D0 U22 ( .A1(i_data[2]), .A2(n6), .B1(o_data[2]), .B2(n1), .Z(n59) );
  AO22D0 U23 ( .A1(i_data[3]), .A2(n6), .B1(o_data[3]), .B2(n1), .Z(n58) );
  AO22D0 U24 ( .A1(i_data[4]), .A2(n6), .B1(o_data[4]), .B2(n1), .Z(n57) );
  AO22D0 U25 ( .A1(i_data[5]), .A2(n6), .B1(o_data[5]), .B2(n1), .Z(n56) );
  AO22D0 U26 ( .A1(i_data[6]), .A2(n6), .B1(o_data[6]), .B2(n1), .Z(n55) );
  AO22D0 U27 ( .A1(i_data[7]), .A2(n6), .B1(o_data[7]), .B2(n1), .Z(n54) );
  AO22D0 U28 ( .A1(i_data[8]), .A2(n5), .B1(o_data[8]), .B2(n1), .Z(n53) );
  AO22D0 U29 ( .A1(i_data[9]), .A2(n5), .B1(o_data[9]), .B2(n1), .Z(n52) );
  AO22D0 U30 ( .A1(i_data[10]), .A2(n5), .B1(o_data[10]), .B2(n1), .Z(n51) );
  AO22D0 U31 ( .A1(i_data[11]), .A2(n5), .B1(o_data[11]), .B2(n1), .Z(n50) );
  AO22D0 U32 ( .A1(i_data[12]), .A2(n5), .B1(o_data[12]), .B2(n1), .Z(n49) );
  AO22D0 U33 ( .A1(i_data[13]), .A2(n5), .B1(o_data[13]), .B2(n2), .Z(n48) );
  AO22D0 U34 ( .A1(i_data[14]), .A2(n5), .B1(o_data[14]), .B2(n2), .Z(n47) );
  AO22D0 U35 ( .A1(i_data[15]), .A2(n5), .B1(o_data[15]), .B2(n2), .Z(n46) );
  AO22D0 U36 ( .A1(i_data[16]), .A2(n5), .B1(o_data[16]), .B2(n2), .Z(n45) );
  AO22D0 U37 ( .A1(i_data[17]), .A2(n5), .B1(o_data[17]), .B2(n2), .Z(n44) );
  AO22D0 U38 ( .A1(i_data[18]), .A2(n5), .B1(o_data[18]), .B2(n2), .Z(n43) );
  AO22D0 U39 ( .A1(i_data[19]), .A2(n5), .B1(o_data[19]), .B2(n2), .Z(n42) );
  AO22D0 U40 ( .A1(i_data[20]), .A2(n4), .B1(o_data[20]), .B2(n2), .Z(n41) );
  AO22D0 U41 ( .A1(i_data[21]), .A2(n4), .B1(o_data[21]), .B2(n2), .Z(n40) );
  AO22D0 U42 ( .A1(i_data[22]), .A2(n4), .B1(o_data[22]), .B2(n2), .Z(n39) );
  AO22D0 U43 ( .A1(i_data[23]), .A2(n4), .B1(o_data[23]), .B2(n2), .Z(n38) );
  AO22D0 U44 ( .A1(i_data[24]), .A2(n4), .B1(o_data[24]), .B2(n2), .Z(n37) );
  AO22D0 U45 ( .A1(i_data[25]), .A2(n4), .B1(o_data[25]), .B2(n2), .Z(n36) );
  AO22D0 U46 ( .A1(i_data[26]), .A2(n4), .B1(o_data[26]), .B2(n3), .Z(n35) );
  AO22D0 U47 ( .A1(i_data[27]), .A2(n4), .B1(o_data[27]), .B2(n3), .Z(n34) );
  AO22D0 U48 ( .A1(i_data[28]), .A2(n4), .B1(o_data[28]), .B2(n3), .Z(n33) );
  AO22D0 U49 ( .A1(i_data[29]), .A2(n4), .B1(o_data[29]), .B2(n3), .Z(n32) );
  AO22D0 U50 ( .A1(i_data[30]), .A2(n4), .B1(o_data[30]), .B2(n3), .Z(n31) );
  AO22D0 U53 ( .A1(i_data[31]), .A2(n4), .B1(o_data[31]), .B2(n3), .Z(n30) );
  AO22D0 U54 ( .A1(o_data[0]), .A2(n1), .B1(i_data[0]), .B2(n6), .Z(n61) );
  NR2D1 U55 ( .A1(rst), .A2(n14), .ZN(n20) );
  ND2D1 U56 ( .A1(token_avail), .A2(n22), .ZN(n11) );
  ND2D1 U57 ( .A1(n7), .A2(o_y[0]), .ZN(n13) );
  IOA21D1 U58 ( .A1(i_vc[1]), .A2(n10), .B(n19), .ZN(n28) );
  IOA21D1 U59 ( .A1(i_vc[2]), .A2(n10), .B(n19), .ZN(n29) );
  AO22D0 U60 ( .A1(n18), .A2(n14), .B1(i_vc[0]), .B2(n10), .Z(n27) );
  AO22D0 U61 ( .A1(i_x[0]), .A2(n10), .B1(n14), .B2(n15), .Z(n25) );
  XOR3D1 U62 ( .A1(o_x[0]), .A2(o_v), .A3(i_ack), .Z(n15) );
  NR2D1 U63 ( .A1(n22), .A2(rst), .ZN(n10) );
  ND2D1 U64 ( .A1(i_ack), .A2(o_v), .ZN(n17) );
  TIEL U65 ( .ZN(\*Logic0* ) );
endmodule


module dor_X_W2_Y_W2_X2_Y1 ( n_x, n_y, n_v, w_x, w_y, w_v, i_x, i_y, i_v, e_v, 
        s_v, o_v, n2s, w2s, w2e, i_ack );
  input [1:0] n_x;
  input [1:0] n_y;
  input [1:0] w_x;
  input [1:0] w_y;
  input [1:0] i_x;
  input [1:0] i_y;
  input n_v, w_v, i_v;
  output e_v, s_v, o_v, n2s, w2s, w2e, i_ack;
  wire   i_v, n6, n7, n8, n9, n10, n11, n12, n13, n1, n2, n5, n14, n15;
  assign i_ack = i_v;

  IIND4D0 U3 ( .A1(n_y[1]), .A2(n_x[0]), .B1(n_y[0]), .B2(n_x[1]), .ZN(n9) );
  INVD1 U4 ( .I(n1), .ZN(w2s) );
  ND2D1 U5 ( .A1(n10), .A2(n11), .ZN(n8) );
  OR2D1 U6 ( .A1(n14), .A2(n13), .Z(n1) );
  OAI21D1 U7 ( .A1(n14), .A2(n2), .B(n6), .ZN(w2e) );
  OAI211D1 U8 ( .A1(n10), .A2(n5), .B(n6), .C(n2), .ZN(e_v) );
  INVD1 U9 ( .I(n2s), .ZN(n2) );
  IND3D1 U10 ( .A1(i_y[1]), .B1(n10), .B2(i_y[0]), .ZN(n11) );
  INR2D1 U11 ( .A1(i_x[1]), .B1(i_x[0]), .ZN(n10) );
  OAI222D0 U12 ( .A1(n7), .A2(n1), .B1(n5), .B2(n8), .C1(n15), .C2(n2), .ZN(
        s_v) );
  INR2D1 U13 ( .A1(w_y[0]), .B1(w_y[1]), .ZN(n7) );
  INVD1 U14 ( .I(n9), .ZN(n15) );
  OAI222D0 U15 ( .A1(n1), .A2(n12), .B1(n5), .B2(n11), .C1(n2), .C2(n9), .ZN(
        o_v) );
  IND2D1 U16 ( .A1(w_y[1]), .B1(w_y[0]), .ZN(n12) );
  IND2D1 U17 ( .A1(w_x[0]), .B1(w_x[1]), .ZN(n13) );
  INVD1 U18 ( .I(w_v), .ZN(n14) );
  ND2D1 U19 ( .A1(w_v), .A2(n13), .ZN(n6) );
  low_swing_rx U20 ( .i(n_v), .o(n2s) );
  INVD1 U21 ( .I(i_v), .ZN(n5) );
endmodule


module torus_switch_X_W2_Y_W2_D_W32_X2_Y1 ( clk, rst, n_in_v, n_in_x, n_in_y, 
        n_in_data, w_in_v, w_in_x, w_in_y, w_in_data, i_v, i_x, i_y, i_data, 
        i_ack, o_v, s_out_v, s_out_x, s_out_y, s_out_data, e_out_v, e_out_x, 
        e_out_y, e_out_data, done );
  input [1:0] n_in_x;
  input [1:0] n_in_y;
  input [31:0] n_in_data;
  input [1:0] w_in_x;
  input [1:0] w_in_y;
  input [31:0] w_in_data;
  input [1:0] i_x;
  input [1:0] i_y;
  input [31:0] i_data;
  output [1:0] s_out_x;
  output [1:0] s_out_y;
  output [31:0] s_out_data;
  output [1:0] e_out_x;
  output [1:0] e_out_y;
  output [31:0] e_out_data;
  input clk, rst, n_in_v, w_in_v, i_v;
  output i_ack, o_v, s_out_v, e_out_v, done;
  wire   o_v_c, n2s, w2s, w2e, N77, N78, N79, N80, N81, N82, N83, N84, N85,
         N86, N87, N88, N89, N90, N91, N92, N93, N94, N95, N96, N97, N98, N99,
         N100, N101, N102, N103, N104, N105, N106, N107, N108, N109, N110,
         N111, N112, N113, N114, N115, N116, N117, N118, N119, N120, N121,
         N122, N123, N124, N125, N126, N127, N128, N129, N130, N131, N132,
         N133, N134, N135, N136, N137, N138, N139, N140, N141, N142, N143,
         N144, N145, N146, N147, N148, N149, N150, N151, net3000, n3, n4, n5,
         n1, n2, n6, n7, n8, n9, n10, n11, n12, n13, n14, n15, n16, n17, n18,
         n19, n20, n21, n22, n23, n24;
  wire   [36:0] n;
  wire   [36:0] w;
  tri   [36:0] e;
  tri   [36:0] s;

  torus_xbar_1b \genblk1[0].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[0]), .p2e(
        net3000), .p2s(net3000), .pi(i_data[0]), .w2e(w2e), .w2s(w2s), .wi(
        w[0]), .eo(e[0]), .so(s[0]) );
  torus_xbar_1b \genblk1[1].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[1]), .p2e(
        net3000), .p2s(net3000), .pi(i_data[1]), .w2e(w2e), .w2s(w2s), .wi(
        w[1]), .eo(e[1]), .so(s[1]) );
  torus_xbar_1b \genblk1[2].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[2]), .p2e(
        net3000), .p2s(net3000), .pi(i_data[2]), .w2e(w2e), .w2s(w2s), .wi(
        w[2]), .eo(e[2]), .so(s[2]) );
  torus_xbar_1b \genblk1[3].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[3]), .p2e(
        net3000), .p2s(net3000), .pi(i_data[3]), .w2e(w2e), .w2s(w2s), .wi(
        w[3]), .eo(e[3]), .so(s[3]) );
  torus_xbar_1b \genblk1[4].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[4]), .p2e(
        net3000), .p2s(net3000), .pi(i_data[4]), .w2e(w2e), .w2s(w2s), .wi(
        w[4]), .eo(e[4]), .so(s[4]) );
  torus_xbar_1b \genblk1[5].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[5]), .p2e(
        net3000), .p2s(net3000), .pi(i_data[5]), .w2e(w2e), .w2s(w2s), .wi(
        w[5]), .eo(e[5]), .so(s[5]) );
  torus_xbar_1b \genblk1[6].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[6]), .p2e(
        net3000), .p2s(net3000), .pi(i_data[6]), .w2e(w2e), .w2s(w2s), .wi(
        w[6]), .eo(e[6]), .so(s[6]) );
  torus_xbar_1b \genblk1[7].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[7]), .p2e(
        net3000), .p2s(net3000), .pi(i_data[7]), .w2e(w2e), .w2s(w2s), .wi(
        w[7]), .eo(e[7]), .so(s[7]) );
  torus_xbar_1b \genblk1[8].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[8]), .p2e(
        net3000), .p2s(net3000), .pi(i_data[8]), .w2e(w2e), .w2s(w2s), .wi(
        w[8]), .eo(e[8]), .so(s[8]) );
  torus_xbar_1b \genblk1[9].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[9]), .p2e(
        net3000), .p2s(net3000), .pi(i_data[9]), .w2e(w2e), .w2s(w2s), .wi(
        w[9]), .eo(e[9]), .so(s[9]) );
  torus_xbar_1b \genblk1[10].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[10]), .p2e(
        net3000), .p2s(net3000), .pi(i_data[10]), .w2e(w2e), .w2s(w2s), .wi(
        w[10]), .eo(e[10]), .so(s[10]) );
  torus_xbar_1b \genblk1[11].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[11]), .p2e(
        net3000), .p2s(net3000), .pi(i_data[11]), .w2e(w2e), .w2s(w2s), .wi(
        w[11]), .eo(e[11]), .so(s[11]) );
  torus_xbar_1b \genblk1[12].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[12]), .p2e(
        net3000), .p2s(net3000), .pi(i_data[12]), .w2e(w2e), .w2s(w2s), .wi(
        w[12]), .eo(e[12]), .so(s[12]) );
  torus_xbar_1b \genblk1[13].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[13]), .p2e(
        net3000), .p2s(net3000), .pi(i_data[13]), .w2e(w2e), .w2s(w2s), .wi(
        w[13]), .eo(e[13]), .so(s[13]) );
  torus_xbar_1b \genblk1[14].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[14]), .p2e(
        net3000), .p2s(net3000), .pi(i_data[14]), .w2e(w2e), .w2s(w2s), .wi(
        w[14]), .eo(e[14]), .so(s[14]) );
  torus_xbar_1b \genblk1[15].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[15]), .p2e(
        net3000), .p2s(net3000), .pi(i_data[15]), .w2e(w2e), .w2s(w2s), .wi(
        w[15]), .eo(e[15]), .so(s[15]) );
  torus_xbar_1b \genblk1[16].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[16]), .p2e(
        net3000), .p2s(net3000), .pi(i_data[16]), .w2e(w2e), .w2s(w2s), .wi(
        w[16]), .eo(e[16]), .so(s[16]) );
  torus_xbar_1b \genblk1[17].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[17]), .p2e(
        net3000), .p2s(net3000), .pi(i_data[17]), .w2e(w2e), .w2s(w2s), .wi(
        w[17]), .eo(e[17]), .so(s[17]) );
  torus_xbar_1b \genblk1[18].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[18]), .p2e(
        net3000), .p2s(net3000), .pi(i_data[18]), .w2e(w2e), .w2s(w2s), .wi(
        w[18]), .eo(e[18]), .so(s[18]) );
  torus_xbar_1b \genblk1[19].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[19]), .p2e(
        net3000), .p2s(net3000), .pi(i_data[19]), .w2e(w2e), .w2s(w2s), .wi(
        w[19]), .eo(e[19]), .so(s[19]) );
  torus_xbar_1b \genblk1[20].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[20]), .p2e(
        net3000), .p2s(net3000), .pi(i_data[20]), .w2e(w2e), .w2s(w2s), .wi(
        w[20]), .eo(e[20]), .so(s[20]) );
  torus_xbar_1b \genblk1[21].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[21]), .p2e(
        net3000), .p2s(net3000), .pi(i_data[21]), .w2e(w2e), .w2s(w2s), .wi(
        w[21]), .eo(e[21]), .so(s[21]) );
  torus_xbar_1b \genblk1[22].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[22]), .p2e(
        net3000), .p2s(net3000), .pi(i_data[22]), .w2e(w2e), .w2s(w2s), .wi(
        w[22]), .eo(e[22]), .so(s[22]) );
  torus_xbar_1b \genblk1[23].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[23]), .p2e(
        net3000), .p2s(net3000), .pi(i_data[23]), .w2e(w2e), .w2s(w2s), .wi(
        w[23]), .eo(e[23]), .so(s[23]) );
  torus_xbar_1b \genblk1[24].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[24]), .p2e(
        net3000), .p2s(net3000), .pi(i_data[24]), .w2e(w2e), .w2s(w2s), .wi(
        w[24]), .eo(e[24]), .so(s[24]) );
  torus_xbar_1b \genblk1[25].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[25]), .p2e(
        net3000), .p2s(net3000), .pi(i_data[25]), .w2e(w2e), .w2s(w2s), .wi(
        w[25]), .eo(e[25]), .so(s[25]) );
  torus_xbar_1b \genblk1[26].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[26]), .p2e(
        net3000), .p2s(net3000), .pi(i_data[26]), .w2e(w2e), .w2s(w2s), .wi(
        w[26]), .eo(e[26]), .so(s[26]) );
  torus_xbar_1b \genblk1[27].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[27]), .p2e(
        net3000), .p2s(net3000), .pi(i_data[27]), .w2e(w2e), .w2s(w2s), .wi(
        w[27]), .eo(e[27]), .so(s[27]) );
  torus_xbar_1b \genblk1[28].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[28]), .p2e(
        net3000), .p2s(net3000), .pi(i_data[28]), .w2e(w2e), .w2s(w2s), .wi(
        w[28]), .eo(e[28]), .so(s[28]) );
  torus_xbar_1b \genblk1[29].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[29]), .p2e(
        net3000), .p2s(net3000), .pi(i_data[29]), .w2e(w2e), .w2s(w2s), .wi(
        w[29]), .eo(e[29]), .so(s[29]) );
  torus_xbar_1b \genblk1[30].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[30]), .p2e(
        net3000), .p2s(net3000), .pi(i_data[30]), .w2e(w2e), .w2s(w2s), .wi(
        w[30]), .eo(e[30]), .so(s[30]) );
  torus_xbar_1b \genblk1[31].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[31]), .p2e(
        net3000), .p2s(net3000), .pi(i_data[31]), .w2e(w2e), .w2s(w2s), .wi(
        w[31]), .eo(e[31]), .so(s[31]) );
  torus_xbar_1b \genblk1[32].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[32]), .p2e(
        net3000), .p2s(net3000), .pi(i_y[0]), .w2e(w2e), .w2s(w2s), .wi(w[32]), 
        .eo(e[32]), .so(s[32]) );
  torus_xbar_1b \genblk1[33].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[33]), .p2e(
        net3000), .p2s(net3000), .pi(i_y[1]), .w2e(w2e), .w2s(w2s), .wi(w[33]), 
        .eo(e[33]), .so(s[33]) );
  torus_xbar_1b \genblk1[34].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[34]), .p2e(
        net3000), .p2s(net3000), .pi(i_x[0]), .w2e(w2e), .w2s(w2s), .wi(w[34]), 
        .eo(e[34]), .so(s[34]) );
  torus_xbar_1b \genblk1[35].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[35]), .p2e(
        net3000), .p2s(net3000), .pi(i_x[1]), .w2e(w2e), .w2s(w2s), .wi(w[35]), 
        .eo(e[35]), .so(s[35]) );
  OR3D1 U4 ( .A1(n_in_v), .A2(n[36]), .A3(i_v), .Z(n4) );
  dor_X_W2_Y_W2_X2_Y1 u_dor ( .n_x(n[35:34]), .n_y(n[33:32]), .n_v(n[36]), 
        .w_x(w[35:34]), .w_y(w[33:32]), .w_v(w[36]), .i_x(i_x), .i_y(i_y), 
        .i_v(i_v), .e_v(e[36]), .s_v(s[36]), .o_v(o_v_c), .n2s(n2s), .w2s(w2s), 
        .w2e(w2e), .i_ack(i_ack) );
  DFQD1 o_v_reg ( .D(N151), .CP(clk), .Q(o_v) );
  DFQD1 \s_out_data_reg[6]  ( .D(N83), .CP(clk), .Q(s_out_data[6]) );
  DFQD1 \s_out_data_reg[31]  ( .D(N108), .CP(clk), .Q(s_out_data[31]) );
  DFQD1 \s_out_data_reg[30]  ( .D(N107), .CP(clk), .Q(s_out_data[30]) );
  DFQD1 \s_out_data_reg[29]  ( .D(N106), .CP(clk), .Q(s_out_data[29]) );
  DFQD1 \s_out_data_reg[28]  ( .D(N105), .CP(clk), .Q(s_out_data[28]) );
  DFQD1 \s_out_data_reg[27]  ( .D(N104), .CP(clk), .Q(s_out_data[27]) );
  DFQD1 \s_out_data_reg[26]  ( .D(N103), .CP(clk), .Q(s_out_data[26]) );
  DFQD1 \s_out_data_reg[25]  ( .D(N102), .CP(clk), .Q(s_out_data[25]) );
  DFQD1 \s_out_data_reg[24]  ( .D(N101), .CP(clk), .Q(s_out_data[24]) );
  DFQD1 \s_out_data_reg[23]  ( .D(N100), .CP(clk), .Q(s_out_data[23]) );
  DFQD1 \s_out_data_reg[22]  ( .D(N99), .CP(clk), .Q(s_out_data[22]) );
  DFQD1 \s_out_data_reg[21]  ( .D(N98), .CP(clk), .Q(s_out_data[21]) );
  DFQD1 \s_out_data_reg[20]  ( .D(N97), .CP(clk), .Q(s_out_data[20]) );
  DFQD1 \s_out_data_reg[19]  ( .D(N96), .CP(clk), .Q(s_out_data[19]) );
  DFQD1 \s_out_data_reg[18]  ( .D(N95), .CP(clk), .Q(s_out_data[18]) );
  DFQD1 \s_out_data_reg[17]  ( .D(N94), .CP(clk), .Q(s_out_data[17]) );
  DFQD1 \s_out_data_reg[16]  ( .D(N93), .CP(clk), .Q(s_out_data[16]) );
  DFQD1 \s_out_data_reg[15]  ( .D(N92), .CP(clk), .Q(s_out_data[15]) );
  DFQD1 \s_out_data_reg[14]  ( .D(N91), .CP(clk), .Q(s_out_data[14]) );
  DFQD1 \s_out_data_reg[13]  ( .D(N90), .CP(clk), .Q(s_out_data[13]) );
  DFQD1 \s_out_data_reg[12]  ( .D(N89), .CP(clk), .Q(s_out_data[12]) );
  DFQD1 \s_out_data_reg[11]  ( .D(N88), .CP(clk), .Q(s_out_data[11]) );
  DFQD1 \s_out_data_reg[10]  ( .D(N87), .CP(clk), .Q(s_out_data[10]) );
  DFQD1 \s_out_data_reg[9]  ( .D(N86), .CP(clk), .Q(s_out_data[9]) );
  DFQD1 \s_out_data_reg[8]  ( .D(N85), .CP(clk), .Q(s_out_data[8]) );
  DFQD1 \s_out_data_reg[7]  ( .D(N84), .CP(clk), .Q(s_out_data[7]) );
  DFQD1 \s_out_data_reg[5]  ( .D(N82), .CP(clk), .Q(s_out_data[5]) );
  DFQD1 \s_out_data_reg[4]  ( .D(N81), .CP(clk), .Q(s_out_data[4]) );
  DFQD1 \s_out_data_reg[3]  ( .D(N80), .CP(clk), .Q(s_out_data[3]) );
  DFQD1 \s_out_data_reg[2]  ( .D(N79), .CP(clk), .Q(s_out_data[2]) );
  DFQD1 \s_out_data_reg[1]  ( .D(N78), .CP(clk), .Q(s_out_data[1]) );
  DFQD1 \s_out_x_reg[0]  ( .D(N111), .CP(clk), .Q(s_out_x[0]) );
  DFQD1 \s_out_y_reg[1]  ( .D(N110), .CP(clk), .Q(s_out_y[1]) );
  DFQD1 \s_out_x_reg[1]  ( .D(N112), .CP(clk), .Q(s_out_x[1]) );
  DFQD1 \s_out_data_reg[0]  ( .D(N77), .CP(clk), .Q(s_out_data[0]) );
  DFQD1 \s_out_y_reg[0]  ( .D(N109), .CP(clk), .Q(s_out_y[0]) );
  DFQD1 s_out_v_reg ( .D(N113), .CP(clk), .Q(s_out_v) );
  DFQD1 \e_out_data_reg[31]  ( .D(N145), .CP(clk), .Q(e_out_data[31]) );
  DFQD1 \e_out_data_reg[30]  ( .D(N144), .CP(clk), .Q(e_out_data[30]) );
  DFQD1 \e_out_data_reg[29]  ( .D(N143), .CP(clk), .Q(e_out_data[29]) );
  DFQD1 \e_out_data_reg[28]  ( .D(N142), .CP(clk), .Q(e_out_data[28]) );
  DFQD1 \e_out_data_reg[27]  ( .D(N141), .CP(clk), .Q(e_out_data[27]) );
  DFQD1 \e_out_data_reg[26]  ( .D(N140), .CP(clk), .Q(e_out_data[26]) );
  DFQD1 \e_out_data_reg[25]  ( .D(N139), .CP(clk), .Q(e_out_data[25]) );
  DFQD1 \e_out_data_reg[24]  ( .D(N138), .CP(clk), .Q(e_out_data[24]) );
  DFQD1 \e_out_data_reg[23]  ( .D(N137), .CP(clk), .Q(e_out_data[23]) );
  DFQD1 \e_out_data_reg[22]  ( .D(N136), .CP(clk), .Q(e_out_data[22]) );
  DFQD1 \e_out_data_reg[21]  ( .D(N135), .CP(clk), .Q(e_out_data[21]) );
  DFQD1 \e_out_data_reg[20]  ( .D(N134), .CP(clk), .Q(e_out_data[20]) );
  DFQD1 \e_out_data_reg[19]  ( .D(N133), .CP(clk), .Q(e_out_data[19]) );
  DFQD1 \e_out_data_reg[18]  ( .D(N132), .CP(clk), .Q(e_out_data[18]) );
  DFQD1 \e_out_data_reg[17]  ( .D(N131), .CP(clk), .Q(e_out_data[17]) );
  DFQD1 \e_out_data_reg[16]  ( .D(N130), .CP(clk), .Q(e_out_data[16]) );
  DFQD1 \e_out_data_reg[15]  ( .D(N129), .CP(clk), .Q(e_out_data[15]) );
  DFQD1 \e_out_data_reg[14]  ( .D(N128), .CP(clk), .Q(e_out_data[14]) );
  DFQD1 \e_out_data_reg[13]  ( .D(N127), .CP(clk), .Q(e_out_data[13]) );
  DFQD1 \e_out_data_reg[12]  ( .D(N126), .CP(clk), .Q(e_out_data[12]) );
  DFQD1 \e_out_data_reg[11]  ( .D(N125), .CP(clk), .Q(e_out_data[11]) );
  DFQD1 \e_out_data_reg[10]  ( .D(N124), .CP(clk), .Q(e_out_data[10]) );
  DFQD1 \e_out_data_reg[9]  ( .D(N123), .CP(clk), .Q(e_out_data[9]) );
  DFQD1 \e_out_data_reg[8]  ( .D(N122), .CP(clk), .Q(e_out_data[8]) );
  DFQD1 \e_out_data_reg[7]  ( .D(N121), .CP(clk), .Q(e_out_data[7]) );
  DFQD1 \e_out_data_reg[6]  ( .D(N120), .CP(clk), .Q(e_out_data[6]) );
  DFQD1 \e_out_data_reg[5]  ( .D(N119), .CP(clk), .Q(e_out_data[5]) );
  DFQD1 \e_out_data_reg[4]  ( .D(N118), .CP(clk), .Q(e_out_data[4]) );
  DFQD1 \e_out_data_reg[3]  ( .D(N117), .CP(clk), .Q(e_out_data[3]) );
  DFQD1 \e_out_data_reg[2]  ( .D(N116), .CP(clk), .Q(e_out_data[2]) );
  DFQD1 \e_out_data_reg[1]  ( .D(N115), .CP(clk), .Q(e_out_data[1]) );
  DFQD1 \e_out_data_reg[0]  ( .D(N114), .CP(clk), .Q(e_out_data[0]) );
  DFQD1 \e_out_y_reg[1]  ( .D(N147), .CP(clk), .Q(e_out_y[1]) );
  DFQD1 \e_out_y_reg[0]  ( .D(N146), .CP(clk), .Q(e_out_y[0]) );
  DFQD1 \e_out_x_reg[1]  ( .D(N149), .CP(clk), .Q(e_out_x[1]) );
  DFQD1 \e_out_x_reg[0]  ( .D(N148), .CP(clk), .Q(e_out_x[0]) );
  DFQD1 e_out_v_reg ( .D(N150), .CP(clk), .Q(e_out_v) );
  DFKCNQD1 \w_reg[19]  ( .CN(n1), .D(w_in_data[19]), .CP(clk), .Q(w[19]) );
  DFKCNQD1 \w_reg[18]  ( .CN(n1), .D(w_in_data[18]), .CP(clk), .Q(w[18]) );
  DFKCNQD1 \w_reg[17]  ( .CN(n1), .D(w_in_data[17]), .CP(clk), .Q(w[17]) );
  DFKCNQD1 \w_reg[16]  ( .CN(n1), .D(w_in_data[16]), .CP(clk), .Q(w[16]) );
  DFKCNQD1 \w_reg[15]  ( .CN(n1), .D(w_in_data[15]), .CP(clk), .Q(w[15]) );
  DFKCNQD1 \w_reg[14]  ( .CN(n1), .D(w_in_data[14]), .CP(clk), .Q(w[14]) );
  DFKCNQD1 \w_reg[13]  ( .CN(n1), .D(w_in_data[13]), .CP(clk), .Q(w[13]) );
  DFKCNQD1 \w_reg[12]  ( .CN(n1), .D(w_in_data[12]), .CP(clk), .Q(w[12]) );
  DFKCNQD1 \w_reg[11]  ( .CN(n1), .D(w_in_data[11]), .CP(clk), .Q(w[11]) );
  DFKCNQD1 \w_reg[10]  ( .CN(n1), .D(w_in_data[10]), .CP(clk), .Q(w[10]) );
  DFKCNQD1 \w_reg[9]  ( .CN(n1), .D(w_in_data[9]), .CP(clk), .Q(w[9]) );
  DFKCNQD1 \w_reg[35]  ( .CN(n1), .D(w_in_x[1]), .CP(clk), .Q(w[35]) );
  DFKCNQD1 \w_reg[34]  ( .CN(n1), .D(w_in_x[0]), .CP(clk), .Q(w[34]) );
  DFKCNQD1 \w_reg[33]  ( .CN(n1), .D(w_in_y[1]), .CP(clk), .Q(w[33]) );
  DFKCNQD1 \w_reg[32]  ( .CN(n1), .D(w_in_y[0]), .CP(clk), .Q(w[32]) );
  DFKCNQD1 \w_reg[31]  ( .CN(n1), .D(w_in_data[31]), .CP(clk), .Q(w[31]) );
  DFKCNQD1 \w_reg[30]  ( .CN(n1), .D(w_in_data[30]), .CP(clk), .Q(w[30]) );
  DFKCNQD1 \w_reg[29]  ( .CN(n1), .D(w_in_data[29]), .CP(clk), .Q(w[29]) );
  DFKCNQD1 \w_reg[28]  ( .CN(n1), .D(w_in_data[28]), .CP(clk), .Q(w[28]) );
  DFKCNQD1 \w_reg[27]  ( .CN(n1), .D(w_in_data[27]), .CP(clk), .Q(w[27]) );
  DFKCNQD1 \w_reg[26]  ( .CN(n1), .D(w_in_data[26]), .CP(clk), .Q(w[26]) );
  DFKCNQD1 \w_reg[25]  ( .CN(n1), .D(w_in_data[25]), .CP(clk), .Q(w[25]) );
  DFKCNQD1 \w_reg[24]  ( .CN(n1), .D(w_in_data[24]), .CP(clk), .Q(w[24]) );
  DFKCNQD1 \w_reg[23]  ( .CN(n1), .D(w_in_data[23]), .CP(clk), .Q(w[23]) );
  DFKCNQD1 \w_reg[22]  ( .CN(n1), .D(w_in_data[22]), .CP(clk), .Q(w[22]) );
  DFKCNQD1 \w_reg[21]  ( .CN(n1), .D(w_in_data[21]), .CP(clk), .Q(w[21]) );
  DFKCNQD1 \w_reg[20]  ( .CN(n1), .D(w_in_data[20]), .CP(clk), .Q(w[20]) );
  DFKCNQD1 \w_reg[8]  ( .CN(n1), .D(w_in_data[8]), .CP(clk), .Q(w[8]) );
  DFKCNQD1 \w_reg[7]  ( .CN(n1), .D(w_in_data[7]), .CP(clk), .Q(w[7]) );
  DFKCNQD1 \w_reg[6]  ( .CN(n1), .D(w_in_data[6]), .CP(clk), .Q(w[6]) );
  DFKCNQD1 \w_reg[5]  ( .CN(n1), .D(w_in_data[5]), .CP(clk), .Q(w[5]) );
  DFKCNQD1 \w_reg[4]  ( .CN(n1), .D(w_in_data[4]), .CP(clk), .Q(w[4]) );
  DFKCNQD1 \w_reg[3]  ( .CN(n1), .D(w_in_data[3]), .CP(clk), .Q(w[3]) );
  DFKCNQD1 \w_reg[2]  ( .CN(n1), .D(w_in_data[2]), .CP(clk), .Q(w[2]) );
  DFKCNQD1 \w_reg[1]  ( .CN(n1), .D(w_in_data[1]), .CP(clk), .Q(w[1]) );
  DFKCNQD1 \w_reg[0]  ( .CN(n1), .D(w_in_data[0]), .CP(clk), .Q(w[0]) );
  DFKCNQD1 \n_reg[16]  ( .CN(n1), .D(n_in_data[16]), .CP(clk), .Q(n[16]) );
  DFKCNQD1 \n_reg[15]  ( .CN(n1), .D(n_in_data[15]), .CP(clk), .Q(n[15]) );
  DFKCNQD1 \n_reg[14]  ( .CN(n1), .D(n_in_data[14]), .CP(clk), .Q(n[14]) );
  DFKCNQD1 \n_reg[13]  ( .CN(n1), .D(n_in_data[13]), .CP(clk), .Q(n[13]) );
  DFKCNQD1 \n_reg[5]  ( .CN(n1), .D(n_in_data[5]), .CP(clk), .Q(n[5]) );
  DFKCNQD1 \n_reg[4]  ( .CN(n1), .D(n_in_data[4]), .CP(clk), .Q(n[4]) );
  DFKCNQD1 \n_reg[2]  ( .CN(n1), .D(n_in_data[2]), .CP(clk), .Q(n[2]) );
  DFKCNQD1 \n_reg[36]  ( .CN(n1), .D(n_in_v), .CP(clk), .Q(n[36]) );
  DFKCNQD1 \w_reg[36]  ( .CN(n1), .D(w_in_v), .CP(clk), .Q(w[36]) );
  DFKCNQD1 \n_reg[0]  ( .CN(n1), .D(n_in_data[0]), .CP(clk), .Q(n[0]) );
  DFKCNQD2 \n_reg[35]  ( .CN(n1), .D(n_in_x[1]), .CP(clk), .Q(n[35]) );
  DFKCNQD2 \n_reg[33]  ( .CN(n1), .D(n_in_y[1]), .CP(clk), .Q(n[33]) );
  DFKCNQD2 \n_reg[34]  ( .CN(n1), .D(n_in_x[0]), .CP(clk), .Q(n[34]) );
  DFKCNQD2 \n_reg[32]  ( .CN(n1), .D(n_in_y[0]), .CP(clk), .Q(n[32]) );
  DFKCNQD2 \n_reg[6]  ( .CN(n1), .D(n_in_data[6]), .CP(clk), .Q(n[6]) );
  DFKCNQD2 \n_reg[10]  ( .CN(n1), .D(n_in_data[10]), .CP(clk), .Q(n[10]) );
  DFKCNQD2 \n_reg[9]  ( .CN(n1), .D(n_in_data[9]), .CP(clk), .Q(n[9]) );
  DFKCNQD2 \n_reg[7]  ( .CN(n1), .D(n_in_data[7]), .CP(clk), .Q(n[7]) );
  DFKCNQD2 \n_reg[12]  ( .CN(n1), .D(n_in_data[12]), .CP(clk), .Q(n[12]) );
  DFKCNQD2 \n_reg[11]  ( .CN(n1), .D(n_in_data[11]), .CP(clk), .Q(n[11]) );
  DFKCNQD2 \n_reg[8]  ( .CN(n1), .D(n_in_data[8]), .CP(clk), .Q(n[8]) );
  DFKCNQD2 \n_reg[30]  ( .CN(n1), .D(n_in_data[30]), .CP(clk), .Q(n[30]) );
  DFKCNQD2 \n_reg[29]  ( .CN(n1), .D(n_in_data[29]), .CP(clk), .Q(n[29]) );
  DFKCNQD2 \n_reg[28]  ( .CN(n1), .D(n_in_data[28]), .CP(clk), .Q(n[28]) );
  DFKCNQD2 \n_reg[27]  ( .CN(n1), .D(n_in_data[27]), .CP(clk), .Q(n[27]) );
  DFKCNQD2 \n_reg[26]  ( .CN(n1), .D(n_in_data[26]), .CP(clk), .Q(n[26]) );
  DFKCNQD2 \n_reg[25]  ( .CN(n1), .D(n_in_data[25]), .CP(clk), .Q(n[25]) );
  DFKCNQD2 \n_reg[24]  ( .CN(n1), .D(n_in_data[24]), .CP(clk), .Q(n[24]) );
  DFKCNQD2 \n_reg[1]  ( .CN(n1), .D(n_in_data[1]), .CP(clk), .Q(n[1]) );
  DFKCNQD2 \n_reg[3]  ( .CN(n1), .D(n_in_data[3]), .CP(clk), .Q(n[3]) );
  DFKCNQD2 \n_reg[31]  ( .CN(n1), .D(n_in_data[31]), .CP(clk), .Q(n[31]) );
  DFKCNQD2 \n_reg[23]  ( .CN(n1), .D(n_in_data[23]), .CP(clk), .Q(n[23]) );
  DFKCNQD2 \n_reg[22]  ( .CN(n1), .D(n_in_data[22]), .CP(clk), .Q(n[22]) );
  DFKCNQD2 \n_reg[21]  ( .CN(n1), .D(n_in_data[21]), .CP(clk), .Q(n[21]) );
  DFKCNQD2 \n_reg[20]  ( .CN(n1), .D(n_in_data[20]), .CP(clk), .Q(n[20]) );
  DFKCNQD2 \n_reg[19]  ( .CN(n1), .D(n_in_data[19]), .CP(clk), .Q(n[19]) );
  DFKCNQD2 \n_reg[18]  ( .CN(n1), .D(n_in_data[18]), .CP(clk), .Q(n[18]) );
  DFKCNQD2 \n_reg[17]  ( .CN(n1), .D(n_in_data[17]), .CP(clk), .Q(n[17]) );
  INVD1 U3 ( .I(rst), .ZN(n1) );
  INR2D1 U5 ( .A1(e[36]), .B1(n19), .ZN(N150) );
  low_swing_rx U6 ( .i(n6), .o(n16) );
  low_swing_rx U7 ( .i(n9), .o(n21) );
  low_swing_rx U8 ( .i(n6), .o(n17) );
  low_swing_rx U9 ( .i(n7), .o(n18) );
  low_swing_rx U10 ( .i(n8), .o(n19) );
  low_swing_rx U11 ( .i(n9), .o(n20) );
  NR2D1 U12 ( .A1(n22), .A2(n23), .ZN(N113) );
  NR2D1 U13 ( .A1(n22), .A2(n24), .ZN(N151) );
  NR4D0 U14 ( .A1(n3), .A2(n4), .A3(e_out_v), .A4(e[36]), .ZN(done) );
  low_swing_rx U15 ( .i(n2), .o(n15) );
  low_swing_rx U16 ( .i(n2), .o(n14) );
  low_swing_rx U17 ( .i(n12), .o(n6) );
  low_swing_rx U18 ( .i(n12), .o(n7) );
  low_swing_rx U19 ( .i(n12), .o(n8) );
  low_swing_rx U20 ( .i(n11), .o(n9) );
  low_swing_rx U21 ( .i(n10), .o(n22) );
  low_swing_rx U22 ( .i(n11), .o(n10) );
  INVD1 U23 ( .I(s[36]), .ZN(n23) );
  INVD1 U24 ( .I(o_v_c), .ZN(n24) );
  INR2D0 U25 ( .A1(s[0]), .B1(n13), .ZN(N77) );
  INR2D0 U26 ( .A1(s[1]), .B1(n14), .ZN(N78) );
  INR2D0 U27 ( .A1(s[2]), .B1(n22), .ZN(N79) );
  INR2D0 U28 ( .A1(s[3]), .B1(n22), .ZN(N80) );
  INR2D0 U29 ( .A1(s[4]), .B1(n21), .ZN(N81) );
  INR2D0 U30 ( .A1(s[5]), .B1(n21), .ZN(N82) );
  INR2D0 U31 ( .A1(s[6]), .B1(n21), .ZN(N83) );
  INR2D0 U32 ( .A1(s[7]), .B1(n21), .ZN(N84) );
  INR2D0 U33 ( .A1(s[8]), .B1(n21), .ZN(N85) );
  INR2D0 U34 ( .A1(s[9]), .B1(n21), .ZN(N86) );
  INR2D0 U35 ( .A1(s[10]), .B1(n21), .ZN(N87) );
  INR2D0 U36 ( .A1(s[11]), .B1(n21), .ZN(N88) );
  INR2D0 U37 ( .A1(s[12]), .B1(n21), .ZN(N89) );
  INR2D0 U38 ( .A1(s[13]), .B1(n21), .ZN(N90) );
  INR2D0 U39 ( .A1(s[14]), .B1(n21), .ZN(N91) );
  INR2D0 U40 ( .A1(s[15]), .B1(n20), .ZN(N92) );
  INR2D0 U41 ( .A1(s[16]), .B1(n20), .ZN(N93) );
  INR2D0 U42 ( .A1(s[17]), .B1(n20), .ZN(N94) );
  INR2D0 U43 ( .A1(s[18]), .B1(n20), .ZN(N95) );
  INR2D0 U44 ( .A1(s[19]), .B1(n20), .ZN(N96) );
  INR2D0 U45 ( .A1(s[20]), .B1(n20), .ZN(N97) );
  INR2D0 U46 ( .A1(s[21]), .B1(n20), .ZN(N98) );
  INR2D0 U47 ( .A1(s[22]), .B1(n18), .ZN(N99) );
  INR2D0 U48 ( .A1(s[23]), .B1(n19), .ZN(N100) );
  INR2D0 U49 ( .A1(s[24]), .B1(n14), .ZN(N101) );
  INR2D0 U50 ( .A1(s[25]), .B1(n16), .ZN(N102) );
  INR2D0 U51 ( .A1(s[26]), .B1(n14), .ZN(N103) );
  INR2D0 U52 ( .A1(s[27]), .B1(n15), .ZN(N104) );
  INR2D0 U53 ( .A1(s[28]), .B1(n16), .ZN(N105) );
  INR2D0 U54 ( .A1(s[29]), .B1(n15), .ZN(N106) );
  INR2D0 U55 ( .A1(s[30]), .B1(n16), .ZN(N107) );
  INR2D0 U56 ( .A1(s[31]), .B1(n15), .ZN(N108) );
  INR2D0 U57 ( .A1(s[33]), .B1(n15), .ZN(N110) );
  INR2D0 U58 ( .A1(s[34]), .B1(n15), .ZN(N111) );
  INR2D0 U59 ( .A1(s[35]), .B1(n15), .ZN(N112) );
  INR2D0 U60 ( .A1(s[32]), .B1(n15), .ZN(N109) );
  INR2D0 U61 ( .A1(e[0]), .B1(n15), .ZN(N114) );
  INR2D0 U62 ( .A1(e[1]), .B1(n15), .ZN(N115) );
  INR2D0 U63 ( .A1(e[2]), .B1(n15), .ZN(N116) );
  INR2D0 U64 ( .A1(e[3]), .B1(n14), .ZN(N117) );
  INR2D0 U65 ( .A1(e[4]), .B1(n15), .ZN(N118) );
  INR2D0 U66 ( .A1(e[5]), .B1(n14), .ZN(N119) );
  INR2D0 U67 ( .A1(e[6]), .B1(n14), .ZN(N120) );
  INR2D0 U68 ( .A1(e[7]), .B1(n14), .ZN(N121) );
  INR2D0 U69 ( .A1(e[8]), .B1(n14), .ZN(N122) );
  INR2D0 U70 ( .A1(e[9]), .B1(n14), .ZN(N123) );
  INR2D0 U71 ( .A1(e[10]), .B1(n14), .ZN(N124) );
  INR2D0 U72 ( .A1(e[11]), .B1(n14), .ZN(N125) );
  INR2D0 U73 ( .A1(e[12]), .B1(n18), .ZN(N126) );
  INR2D0 U74 ( .A1(e[13]), .B1(n18), .ZN(N127) );
  INR2D0 U75 ( .A1(e[14]), .B1(n17), .ZN(N128) );
  INR2D0 U76 ( .A1(e[15]), .B1(n18), .ZN(N129) );
  INR2D0 U77 ( .A1(e[16]), .B1(n17), .ZN(N130) );
  INR2D0 U78 ( .A1(e[17]), .B1(n17), .ZN(N131) );
  INR2D0 U79 ( .A1(e[18]), .B1(n17), .ZN(N132) );
  INR2D0 U80 ( .A1(e[19]), .B1(n17), .ZN(N133) );
  INR2D0 U81 ( .A1(e[20]), .B1(n17), .ZN(N134) );
  INR2D0 U82 ( .A1(e[21]), .B1(n17), .ZN(N135) );
  INR2D0 U83 ( .A1(e[22]), .B1(n17), .ZN(N136) );
  INR2D0 U84 ( .A1(e[23]), .B1(n17), .ZN(N137) );
  INR2D0 U85 ( .A1(e[24]), .B1(n17), .ZN(N138) );
  INR2D0 U86 ( .A1(e[25]), .B1(n16), .ZN(N139) );
  INR2D0 U87 ( .A1(e[26]), .B1(n16), .ZN(N140) );
  INR2D0 U88 ( .A1(e[27]), .B1(n16), .ZN(N141) );
  INR2D0 U89 ( .A1(e[28]), .B1(n16), .ZN(N142) );
  INR2D0 U90 ( .A1(e[29]), .B1(n16), .ZN(N143) );
  INR2D0 U91 ( .A1(e[30]), .B1(n16), .ZN(N144) );
  INR2D0 U92 ( .A1(e[31]), .B1(n16), .ZN(N145) );
  INR2D0 U93 ( .A1(e[34]), .B1(n19), .ZN(N148) );
  INR2D0 U94 ( .A1(e[35]), .B1(n19), .ZN(N149) );
  INR2D0 U95 ( .A1(e[33]), .B1(n16), .ZN(N147) );
  INR2D0 U96 ( .A1(e[32]), .B1(n16), .ZN(N146) );
  IND4D1 U97 ( .A1(o_v), .B1(n23), .B2(n24), .B3(n5), .ZN(n3) );
  NR3D0 U98 ( .A1(s_out_v), .A2(w_in_v), .A3(w[36]), .ZN(n5) );
  low_swing_rx U99 ( .i(n13), .o(n2) );
  low_swing_rx U100 ( .i(rst), .o(n13) );
  low_swing_rx U101 ( .i(rst), .o(n12) );
  low_swing_rx U102 ( .i(rst), .o(n11) );
  TIEL U103 ( .ZN(net3000) );
endmodule


module token_bucket_SIGMA3_RATE20_10 ( clk, rst, consume, token_available );
  input clk, rst, consume;
  output token_available;
  wire   N4, N5, N6, N7, N8, N9, N34, N35, N36, N37, \r62/carry[4] ,
         \r62/carry[3] , \r62/carry[2] , n1, n2, n3, n11, n12, n13, n14, n15,
         n16, n17, n18;
  wire   [4:0] rate_counter;
  wire   [1:0] number_tokens;

  OR2D1 U3 ( .A1(number_tokens[0]), .A2(number_tokens[1]), .Z(token_available)
         );
  CKXOR2D1 U6 ( .A1(n15), .A2(number_tokens[1]), .Z(n17) );
  XNR2D1 U11 ( .A1(number_tokens[0]), .A2(N9), .ZN(n14) );
  DFQD1 \number_tokens_reg[0]  ( .D(n12), .CP(clk), .Q(number_tokens[0]) );
  DFQD1 \number_tokens_reg[1]  ( .D(n13), .CP(clk), .Q(number_tokens[1]) );
  DFQD1 \rate_counter_reg[3]  ( .D(N37), .CP(clk), .Q(rate_counter[3]) );
  DFQD1 \rate_counter_reg[2]  ( .D(N36), .CP(clk), .Q(rate_counter[2]) );
  DFQD1 \rate_counter_reg[1]  ( .D(N35), .CP(clk), .Q(rate_counter[1]) );
  DFQD1 \rate_counter_reg[0]  ( .D(N34), .CP(clk), .Q(rate_counter[0]) );
  DFKCNQD1 \rate_counter_reg[4]  ( .CN(n1), .D(N8), .CP(clk), .Q(
        rate_counter[4]) );
  CKND0 U4 ( .I(rst), .ZN(n1) );
  ND2D1 U5 ( .A1(consume), .A2(n14), .ZN(n15) );
  OAI211D1 U7 ( .A1(consume), .A2(n14), .B(n15), .C(n16), .ZN(n12) );
  INVD1 U8 ( .I(n18), .ZN(n11) );
  INR2D1 U9 ( .A1(N7), .B1(n2), .ZN(N37) );
  INR2D1 U10 ( .A1(N6), .B1(n2), .ZN(N36) );
  INR2D1 U12 ( .A1(N5), .B1(n2), .ZN(N35) );
  INR2D1 U13 ( .A1(N4), .B1(n2), .ZN(N34) );
  OAI221D0 U14 ( .A1(consume), .A2(n18), .B1(n11), .B2(n17), .C(n16), .ZN(n13)
         );
  HA1D0 U15 ( .A(rate_counter[2]), .B(\r62/carry[2] ), .CO(\r62/carry[3] ), 
        .S(N6) );
  HA1D0 U16 ( .A(rate_counter[1]), .B(rate_counter[0]), .CO(\r62/carry[2] ), 
        .S(N5) );
  HA1D0 U17 ( .A(rate_counter[3]), .B(\r62/carry[3] ), .CO(\r62/carry[4] ), 
        .S(N7) );
  AOI21D1 U18 ( .A1(n11), .A2(number_tokens[1]), .B(n2), .ZN(n16) );
  ND2D1 U19 ( .A1(number_tokens[0]), .A2(N9), .ZN(n18) );
  INVD1 U20 ( .I(rate_counter[0]), .ZN(N4) );
  low_swing_rx U21 ( .i(rst), .o(n2) );
  CKXOR2D0 U22 ( .A1(\r62/carry[4] ), .A2(rate_counter[4]), .Z(N8) );
  CKND2D0 U23 ( .A1(N8), .A2(N6), .ZN(n3) );
  NR4D0 U24 ( .A1(n3), .A2(N4), .A3(N7), .A4(N5), .ZN(N9) );
endmodule


module client_SIGMA3_RATE20_VC_W3_X_W2_Y_W2_X2_Y1_D_W32_N_PACKETS128 ( clk, 
        rst, i_ack, i_v, i_vc, i_x, i_y, i_data, i_b, done, o_v, o_x, o_y, 
        o_data );
  output [2:0] i_vc;
  output [1:0] i_x;
  output [1:0] i_y;
  output [31:0] i_data;
  output [2:0] i_b;
  input [1:0] o_x;
  input [1:0] o_y;
  input [31:0] o_data;
  input clk, rst, i_ack, o_v;
  output i_v, done;
  wire   \*Logic0* , i_v, token_avail, n9, n10, n11, n12, n13, n14, n15, n16,
         n17, n18, n19, n20, n21, n22, n23, n24, n25, n26, n27, n28, n29, n30,
         n31, n32, n33, n34, n35, n36, n37, n38, n39, n40, n41, n42, n43, n44,
         n45, n46, n47, n48, n49, n50, n51, n52, n53, n54, n55, n56, n57, n58,
         n59, n60, n61, n62, n1, n2, n3, n4, n5, n6, n7, n8;
  assign done = \*Logic0* ;
  assign i_b[1] = \*Logic0* ;
  assign i_b[2] = \*Logic0* ;
  assign i_b[0] = i_v;

  MOAI22D1 U3 ( .A1(n9), .A2(n8), .B1(i_y[0]), .B2(n10), .ZN(n23) );
  CKXOR2D1 U4 ( .A1(n11), .A2(o_y[0]), .Z(n9) );
  MOAI22D1 U5 ( .A1(n12), .A2(n8), .B1(i_y[1]), .B2(n10), .ZN(n24) );
  CKXOR2D1 U6 ( .A1(o_y[1]), .A2(n13), .Z(n12) );
  MOAI22D1 U10 ( .A1(n16), .A2(n8), .B1(i_x[1]), .B2(n10), .ZN(n26) );
  CKXOR2D1 U11 ( .A1(o_x[1]), .A2(n17), .Z(n16) );
  CKXOR2D1 U17 ( .A1(n7), .A2(o_data[0]), .Z(n18) );
  AN2XD1 U51 ( .A1(o_v), .A2(n14), .Z(n21) );
  AO21D1 U52 ( .A1(n7), .A2(n14), .B(n10), .Z(n62) );
  token_bucket_SIGMA3_RATE20_10 regulator ( .clk(clk), .rst(rst), .consume(n7), 
        .token_available(token_avail) );
  DFQD1 \i_vc_r_reg[2]  ( .D(n29), .CP(clk), .Q(i_vc[2]) );
  DFQD1 \i_vc_r_reg[1]  ( .D(n28), .CP(clk), .Q(i_vc[1]) );
  DFQD1 \i_vc_r_reg[0]  ( .D(n27), .CP(clk), .Q(i_vc[0]) );
  DFQD1 \i_d_r_reg[31]  ( .D(n30), .CP(clk), .Q(i_data[31]) );
  DFQD1 \i_d_r_reg[30]  ( .D(n31), .CP(clk), .Q(i_data[30]) );
  DFQD1 \i_d_r_reg[29]  ( .D(n32), .CP(clk), .Q(i_data[29]) );
  DFQD1 \i_d_r_reg[28]  ( .D(n33), .CP(clk), .Q(i_data[28]) );
  DFQD1 \i_d_r_reg[27]  ( .D(n34), .CP(clk), .Q(i_data[27]) );
  DFQD1 \i_d_r_reg[26]  ( .D(n35), .CP(clk), .Q(i_data[26]) );
  DFQD1 \i_d_r_reg[25]  ( .D(n36), .CP(clk), .Q(i_data[25]) );
  DFQD1 \i_d_r_reg[24]  ( .D(n37), .CP(clk), .Q(i_data[24]) );
  DFQD1 \i_d_r_reg[23]  ( .D(n38), .CP(clk), .Q(i_data[23]) );
  DFQD1 \i_d_r_reg[22]  ( .D(n39), .CP(clk), .Q(i_data[22]) );
  DFQD1 \i_d_r_reg[21]  ( .D(n40), .CP(clk), .Q(i_data[21]) );
  DFQD1 \i_d_r_reg[20]  ( .D(n41), .CP(clk), .Q(i_data[20]) );
  DFQD1 \i_d_r_reg[19]  ( .D(n42), .CP(clk), .Q(i_data[19]) );
  DFQD1 \i_d_r_reg[18]  ( .D(n43), .CP(clk), .Q(i_data[18]) );
  DFQD1 \i_d_r_reg[17]  ( .D(n44), .CP(clk), .Q(i_data[17]) );
  DFQD1 \i_d_r_reg[16]  ( .D(n45), .CP(clk), .Q(i_data[16]) );
  DFQD1 \i_d_r_reg[15]  ( .D(n46), .CP(clk), .Q(i_data[15]) );
  DFQD1 \i_d_r_reg[14]  ( .D(n47), .CP(clk), .Q(i_data[14]) );
  DFQD1 \i_d_r_reg[13]  ( .D(n48), .CP(clk), .Q(i_data[13]) );
  DFQD1 \i_d_r_reg[12]  ( .D(n49), .CP(clk), .Q(i_data[12]) );
  DFQD1 \i_d_r_reg[11]  ( .D(n50), .CP(clk), .Q(i_data[11]) );
  DFQD1 \i_d_r_reg[10]  ( .D(n51), .CP(clk), .Q(i_data[10]) );
  DFQD1 \i_d_r_reg[9]  ( .D(n52), .CP(clk), .Q(i_data[9]) );
  DFQD1 \i_d_r_reg[8]  ( .D(n53), .CP(clk), .Q(i_data[8]) );
  DFQD1 \i_d_r_reg[7]  ( .D(n54), .CP(clk), .Q(i_data[7]) );
  DFQD1 \i_d_r_reg[6]  ( .D(n55), .CP(clk), .Q(i_data[6]) );
  DFQD1 \i_d_r_reg[5]  ( .D(n56), .CP(clk), .Q(i_data[5]) );
  DFQD1 \i_d_r_reg[4]  ( .D(n57), .CP(clk), .Q(i_data[4]) );
  DFQD1 \i_d_r_reg[3]  ( .D(n58), .CP(clk), .Q(i_data[3]) );
  DFQD1 \i_d_r_reg[2]  ( .D(n59), .CP(clk), .Q(i_data[2]) );
  DFQD1 \i_d_r_reg[1]  ( .D(n60), .CP(clk), .Q(i_data[1]) );
  DFQD1 \i_d_r_reg[0]  ( .D(n61), .CP(clk), .Q(i_data[0]) );
  DFQD1 \i_x_r_reg[0]  ( .D(n25), .CP(clk), .Q(i_x[0]) );
  DFQD1 \i_y_r_reg[0]  ( .D(n23), .CP(clk), .Q(i_y[0]) );
  DFQD1 \i_y_r_reg[1]  ( .D(n24), .CP(clk), .Q(i_y[1]) );
  DFQD1 \i_x_r_reg[1]  ( .D(n26), .CP(clk), .Q(i_x[1]) );
  DFQD1 waiting_for_ack_reg ( .D(n62), .CP(clk), .Q(i_v) );
  low_swing_rx U7 ( .i(n21), .o(n1) );
  low_swing_rx U8 ( .i(n21), .o(n2) );
  low_swing_rx U9 ( .i(n21), .o(n3) );
  low_swing_rx U12 ( .i(n20), .o(n6) );
  low_swing_rx U13 ( .i(n20), .o(n5) );
  low_swing_rx U14 ( .i(n20), .o(n4) );
  INVD1 U15 ( .I(n11), .ZN(n7) );
  OAI21D1 U16 ( .A1(n7), .A2(n18), .B(n14), .ZN(n19) );
  INVD1 U18 ( .I(n14), .ZN(n8) );
  INR2D1 U19 ( .A1(n22), .B1(rst), .ZN(n14) );
  IND2D1 U20 ( .A1(i_ack), .B1(i_v), .ZN(n22) );
  AO22D0 U21 ( .A1(i_data[1]), .A2(n6), .B1(o_data[1]), .B2(n1), .Z(n60) );
  AO22D0 U22 ( .A1(i_data[2]), .A2(n6), .B1(o_data[2]), .B2(n1), .Z(n59) );
  AO22D0 U23 ( .A1(i_data[3]), .A2(n6), .B1(o_data[3]), .B2(n1), .Z(n58) );
  AO22D0 U24 ( .A1(i_data[4]), .A2(n6), .B1(o_data[4]), .B2(n1), .Z(n57) );
  AO22D0 U25 ( .A1(i_data[5]), .A2(n6), .B1(o_data[5]), .B2(n1), .Z(n56) );
  AO22D0 U26 ( .A1(i_data[6]), .A2(n6), .B1(o_data[6]), .B2(n1), .Z(n55) );
  AO22D0 U27 ( .A1(i_data[7]), .A2(n6), .B1(o_data[7]), .B2(n1), .Z(n54) );
  AO22D0 U28 ( .A1(i_data[8]), .A2(n5), .B1(o_data[8]), .B2(n1), .Z(n53) );
  AO22D0 U29 ( .A1(i_data[9]), .A2(n5), .B1(o_data[9]), .B2(n1), .Z(n52) );
  AO22D0 U30 ( .A1(i_data[10]), .A2(n5), .B1(o_data[10]), .B2(n1), .Z(n51) );
  AO22D0 U31 ( .A1(i_data[11]), .A2(n5), .B1(o_data[11]), .B2(n1), .Z(n50) );
  AO22D0 U32 ( .A1(i_data[12]), .A2(n5), .B1(o_data[12]), .B2(n1), .Z(n49) );
  AO22D0 U33 ( .A1(i_data[13]), .A2(n5), .B1(o_data[13]), .B2(n2), .Z(n48) );
  AO22D0 U34 ( .A1(i_data[14]), .A2(n5), .B1(o_data[14]), .B2(n2), .Z(n47) );
  AO22D0 U35 ( .A1(i_data[15]), .A2(n5), .B1(o_data[15]), .B2(n2), .Z(n46) );
  AO22D0 U36 ( .A1(i_data[16]), .A2(n5), .B1(o_data[16]), .B2(n2), .Z(n45) );
  AO22D0 U37 ( .A1(i_data[17]), .A2(n5), .B1(o_data[17]), .B2(n2), .Z(n44) );
  AO22D0 U38 ( .A1(i_data[18]), .A2(n5), .B1(o_data[18]), .B2(n2), .Z(n43) );
  AO22D0 U39 ( .A1(i_data[19]), .A2(n5), .B1(o_data[19]), .B2(n2), .Z(n42) );
  AO22D0 U40 ( .A1(i_data[20]), .A2(n4), .B1(o_data[20]), .B2(n2), .Z(n41) );
  AO22D0 U41 ( .A1(i_data[21]), .A2(n4), .B1(o_data[21]), .B2(n2), .Z(n40) );
  AO22D0 U42 ( .A1(i_data[22]), .A2(n4), .B1(o_data[22]), .B2(n2), .Z(n39) );
  AO22D0 U43 ( .A1(i_data[23]), .A2(n4), .B1(o_data[23]), .B2(n2), .Z(n38) );
  AO22D0 U44 ( .A1(i_data[24]), .A2(n4), .B1(o_data[24]), .B2(n2), .Z(n37) );
  AO22D0 U45 ( .A1(i_data[25]), .A2(n4), .B1(o_data[25]), .B2(n2), .Z(n36) );
  AO22D0 U46 ( .A1(i_data[26]), .A2(n4), .B1(o_data[26]), .B2(n3), .Z(n35) );
  AO22D0 U47 ( .A1(i_data[27]), .A2(n4), .B1(o_data[27]), .B2(n3), .Z(n34) );
  AO22D0 U48 ( .A1(i_data[28]), .A2(n4), .B1(o_data[28]), .B2(n3), .Z(n33) );
  AO22D0 U49 ( .A1(i_data[29]), .A2(n4), .B1(o_data[29]), .B2(n3), .Z(n32) );
  AO22D0 U50 ( .A1(i_data[30]), .A2(n4), .B1(o_data[30]), .B2(n3), .Z(n31) );
  AO22D0 U53 ( .A1(i_data[31]), .A2(n4), .B1(o_data[31]), .B2(n3), .Z(n30) );
  AO22D0 U54 ( .A1(o_data[0]), .A2(n1), .B1(i_data[0]), .B2(n6), .Z(n61) );
  NR2D1 U55 ( .A1(rst), .A2(n14), .ZN(n20) );
  ND2D1 U56 ( .A1(token_avail), .A2(n22), .ZN(n11) );
  ND2D1 U57 ( .A1(n7), .A2(o_y[0]), .ZN(n13) );
  IOA21D1 U58 ( .A1(i_vc[1]), .A2(n10), .B(n19), .ZN(n28) );
  IOA21D1 U59 ( .A1(i_vc[2]), .A2(n10), .B(n19), .ZN(n29) );
  AO22D0 U60 ( .A1(n18), .A2(n14), .B1(i_vc[0]), .B2(n10), .Z(n27) );
  AO22D0 U61 ( .A1(i_x[0]), .A2(n10), .B1(n14), .B2(n15), .Z(n25) );
  XOR3D1 U62 ( .A1(o_x[0]), .A2(o_v), .A3(i_ack), .Z(n15) );
  NR2D1 U63 ( .A1(n22), .A2(rst), .ZN(n10) );
  ND2D1 U64 ( .A1(i_ack), .A2(o_v), .ZN(n17) );
  TIEL U65 ( .ZN(\*Logic0* ) );
endmodule


module dor_X_W2_Y_W2_X3_Y1 ( n_x, n_y, n_v, w_x, w_y, w_v, i_x, i_y, i_v, e_v, 
        s_v, o_v, n2s, w2s, w2e, i_ack );
  input [1:0] n_x;
  input [1:0] n_y;
  input [1:0] w_x;
  input [1:0] w_y;
  input [1:0] i_x;
  input [1:0] i_y;
  input n_v, w_v, i_v;
  output e_v, s_v, o_v, n2s, w2s, w2e, i_ack;
  wire   i_v, n6, n7, n8, n9, n10, n11, n12, n13, n1, n2, n5, n14, n15;
  assign i_ack = i_v;

  AN2XD1 U15 ( .A1(i_x[1]), .A2(i_x[0]), .Z(n10) );
  IND4D0 U3 ( .A1(n_y[1]), .B1(n_x[0]), .B2(n_y[0]), .B3(n_x[1]), .ZN(n9) );
  INVD1 U4 ( .I(n1), .ZN(w2s) );
  ND2D1 U5 ( .A1(n10), .A2(n11), .ZN(n8) );
  OR2D1 U6 ( .A1(n14), .A2(n13), .Z(n1) );
  OAI211D1 U7 ( .A1(n10), .A2(n5), .B(n6), .C(n2), .ZN(e_v) );
  INVD1 U8 ( .I(n2s), .ZN(n2) );
  OAI21D1 U9 ( .A1(n14), .A2(n2), .B(n6), .ZN(w2e) );
  IND3D1 U10 ( .A1(i_y[1]), .B1(n10), .B2(i_y[0]), .ZN(n11) );
  OAI222D0 U11 ( .A1(n7), .A2(n1), .B1(n5), .B2(n8), .C1(n15), .C2(n2), .ZN(
        s_v) );
  INR2D1 U12 ( .A1(w_y[0]), .B1(w_y[1]), .ZN(n7) );
  INVD1 U13 ( .I(n9), .ZN(n15) );
  OAI222D0 U14 ( .A1(n1), .A2(n12), .B1(n5), .B2(n11), .C1(n2), .C2(n9), .ZN(
        o_v) );
  IND2D1 U16 ( .A1(w_y[1]), .B1(w_y[0]), .ZN(n12) );
  ND2D1 U17 ( .A1(w_x[1]), .A2(w_x[0]), .ZN(n13) );
  INVD1 U18 ( .I(w_v), .ZN(n14) );
  ND2D1 U19 ( .A1(w_v), .A2(n13), .ZN(n6) );
  low_swing_rx U20 ( .i(n_v), .o(n2s) );
  INVD1 U21 ( .I(i_v), .ZN(n5) );
endmodule


module torus_switch_X_W2_Y_W2_D_W32_X3_Y1 ( clk, rst, n_in_v, n_in_x, n_in_y, 
        n_in_data, w_in_v, w_in_x, w_in_y, w_in_data, i_v, i_x, i_y, i_data, 
        i_ack, o_v, s_out_v, s_out_x, s_out_y, s_out_data, e_out_v, e_out_x, 
        e_out_y, e_out_data, done );
  input [1:0] n_in_x;
  input [1:0] n_in_y;
  input [31:0] n_in_data;
  input [1:0] w_in_x;
  input [1:0] w_in_y;
  input [31:0] w_in_data;
  input [1:0] i_x;
  input [1:0] i_y;
  input [31:0] i_data;
  output [1:0] s_out_x;
  output [1:0] s_out_y;
  output [31:0] s_out_data;
  output [1:0] e_out_x;
  output [1:0] e_out_y;
  output [31:0] e_out_data;
  input clk, rst, n_in_v, w_in_v, i_v;
  output i_ack, o_v, s_out_v, e_out_v, done;
  wire   o_v_c, n2s, w2s, w2e, N77, N78, N79, N80, N81, N82, N83, N84, N85,
         N86, N87, N88, N89, N90, N91, N92, N93, N94, N95, N96, N97, N98, N99,
         N100, N101, N102, N103, N104, N105, N106, N107, N108, N109, N110,
         N111, N112, N113, N150, N151, net2928, n3, n4, n5, n1, n2, n6, n7, n8,
         n9, n10, n11, n12, n13, n14, n15, n16, n17, n18, n19, n20, n21, n22,
         n23;
  wire   [36:0] n;
  wire   [36:0] w;
  tri   [36:0] e;
  tri   [36:0] s;

  torus_xbar_1b \genblk1[0].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[0]), .p2e(
        net2928), .p2s(net2928), .pi(i_data[0]), .w2e(w2e), .w2s(w2s), .wi(
        w[0]), .eo(e[0]), .so(s[0]) );
  torus_xbar_1b \genblk1[1].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[1]), .p2e(
        net2928), .p2s(net2928), .pi(i_data[1]), .w2e(w2e), .w2s(w2s), .wi(
        w[1]), .eo(e[1]), .so(s[1]) );
  torus_xbar_1b \genblk1[2].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[2]), .p2e(
        net2928), .p2s(net2928), .pi(i_data[2]), .w2e(w2e), .w2s(w2s), .wi(
        w[2]), .eo(e[2]), .so(s[2]) );
  torus_xbar_1b \genblk1[3].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[3]), .p2e(
        net2928), .p2s(net2928), .pi(i_data[3]), .w2e(w2e), .w2s(w2s), .wi(
        w[3]), .eo(e[3]), .so(s[3]) );
  torus_xbar_1b \genblk1[4].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[4]), .p2e(
        net2928), .p2s(net2928), .pi(i_data[4]), .w2e(w2e), .w2s(w2s), .wi(
        w[4]), .eo(e[4]), .so(s[4]) );
  torus_xbar_1b \genblk1[5].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[5]), .p2e(
        net2928), .p2s(net2928), .pi(i_data[5]), .w2e(w2e), .w2s(w2s), .wi(
        w[5]), .eo(e[5]), .so(s[5]) );
  torus_xbar_1b \genblk1[6].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[6]), .p2e(
        net2928), .p2s(net2928), .pi(i_data[6]), .w2e(w2e), .w2s(w2s), .wi(
        w[6]), .eo(e[6]), .so(s[6]) );
  torus_xbar_1b \genblk1[7].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[7]), .p2e(
        net2928), .p2s(net2928), .pi(i_data[7]), .w2e(w2e), .w2s(w2s), .wi(
        w[7]), .eo(e[7]), .so(s[7]) );
  torus_xbar_1b \genblk1[8].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[8]), .p2e(
        net2928), .p2s(net2928), .pi(i_data[8]), .w2e(w2e), .w2s(w2s), .wi(
        w[8]), .eo(e[8]), .so(s[8]) );
  torus_xbar_1b \genblk1[9].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[9]), .p2e(
        net2928), .p2s(net2928), .pi(i_data[9]), .w2e(w2e), .w2s(w2s), .wi(
        w[9]), .eo(e[9]), .so(s[9]) );
  torus_xbar_1b \genblk1[10].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[10]), .p2e(
        net2928), .p2s(net2928), .pi(i_data[10]), .w2e(w2e), .w2s(w2s), .wi(
        w[10]), .eo(e[10]), .so(s[10]) );
  torus_xbar_1b \genblk1[11].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[11]), .p2e(
        net2928), .p2s(net2928), .pi(i_data[11]), .w2e(w2e), .w2s(w2s), .wi(
        w[11]), .eo(e[11]), .so(s[11]) );
  torus_xbar_1b \genblk1[12].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[12]), .p2e(
        net2928), .p2s(net2928), .pi(i_data[12]), .w2e(w2e), .w2s(w2s), .wi(
        w[12]), .eo(e[12]), .so(s[12]) );
  torus_xbar_1b \genblk1[13].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[13]), .p2e(
        net2928), .p2s(net2928), .pi(i_data[13]), .w2e(w2e), .w2s(w2s), .wi(
        w[13]), .eo(e[13]), .so(s[13]) );
  torus_xbar_1b \genblk1[14].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[14]), .p2e(
        net2928), .p2s(net2928), .pi(i_data[14]), .w2e(w2e), .w2s(w2s), .wi(
        w[14]), .eo(e[14]), .so(s[14]) );
  torus_xbar_1b \genblk1[15].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[15]), .p2e(
        net2928), .p2s(net2928), .pi(i_data[15]), .w2e(w2e), .w2s(w2s), .wi(
        w[15]), .eo(e[15]), .so(s[15]) );
  torus_xbar_1b \genblk1[16].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[16]), .p2e(
        net2928), .p2s(net2928), .pi(i_data[16]), .w2e(w2e), .w2s(w2s), .wi(
        w[16]), .eo(e[16]), .so(s[16]) );
  torus_xbar_1b \genblk1[17].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[17]), .p2e(
        net2928), .p2s(net2928), .pi(i_data[17]), .w2e(w2e), .w2s(w2s), .wi(
        w[17]), .eo(e[17]), .so(s[17]) );
  torus_xbar_1b \genblk1[18].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[18]), .p2e(
        net2928), .p2s(net2928), .pi(i_data[18]), .w2e(w2e), .w2s(w2s), .wi(
        w[18]), .eo(e[18]), .so(s[18]) );
  torus_xbar_1b \genblk1[19].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[19]), .p2e(
        net2928), .p2s(net2928), .pi(i_data[19]), .w2e(w2e), .w2s(w2s), .wi(
        w[19]), .eo(e[19]), .so(s[19]) );
  torus_xbar_1b \genblk1[20].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[20]), .p2e(
        net2928), .p2s(net2928), .pi(i_data[20]), .w2e(w2e), .w2s(w2s), .wi(
        w[20]), .eo(e[20]), .so(s[20]) );
  torus_xbar_1b \genblk1[21].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[21]), .p2e(
        net2928), .p2s(net2928), .pi(i_data[21]), .w2e(w2e), .w2s(w2s), .wi(
        w[21]), .eo(e[21]), .so(s[21]) );
  torus_xbar_1b \genblk1[22].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[22]), .p2e(
        net2928), .p2s(net2928), .pi(i_data[22]), .w2e(w2e), .w2s(w2s), .wi(
        w[22]), .eo(e[22]), .so(s[22]) );
  torus_xbar_1b \genblk1[23].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[23]), .p2e(
        net2928), .p2s(net2928), .pi(i_data[23]), .w2e(w2e), .w2s(w2s), .wi(
        w[23]), .eo(e[23]), .so(s[23]) );
  torus_xbar_1b \genblk1[24].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[24]), .p2e(
        net2928), .p2s(net2928), .pi(i_data[24]), .w2e(w2e), .w2s(w2s), .wi(
        w[24]), .eo(e[24]), .so(s[24]) );
  torus_xbar_1b \genblk1[25].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[25]), .p2e(
        net2928), .p2s(net2928), .pi(i_data[25]), .w2e(w2e), .w2s(w2s), .wi(
        w[25]), .eo(e[25]), .so(s[25]) );
  torus_xbar_1b \genblk1[26].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[26]), .p2e(
        net2928), .p2s(net2928), .pi(i_data[26]), .w2e(w2e), .w2s(w2s), .wi(
        w[26]), .eo(e[26]), .so(s[26]) );
  torus_xbar_1b \genblk1[27].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[27]), .p2e(
        net2928), .p2s(net2928), .pi(i_data[27]), .w2e(w2e), .w2s(w2s), .wi(
        w[27]), .eo(e[27]), .so(s[27]) );
  torus_xbar_1b \genblk1[28].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[28]), .p2e(
        net2928), .p2s(net2928), .pi(i_data[28]), .w2e(w2e), .w2s(w2s), .wi(
        w[28]), .eo(e[28]), .so(s[28]) );
  torus_xbar_1b \genblk1[29].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[29]), .p2e(
        net2928), .p2s(net2928), .pi(i_data[29]), .w2e(w2e), .w2s(w2s), .wi(
        w[29]), .eo(e[29]), .so(s[29]) );
  torus_xbar_1b \genblk1[30].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[30]), .p2e(
        net2928), .p2s(net2928), .pi(i_data[30]), .w2e(w2e), .w2s(w2s), .wi(
        w[30]), .eo(e[30]), .so(s[30]) );
  torus_xbar_1b \genblk1[31].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[31]), .p2e(
        net2928), .p2s(net2928), .pi(i_data[31]), .w2e(w2e), .w2s(w2s), .wi(
        w[31]), .eo(e[31]), .so(s[31]) );
  torus_xbar_1b \genblk1[32].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[32]), .p2e(
        net2928), .p2s(net2928), .pi(i_y[0]), .w2e(w2e), .w2s(w2s), .wi(w[32]), 
        .eo(e[32]), .so(s[32]) );
  torus_xbar_1b \genblk1[33].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[33]), .p2e(
        net2928), .p2s(net2928), .pi(i_y[1]), .w2e(w2e), .w2s(w2s), .wi(w[33]), 
        .eo(e[33]), .so(s[33]) );
  torus_xbar_1b \genblk1[34].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[34]), .p2e(
        net2928), .p2s(net2928), .pi(i_x[0]), .w2e(w2e), .w2s(w2s), .wi(w[34]), 
        .eo(e[34]), .so(s[34]) );
  torus_xbar_1b \genblk1[35].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[35]), .p2e(
        net2928), .p2s(net2928), .pi(i_x[1]), .w2e(w2e), .w2s(w2s), .wi(w[35]), 
        .eo(e[35]), .so(s[35]) );
  OR3D1 U4 ( .A1(n_in_v), .A2(n[36]), .A3(i_v), .Z(n4) );
  dor_X_W2_Y_W2_X3_Y1 u_dor ( .n_x(n[35:34]), .n_y(n[33:32]), .n_v(n[36]), 
        .w_x(w[35:34]), .w_y(w[33:32]), .w_v(w[36]), .i_x(i_x), .i_y(i_y), 
        .i_v(i_v), .e_v(e[36]), .s_v(s[36]), .o_v(o_v_c), .n2s(n2s), .w2s(w2s), 
        .w2e(w2e), .i_ack(i_ack) );
  DFQD1 o_v_reg ( .D(N151), .CP(clk), .Q(o_v) );
  DFQD1 \s_out_data_reg[6]  ( .D(N83), .CP(clk), .Q(s_out_data[6]) );
  DFQD1 \s_out_data_reg[31]  ( .D(N108), .CP(clk), .Q(s_out_data[31]) );
  DFQD1 \s_out_data_reg[30]  ( .D(N107), .CP(clk), .Q(s_out_data[30]) );
  DFQD1 \s_out_data_reg[29]  ( .D(N106), .CP(clk), .Q(s_out_data[29]) );
  DFQD1 \s_out_data_reg[28]  ( .D(N105), .CP(clk), .Q(s_out_data[28]) );
  DFQD1 \s_out_data_reg[27]  ( .D(N104), .CP(clk), .Q(s_out_data[27]) );
  DFQD1 \s_out_data_reg[26]  ( .D(N103), .CP(clk), .Q(s_out_data[26]) );
  DFQD1 \s_out_data_reg[25]  ( .D(N102), .CP(clk), .Q(s_out_data[25]) );
  DFQD1 \s_out_data_reg[24]  ( .D(N101), .CP(clk), .Q(s_out_data[24]) );
  DFQD1 \s_out_data_reg[23]  ( .D(N100), .CP(clk), .Q(s_out_data[23]) );
  DFQD1 \s_out_data_reg[22]  ( .D(N99), .CP(clk), .Q(s_out_data[22]) );
  DFQD1 \s_out_data_reg[21]  ( .D(N98), .CP(clk), .Q(s_out_data[21]) );
  DFQD1 \s_out_data_reg[20]  ( .D(N97), .CP(clk), .Q(s_out_data[20]) );
  DFQD1 \s_out_data_reg[19]  ( .D(N96), .CP(clk), .Q(s_out_data[19]) );
  DFQD1 \s_out_data_reg[18]  ( .D(N95), .CP(clk), .Q(s_out_data[18]) );
  DFQD1 \s_out_data_reg[17]  ( .D(N94), .CP(clk), .Q(s_out_data[17]) );
  DFQD1 \s_out_data_reg[16]  ( .D(N93), .CP(clk), .Q(s_out_data[16]) );
  DFQD1 \s_out_data_reg[15]  ( .D(N92), .CP(clk), .Q(s_out_data[15]) );
  DFQD1 \s_out_data_reg[14]  ( .D(N91), .CP(clk), .Q(s_out_data[14]) );
  DFQD1 \s_out_data_reg[13]  ( .D(N90), .CP(clk), .Q(s_out_data[13]) );
  DFQD1 \s_out_data_reg[12]  ( .D(N89), .CP(clk), .Q(s_out_data[12]) );
  DFQD1 \s_out_data_reg[11]  ( .D(N88), .CP(clk), .Q(s_out_data[11]) );
  DFQD1 \s_out_data_reg[10]  ( .D(N87), .CP(clk), .Q(s_out_data[10]) );
  DFQD1 \s_out_data_reg[9]  ( .D(N86), .CP(clk), .Q(s_out_data[9]) );
  DFQD1 \s_out_data_reg[8]  ( .D(N85), .CP(clk), .Q(s_out_data[8]) );
  DFQD1 \s_out_data_reg[7]  ( .D(N84), .CP(clk), .Q(s_out_data[7]) );
  DFQD1 \s_out_data_reg[5]  ( .D(N82), .CP(clk), .Q(s_out_data[5]) );
  DFQD1 \s_out_data_reg[4]  ( .D(N81), .CP(clk), .Q(s_out_data[4]) );
  DFQD1 \s_out_data_reg[3]  ( .D(N80), .CP(clk), .Q(s_out_data[3]) );
  DFQD1 \s_out_data_reg[2]  ( .D(N79), .CP(clk), .Q(s_out_data[2]) );
  DFQD1 \s_out_data_reg[1]  ( .D(N78), .CP(clk), .Q(s_out_data[1]) );
  DFQD1 \s_out_x_reg[0]  ( .D(N111), .CP(clk), .Q(s_out_x[0]) );
  DFQD1 \s_out_y_reg[1]  ( .D(N110), .CP(clk), .Q(s_out_y[1]) );
  DFQD1 \s_out_x_reg[1]  ( .D(N112), .CP(clk), .Q(s_out_x[1]) );
  DFQD1 \s_out_data_reg[0]  ( .D(N77), .CP(clk), .Q(s_out_data[0]) );
  DFQD1 \s_out_y_reg[0]  ( .D(N109), .CP(clk), .Q(s_out_y[0]) );
  DFQD1 s_out_v_reg ( .D(N113), .CP(clk), .Q(s_out_v) );
  DFQD1 e_out_v_reg ( .D(N150), .CP(clk), .Q(e_out_v) );
  DFKCNQD1 \e_out_y_reg[0]  ( .CN(n1), .D(e[32]), .CP(clk), .Q(e_out_y[0]) );
  DFKCNQD1 \e_out_y_reg[1]  ( .CN(n1), .D(e[33]), .CP(clk), .Q(e_out_y[1]) );
  DFKCNQD1 \e_out_x_reg[0]  ( .CN(n1), .D(e[34]), .CP(clk), .Q(e_out_x[0]) );
  DFKCNQD1 \e_out_x_reg[1]  ( .CN(n1), .D(e[35]), .CP(clk), .Q(e_out_x[1]) );
  DFKCNQD1 \e_out_data_reg[31]  ( .CN(n1), .D(e[31]), .CP(clk), .Q(
        e_out_data[31]) );
  DFKCNQD1 \e_out_data_reg[30]  ( .CN(n1), .D(e[30]), .CP(clk), .Q(
        e_out_data[30]) );
  DFKCNQD1 \e_out_data_reg[29]  ( .CN(n1), .D(e[29]), .CP(clk), .Q(
        e_out_data[29]) );
  DFKCNQD1 \e_out_data_reg[28]  ( .CN(n1), .D(e[28]), .CP(clk), .Q(
        e_out_data[28]) );
  DFKCNQD1 \e_out_data_reg[27]  ( .CN(n1), .D(e[27]), .CP(clk), .Q(
        e_out_data[27]) );
  DFKCNQD1 \e_out_data_reg[26]  ( .CN(n1), .D(e[26]), .CP(clk), .Q(
        e_out_data[26]) );
  DFKCNQD1 \e_out_data_reg[25]  ( .CN(n1), .D(e[25]), .CP(clk), .Q(
        e_out_data[25]) );
  DFKCNQD1 \e_out_data_reg[24]  ( .CN(n1), .D(e[24]), .CP(clk), .Q(
        e_out_data[24]) );
  DFKCNQD1 \e_out_data_reg[23]  ( .CN(n1), .D(e[23]), .CP(clk), .Q(
        e_out_data[23]) );
  DFKCNQD1 \e_out_data_reg[22]  ( .CN(n1), .D(e[22]), .CP(clk), .Q(
        e_out_data[22]) );
  DFKCNQD1 \e_out_data_reg[21]  ( .CN(n1), .D(e[21]), .CP(clk), .Q(
        e_out_data[21]) );
  DFKCNQD1 \e_out_data_reg[20]  ( .CN(n1), .D(e[20]), .CP(clk), .Q(
        e_out_data[20]) );
  DFKCNQD1 \e_out_data_reg[19]  ( .CN(n1), .D(e[19]), .CP(clk), .Q(
        e_out_data[19]) );
  DFKCNQD1 \e_out_data_reg[18]  ( .CN(n1), .D(e[18]), .CP(clk), .Q(
        e_out_data[18]) );
  DFKCNQD1 \e_out_data_reg[17]  ( .CN(n1), .D(e[17]), .CP(clk), .Q(
        e_out_data[17]) );
  DFKCNQD1 \e_out_data_reg[16]  ( .CN(n1), .D(e[16]), .CP(clk), .Q(
        e_out_data[16]) );
  DFKCNQD1 \e_out_data_reg[15]  ( .CN(n1), .D(e[15]), .CP(clk), .Q(
        e_out_data[15]) );
  DFKCNQD1 \e_out_data_reg[14]  ( .CN(n1), .D(e[14]), .CP(clk), .Q(
        e_out_data[14]) );
  DFKCNQD1 \e_out_data_reg[13]  ( .CN(n1), .D(e[13]), .CP(clk), .Q(
        e_out_data[13]) );
  DFKCNQD1 \e_out_data_reg[12]  ( .CN(n1), .D(e[12]), .CP(clk), .Q(
        e_out_data[12]) );
  DFKCNQD1 \e_out_data_reg[11]  ( .CN(n1), .D(e[11]), .CP(clk), .Q(
        e_out_data[11]) );
  DFKCNQD1 \e_out_data_reg[10]  ( .CN(n1), .D(e[10]), .CP(clk), .Q(
        e_out_data[10]) );
  DFKCNQD1 \e_out_data_reg[9]  ( .CN(n1), .D(e[9]), .CP(clk), .Q(e_out_data[9]) );
  DFKCNQD1 \e_out_data_reg[8]  ( .CN(n1), .D(e[8]), .CP(clk), .Q(e_out_data[8]) );
  DFKCNQD1 \e_out_data_reg[7]  ( .CN(n1), .D(e[7]), .CP(clk), .Q(e_out_data[7]) );
  DFKCNQD1 \e_out_data_reg[6]  ( .CN(n1), .D(e[6]), .CP(clk), .Q(e_out_data[6]) );
  DFKCNQD1 \e_out_data_reg[5]  ( .CN(n1), .D(e[5]), .CP(clk), .Q(e_out_data[5]) );
  DFKCNQD1 \e_out_data_reg[4]  ( .CN(n1), .D(e[4]), .CP(clk), .Q(e_out_data[4]) );
  DFKCNQD1 \e_out_data_reg[3]  ( .CN(n1), .D(e[3]), .CP(clk), .Q(e_out_data[3]) );
  DFKCNQD1 \e_out_data_reg[2]  ( .CN(n1), .D(e[2]), .CP(clk), .Q(e_out_data[2]) );
  DFKCNQD1 \e_out_data_reg[1]  ( .CN(n1), .D(e[1]), .CP(clk), .Q(e_out_data[1]) );
  DFKCNQD1 \e_out_data_reg[0]  ( .CN(n1), .D(e[0]), .CP(clk), .Q(e_out_data[0]) );
  DFKCNQD1 \w_reg[19]  ( .CN(n1), .D(w_in_data[19]), .CP(clk), .Q(w[19]) );
  DFKCNQD1 \w_reg[18]  ( .CN(n1), .D(w_in_data[18]), .CP(clk), .Q(w[18]) );
  DFKCNQD1 \w_reg[17]  ( .CN(n1), .D(w_in_data[17]), .CP(clk), .Q(w[17]) );
  DFKCNQD1 \w_reg[16]  ( .CN(n1), .D(w_in_data[16]), .CP(clk), .Q(w[16]) );
  DFKCNQD1 \w_reg[15]  ( .CN(n1), .D(w_in_data[15]), .CP(clk), .Q(w[15]) );
  DFKCNQD1 \w_reg[14]  ( .CN(n1), .D(w_in_data[14]), .CP(clk), .Q(w[14]) );
  DFKCNQD1 \w_reg[13]  ( .CN(n1), .D(w_in_data[13]), .CP(clk), .Q(w[13]) );
  DFKCNQD1 \w_reg[12]  ( .CN(n1), .D(w_in_data[12]), .CP(clk), .Q(w[12]) );
  DFKCNQD1 \w_reg[11]  ( .CN(n1), .D(w_in_data[11]), .CP(clk), .Q(w[11]) );
  DFKCNQD1 \w_reg[10]  ( .CN(n1), .D(w_in_data[10]), .CP(clk), .Q(w[10]) );
  DFKCNQD1 \w_reg[9]  ( .CN(n1), .D(w_in_data[9]), .CP(clk), .Q(w[9]) );
  DFKCNQD1 \w_reg[35]  ( .CN(n1), .D(w_in_x[1]), .CP(clk), .Q(w[35]) );
  DFKCNQD1 \w_reg[34]  ( .CN(n1), .D(w_in_x[0]), .CP(clk), .Q(w[34]) );
  DFKCNQD1 \w_reg[33]  ( .CN(n1), .D(w_in_y[1]), .CP(clk), .Q(w[33]) );
  DFKCNQD1 \w_reg[32]  ( .CN(n1), .D(w_in_y[0]), .CP(clk), .Q(w[32]) );
  DFKCNQD1 \w_reg[31]  ( .CN(n1), .D(w_in_data[31]), .CP(clk), .Q(w[31]) );
  DFKCNQD1 \w_reg[30]  ( .CN(n1), .D(w_in_data[30]), .CP(clk), .Q(w[30]) );
  DFKCNQD1 \w_reg[29]  ( .CN(n1), .D(w_in_data[29]), .CP(clk), .Q(w[29]) );
  DFKCNQD1 \w_reg[28]  ( .CN(n1), .D(w_in_data[28]), .CP(clk), .Q(w[28]) );
  DFKCNQD1 \w_reg[27]  ( .CN(n1), .D(w_in_data[27]), .CP(clk), .Q(w[27]) );
  DFKCNQD1 \w_reg[26]  ( .CN(n1), .D(w_in_data[26]), .CP(clk), .Q(w[26]) );
  DFKCNQD1 \w_reg[25]  ( .CN(n1), .D(w_in_data[25]), .CP(clk), .Q(w[25]) );
  DFKCNQD1 \w_reg[24]  ( .CN(n1), .D(w_in_data[24]), .CP(clk), .Q(w[24]) );
  DFKCNQD1 \w_reg[23]  ( .CN(n1), .D(w_in_data[23]), .CP(clk), .Q(w[23]) );
  DFKCNQD1 \w_reg[22]  ( .CN(n1), .D(w_in_data[22]), .CP(clk), .Q(w[22]) );
  DFKCNQD1 \w_reg[21]  ( .CN(n1), .D(w_in_data[21]), .CP(clk), .Q(w[21]) );
  DFKCNQD1 \w_reg[20]  ( .CN(n1), .D(w_in_data[20]), .CP(clk), .Q(w[20]) );
  DFKCNQD1 \w_reg[8]  ( .CN(n1), .D(w_in_data[8]), .CP(clk), .Q(w[8]) );
  DFKCNQD1 \w_reg[7]  ( .CN(n1), .D(w_in_data[7]), .CP(clk), .Q(w[7]) );
  DFKCNQD1 \w_reg[6]  ( .CN(n1), .D(w_in_data[6]), .CP(clk), .Q(w[6]) );
  DFKCNQD1 \w_reg[5]  ( .CN(n1), .D(w_in_data[5]), .CP(clk), .Q(w[5]) );
  DFKCNQD1 \w_reg[4]  ( .CN(n1), .D(w_in_data[4]), .CP(clk), .Q(w[4]) );
  DFKCNQD1 \w_reg[3]  ( .CN(n1), .D(w_in_data[3]), .CP(clk), .Q(w[3]) );
  DFKCNQD1 \w_reg[2]  ( .CN(n1), .D(w_in_data[2]), .CP(clk), .Q(w[2]) );
  DFKCNQD1 \w_reg[1]  ( .CN(n1), .D(w_in_data[1]), .CP(clk), .Q(w[1]) );
  DFKCNQD1 \w_reg[0]  ( .CN(n1), .D(w_in_data[0]), .CP(clk), .Q(w[0]) );
  DFKCNQD1 \n_reg[6]  ( .CN(n1), .D(n_in_data[6]), .CP(clk), .Q(n[6]) );
  DFKCNQD1 \n_reg[10]  ( .CN(n1), .D(n_in_data[10]), .CP(clk), .Q(n[10]) );
  DFKCNQD1 \n_reg[9]  ( .CN(n1), .D(n_in_data[9]), .CP(clk), .Q(n[9]) );
  DFKCNQD1 \n_reg[7]  ( .CN(n1), .D(n_in_data[7]), .CP(clk), .Q(n[7]) );
  DFKCNQD1 \n_reg[12]  ( .CN(n1), .D(n_in_data[12]), .CP(clk), .Q(n[12]) );
  DFKCNQD1 \n_reg[11]  ( .CN(n1), .D(n_in_data[11]), .CP(clk), .Q(n[11]) );
  DFKCNQD1 \n_reg[8]  ( .CN(n1), .D(n_in_data[8]), .CP(clk), .Q(n[8]) );
  DFKCNQD1 \n_reg[30]  ( .CN(n1), .D(n_in_data[30]), .CP(clk), .Q(n[30]) );
  DFKCNQD1 \n_reg[29]  ( .CN(n1), .D(n_in_data[29]), .CP(clk), .Q(n[29]) );
  DFKCNQD1 \n_reg[28]  ( .CN(n1), .D(n_in_data[28]), .CP(clk), .Q(n[28]) );
  DFKCNQD1 \n_reg[27]  ( .CN(n1), .D(n_in_data[27]), .CP(clk), .Q(n[27]) );
  DFKCNQD1 \n_reg[26]  ( .CN(n1), .D(n_in_data[26]), .CP(clk), .Q(n[26]) );
  DFKCNQD1 \n_reg[25]  ( .CN(n1), .D(n_in_data[25]), .CP(clk), .Q(n[25]) );
  DFKCNQD1 \n_reg[24]  ( .CN(n1), .D(n_in_data[24]), .CP(clk), .Q(n[24]) );
  DFKCNQD1 \n_reg[1]  ( .CN(n1), .D(n_in_data[1]), .CP(clk), .Q(n[1]) );
  DFKCNQD1 \n_reg[3]  ( .CN(n1), .D(n_in_data[3]), .CP(clk), .Q(n[3]) );
  DFKCNQD1 \n_reg[31]  ( .CN(n1), .D(n_in_data[31]), .CP(clk), .Q(n[31]) );
  DFKCNQD1 \n_reg[23]  ( .CN(n1), .D(n_in_data[23]), .CP(clk), .Q(n[23]) );
  DFKCNQD1 \n_reg[22]  ( .CN(n1), .D(n_in_data[22]), .CP(clk), .Q(n[22]) );
  DFKCNQD1 \n_reg[21]  ( .CN(n1), .D(n_in_data[21]), .CP(clk), .Q(n[21]) );
  DFKCNQD1 \n_reg[20]  ( .CN(n1), .D(n_in_data[20]), .CP(clk), .Q(n[20]) );
  DFKCNQD1 \n_reg[19]  ( .CN(n1), .D(n_in_data[19]), .CP(clk), .Q(n[19]) );
  DFKCNQD1 \n_reg[18]  ( .CN(n1), .D(n_in_data[18]), .CP(clk), .Q(n[18]) );
  DFKCNQD1 \n_reg[17]  ( .CN(n1), .D(n_in_data[17]), .CP(clk), .Q(n[17]) );
  DFKCNQD1 \n_reg[16]  ( .CN(n1), .D(n_in_data[16]), .CP(clk), .Q(n[16]) );
  DFKCNQD1 \n_reg[15]  ( .CN(n1), .D(n_in_data[15]), .CP(clk), .Q(n[15]) );
  DFKCNQD1 \n_reg[14]  ( .CN(n1), .D(n_in_data[14]), .CP(clk), .Q(n[14]) );
  DFKCNQD1 \n_reg[13]  ( .CN(n1), .D(n_in_data[13]), .CP(clk), .Q(n[13]) );
  DFKCNQD1 \n_reg[5]  ( .CN(n1), .D(n_in_data[5]), .CP(clk), .Q(n[5]) );
  DFKCNQD1 \n_reg[4]  ( .CN(n1), .D(n_in_data[4]), .CP(clk), .Q(n[4]) );
  DFKCNQD1 \n_reg[2]  ( .CN(n1), .D(n_in_data[2]), .CP(clk), .Q(n[2]) );
  DFKCNQD1 \n_reg[36]  ( .CN(n1), .D(n_in_v), .CP(clk), .Q(n[36]) );
  DFKCNQD1 \w_reg[36]  ( .CN(n1), .D(w_in_v), .CP(clk), .Q(w[36]) );
  DFKCNQD1 \n_reg[0]  ( .CN(n1), .D(n_in_data[0]), .CP(clk), .Q(n[0]) );
  DFKCNQD2 \n_reg[35]  ( .CN(n1), .D(n_in_x[1]), .CP(clk), .Q(n[35]) );
  DFKCNQD2 \n_reg[33]  ( .CN(n1), .D(n_in_y[1]), .CP(clk), .Q(n[33]) );
  DFKCNQD2 \n_reg[32]  ( .CN(n1), .D(n_in_y[0]), .CP(clk), .Q(n[32]) );
  DFKCNQD2 \n_reg[34]  ( .CN(n1), .D(n_in_x[0]), .CP(clk), .Q(n[34]) );
  INVD2 U3 ( .I(rst), .ZN(n1) );
  INR2D1 U5 ( .A1(e[36]), .B1(n17), .ZN(N150) );
  low_swing_rx U6 ( .i(n6), .o(n16) );
  low_swing_rx U7 ( .i(n9), .o(n20) );
  low_swing_rx U8 ( .i(n7), .o(n17) );
  low_swing_rx U9 ( .i(n9), .o(n19) );
  low_swing_rx U10 ( .i(n8), .o(n18) );
  NR2D1 U11 ( .A1(n21), .A2(n22), .ZN(N113) );
  NR2D1 U12 ( .A1(n21), .A2(n23), .ZN(N151) );
  NR4D0 U13 ( .A1(n3), .A2(n4), .A3(e_out_v), .A4(e[36]), .ZN(done) );
  low_swing_rx U14 ( .i(n2), .o(n15) );
  low_swing_rx U15 ( .i(n2), .o(n14) );
  low_swing_rx U16 ( .i(n12), .o(n6) );
  low_swing_rx U17 ( .i(n12), .o(n7) );
  low_swing_rx U18 ( .i(n11), .o(n9) );
  low_swing_rx U19 ( .i(n11), .o(n8) );
  low_swing_rx U20 ( .i(n10), .o(n21) );
  low_swing_rx U21 ( .i(n11), .o(n10) );
  INVD1 U22 ( .I(s[36]), .ZN(n22) );
  INVD1 U23 ( .I(o_v_c), .ZN(n23) );
  INR2D0 U24 ( .A1(s[0]), .B1(n18), .ZN(N77) );
  INR2D0 U25 ( .A1(s[1]), .B1(n14), .ZN(N78) );
  INR2D0 U26 ( .A1(s[2]), .B1(n21), .ZN(N79) );
  INR2D0 U27 ( .A1(s[3]), .B1(n21), .ZN(N80) );
  INR2D0 U28 ( .A1(s[4]), .B1(n20), .ZN(N81) );
  INR2D0 U29 ( .A1(s[5]), .B1(n20), .ZN(N82) );
  INR2D0 U30 ( .A1(s[6]), .B1(n20), .ZN(N83) );
  INR2D0 U31 ( .A1(s[7]), .B1(n20), .ZN(N84) );
  INR2D0 U32 ( .A1(s[8]), .B1(n20), .ZN(N85) );
  INR2D0 U33 ( .A1(s[9]), .B1(n20), .ZN(N86) );
  INR2D0 U34 ( .A1(s[10]), .B1(n20), .ZN(N87) );
  INR2D0 U35 ( .A1(s[11]), .B1(n20), .ZN(N88) );
  INR2D0 U36 ( .A1(s[12]), .B1(n20), .ZN(N89) );
  INR2D0 U37 ( .A1(s[13]), .B1(n20), .ZN(N90) );
  INR2D0 U38 ( .A1(s[14]), .B1(n20), .ZN(N91) );
  INR2D0 U39 ( .A1(s[15]), .B1(n19), .ZN(N92) );
  INR2D0 U40 ( .A1(s[16]), .B1(n19), .ZN(N93) );
  INR2D0 U41 ( .A1(s[17]), .B1(n19), .ZN(N94) );
  INR2D0 U42 ( .A1(s[18]), .B1(n19), .ZN(N95) );
  INR2D0 U43 ( .A1(s[19]), .B1(n19), .ZN(N96) );
  INR2D0 U44 ( .A1(s[20]), .B1(n19), .ZN(N97) );
  INR2D0 U45 ( .A1(s[21]), .B1(n19), .ZN(N98) );
  INR2D0 U46 ( .A1(s[22]), .B1(n18), .ZN(N99) );
  INR2D0 U47 ( .A1(s[23]), .B1(n17), .ZN(N100) );
  INR2D0 U48 ( .A1(s[24]), .B1(n14), .ZN(N101) );
  INR2D0 U49 ( .A1(s[25]), .B1(n16), .ZN(N102) );
  INR2D0 U50 ( .A1(s[26]), .B1(n14), .ZN(N103) );
  INR2D0 U51 ( .A1(s[27]), .B1(n15), .ZN(N104) );
  INR2D0 U52 ( .A1(s[28]), .B1(n16), .ZN(N105) );
  INR2D0 U53 ( .A1(s[29]), .B1(n15), .ZN(N106) );
  INR2D0 U54 ( .A1(s[30]), .B1(n16), .ZN(N107) );
  INR2D0 U55 ( .A1(s[31]), .B1(n15), .ZN(N108) );
  INR2D0 U56 ( .A1(s[33]), .B1(n15), .ZN(N110) );
  INR2D0 U57 ( .A1(s[34]), .B1(n15), .ZN(N111) );
  INR2D0 U58 ( .A1(s[35]), .B1(n15), .ZN(N112) );
  INR2D0 U59 ( .A1(s[32]), .B1(n15), .ZN(N109) );
  IND4D1 U60 ( .A1(o_v), .B1(n22), .B2(n23), .B3(n5), .ZN(n3) );
  NR3D0 U61 ( .A1(s_out_v), .A2(w_in_v), .A3(w[36]), .ZN(n5) );
  low_swing_rx U62 ( .i(n13), .o(n2) );
  low_swing_rx U63 ( .i(rst), .o(n13) );
  low_swing_rx U64 ( .i(rst), .o(n12) );
  low_swing_rx U65 ( .i(rst), .o(n11) );
  TIEL U66 ( .ZN(net2928) );
endmodule


module token_bucket_SIGMA3_RATE20_9 ( clk, rst, consume, token_available );
  input clk, rst, consume;
  output token_available;
  wire   N4, N5, N6, N7, N8, N9, N34, N35, N36, N37, \r62/carry[4] ,
         \r62/carry[3] , \r62/carry[2] , n1, n2, n3, n11, n12, n13, n14, n15,
         n16, n17, n18;
  wire   [4:0] rate_counter;
  wire   [1:0] number_tokens;

  OR2D1 U3 ( .A1(number_tokens[0]), .A2(number_tokens[1]), .Z(token_available)
         );
  CKXOR2D1 U6 ( .A1(n15), .A2(number_tokens[1]), .Z(n17) );
  XNR2D1 U11 ( .A1(number_tokens[0]), .A2(N9), .ZN(n14) );
  DFQD1 \number_tokens_reg[0]  ( .D(n12), .CP(clk), .Q(number_tokens[0]) );
  DFQD1 \number_tokens_reg[1]  ( .D(n13), .CP(clk), .Q(number_tokens[1]) );
  DFQD1 \rate_counter_reg[3]  ( .D(N37), .CP(clk), .Q(rate_counter[3]) );
  DFQD1 \rate_counter_reg[2]  ( .D(N36), .CP(clk), .Q(rate_counter[2]) );
  DFQD1 \rate_counter_reg[1]  ( .D(N35), .CP(clk), .Q(rate_counter[1]) );
  DFQD1 \rate_counter_reg[0]  ( .D(N34), .CP(clk), .Q(rate_counter[0]) );
  DFKCNQD1 \rate_counter_reg[4]  ( .CN(n1), .D(N8), .CP(clk), .Q(
        rate_counter[4]) );
  CKND0 U4 ( .I(rst), .ZN(n1) );
  ND2D1 U5 ( .A1(consume), .A2(n14), .ZN(n15) );
  OAI211D1 U7 ( .A1(consume), .A2(n14), .B(n15), .C(n16), .ZN(n12) );
  INVD1 U8 ( .I(n18), .ZN(n11) );
  INR2D1 U9 ( .A1(N7), .B1(n2), .ZN(N37) );
  INR2D1 U10 ( .A1(N6), .B1(n2), .ZN(N36) );
  INR2D1 U12 ( .A1(N5), .B1(n2), .ZN(N35) );
  INR2D1 U13 ( .A1(N4), .B1(n2), .ZN(N34) );
  OAI221D0 U14 ( .A1(consume), .A2(n18), .B1(n11), .B2(n17), .C(n16), .ZN(n13)
         );
  HA1D0 U15 ( .A(rate_counter[2]), .B(\r62/carry[2] ), .CO(\r62/carry[3] ), 
        .S(N6) );
  HA1D0 U16 ( .A(rate_counter[1]), .B(rate_counter[0]), .CO(\r62/carry[2] ), 
        .S(N5) );
  HA1D0 U17 ( .A(rate_counter[3]), .B(\r62/carry[3] ), .CO(\r62/carry[4] ), 
        .S(N7) );
  AOI21D1 U18 ( .A1(n11), .A2(number_tokens[1]), .B(n2), .ZN(n16) );
  ND2D1 U19 ( .A1(number_tokens[0]), .A2(N9), .ZN(n18) );
  INVD1 U20 ( .I(rate_counter[0]), .ZN(N4) );
  low_swing_rx U21 ( .i(rst), .o(n2) );
  CKXOR2D0 U22 ( .A1(\r62/carry[4] ), .A2(rate_counter[4]), .Z(N8) );
  CKND2D0 U23 ( .A1(N8), .A2(N6), .ZN(n3) );
  NR4D0 U24 ( .A1(n3), .A2(N4), .A3(N7), .A4(N5), .ZN(N9) );
endmodule


module client_SIGMA3_RATE20_VC_W3_X_W2_Y_W2_X3_Y1_D_W32_N_PACKETS128 ( clk, 
        rst, i_ack, i_v, i_vc, i_x, i_y, i_data, i_b, done, o_v, o_x, o_y, 
        o_data );
  output [2:0] i_vc;
  output [1:0] i_x;
  output [1:0] i_y;
  output [31:0] i_data;
  output [2:0] i_b;
  input [1:0] o_x;
  input [1:0] o_y;
  input [31:0] o_data;
  input clk, rst, i_ack, o_v;
  output i_v, done;
  wire   \*Logic0* , i_v, token_avail, n9, n10, n11, n12, n13, n14, n15, n16,
         n17, n18, n19, n20, n21, n22, n23, n24, n25, n26, n27, n28, n29, n30,
         n31, n32, n33, n34, n35, n36, n37, n38, n39, n40, n41, n42, n43, n44,
         n45, n46, n47, n48, n49, n50, n51, n52, n53, n54, n55, n56, n57, n58,
         n59, n60, n61, n62, n1, n2, n3, n4, n5, n6, n7, n8;
  assign done = \*Logic0* ;
  assign i_b[1] = \*Logic0* ;
  assign i_b[2] = \*Logic0* ;
  assign i_b[0] = i_v;

  MOAI22D1 U3 ( .A1(n9), .A2(n8), .B1(i_y[0]), .B2(n10), .ZN(n23) );
  CKXOR2D1 U4 ( .A1(n11), .A2(o_y[0]), .Z(n9) );
  MOAI22D1 U5 ( .A1(n12), .A2(n8), .B1(i_y[1]), .B2(n10), .ZN(n24) );
  CKXOR2D1 U6 ( .A1(o_y[1]), .A2(n13), .Z(n12) );
  MOAI22D1 U10 ( .A1(n16), .A2(n8), .B1(i_x[1]), .B2(n10), .ZN(n26) );
  CKXOR2D1 U11 ( .A1(o_x[1]), .A2(n17), .Z(n16) );
  CKXOR2D1 U17 ( .A1(n7), .A2(o_data[0]), .Z(n18) );
  AN2XD1 U51 ( .A1(o_v), .A2(n14), .Z(n21) );
  AO21D1 U52 ( .A1(n7), .A2(n14), .B(n10), .Z(n62) );
  token_bucket_SIGMA3_RATE20_9 regulator ( .clk(clk), .rst(rst), .consume(n7), 
        .token_available(token_avail) );
  DFQD1 \i_vc_r_reg[2]  ( .D(n29), .CP(clk), .Q(i_vc[2]) );
  DFQD1 \i_vc_r_reg[1]  ( .D(n28), .CP(clk), .Q(i_vc[1]) );
  DFQD1 \i_vc_r_reg[0]  ( .D(n27), .CP(clk), .Q(i_vc[0]) );
  DFQD1 \i_d_r_reg[31]  ( .D(n30), .CP(clk), .Q(i_data[31]) );
  DFQD1 \i_d_r_reg[30]  ( .D(n31), .CP(clk), .Q(i_data[30]) );
  DFQD1 \i_d_r_reg[29]  ( .D(n32), .CP(clk), .Q(i_data[29]) );
  DFQD1 \i_d_r_reg[28]  ( .D(n33), .CP(clk), .Q(i_data[28]) );
  DFQD1 \i_d_r_reg[27]  ( .D(n34), .CP(clk), .Q(i_data[27]) );
  DFQD1 \i_d_r_reg[26]  ( .D(n35), .CP(clk), .Q(i_data[26]) );
  DFQD1 \i_d_r_reg[25]  ( .D(n36), .CP(clk), .Q(i_data[25]) );
  DFQD1 \i_d_r_reg[24]  ( .D(n37), .CP(clk), .Q(i_data[24]) );
  DFQD1 \i_d_r_reg[23]  ( .D(n38), .CP(clk), .Q(i_data[23]) );
  DFQD1 \i_d_r_reg[22]  ( .D(n39), .CP(clk), .Q(i_data[22]) );
  DFQD1 \i_d_r_reg[21]  ( .D(n40), .CP(clk), .Q(i_data[21]) );
  DFQD1 \i_d_r_reg[20]  ( .D(n41), .CP(clk), .Q(i_data[20]) );
  DFQD1 \i_d_r_reg[19]  ( .D(n42), .CP(clk), .Q(i_data[19]) );
  DFQD1 \i_d_r_reg[18]  ( .D(n43), .CP(clk), .Q(i_data[18]) );
  DFQD1 \i_d_r_reg[17]  ( .D(n44), .CP(clk), .Q(i_data[17]) );
  DFQD1 \i_d_r_reg[16]  ( .D(n45), .CP(clk), .Q(i_data[16]) );
  DFQD1 \i_d_r_reg[15]  ( .D(n46), .CP(clk), .Q(i_data[15]) );
  DFQD1 \i_d_r_reg[14]  ( .D(n47), .CP(clk), .Q(i_data[14]) );
  DFQD1 \i_d_r_reg[13]  ( .D(n48), .CP(clk), .Q(i_data[13]) );
  DFQD1 \i_d_r_reg[12]  ( .D(n49), .CP(clk), .Q(i_data[12]) );
  DFQD1 \i_d_r_reg[11]  ( .D(n50), .CP(clk), .Q(i_data[11]) );
  DFQD1 \i_d_r_reg[10]  ( .D(n51), .CP(clk), .Q(i_data[10]) );
  DFQD1 \i_d_r_reg[9]  ( .D(n52), .CP(clk), .Q(i_data[9]) );
  DFQD1 \i_d_r_reg[8]  ( .D(n53), .CP(clk), .Q(i_data[8]) );
  DFQD1 \i_d_r_reg[7]  ( .D(n54), .CP(clk), .Q(i_data[7]) );
  DFQD1 \i_d_r_reg[6]  ( .D(n55), .CP(clk), .Q(i_data[6]) );
  DFQD1 \i_d_r_reg[5]  ( .D(n56), .CP(clk), .Q(i_data[5]) );
  DFQD1 \i_d_r_reg[4]  ( .D(n57), .CP(clk), .Q(i_data[4]) );
  DFQD1 \i_d_r_reg[3]  ( .D(n58), .CP(clk), .Q(i_data[3]) );
  DFQD1 \i_d_r_reg[2]  ( .D(n59), .CP(clk), .Q(i_data[2]) );
  DFQD1 \i_d_r_reg[1]  ( .D(n60), .CP(clk), .Q(i_data[1]) );
  DFQD1 \i_d_r_reg[0]  ( .D(n61), .CP(clk), .Q(i_data[0]) );
  DFQD1 \i_y_r_reg[0]  ( .D(n23), .CP(clk), .Q(i_y[0]) );
  DFQD1 \i_y_r_reg[1]  ( .D(n24), .CP(clk), .Q(i_y[1]) );
  DFQD1 \i_x_r_reg[0]  ( .D(n25), .CP(clk), .Q(i_x[0]) );
  DFQD1 \i_x_r_reg[1]  ( .D(n26), .CP(clk), .Q(i_x[1]) );
  DFQD1 waiting_for_ack_reg ( .D(n62), .CP(clk), .Q(i_v) );
  low_swing_rx U7 ( .i(n21), .o(n1) );
  low_swing_rx U8 ( .i(n21), .o(n2) );
  low_swing_rx U9 ( .i(n21), .o(n3) );
  low_swing_rx U12 ( .i(n20), .o(n6) );
  low_swing_rx U13 ( .i(n20), .o(n5) );
  low_swing_rx U14 ( .i(n20), .o(n4) );
  INVD1 U15 ( .I(n11), .ZN(n7) );
  OAI21D1 U16 ( .A1(n7), .A2(n18), .B(n14), .ZN(n19) );
  INVD1 U18 ( .I(n14), .ZN(n8) );
  INR2D1 U19 ( .A1(n22), .B1(rst), .ZN(n14) );
  IND2D1 U20 ( .A1(i_ack), .B1(i_v), .ZN(n22) );
  AO22D0 U21 ( .A1(i_data[1]), .A2(n6), .B1(o_data[1]), .B2(n1), .Z(n60) );
  AO22D0 U22 ( .A1(i_data[2]), .A2(n6), .B1(o_data[2]), .B2(n1), .Z(n59) );
  AO22D0 U23 ( .A1(i_data[3]), .A2(n6), .B1(o_data[3]), .B2(n1), .Z(n58) );
  AO22D0 U24 ( .A1(i_data[4]), .A2(n6), .B1(o_data[4]), .B2(n1), .Z(n57) );
  AO22D0 U25 ( .A1(i_data[5]), .A2(n6), .B1(o_data[5]), .B2(n1), .Z(n56) );
  AO22D0 U26 ( .A1(i_data[6]), .A2(n6), .B1(o_data[6]), .B2(n1), .Z(n55) );
  AO22D0 U27 ( .A1(i_data[7]), .A2(n6), .B1(o_data[7]), .B2(n1), .Z(n54) );
  AO22D0 U28 ( .A1(i_data[8]), .A2(n5), .B1(o_data[8]), .B2(n1), .Z(n53) );
  AO22D0 U29 ( .A1(i_data[9]), .A2(n5), .B1(o_data[9]), .B2(n1), .Z(n52) );
  AO22D0 U30 ( .A1(i_data[10]), .A2(n5), .B1(o_data[10]), .B2(n1), .Z(n51) );
  AO22D0 U31 ( .A1(i_data[11]), .A2(n5), .B1(o_data[11]), .B2(n1), .Z(n50) );
  AO22D0 U32 ( .A1(i_data[12]), .A2(n5), .B1(o_data[12]), .B2(n1), .Z(n49) );
  AO22D0 U33 ( .A1(i_data[13]), .A2(n5), .B1(o_data[13]), .B2(n2), .Z(n48) );
  AO22D0 U34 ( .A1(i_data[14]), .A2(n5), .B1(o_data[14]), .B2(n2), .Z(n47) );
  AO22D0 U35 ( .A1(i_data[15]), .A2(n5), .B1(o_data[15]), .B2(n2), .Z(n46) );
  AO22D0 U36 ( .A1(i_data[16]), .A2(n5), .B1(o_data[16]), .B2(n2), .Z(n45) );
  AO22D0 U37 ( .A1(i_data[17]), .A2(n5), .B1(o_data[17]), .B2(n2), .Z(n44) );
  AO22D0 U38 ( .A1(i_data[18]), .A2(n5), .B1(o_data[18]), .B2(n2), .Z(n43) );
  AO22D0 U39 ( .A1(i_data[19]), .A2(n5), .B1(o_data[19]), .B2(n2), .Z(n42) );
  AO22D0 U40 ( .A1(i_data[20]), .A2(n4), .B1(o_data[20]), .B2(n2), .Z(n41) );
  AO22D0 U41 ( .A1(i_data[21]), .A2(n4), .B1(o_data[21]), .B2(n2), .Z(n40) );
  AO22D0 U42 ( .A1(i_data[22]), .A2(n4), .B1(o_data[22]), .B2(n2), .Z(n39) );
  AO22D0 U43 ( .A1(i_data[23]), .A2(n4), .B1(o_data[23]), .B2(n2), .Z(n38) );
  AO22D0 U44 ( .A1(i_data[24]), .A2(n4), .B1(o_data[24]), .B2(n2), .Z(n37) );
  AO22D0 U45 ( .A1(i_data[25]), .A2(n4), .B1(o_data[25]), .B2(n2), .Z(n36) );
  AO22D0 U46 ( .A1(i_data[26]), .A2(n4), .B1(o_data[26]), .B2(n3), .Z(n35) );
  AO22D0 U47 ( .A1(i_data[27]), .A2(n4), .B1(o_data[27]), .B2(n3), .Z(n34) );
  AO22D0 U48 ( .A1(i_data[28]), .A2(n4), .B1(o_data[28]), .B2(n3), .Z(n33) );
  AO22D0 U49 ( .A1(i_data[29]), .A2(n4), .B1(o_data[29]), .B2(n3), .Z(n32) );
  AO22D0 U50 ( .A1(i_data[30]), .A2(n4), .B1(o_data[30]), .B2(n3), .Z(n31) );
  AO22D0 U53 ( .A1(i_data[31]), .A2(n4), .B1(o_data[31]), .B2(n3), .Z(n30) );
  AO22D0 U54 ( .A1(o_data[0]), .A2(n1), .B1(i_data[0]), .B2(n6), .Z(n61) );
  NR2D1 U55 ( .A1(rst), .A2(n14), .ZN(n20) );
  ND2D1 U56 ( .A1(token_avail), .A2(n22), .ZN(n11) );
  ND2D1 U57 ( .A1(n7), .A2(o_y[0]), .ZN(n13) );
  IOA21D1 U58 ( .A1(i_vc[1]), .A2(n10), .B(n19), .ZN(n28) );
  IOA21D1 U59 ( .A1(i_vc[2]), .A2(n10), .B(n19), .ZN(n29) );
  AO22D0 U60 ( .A1(n18), .A2(n14), .B1(i_vc[0]), .B2(n10), .Z(n27) );
  AO22D0 U61 ( .A1(i_x[0]), .A2(n10), .B1(n14), .B2(n15), .Z(n25) );
  XOR3D1 U62 ( .A1(o_x[0]), .A2(o_v), .A3(i_ack), .Z(n15) );
  NR2D1 U63 ( .A1(n22), .A2(rst), .ZN(n10) );
  ND2D1 U64 ( .A1(i_ack), .A2(o_v), .ZN(n17) );
  TIEL U65 ( .ZN(\*Logic0* ) );
endmodule


module dor_X_W2_Y_W2_X0_Y2 ( n_x, n_y, n_v, w_x, w_y, w_v, i_x, i_y, i_v, e_v, 
        s_v, o_v, n2s, w2s, w2e, i_ack );
  input [1:0] n_x;
  input [1:0] n_y;
  input [1:0] w_x;
  input [1:0] w_y;
  input [1:0] i_x;
  input [1:0] i_y;
  input n_v, w_v, i_v;
  output e_v, s_v, o_v, n2s, w2s, w2e, i_ack;
  wire   i_v, n6, n7, n8, n9, n10, n11, n12, n13, n14, n1, n2, n5, n15, n16;
  assign i_ack = i_v;

  OR2D1 U15 ( .A1(w_x[0]), .A2(w_x[1]), .Z(n14) );
  NR2D0 U3 ( .A1(n_y[0]), .A2(n_x[1]), .ZN(n13) );
  IND3D0 U4 ( .A1(n_x[0]), .B1(n_y[1]), .B2(n13), .ZN(n9) );
  INVD1 U5 ( .I(n1), .ZN(w2s) );
  OR2D1 U6 ( .A1(n15), .A2(n14), .Z(n1) );
  INVD1 U7 ( .I(n9), .ZN(n16) );
  OAI21D1 U8 ( .A1(n15), .A2(n2), .B(n6), .ZN(w2e) );
  OAI211D1 U9 ( .A1(n10), .A2(n5), .B(n6), .C(n2), .ZN(e_v) );
  INVD1 U10 ( .I(n2s), .ZN(n2) );
  OAI222D0 U11 ( .A1(n7), .A2(n1), .B1(n5), .B2(n8), .C1(n16), .C2(n2), .ZN(
        s_v) );
  INR2D1 U12 ( .A1(w_y[1]), .B1(w_y[0]), .ZN(n7) );
  ND2D1 U13 ( .A1(n10), .A2(n11), .ZN(n8) );
  OAI222D0 U14 ( .A1(n1), .A2(n12), .B1(n5), .B2(n11), .C1(n2), .C2(n9), .ZN(
        o_v) );
  IND2D1 U16 ( .A1(w_y[0]), .B1(w_y[1]), .ZN(n12) );
  IND3D1 U17 ( .A1(i_y[0]), .B1(n10), .B2(i_y[1]), .ZN(n11) );
  NR2D1 U18 ( .A1(i_x[1]), .A2(i_x[0]), .ZN(n10) );
  ND2D1 U19 ( .A1(w_v), .A2(n14), .ZN(n6) );
  INVD1 U20 ( .I(w_v), .ZN(n15) );
  low_swing_rx U21 ( .i(n_v), .o(n2s) );
  INVD1 U22 ( .I(i_v), .ZN(n5) );
endmodule


module torus_switch_X_W2_Y_W2_D_W32_X0_Y2 ( clk, rst, n_in_v, n_in_x, n_in_y, 
        n_in_data, w_in_v, w_in_x, w_in_y, w_in_data, i_v, i_x, i_y, i_data, 
        i_ack, o_v, s_out_v, s_out_x, s_out_y, s_out_data, e_out_v, e_out_x, 
        e_out_y, e_out_data, done );
  input [1:0] n_in_x;
  input [1:0] n_in_y;
  input [31:0] n_in_data;
  input [1:0] w_in_x;
  input [1:0] w_in_y;
  input [31:0] w_in_data;
  input [1:0] i_x;
  input [1:0] i_y;
  input [31:0] i_data;
  output [1:0] s_out_x;
  output [1:0] s_out_y;
  output [31:0] s_out_data;
  output [1:0] e_out_x;
  output [1:0] e_out_y;
  output [31:0] e_out_data;
  input clk, rst, n_in_v, w_in_v, i_v;
  output i_ack, o_v, s_out_v, e_out_v, done;
  wire   o_v_c, n2s, w2s, w2e, N95, N96, N97, N98, N99, N100, N101, N102, N103,
         N104, N105, N106, N107, N108, N109, N110, N111, N112, N113, N114,
         N115, N116, N117, N118, N119, N120, N121, N122, N123, N124, N125,
         N126, N127, N128, N129, N130, N131, N132, N133, N134, N135, N136,
         N137, N138, N139, N140, N141, N142, N143, N144, N145, N146, N147,
         N148, N149, N150, N151, net2856, n3, n4, n5, n1, n2, n6, n7, n8, n9,
         n10, n11, n12, n13, n14, n15, n16, n17, n18, n19, n20, n21, n22, n23;
  wire   [36:0] n;
  wire   [36:0] w;
  tri   [36:0] e;
  tri   [36:0] s;

  torus_xbar_1b \genblk1[0].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[0]), .p2e(
        net2856), .p2s(net2856), .pi(i_data[0]), .w2e(w2e), .w2s(w2s), .wi(
        w[0]), .eo(e[0]), .so(s[0]) );
  torus_xbar_1b \genblk1[1].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[1]), .p2e(
        net2856), .p2s(net2856), .pi(i_data[1]), .w2e(w2e), .w2s(w2s), .wi(
        w[1]), .eo(e[1]), .so(s[1]) );
  torus_xbar_1b \genblk1[2].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[2]), .p2e(
        net2856), .p2s(net2856), .pi(i_data[2]), .w2e(w2e), .w2s(w2s), .wi(
        w[2]), .eo(e[2]), .so(s[2]) );
  torus_xbar_1b \genblk1[3].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[3]), .p2e(
        net2856), .p2s(net2856), .pi(i_data[3]), .w2e(w2e), .w2s(w2s), .wi(
        w[3]), .eo(e[3]), .so(s[3]) );
  torus_xbar_1b \genblk1[4].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[4]), .p2e(
        net2856), .p2s(net2856), .pi(i_data[4]), .w2e(w2e), .w2s(w2s), .wi(
        w[4]), .eo(e[4]), .so(s[4]) );
  torus_xbar_1b \genblk1[5].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[5]), .p2e(
        net2856), .p2s(net2856), .pi(i_data[5]), .w2e(w2e), .w2s(w2s), .wi(
        w[5]), .eo(e[5]), .so(s[5]) );
  torus_xbar_1b \genblk1[6].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[6]), .p2e(
        net2856), .p2s(net2856), .pi(i_data[6]), .w2e(w2e), .w2s(w2s), .wi(
        w[6]), .eo(e[6]), .so(s[6]) );
  torus_xbar_1b \genblk1[7].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[7]), .p2e(
        net2856), .p2s(net2856), .pi(i_data[7]), .w2e(w2e), .w2s(w2s), .wi(
        w[7]), .eo(e[7]), .so(s[7]) );
  torus_xbar_1b \genblk1[8].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[8]), .p2e(
        net2856), .p2s(net2856), .pi(i_data[8]), .w2e(w2e), .w2s(w2s), .wi(
        w[8]), .eo(e[8]), .so(s[8]) );
  torus_xbar_1b \genblk1[9].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[9]), .p2e(
        net2856), .p2s(net2856), .pi(i_data[9]), .w2e(w2e), .w2s(w2s), .wi(
        w[9]), .eo(e[9]), .so(s[9]) );
  torus_xbar_1b \genblk1[10].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[10]), .p2e(
        net2856), .p2s(net2856), .pi(i_data[10]), .w2e(w2e), .w2s(w2s), .wi(
        w[10]), .eo(e[10]), .so(s[10]) );
  torus_xbar_1b \genblk1[11].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[11]), .p2e(
        net2856), .p2s(net2856), .pi(i_data[11]), .w2e(w2e), .w2s(w2s), .wi(
        w[11]), .eo(e[11]), .so(s[11]) );
  torus_xbar_1b \genblk1[12].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[12]), .p2e(
        net2856), .p2s(net2856), .pi(i_data[12]), .w2e(w2e), .w2s(w2s), .wi(
        w[12]), .eo(e[12]), .so(s[12]) );
  torus_xbar_1b \genblk1[13].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[13]), .p2e(
        net2856), .p2s(net2856), .pi(i_data[13]), .w2e(w2e), .w2s(w2s), .wi(
        w[13]), .eo(e[13]), .so(s[13]) );
  torus_xbar_1b \genblk1[14].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[14]), .p2e(
        net2856), .p2s(net2856), .pi(i_data[14]), .w2e(w2e), .w2s(w2s), .wi(
        w[14]), .eo(e[14]), .so(s[14]) );
  torus_xbar_1b \genblk1[15].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[15]), .p2e(
        net2856), .p2s(net2856), .pi(i_data[15]), .w2e(w2e), .w2s(w2s), .wi(
        w[15]), .eo(e[15]), .so(s[15]) );
  torus_xbar_1b \genblk1[16].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[16]), .p2e(
        net2856), .p2s(net2856), .pi(i_data[16]), .w2e(w2e), .w2s(w2s), .wi(
        w[16]), .eo(e[16]), .so(s[16]) );
  torus_xbar_1b \genblk1[17].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[17]), .p2e(
        net2856), .p2s(net2856), .pi(i_data[17]), .w2e(w2e), .w2s(w2s), .wi(
        w[17]), .eo(e[17]), .so(s[17]) );
  torus_xbar_1b \genblk1[18].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[18]), .p2e(
        net2856), .p2s(net2856), .pi(i_data[18]), .w2e(w2e), .w2s(w2s), .wi(
        w[18]), .eo(e[18]), .so(s[18]) );
  torus_xbar_1b \genblk1[19].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[19]), .p2e(
        net2856), .p2s(net2856), .pi(i_data[19]), .w2e(w2e), .w2s(w2s), .wi(
        w[19]), .eo(e[19]), .so(s[19]) );
  torus_xbar_1b \genblk1[20].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[20]), .p2e(
        net2856), .p2s(net2856), .pi(i_data[20]), .w2e(w2e), .w2s(w2s), .wi(
        w[20]), .eo(e[20]), .so(s[20]) );
  torus_xbar_1b \genblk1[21].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[21]), .p2e(
        net2856), .p2s(net2856), .pi(i_data[21]), .w2e(w2e), .w2s(w2s), .wi(
        w[21]), .eo(e[21]), .so(s[21]) );
  torus_xbar_1b \genblk1[22].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[22]), .p2e(
        net2856), .p2s(net2856), .pi(i_data[22]), .w2e(w2e), .w2s(w2s), .wi(
        w[22]), .eo(e[22]), .so(s[22]) );
  torus_xbar_1b \genblk1[23].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[23]), .p2e(
        net2856), .p2s(net2856), .pi(i_data[23]), .w2e(w2e), .w2s(w2s), .wi(
        w[23]), .eo(e[23]), .so(s[23]) );
  torus_xbar_1b \genblk1[24].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[24]), .p2e(
        net2856), .p2s(net2856), .pi(i_data[24]), .w2e(w2e), .w2s(w2s), .wi(
        w[24]), .eo(e[24]), .so(s[24]) );
  torus_xbar_1b \genblk1[25].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[25]), .p2e(
        net2856), .p2s(net2856), .pi(i_data[25]), .w2e(w2e), .w2s(w2s), .wi(
        w[25]), .eo(e[25]), .so(s[25]) );
  torus_xbar_1b \genblk1[26].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[26]), .p2e(
        net2856), .p2s(net2856), .pi(i_data[26]), .w2e(w2e), .w2s(w2s), .wi(
        w[26]), .eo(e[26]), .so(s[26]) );
  torus_xbar_1b \genblk1[27].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[27]), .p2e(
        net2856), .p2s(net2856), .pi(i_data[27]), .w2e(w2e), .w2s(w2s), .wi(
        w[27]), .eo(e[27]), .so(s[27]) );
  torus_xbar_1b \genblk1[28].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[28]), .p2e(
        net2856), .p2s(net2856), .pi(i_data[28]), .w2e(w2e), .w2s(w2s), .wi(
        w[28]), .eo(e[28]), .so(s[28]) );
  torus_xbar_1b \genblk1[29].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[29]), .p2e(
        net2856), .p2s(net2856), .pi(i_data[29]), .w2e(w2e), .w2s(w2s), .wi(
        w[29]), .eo(e[29]), .so(s[29]) );
  torus_xbar_1b \genblk1[30].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[30]), .p2e(
        net2856), .p2s(net2856), .pi(i_data[30]), .w2e(w2e), .w2s(w2s), .wi(
        w[30]), .eo(e[30]), .so(s[30]) );
  torus_xbar_1b \genblk1[31].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[31]), .p2e(
        net2856), .p2s(net2856), .pi(i_data[31]), .w2e(w2e), .w2s(w2s), .wi(
        w[31]), .eo(e[31]), .so(s[31]) );
  torus_xbar_1b \genblk1[32].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[32]), .p2e(
        net2856), .p2s(net2856), .pi(i_y[0]), .w2e(w2e), .w2s(w2s), .wi(w[32]), 
        .eo(e[32]), .so(s[32]) );
  torus_xbar_1b \genblk1[33].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[33]), .p2e(
        net2856), .p2s(net2856), .pi(i_y[1]), .w2e(w2e), .w2s(w2s), .wi(w[33]), 
        .eo(e[33]), .so(s[33]) );
  torus_xbar_1b \genblk1[34].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[34]), .p2e(
        net2856), .p2s(net2856), .pi(i_x[0]), .w2e(w2e), .w2s(w2s), .wi(w[34]), 
        .eo(e[34]), .so(s[34]) );
  torus_xbar_1b \genblk1[35].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[35]), .p2e(
        net2856), .p2s(net2856), .pi(i_x[1]), .w2e(w2e), .w2s(w2s), .wi(w[35]), 
        .eo(e[35]), .so(s[35]) );
  OR3D1 U4 ( .A1(n_in_v), .A2(n[36]), .A3(i_v), .Z(n4) );
  dor_X_W2_Y_W2_X0_Y2 u_dor ( .n_x(n[35:34]), .n_y(n[33:32]), .n_v(n[36]), 
        .w_x(w[35:34]), .w_y(w[33:32]), .w_v(w[36]), .i_x(i_x), .i_y(i_y), 
        .i_v(i_v), .e_v(e[36]), .s_v(s[36]), .o_v(o_v_c), .n2s(n2s), .w2s(w2s), 
        .w2e(w2e), .i_ack(i_ack) );
  DFQD1 o_v_reg ( .D(N151), .CP(clk), .Q(o_v) );
  DFQD1 \s_out_data_reg[31]  ( .D(N108), .CP(clk), .Q(s_out_data[31]) );
  DFQD1 \s_out_data_reg[30]  ( .D(N107), .CP(clk), .Q(s_out_data[30]) );
  DFQD1 \s_out_data_reg[29]  ( .D(N106), .CP(clk), .Q(s_out_data[29]) );
  DFQD1 \s_out_data_reg[28]  ( .D(N105), .CP(clk), .Q(s_out_data[28]) );
  DFQD1 \s_out_data_reg[27]  ( .D(N104), .CP(clk), .Q(s_out_data[27]) );
  DFQD1 \s_out_data_reg[26]  ( .D(N103), .CP(clk), .Q(s_out_data[26]) );
  DFQD1 \s_out_data_reg[25]  ( .D(N102), .CP(clk), .Q(s_out_data[25]) );
  DFQD1 \s_out_data_reg[24]  ( .D(N101), .CP(clk), .Q(s_out_data[24]) );
  DFQD1 \s_out_data_reg[23]  ( .D(N100), .CP(clk), .Q(s_out_data[23]) );
  DFQD1 \s_out_data_reg[22]  ( .D(N99), .CP(clk), .Q(s_out_data[22]) );
  DFQD1 \s_out_data_reg[21]  ( .D(N98), .CP(clk), .Q(s_out_data[21]) );
  DFQD1 \s_out_data_reg[20]  ( .D(N97), .CP(clk), .Q(s_out_data[20]) );
  DFQD1 \s_out_data_reg[19]  ( .D(N96), .CP(clk), .Q(s_out_data[19]) );
  DFQD1 \s_out_data_reg[18]  ( .D(N95), .CP(clk), .Q(s_out_data[18]) );
  DFQD1 \s_out_x_reg[0]  ( .D(N111), .CP(clk), .Q(s_out_x[0]) );
  DFQD1 \s_out_y_reg[1]  ( .D(N110), .CP(clk), .Q(s_out_y[1]) );
  DFQD1 \s_out_x_reg[1]  ( .D(N112), .CP(clk), .Q(s_out_x[1]) );
  DFQD1 \s_out_y_reg[0]  ( .D(N109), .CP(clk), .Q(s_out_y[0]) );
  DFQD1 s_out_v_reg ( .D(N113), .CP(clk), .Q(s_out_v) );
  DFQD1 \e_out_data_reg[31]  ( .D(N145), .CP(clk), .Q(e_out_data[31]) );
  DFQD1 \e_out_data_reg[30]  ( .D(N144), .CP(clk), .Q(e_out_data[30]) );
  DFQD1 \e_out_data_reg[29]  ( .D(N143), .CP(clk), .Q(e_out_data[29]) );
  DFQD1 \e_out_data_reg[28]  ( .D(N142), .CP(clk), .Q(e_out_data[28]) );
  DFQD1 \e_out_data_reg[27]  ( .D(N141), .CP(clk), .Q(e_out_data[27]) );
  DFQD1 \e_out_data_reg[26]  ( .D(N140), .CP(clk), .Q(e_out_data[26]) );
  DFQD1 \e_out_data_reg[25]  ( .D(N139), .CP(clk), .Q(e_out_data[25]) );
  DFQD1 \e_out_data_reg[24]  ( .D(N138), .CP(clk), .Q(e_out_data[24]) );
  DFQD1 \e_out_data_reg[23]  ( .D(N137), .CP(clk), .Q(e_out_data[23]) );
  DFQD1 \e_out_data_reg[22]  ( .D(N136), .CP(clk), .Q(e_out_data[22]) );
  DFQD1 \e_out_data_reg[21]  ( .D(N135), .CP(clk), .Q(e_out_data[21]) );
  DFQD1 \e_out_data_reg[20]  ( .D(N134), .CP(clk), .Q(e_out_data[20]) );
  DFQD1 \e_out_data_reg[19]  ( .D(N133), .CP(clk), .Q(e_out_data[19]) );
  DFQD1 \e_out_data_reg[18]  ( .D(N132), .CP(clk), .Q(e_out_data[18]) );
  DFQD1 \e_out_data_reg[17]  ( .D(N131), .CP(clk), .Q(e_out_data[17]) );
  DFQD1 \e_out_data_reg[16]  ( .D(N130), .CP(clk), .Q(e_out_data[16]) );
  DFQD1 \e_out_data_reg[15]  ( .D(N129), .CP(clk), .Q(e_out_data[15]) );
  DFQD1 \e_out_data_reg[14]  ( .D(N128), .CP(clk), .Q(e_out_data[14]) );
  DFQD1 \e_out_data_reg[13]  ( .D(N127), .CP(clk), .Q(e_out_data[13]) );
  DFQD1 \e_out_data_reg[12]  ( .D(N126), .CP(clk), .Q(e_out_data[12]) );
  DFQD1 \e_out_data_reg[11]  ( .D(N125), .CP(clk), .Q(e_out_data[11]) );
  DFQD1 \e_out_data_reg[10]  ( .D(N124), .CP(clk), .Q(e_out_data[10]) );
  DFQD1 \e_out_data_reg[9]  ( .D(N123), .CP(clk), .Q(e_out_data[9]) );
  DFQD1 \e_out_data_reg[8]  ( .D(N122), .CP(clk), .Q(e_out_data[8]) );
  DFQD1 \e_out_data_reg[7]  ( .D(N121), .CP(clk), .Q(e_out_data[7]) );
  DFQD1 \e_out_data_reg[6]  ( .D(N120), .CP(clk), .Q(e_out_data[6]) );
  DFQD1 \e_out_data_reg[5]  ( .D(N119), .CP(clk), .Q(e_out_data[5]) );
  DFQD1 \e_out_data_reg[4]  ( .D(N118), .CP(clk), .Q(e_out_data[4]) );
  DFQD1 \e_out_data_reg[3]  ( .D(N117), .CP(clk), .Q(e_out_data[3]) );
  DFQD1 \e_out_data_reg[2]  ( .D(N116), .CP(clk), .Q(e_out_data[2]) );
  DFQD1 \e_out_data_reg[1]  ( .D(N115), .CP(clk), .Q(e_out_data[1]) );
  DFQD1 \e_out_data_reg[0]  ( .D(N114), .CP(clk), .Q(e_out_data[0]) );
  DFQD1 \e_out_y_reg[1]  ( .D(N147), .CP(clk), .Q(e_out_y[1]) );
  DFQD1 \e_out_y_reg[0]  ( .D(N146), .CP(clk), .Q(e_out_y[0]) );
  DFQD1 \e_out_x_reg[1]  ( .D(N149), .CP(clk), .Q(e_out_x[1]) );
  DFQD1 \e_out_x_reg[0]  ( .D(N148), .CP(clk), .Q(e_out_x[0]) );
  DFQD1 e_out_v_reg ( .D(N150), .CP(clk), .Q(e_out_v) );
  DFKCNQD1 \s_out_data_reg[17]  ( .CN(n1), .D(s[17]), .CP(clk), .Q(
        s_out_data[17]) );
  DFKCNQD1 \s_out_data_reg[16]  ( .CN(n1), .D(s[16]), .CP(clk), .Q(
        s_out_data[16]) );
  DFKCNQD1 \s_out_data_reg[15]  ( .CN(n1), .D(s[15]), .CP(clk), .Q(
        s_out_data[15]) );
  DFKCNQD1 \s_out_data_reg[14]  ( .CN(n1), .D(s[14]), .CP(clk), .Q(
        s_out_data[14]) );
  DFKCNQD1 \s_out_data_reg[13]  ( .CN(n1), .D(s[13]), .CP(clk), .Q(
        s_out_data[13]) );
  DFKCNQD1 \s_out_data_reg[12]  ( .CN(n1), .D(s[12]), .CP(clk), .Q(
        s_out_data[12]) );
  DFKCNQD1 \s_out_data_reg[11]  ( .CN(n1), .D(s[11]), .CP(clk), .Q(
        s_out_data[11]) );
  DFKCNQD1 \s_out_data_reg[10]  ( .CN(n1), .D(s[10]), .CP(clk), .Q(
        s_out_data[10]) );
  DFKCNQD1 \s_out_data_reg[9]  ( .CN(n1), .D(s[9]), .CP(clk), .Q(s_out_data[9]) );
  DFKCNQD1 \s_out_data_reg[8]  ( .CN(n1), .D(s[8]), .CP(clk), .Q(s_out_data[8]) );
  DFKCNQD1 \s_out_data_reg[7]  ( .CN(n1), .D(s[7]), .CP(clk), .Q(s_out_data[7]) );
  DFKCNQD1 \s_out_data_reg[6]  ( .CN(n1), .D(s[6]), .CP(clk), .Q(s_out_data[6]) );
  DFKCNQD1 \s_out_data_reg[5]  ( .CN(n1), .D(s[5]), .CP(clk), .Q(s_out_data[5]) );
  DFKCNQD1 \s_out_data_reg[4]  ( .CN(n1), .D(s[4]), .CP(clk), .Q(s_out_data[4]) );
  DFKCNQD1 \s_out_data_reg[3]  ( .CN(n1), .D(s[3]), .CP(clk), .Q(s_out_data[3]) );
  DFKCNQD1 \s_out_data_reg[2]  ( .CN(n1), .D(s[2]), .CP(clk), .Q(s_out_data[2]) );
  DFKCNQD1 \s_out_data_reg[1]  ( .CN(n1), .D(s[1]), .CP(clk), .Q(s_out_data[1]) );
  DFKCNQD1 \s_out_data_reg[0]  ( .CN(n1), .D(s[0]), .CP(clk), .Q(s_out_data[0]) );
  DFKCNQD1 \w_reg[19]  ( .CN(n1), .D(w_in_data[19]), .CP(clk), .Q(w[19]) );
  DFKCNQD1 \w_reg[18]  ( .CN(n1), .D(w_in_data[18]), .CP(clk), .Q(w[18]) );
  DFKCNQD1 \w_reg[17]  ( .CN(n1), .D(w_in_data[17]), .CP(clk), .Q(w[17]) );
  DFKCNQD1 \w_reg[16]  ( .CN(n1), .D(w_in_data[16]), .CP(clk), .Q(w[16]) );
  DFKCNQD1 \w_reg[15]  ( .CN(n1), .D(w_in_data[15]), .CP(clk), .Q(w[15]) );
  DFKCNQD1 \w_reg[14]  ( .CN(n1), .D(w_in_data[14]), .CP(clk), .Q(w[14]) );
  DFKCNQD1 \w_reg[13]  ( .CN(n1), .D(w_in_data[13]), .CP(clk), .Q(w[13]) );
  DFKCNQD1 \w_reg[12]  ( .CN(n1), .D(w_in_data[12]), .CP(clk), .Q(w[12]) );
  DFKCNQD1 \w_reg[11]  ( .CN(n1), .D(w_in_data[11]), .CP(clk), .Q(w[11]) );
  DFKCNQD1 \w_reg[10]  ( .CN(n1), .D(w_in_data[10]), .CP(clk), .Q(w[10]) );
  DFKCNQD1 \w_reg[9]  ( .CN(n1), .D(w_in_data[9]), .CP(clk), .Q(w[9]) );
  DFKCNQD1 \w_reg[35]  ( .CN(n1), .D(w_in_x[1]), .CP(clk), .Q(w[35]) );
  DFKCNQD1 \w_reg[34]  ( .CN(n1), .D(w_in_x[0]), .CP(clk), .Q(w[34]) );
  DFKCNQD1 \w_reg[33]  ( .CN(n1), .D(w_in_y[1]), .CP(clk), .Q(w[33]) );
  DFKCNQD1 \w_reg[32]  ( .CN(n1), .D(w_in_y[0]), .CP(clk), .Q(w[32]) );
  DFKCNQD1 \w_reg[31]  ( .CN(n1), .D(w_in_data[31]), .CP(clk), .Q(w[31]) );
  DFKCNQD1 \w_reg[30]  ( .CN(n1), .D(w_in_data[30]), .CP(clk), .Q(w[30]) );
  DFKCNQD1 \w_reg[29]  ( .CN(n1), .D(w_in_data[29]), .CP(clk), .Q(w[29]) );
  DFKCNQD1 \w_reg[28]  ( .CN(n1), .D(w_in_data[28]), .CP(clk), .Q(w[28]) );
  DFKCNQD1 \w_reg[27]  ( .CN(n1), .D(w_in_data[27]), .CP(clk), .Q(w[27]) );
  DFKCNQD1 \w_reg[26]  ( .CN(n1), .D(w_in_data[26]), .CP(clk), .Q(w[26]) );
  DFKCNQD1 \w_reg[25]  ( .CN(n1), .D(w_in_data[25]), .CP(clk), .Q(w[25]) );
  DFKCNQD1 \w_reg[24]  ( .CN(n1), .D(w_in_data[24]), .CP(clk), .Q(w[24]) );
  DFKCNQD1 \w_reg[23]  ( .CN(n1), .D(w_in_data[23]), .CP(clk), .Q(w[23]) );
  DFKCNQD1 \w_reg[22]  ( .CN(n1), .D(w_in_data[22]), .CP(clk), .Q(w[22]) );
  DFKCNQD1 \w_reg[21]  ( .CN(n1), .D(w_in_data[21]), .CP(clk), .Q(w[21]) );
  DFKCNQD1 \w_reg[20]  ( .CN(n1), .D(w_in_data[20]), .CP(clk), .Q(w[20]) );
  DFKCNQD1 \w_reg[8]  ( .CN(n1), .D(w_in_data[8]), .CP(clk), .Q(w[8]) );
  DFKCNQD1 \w_reg[7]  ( .CN(n1), .D(w_in_data[7]), .CP(clk), .Q(w[7]) );
  DFKCNQD1 \w_reg[6]  ( .CN(n1), .D(w_in_data[6]), .CP(clk), .Q(w[6]) );
  DFKCNQD1 \w_reg[5]  ( .CN(n1), .D(w_in_data[5]), .CP(clk), .Q(w[5]) );
  DFKCNQD1 \w_reg[4]  ( .CN(n1), .D(w_in_data[4]), .CP(clk), .Q(w[4]) );
  DFKCNQD1 \w_reg[3]  ( .CN(n1), .D(w_in_data[3]), .CP(clk), .Q(w[3]) );
  DFKCNQD1 \w_reg[2]  ( .CN(n1), .D(w_in_data[2]), .CP(clk), .Q(w[2]) );
  DFKCNQD1 \w_reg[1]  ( .CN(n1), .D(w_in_data[1]), .CP(clk), .Q(w[1]) );
  DFKCNQD1 \w_reg[0]  ( .CN(n1), .D(w_in_data[0]), .CP(clk), .Q(w[0]) );
  DFKCNQD1 \n_reg[6]  ( .CN(n1), .D(n_in_data[6]), .CP(clk), .Q(n[6]) );
  DFKCNQD1 \n_reg[10]  ( .CN(n1), .D(n_in_data[10]), .CP(clk), .Q(n[10]) );
  DFKCNQD1 \n_reg[9]  ( .CN(n1), .D(n_in_data[9]), .CP(clk), .Q(n[9]) );
  DFKCNQD1 \n_reg[7]  ( .CN(n1), .D(n_in_data[7]), .CP(clk), .Q(n[7]) );
  DFKCNQD1 \n_reg[12]  ( .CN(n1), .D(n_in_data[12]), .CP(clk), .Q(n[12]) );
  DFKCNQD1 \n_reg[11]  ( .CN(n1), .D(n_in_data[11]), .CP(clk), .Q(n[11]) );
  DFKCNQD1 \n_reg[8]  ( .CN(n1), .D(n_in_data[8]), .CP(clk), .Q(n[8]) );
  DFKCNQD1 \n_reg[30]  ( .CN(n1), .D(n_in_data[30]), .CP(clk), .Q(n[30]) );
  DFKCNQD1 \n_reg[29]  ( .CN(n1), .D(n_in_data[29]), .CP(clk), .Q(n[29]) );
  DFKCNQD1 \n_reg[28]  ( .CN(n1), .D(n_in_data[28]), .CP(clk), .Q(n[28]) );
  DFKCNQD1 \n_reg[27]  ( .CN(n1), .D(n_in_data[27]), .CP(clk), .Q(n[27]) );
  DFKCNQD1 \n_reg[26]  ( .CN(n1), .D(n_in_data[26]), .CP(clk), .Q(n[26]) );
  DFKCNQD1 \n_reg[25]  ( .CN(n1), .D(n_in_data[25]), .CP(clk), .Q(n[25]) );
  DFKCNQD1 \n_reg[24]  ( .CN(n1), .D(n_in_data[24]), .CP(clk), .Q(n[24]) );
  DFKCNQD1 \n_reg[1]  ( .CN(n1), .D(n_in_data[1]), .CP(clk), .Q(n[1]) );
  DFKCNQD1 \n_reg[3]  ( .CN(n1), .D(n_in_data[3]), .CP(clk), .Q(n[3]) );
  DFKCNQD1 \n_reg[31]  ( .CN(n1), .D(n_in_data[31]), .CP(clk), .Q(n[31]) );
  DFKCNQD1 \n_reg[23]  ( .CN(n1), .D(n_in_data[23]), .CP(clk), .Q(n[23]) );
  DFKCNQD1 \n_reg[22]  ( .CN(n1), .D(n_in_data[22]), .CP(clk), .Q(n[22]) );
  DFKCNQD1 \n_reg[21]  ( .CN(n1), .D(n_in_data[21]), .CP(clk), .Q(n[21]) );
  DFKCNQD1 \n_reg[20]  ( .CN(n1), .D(n_in_data[20]), .CP(clk), .Q(n[20]) );
  DFKCNQD1 \n_reg[19]  ( .CN(n1), .D(n_in_data[19]), .CP(clk), .Q(n[19]) );
  DFKCNQD1 \n_reg[18]  ( .CN(n1), .D(n_in_data[18]), .CP(clk), .Q(n[18]) );
  DFKCNQD1 \n_reg[17]  ( .CN(n1), .D(n_in_data[17]), .CP(clk), .Q(n[17]) );
  DFKCNQD1 \n_reg[16]  ( .CN(n1), .D(n_in_data[16]), .CP(clk), .Q(n[16]) );
  DFKCNQD1 \n_reg[15]  ( .CN(n1), .D(n_in_data[15]), .CP(clk), .Q(n[15]) );
  DFKCNQD1 \n_reg[14]  ( .CN(n1), .D(n_in_data[14]), .CP(clk), .Q(n[14]) );
  DFKCNQD1 \n_reg[13]  ( .CN(n1), .D(n_in_data[13]), .CP(clk), .Q(n[13]) );
  DFKCNQD1 \n_reg[5]  ( .CN(n1), .D(n_in_data[5]), .CP(clk), .Q(n[5]) );
  DFKCNQD1 \n_reg[4]  ( .CN(n1), .D(n_in_data[4]), .CP(clk), .Q(n[4]) );
  DFKCNQD1 \n_reg[2]  ( .CN(n1), .D(n_in_data[2]), .CP(clk), .Q(n[2]) );
  DFKCNQD1 \n_reg[36]  ( .CN(n1), .D(n_in_v), .CP(clk), .Q(n[36]) );
  DFKCNQD1 \w_reg[36]  ( .CN(n1), .D(w_in_v), .CP(clk), .Q(w[36]) );
  DFKCNQD1 \n_reg[0]  ( .CN(n1), .D(n_in_data[0]), .CP(clk), .Q(n[0]) );
  DFKCNQD2 \n_reg[33]  ( .CN(n1), .D(n_in_y[1]), .CP(clk), .Q(n[33]) );
  DFKCNQD2 \n_reg[35]  ( .CN(n1), .D(n_in_x[1]), .CP(clk), .Q(n[35]) );
  DFKCNQD2 \n_reg[34]  ( .CN(n1), .D(n_in_x[0]), .CP(clk), .Q(n[34]) );
  DFKCNQD2 \n_reg[32]  ( .CN(n1), .D(n_in_y[0]), .CP(clk), .Q(n[32]) );
  INVD2 U3 ( .I(rst), .ZN(n1) );
  INR2D1 U5 ( .A1(e[36]), .B1(n19), .ZN(N150) );
  low_swing_rx U6 ( .i(n6), .o(n16) );
  low_swing_rx U7 ( .i(n6), .o(n17) );
  low_swing_rx U8 ( .i(n7), .o(n18) );
  low_swing_rx U9 ( .i(n8), .o(n19) );
  low_swing_rx U10 ( .i(n9), .o(n20) );
  NR2D1 U11 ( .A1(n21), .A2(n22), .ZN(N113) );
  NR2D1 U12 ( .A1(n21), .A2(n23), .ZN(N151) );
  NR4D0 U13 ( .A1(n3), .A2(n4), .A3(e_out_v), .A4(e[36]), .ZN(done) );
  low_swing_rx U14 ( .i(n2), .o(n15) );
  low_swing_rx U15 ( .i(n2), .o(n14) );
  low_swing_rx U16 ( .i(n12), .o(n6) );
  low_swing_rx U17 ( .i(n12), .o(n7) );
  low_swing_rx U18 ( .i(n12), .o(n8) );
  low_swing_rx U19 ( .i(n11), .o(n9) );
  low_swing_rx U20 ( .i(n10), .o(n21) );
  low_swing_rx U21 ( .i(n11), .o(n10) );
  INVD1 U22 ( .I(s[36]), .ZN(n22) );
  INVD1 U23 ( .I(o_v_c), .ZN(n23) );
  INR2D0 U24 ( .A1(e[1]), .B1(n15), .ZN(N115) );
  INR2D0 U25 ( .A1(e[2]), .B1(n15), .ZN(N116) );
  INR2D0 U26 ( .A1(e[3]), .B1(n14), .ZN(N117) );
  INR2D0 U27 ( .A1(e[4]), .B1(n15), .ZN(N118) );
  INR2D0 U28 ( .A1(e[5]), .B1(n14), .ZN(N119) );
  INR2D0 U29 ( .A1(e[6]), .B1(n14), .ZN(N120) );
  INR2D0 U30 ( .A1(e[7]), .B1(n14), .ZN(N121) );
  INR2D0 U31 ( .A1(e[8]), .B1(n14), .ZN(N122) );
  INR2D0 U32 ( .A1(e[9]), .B1(n14), .ZN(N123) );
  INR2D0 U33 ( .A1(e[10]), .B1(n14), .ZN(N124) );
  INR2D0 U34 ( .A1(e[11]), .B1(n14), .ZN(N125) );
  INR2D0 U35 ( .A1(e[12]), .B1(n18), .ZN(N126) );
  INR2D0 U36 ( .A1(e[13]), .B1(n18), .ZN(N127) );
  INR2D0 U37 ( .A1(e[14]), .B1(n17), .ZN(N128) );
  INR2D0 U38 ( .A1(e[15]), .B1(n18), .ZN(N129) );
  INR2D0 U39 ( .A1(e[16]), .B1(n17), .ZN(N130) );
  INR2D0 U40 ( .A1(e[17]), .B1(n17), .ZN(N131) );
  INR2D0 U41 ( .A1(e[18]), .B1(n17), .ZN(N132) );
  INR2D0 U42 ( .A1(e[19]), .B1(n17), .ZN(N133) );
  INR2D0 U43 ( .A1(e[20]), .B1(n17), .ZN(N134) );
  INR2D0 U44 ( .A1(e[21]), .B1(n17), .ZN(N135) );
  INR2D0 U45 ( .A1(e[22]), .B1(n17), .ZN(N136) );
  INR2D0 U46 ( .A1(e[23]), .B1(n17), .ZN(N137) );
  INR2D0 U47 ( .A1(e[24]), .B1(n17), .ZN(N138) );
  INR2D0 U48 ( .A1(e[25]), .B1(n16), .ZN(N139) );
  INR2D0 U49 ( .A1(e[26]), .B1(n16), .ZN(N140) );
  INR2D0 U50 ( .A1(e[27]), .B1(n16), .ZN(N141) );
  INR2D0 U51 ( .A1(e[28]), .B1(n16), .ZN(N142) );
  INR2D0 U52 ( .A1(e[29]), .B1(n16), .ZN(N143) );
  INR2D0 U53 ( .A1(e[30]), .B1(n16), .ZN(N144) );
  INR2D0 U54 ( .A1(e[31]), .B1(n16), .ZN(N145) );
  INR2D0 U55 ( .A1(e[34]), .B1(n19), .ZN(N148) );
  INR2D0 U56 ( .A1(e[35]), .B1(n19), .ZN(N149) );
  INR2D0 U57 ( .A1(e[0]), .B1(n15), .ZN(N114) );
  INR2D0 U58 ( .A1(e[32]), .B1(n16), .ZN(N146) );
  INR2D0 U59 ( .A1(e[33]), .B1(n16), .ZN(N147) );
  INR2D0 U60 ( .A1(s[18]), .B1(n20), .ZN(N95) );
  INR2D0 U61 ( .A1(s[19]), .B1(n20), .ZN(N96) );
  INR2D0 U62 ( .A1(s[20]), .B1(n20), .ZN(N97) );
  INR2D0 U63 ( .A1(s[21]), .B1(n20), .ZN(N98) );
  INR2D0 U64 ( .A1(s[22]), .B1(n18), .ZN(N99) );
  INR2D0 U65 ( .A1(s[23]), .B1(n19), .ZN(N100) );
  INR2D0 U66 ( .A1(s[24]), .B1(n14), .ZN(N101) );
  INR2D0 U67 ( .A1(s[25]), .B1(n16), .ZN(N102) );
  INR2D0 U68 ( .A1(s[26]), .B1(n14), .ZN(N103) );
  INR2D0 U69 ( .A1(s[27]), .B1(n15), .ZN(N104) );
  INR2D0 U70 ( .A1(s[28]), .B1(n16), .ZN(N105) );
  INR2D0 U71 ( .A1(s[29]), .B1(n15), .ZN(N106) );
  INR2D0 U72 ( .A1(s[30]), .B1(n16), .ZN(N107) );
  INR2D0 U73 ( .A1(s[31]), .B1(n15), .ZN(N108) );
  INR2D0 U74 ( .A1(s[33]), .B1(n15), .ZN(N110) );
  INR2D0 U75 ( .A1(s[35]), .B1(n15), .ZN(N112) );
  INR2D0 U76 ( .A1(s[34]), .B1(n15), .ZN(N111) );
  INR2D0 U77 ( .A1(s[32]), .B1(n15), .ZN(N109) );
  IND4D1 U78 ( .A1(o_v), .B1(n22), .B2(n23), .B3(n5), .ZN(n3) );
  NR3D0 U79 ( .A1(s_out_v), .A2(w_in_v), .A3(w[36]), .ZN(n5) );
  low_swing_rx U80 ( .i(n13), .o(n2) );
  low_swing_rx U81 ( .i(rst), .o(n13) );
  low_swing_rx U82 ( .i(rst), .o(n12) );
  low_swing_rx U83 ( .i(rst), .o(n11) );
  TIEL U84 ( .ZN(net2856) );
endmodule


module token_bucket_SIGMA3_RATE20_8 ( clk, rst, consume, token_available );
  input clk, rst, consume;
  output token_available;
  wire   N4, N5, N6, N7, N8, N9, N34, N35, N36, N37, \r62/carry[4] ,
         \r62/carry[3] , \r62/carry[2] , n1, n2, n3, n11, n12, n13, n14, n15,
         n16, n17, n18;
  wire   [4:0] rate_counter;
  wire   [1:0] number_tokens;

  OR2D1 U3 ( .A1(number_tokens[0]), .A2(number_tokens[1]), .Z(token_available)
         );
  CKXOR2D1 U6 ( .A1(n15), .A2(number_tokens[1]), .Z(n17) );
  XNR2D1 U11 ( .A1(number_tokens[0]), .A2(N9), .ZN(n14) );
  DFQD1 \number_tokens_reg[0]  ( .D(n12), .CP(clk), .Q(number_tokens[0]) );
  DFQD1 \number_tokens_reg[1]  ( .D(n13), .CP(clk), .Q(number_tokens[1]) );
  DFQD1 \rate_counter_reg[3]  ( .D(N37), .CP(clk), .Q(rate_counter[3]) );
  DFQD1 \rate_counter_reg[2]  ( .D(N36), .CP(clk), .Q(rate_counter[2]) );
  DFQD1 \rate_counter_reg[1]  ( .D(N35), .CP(clk), .Q(rate_counter[1]) );
  DFQD1 \rate_counter_reg[0]  ( .D(N34), .CP(clk), .Q(rate_counter[0]) );
  DFKCNQD1 \rate_counter_reg[4]  ( .CN(n1), .D(N8), .CP(clk), .Q(
        rate_counter[4]) );
  CKND0 U4 ( .I(rst), .ZN(n1) );
  ND2D1 U5 ( .A1(consume), .A2(n14), .ZN(n15) );
  OAI211D1 U7 ( .A1(consume), .A2(n14), .B(n15), .C(n16), .ZN(n12) );
  INVD1 U8 ( .I(n18), .ZN(n11) );
  INR2D1 U9 ( .A1(N7), .B1(n2), .ZN(N37) );
  INR2D1 U10 ( .A1(N6), .B1(n2), .ZN(N36) );
  INR2D1 U12 ( .A1(N5), .B1(n2), .ZN(N35) );
  INR2D1 U13 ( .A1(N4), .B1(n2), .ZN(N34) );
  OAI221D0 U14 ( .A1(consume), .A2(n18), .B1(n11), .B2(n17), .C(n16), .ZN(n13)
         );
  HA1D0 U15 ( .A(rate_counter[2]), .B(\r62/carry[2] ), .CO(\r62/carry[3] ), 
        .S(N6) );
  HA1D0 U16 ( .A(rate_counter[1]), .B(rate_counter[0]), .CO(\r62/carry[2] ), 
        .S(N5) );
  HA1D0 U17 ( .A(rate_counter[3]), .B(\r62/carry[3] ), .CO(\r62/carry[4] ), 
        .S(N7) );
  AOI21D1 U18 ( .A1(n11), .A2(number_tokens[1]), .B(n2), .ZN(n16) );
  ND2D1 U19 ( .A1(number_tokens[0]), .A2(N9), .ZN(n18) );
  INVD1 U20 ( .I(rate_counter[0]), .ZN(N4) );
  low_swing_rx U21 ( .i(rst), .o(n2) );
  CKXOR2D0 U22 ( .A1(\r62/carry[4] ), .A2(rate_counter[4]), .Z(N8) );
  CKND2D0 U23 ( .A1(N8), .A2(N6), .ZN(n3) );
  NR4D0 U24 ( .A1(n3), .A2(N4), .A3(N7), .A4(N5), .ZN(N9) );
endmodule


module client_SIGMA3_RATE20_VC_W3_X_W2_Y_W2_X0_Y2_D_W32_N_PACKETS128 ( clk, 
        rst, i_ack, i_v, i_vc, i_x, i_y, i_data, i_b, done, o_v, o_x, o_y, 
        o_data );
  output [2:0] i_vc;
  output [1:0] i_x;
  output [1:0] i_y;
  output [31:0] i_data;
  output [2:0] i_b;
  input [1:0] o_x;
  input [1:0] o_y;
  input [31:0] o_data;
  input clk, rst, i_ack, o_v;
  output i_v, done;
  wire   \*Logic0* , i_v, token_avail, n9, n10, n11, n12, n13, n14, n15, n16,
         n17, n18, n19, n20, n21, n22, n23, n24, n25, n26, n27, n28, n29, n30,
         n31, n32, n33, n34, n35, n36, n37, n38, n39, n40, n41, n42, n43, n44,
         n45, n46, n47, n48, n49, n50, n51, n52, n53, n54, n55, n56, n57, n58,
         n59, n60, n61, n62, n1, n2, n3, n4, n5, n6, n7, n8;
  assign done = \*Logic0* ;
  assign i_b[1] = \*Logic0* ;
  assign i_b[2] = \*Logic0* ;
  assign i_b[0] = i_v;

  MOAI22D1 U3 ( .A1(n9), .A2(n8), .B1(i_y[0]), .B2(n10), .ZN(n23) );
  CKXOR2D1 U4 ( .A1(n11), .A2(o_y[0]), .Z(n9) );
  MOAI22D1 U5 ( .A1(n12), .A2(n8), .B1(i_y[1]), .B2(n10), .ZN(n24) );
  CKXOR2D1 U6 ( .A1(o_y[1]), .A2(n13), .Z(n12) );
  MOAI22D1 U10 ( .A1(n16), .A2(n8), .B1(i_x[1]), .B2(n10), .ZN(n26) );
  CKXOR2D1 U11 ( .A1(o_x[1]), .A2(n17), .Z(n16) );
  CKXOR2D1 U17 ( .A1(n7), .A2(o_data[0]), .Z(n18) );
  AN2XD1 U51 ( .A1(o_v), .A2(n14), .Z(n21) );
  AO21D1 U52 ( .A1(n7), .A2(n14), .B(n10), .Z(n62) );
  token_bucket_SIGMA3_RATE20_8 regulator ( .clk(clk), .rst(rst), .consume(n7), 
        .token_available(token_avail) );
  DFQD1 \i_vc_r_reg[2]  ( .D(n29), .CP(clk), .Q(i_vc[2]) );
  DFQD1 \i_vc_r_reg[1]  ( .D(n28), .CP(clk), .Q(i_vc[1]) );
  DFQD1 \i_vc_r_reg[0]  ( .D(n27), .CP(clk), .Q(i_vc[0]) );
  DFQD1 \i_d_r_reg[31]  ( .D(n30), .CP(clk), .Q(i_data[31]) );
  DFQD1 \i_d_r_reg[30]  ( .D(n31), .CP(clk), .Q(i_data[30]) );
  DFQD1 \i_d_r_reg[29]  ( .D(n32), .CP(clk), .Q(i_data[29]) );
  DFQD1 \i_d_r_reg[28]  ( .D(n33), .CP(clk), .Q(i_data[28]) );
  DFQD1 \i_d_r_reg[27]  ( .D(n34), .CP(clk), .Q(i_data[27]) );
  DFQD1 \i_d_r_reg[26]  ( .D(n35), .CP(clk), .Q(i_data[26]) );
  DFQD1 \i_d_r_reg[25]  ( .D(n36), .CP(clk), .Q(i_data[25]) );
  DFQD1 \i_d_r_reg[24]  ( .D(n37), .CP(clk), .Q(i_data[24]) );
  DFQD1 \i_d_r_reg[23]  ( .D(n38), .CP(clk), .Q(i_data[23]) );
  DFQD1 \i_d_r_reg[22]  ( .D(n39), .CP(clk), .Q(i_data[22]) );
  DFQD1 \i_d_r_reg[21]  ( .D(n40), .CP(clk), .Q(i_data[21]) );
  DFQD1 \i_d_r_reg[20]  ( .D(n41), .CP(clk), .Q(i_data[20]) );
  DFQD1 \i_d_r_reg[19]  ( .D(n42), .CP(clk), .Q(i_data[19]) );
  DFQD1 \i_d_r_reg[18]  ( .D(n43), .CP(clk), .Q(i_data[18]) );
  DFQD1 \i_d_r_reg[17]  ( .D(n44), .CP(clk), .Q(i_data[17]) );
  DFQD1 \i_d_r_reg[16]  ( .D(n45), .CP(clk), .Q(i_data[16]) );
  DFQD1 \i_d_r_reg[15]  ( .D(n46), .CP(clk), .Q(i_data[15]) );
  DFQD1 \i_d_r_reg[14]  ( .D(n47), .CP(clk), .Q(i_data[14]) );
  DFQD1 \i_d_r_reg[13]  ( .D(n48), .CP(clk), .Q(i_data[13]) );
  DFQD1 \i_d_r_reg[12]  ( .D(n49), .CP(clk), .Q(i_data[12]) );
  DFQD1 \i_d_r_reg[11]  ( .D(n50), .CP(clk), .Q(i_data[11]) );
  DFQD1 \i_d_r_reg[10]  ( .D(n51), .CP(clk), .Q(i_data[10]) );
  DFQD1 \i_d_r_reg[9]  ( .D(n52), .CP(clk), .Q(i_data[9]) );
  DFQD1 \i_d_r_reg[8]  ( .D(n53), .CP(clk), .Q(i_data[8]) );
  DFQD1 \i_d_r_reg[7]  ( .D(n54), .CP(clk), .Q(i_data[7]) );
  DFQD1 \i_d_r_reg[6]  ( .D(n55), .CP(clk), .Q(i_data[6]) );
  DFQD1 \i_d_r_reg[5]  ( .D(n56), .CP(clk), .Q(i_data[5]) );
  DFQD1 \i_d_r_reg[4]  ( .D(n57), .CP(clk), .Q(i_data[4]) );
  DFQD1 \i_d_r_reg[3]  ( .D(n58), .CP(clk), .Q(i_data[3]) );
  DFQD1 \i_d_r_reg[2]  ( .D(n59), .CP(clk), .Q(i_data[2]) );
  DFQD1 \i_d_r_reg[1]  ( .D(n60), .CP(clk), .Q(i_data[1]) );
  DFQD1 \i_d_r_reg[0]  ( .D(n61), .CP(clk), .Q(i_data[0]) );
  DFQD1 \i_y_r_reg[1]  ( .D(n24), .CP(clk), .Q(i_y[1]) );
  DFQD1 \i_y_r_reg[0]  ( .D(n23), .CP(clk), .Q(i_y[0]) );
  DFQD1 \i_x_r_reg[1]  ( .D(n26), .CP(clk), .Q(i_x[1]) );
  DFQD1 \i_x_r_reg[0]  ( .D(n25), .CP(clk), .Q(i_x[0]) );
  DFQD1 waiting_for_ack_reg ( .D(n62), .CP(clk), .Q(i_v) );
  low_swing_rx U7 ( .i(n21), .o(n1) );
  low_swing_rx U8 ( .i(n21), .o(n2) );
  low_swing_rx U9 ( .i(n21), .o(n3) );
  low_swing_rx U12 ( .i(n20), .o(n6) );
  low_swing_rx U13 ( .i(n20), .o(n5) );
  low_swing_rx U14 ( .i(n20), .o(n4) );
  INVD1 U15 ( .I(n11), .ZN(n7) );
  OAI21D1 U16 ( .A1(n7), .A2(n18), .B(n14), .ZN(n19) );
  INVD1 U18 ( .I(n14), .ZN(n8) );
  INR2D1 U19 ( .A1(n22), .B1(rst), .ZN(n14) );
  IND2D1 U20 ( .A1(i_ack), .B1(i_v), .ZN(n22) );
  AO22D0 U21 ( .A1(i_data[1]), .A2(n6), .B1(o_data[1]), .B2(n1), .Z(n60) );
  AO22D0 U22 ( .A1(i_data[2]), .A2(n6), .B1(o_data[2]), .B2(n1), .Z(n59) );
  AO22D0 U23 ( .A1(i_data[3]), .A2(n6), .B1(o_data[3]), .B2(n1), .Z(n58) );
  AO22D0 U24 ( .A1(i_data[4]), .A2(n6), .B1(o_data[4]), .B2(n1), .Z(n57) );
  AO22D0 U25 ( .A1(i_data[5]), .A2(n6), .B1(o_data[5]), .B2(n1), .Z(n56) );
  AO22D0 U26 ( .A1(i_data[6]), .A2(n6), .B1(o_data[6]), .B2(n1), .Z(n55) );
  AO22D0 U27 ( .A1(i_data[7]), .A2(n6), .B1(o_data[7]), .B2(n1), .Z(n54) );
  AO22D0 U28 ( .A1(i_data[8]), .A2(n5), .B1(o_data[8]), .B2(n1), .Z(n53) );
  AO22D0 U29 ( .A1(i_data[9]), .A2(n5), .B1(o_data[9]), .B2(n1), .Z(n52) );
  AO22D0 U30 ( .A1(i_data[10]), .A2(n5), .B1(o_data[10]), .B2(n1), .Z(n51) );
  AO22D0 U31 ( .A1(i_data[11]), .A2(n5), .B1(o_data[11]), .B2(n1), .Z(n50) );
  AO22D0 U32 ( .A1(i_data[12]), .A2(n5), .B1(o_data[12]), .B2(n1), .Z(n49) );
  AO22D0 U33 ( .A1(i_data[13]), .A2(n5), .B1(o_data[13]), .B2(n2), .Z(n48) );
  AO22D0 U34 ( .A1(i_data[14]), .A2(n5), .B1(o_data[14]), .B2(n2), .Z(n47) );
  AO22D0 U35 ( .A1(i_data[15]), .A2(n5), .B1(o_data[15]), .B2(n2), .Z(n46) );
  AO22D0 U36 ( .A1(i_data[16]), .A2(n5), .B1(o_data[16]), .B2(n2), .Z(n45) );
  AO22D0 U37 ( .A1(i_data[17]), .A2(n5), .B1(o_data[17]), .B2(n2), .Z(n44) );
  AO22D0 U38 ( .A1(i_data[18]), .A2(n5), .B1(o_data[18]), .B2(n2), .Z(n43) );
  AO22D0 U39 ( .A1(i_data[19]), .A2(n5), .B1(o_data[19]), .B2(n2), .Z(n42) );
  AO22D0 U40 ( .A1(i_data[20]), .A2(n4), .B1(o_data[20]), .B2(n2), .Z(n41) );
  AO22D0 U41 ( .A1(i_data[21]), .A2(n4), .B1(o_data[21]), .B2(n2), .Z(n40) );
  AO22D0 U42 ( .A1(i_data[22]), .A2(n4), .B1(o_data[22]), .B2(n2), .Z(n39) );
  AO22D0 U43 ( .A1(i_data[23]), .A2(n4), .B1(o_data[23]), .B2(n2), .Z(n38) );
  AO22D0 U44 ( .A1(i_data[24]), .A2(n4), .B1(o_data[24]), .B2(n2), .Z(n37) );
  AO22D0 U45 ( .A1(i_data[25]), .A2(n4), .B1(o_data[25]), .B2(n2), .Z(n36) );
  AO22D0 U46 ( .A1(i_data[26]), .A2(n4), .B1(o_data[26]), .B2(n3), .Z(n35) );
  AO22D0 U47 ( .A1(i_data[27]), .A2(n4), .B1(o_data[27]), .B2(n3), .Z(n34) );
  AO22D0 U48 ( .A1(i_data[28]), .A2(n4), .B1(o_data[28]), .B2(n3), .Z(n33) );
  AO22D0 U49 ( .A1(i_data[29]), .A2(n4), .B1(o_data[29]), .B2(n3), .Z(n32) );
  AO22D0 U50 ( .A1(i_data[30]), .A2(n4), .B1(o_data[30]), .B2(n3), .Z(n31) );
  AO22D0 U53 ( .A1(i_data[31]), .A2(n4), .B1(o_data[31]), .B2(n3), .Z(n30) );
  AO22D0 U54 ( .A1(o_data[0]), .A2(n1), .B1(i_data[0]), .B2(n6), .Z(n61) );
  NR2D1 U55 ( .A1(rst), .A2(n14), .ZN(n20) );
  ND2D1 U56 ( .A1(token_avail), .A2(n22), .ZN(n11) );
  ND2D1 U57 ( .A1(n7), .A2(o_y[0]), .ZN(n13) );
  IOA21D1 U58 ( .A1(i_vc[1]), .A2(n10), .B(n19), .ZN(n28) );
  IOA21D1 U59 ( .A1(i_vc[2]), .A2(n10), .B(n19), .ZN(n29) );
  AO22D0 U60 ( .A1(n18), .A2(n14), .B1(i_vc[0]), .B2(n10), .Z(n27) );
  AO22D0 U61 ( .A1(i_x[0]), .A2(n10), .B1(n14), .B2(n15), .Z(n25) );
  XOR3D1 U62 ( .A1(o_x[0]), .A2(o_v), .A3(i_ack), .Z(n15) );
  NR2D1 U63 ( .A1(n22), .A2(rst), .ZN(n10) );
  ND2D1 U64 ( .A1(i_ack), .A2(o_v), .ZN(n17) );
  TIEL U65 ( .ZN(\*Logic0* ) );
endmodule


module dor_X_W2_Y_W2_X1_Y2 ( n_x, n_y, n_v, w_x, w_y, w_v, i_x, i_y, i_v, e_v, 
        s_v, o_v, n2s, w2s, w2e, i_ack );
  input [1:0] n_x;
  input [1:0] n_y;
  input [1:0] w_x;
  input [1:0] w_y;
  input [1:0] i_x;
  input [1:0] i_y;
  input n_v, w_v, i_v;
  output e_v, s_v, o_v, n2s, w2s, w2e, i_ack;
  wire   i_v, n6, n7, n8, n9, n10, n11, n12, n13, n1, n2, n5, n14, n15;
  assign i_ack = i_v;

  IIND4D0 U3 ( .A1(n_y[0]), .A2(n_x[1]), .B1(n_y[1]), .B2(n_x[0]), .ZN(n9) );
  INVD1 U4 ( .I(n1), .ZN(w2s) );
  ND2D1 U5 ( .A1(n10), .A2(n11), .ZN(n8) );
  OR2D1 U6 ( .A1(n14), .A2(n13), .Z(n1) );
  OAI21D1 U7 ( .A1(n14), .A2(n2), .B(n6), .ZN(w2e) );
  OAI211D1 U8 ( .A1(n10), .A2(n5), .B(n6), .C(n2), .ZN(e_v) );
  INVD1 U9 ( .I(n2s), .ZN(n2) );
  IND3D1 U10 ( .A1(i_y[0]), .B1(n10), .B2(i_y[1]), .ZN(n11) );
  INR2D1 U11 ( .A1(i_x[0]), .B1(i_x[1]), .ZN(n10) );
  OAI222D0 U12 ( .A1(n7), .A2(n1), .B1(n5), .B2(n8), .C1(n15), .C2(n2), .ZN(
        s_v) );
  INR2D1 U13 ( .A1(w_y[1]), .B1(w_y[0]), .ZN(n7) );
  INVD1 U14 ( .I(n9), .ZN(n15) );
  OAI222D0 U15 ( .A1(n1), .A2(n12), .B1(n5), .B2(n11), .C1(n2), .C2(n9), .ZN(
        o_v) );
  IND2D1 U16 ( .A1(w_y[0]), .B1(w_y[1]), .ZN(n12) );
  IND2D1 U17 ( .A1(w_x[1]), .B1(w_x[0]), .ZN(n13) );
  INVD1 U18 ( .I(w_v), .ZN(n14) );
  ND2D1 U19 ( .A1(w_v), .A2(n13), .ZN(n6) );
  low_swing_rx U20 ( .i(n_v), .o(n2s) );
  INVD1 U21 ( .I(i_v), .ZN(n5) );
endmodule


module torus_switch_X_W2_Y_W2_D_W32_X1_Y2 ( clk, rst, n_in_v, n_in_x, n_in_y, 
        n_in_data, w_in_v, w_in_x, w_in_y, w_in_data, i_v, i_x, i_y, i_data, 
        i_ack, o_v, s_out_v, s_out_x, s_out_y, s_out_data, e_out_v, e_out_x, 
        e_out_y, e_out_data, done );
  input [1:0] n_in_x;
  input [1:0] n_in_y;
  input [31:0] n_in_data;
  input [1:0] w_in_x;
  input [1:0] w_in_y;
  input [31:0] w_in_data;
  input [1:0] i_x;
  input [1:0] i_y;
  input [31:0] i_data;
  output [1:0] s_out_x;
  output [1:0] s_out_y;
  output [31:0] s_out_data;
  output [1:0] e_out_x;
  output [1:0] e_out_y;
  output [31:0] e_out_data;
  input clk, rst, n_in_v, w_in_v, i_v;
  output i_ack, o_v, s_out_v, e_out_v, done;
  wire   o_v_c, n2s, w2s, w2e, N77, N78, N79, N80, N81, N82, N83, N84, N85,
         N86, N87, N88, N89, N90, N91, N92, N93, N94, N95, N96, N97, N98, N99,
         N100, N101, N102, N103, N104, N105, N106, N107, N108, N109, N110,
         N111, N112, N113, N114, N115, N116, N117, N118, N119, N120, N121,
         N122, N123, N124, N125, N126, N127, N128, N129, N130, N131, N132,
         N133, N134, N135, N136, N137, N138, N139, N140, N141, N142, N143,
         N144, N145, N146, N147, N148, N149, N150, N151, net2784, n3, n4, n5,
         n1, n2, n6, n7, n8, n9, n10, n11, n12, n13, n14, n15, n16, n17, n18,
         n19, n20, n21, n22, n23, n24;
  wire   [36:0] n;
  wire   [36:0] w;
  tri   [36:0] e;
  tri   [36:0] s;

  torus_xbar_1b \genblk1[0].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[0]), .p2e(
        net2784), .p2s(net2784), .pi(i_data[0]), .w2e(w2e), .w2s(w2s), .wi(
        w[0]), .eo(e[0]), .so(s[0]) );
  torus_xbar_1b \genblk1[1].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[1]), .p2e(
        net2784), .p2s(net2784), .pi(i_data[1]), .w2e(w2e), .w2s(w2s), .wi(
        w[1]), .eo(e[1]), .so(s[1]) );
  torus_xbar_1b \genblk1[2].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[2]), .p2e(
        net2784), .p2s(net2784), .pi(i_data[2]), .w2e(w2e), .w2s(w2s), .wi(
        w[2]), .eo(e[2]), .so(s[2]) );
  torus_xbar_1b \genblk1[3].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[3]), .p2e(
        net2784), .p2s(net2784), .pi(i_data[3]), .w2e(w2e), .w2s(w2s), .wi(
        w[3]), .eo(e[3]), .so(s[3]) );
  torus_xbar_1b \genblk1[4].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[4]), .p2e(
        net2784), .p2s(net2784), .pi(i_data[4]), .w2e(w2e), .w2s(w2s), .wi(
        w[4]), .eo(e[4]), .so(s[4]) );
  torus_xbar_1b \genblk1[5].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[5]), .p2e(
        net2784), .p2s(net2784), .pi(i_data[5]), .w2e(w2e), .w2s(w2s), .wi(
        w[5]), .eo(e[5]), .so(s[5]) );
  torus_xbar_1b \genblk1[6].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[6]), .p2e(
        net2784), .p2s(net2784), .pi(i_data[6]), .w2e(w2e), .w2s(w2s), .wi(
        w[6]), .eo(e[6]), .so(s[6]) );
  torus_xbar_1b \genblk1[7].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[7]), .p2e(
        net2784), .p2s(net2784), .pi(i_data[7]), .w2e(w2e), .w2s(w2s), .wi(
        w[7]), .eo(e[7]), .so(s[7]) );
  torus_xbar_1b \genblk1[8].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[8]), .p2e(
        net2784), .p2s(net2784), .pi(i_data[8]), .w2e(w2e), .w2s(w2s), .wi(
        w[8]), .eo(e[8]), .so(s[8]) );
  torus_xbar_1b \genblk1[9].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[9]), .p2e(
        net2784), .p2s(net2784), .pi(i_data[9]), .w2e(w2e), .w2s(w2s), .wi(
        w[9]), .eo(e[9]), .so(s[9]) );
  torus_xbar_1b \genblk1[10].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[10]), .p2e(
        net2784), .p2s(net2784), .pi(i_data[10]), .w2e(w2e), .w2s(w2s), .wi(
        w[10]), .eo(e[10]), .so(s[10]) );
  torus_xbar_1b \genblk1[11].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[11]), .p2e(
        net2784), .p2s(net2784), .pi(i_data[11]), .w2e(w2e), .w2s(w2s), .wi(
        w[11]), .eo(e[11]), .so(s[11]) );
  torus_xbar_1b \genblk1[12].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[12]), .p2e(
        net2784), .p2s(net2784), .pi(i_data[12]), .w2e(w2e), .w2s(w2s), .wi(
        w[12]), .eo(e[12]), .so(s[12]) );
  torus_xbar_1b \genblk1[13].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[13]), .p2e(
        net2784), .p2s(net2784), .pi(i_data[13]), .w2e(w2e), .w2s(w2s), .wi(
        w[13]), .eo(e[13]), .so(s[13]) );
  torus_xbar_1b \genblk1[14].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[14]), .p2e(
        net2784), .p2s(net2784), .pi(i_data[14]), .w2e(w2e), .w2s(w2s), .wi(
        w[14]), .eo(e[14]), .so(s[14]) );
  torus_xbar_1b \genblk1[15].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[15]), .p2e(
        net2784), .p2s(net2784), .pi(i_data[15]), .w2e(w2e), .w2s(w2s), .wi(
        w[15]), .eo(e[15]), .so(s[15]) );
  torus_xbar_1b \genblk1[16].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[16]), .p2e(
        net2784), .p2s(net2784), .pi(i_data[16]), .w2e(w2e), .w2s(w2s), .wi(
        w[16]), .eo(e[16]), .so(s[16]) );
  torus_xbar_1b \genblk1[17].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[17]), .p2e(
        net2784), .p2s(net2784), .pi(i_data[17]), .w2e(w2e), .w2s(w2s), .wi(
        w[17]), .eo(e[17]), .so(s[17]) );
  torus_xbar_1b \genblk1[18].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[18]), .p2e(
        net2784), .p2s(net2784), .pi(i_data[18]), .w2e(w2e), .w2s(w2s), .wi(
        w[18]), .eo(e[18]), .so(s[18]) );
  torus_xbar_1b \genblk1[19].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[19]), .p2e(
        net2784), .p2s(net2784), .pi(i_data[19]), .w2e(w2e), .w2s(w2s), .wi(
        w[19]), .eo(e[19]), .so(s[19]) );
  torus_xbar_1b \genblk1[20].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[20]), .p2e(
        net2784), .p2s(net2784), .pi(i_data[20]), .w2e(w2e), .w2s(w2s), .wi(
        w[20]), .eo(e[20]), .so(s[20]) );
  torus_xbar_1b \genblk1[21].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[21]), .p2e(
        net2784), .p2s(net2784), .pi(i_data[21]), .w2e(w2e), .w2s(w2s), .wi(
        w[21]), .eo(e[21]), .so(s[21]) );
  torus_xbar_1b \genblk1[22].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[22]), .p2e(
        net2784), .p2s(net2784), .pi(i_data[22]), .w2e(w2e), .w2s(w2s), .wi(
        w[22]), .eo(e[22]), .so(s[22]) );
  torus_xbar_1b \genblk1[23].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[23]), .p2e(
        net2784), .p2s(net2784), .pi(i_data[23]), .w2e(w2e), .w2s(w2s), .wi(
        w[23]), .eo(e[23]), .so(s[23]) );
  torus_xbar_1b \genblk1[24].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[24]), .p2e(
        net2784), .p2s(net2784), .pi(i_data[24]), .w2e(w2e), .w2s(w2s), .wi(
        w[24]), .eo(e[24]), .so(s[24]) );
  torus_xbar_1b \genblk1[25].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[25]), .p2e(
        net2784), .p2s(net2784), .pi(i_data[25]), .w2e(w2e), .w2s(w2s), .wi(
        w[25]), .eo(e[25]), .so(s[25]) );
  torus_xbar_1b \genblk1[26].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[26]), .p2e(
        net2784), .p2s(net2784), .pi(i_data[26]), .w2e(w2e), .w2s(w2s), .wi(
        w[26]), .eo(e[26]), .so(s[26]) );
  torus_xbar_1b \genblk1[27].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[27]), .p2e(
        net2784), .p2s(net2784), .pi(i_data[27]), .w2e(w2e), .w2s(w2s), .wi(
        w[27]), .eo(e[27]), .so(s[27]) );
  torus_xbar_1b \genblk1[28].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[28]), .p2e(
        net2784), .p2s(net2784), .pi(i_data[28]), .w2e(w2e), .w2s(w2s), .wi(
        w[28]), .eo(e[28]), .so(s[28]) );
  torus_xbar_1b \genblk1[29].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[29]), .p2e(
        net2784), .p2s(net2784), .pi(i_data[29]), .w2e(w2e), .w2s(w2s), .wi(
        w[29]), .eo(e[29]), .so(s[29]) );
  torus_xbar_1b \genblk1[30].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[30]), .p2e(
        net2784), .p2s(net2784), .pi(i_data[30]), .w2e(w2e), .w2s(w2s), .wi(
        w[30]), .eo(e[30]), .so(s[30]) );
  torus_xbar_1b \genblk1[31].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[31]), .p2e(
        net2784), .p2s(net2784), .pi(i_data[31]), .w2e(w2e), .w2s(w2s), .wi(
        w[31]), .eo(e[31]), .so(s[31]) );
  torus_xbar_1b \genblk1[32].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[32]), .p2e(
        net2784), .p2s(net2784), .pi(i_y[0]), .w2e(w2e), .w2s(w2s), .wi(w[32]), 
        .eo(e[32]), .so(s[32]) );
  torus_xbar_1b \genblk1[33].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[33]), .p2e(
        net2784), .p2s(net2784), .pi(i_y[1]), .w2e(w2e), .w2s(w2s), .wi(w[33]), 
        .eo(e[33]), .so(s[33]) );
  torus_xbar_1b \genblk1[34].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[34]), .p2e(
        net2784), .p2s(net2784), .pi(i_x[0]), .w2e(w2e), .w2s(w2s), .wi(w[34]), 
        .eo(e[34]), .so(s[34]) );
  torus_xbar_1b \genblk1[35].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[35]), .p2e(
        net2784), .p2s(net2784), .pi(i_x[1]), .w2e(w2e), .w2s(w2s), .wi(w[35]), 
        .eo(e[35]), .so(s[35]) );
  OR3D1 U4 ( .A1(n_in_v), .A2(n[36]), .A3(i_v), .Z(n4) );
  dor_X_W2_Y_W2_X1_Y2 u_dor ( .n_x(n[35:34]), .n_y(n[33:32]), .n_v(n[36]), 
        .w_x(w[35:34]), .w_y(w[33:32]), .w_v(w[36]), .i_x(i_x), .i_y(i_y), 
        .i_v(i_v), .e_v(e[36]), .s_v(s[36]), .o_v(o_v_c), .n2s(n2s), .w2s(w2s), 
        .w2e(w2e), .i_ack(i_ack) );
  DFQD1 o_v_reg ( .D(N151), .CP(clk), .Q(o_v) );
  DFQD1 \s_out_data_reg[6]  ( .D(N83), .CP(clk), .Q(s_out_data[6]) );
  DFQD1 \s_out_data_reg[31]  ( .D(N108), .CP(clk), .Q(s_out_data[31]) );
  DFQD1 \s_out_data_reg[30]  ( .D(N107), .CP(clk), .Q(s_out_data[30]) );
  DFQD1 \s_out_data_reg[29]  ( .D(N106), .CP(clk), .Q(s_out_data[29]) );
  DFQD1 \s_out_data_reg[28]  ( .D(N105), .CP(clk), .Q(s_out_data[28]) );
  DFQD1 \s_out_data_reg[27]  ( .D(N104), .CP(clk), .Q(s_out_data[27]) );
  DFQD1 \s_out_data_reg[26]  ( .D(N103), .CP(clk), .Q(s_out_data[26]) );
  DFQD1 \s_out_data_reg[25]  ( .D(N102), .CP(clk), .Q(s_out_data[25]) );
  DFQD1 \s_out_data_reg[24]  ( .D(N101), .CP(clk), .Q(s_out_data[24]) );
  DFQD1 \s_out_data_reg[23]  ( .D(N100), .CP(clk), .Q(s_out_data[23]) );
  DFQD1 \s_out_data_reg[22]  ( .D(N99), .CP(clk), .Q(s_out_data[22]) );
  DFQD1 \s_out_data_reg[21]  ( .D(N98), .CP(clk), .Q(s_out_data[21]) );
  DFQD1 \s_out_data_reg[20]  ( .D(N97), .CP(clk), .Q(s_out_data[20]) );
  DFQD1 \s_out_data_reg[19]  ( .D(N96), .CP(clk), .Q(s_out_data[19]) );
  DFQD1 \s_out_data_reg[18]  ( .D(N95), .CP(clk), .Q(s_out_data[18]) );
  DFQD1 \s_out_data_reg[17]  ( .D(N94), .CP(clk), .Q(s_out_data[17]) );
  DFQD1 \s_out_data_reg[16]  ( .D(N93), .CP(clk), .Q(s_out_data[16]) );
  DFQD1 \s_out_data_reg[15]  ( .D(N92), .CP(clk), .Q(s_out_data[15]) );
  DFQD1 \s_out_data_reg[14]  ( .D(N91), .CP(clk), .Q(s_out_data[14]) );
  DFQD1 \s_out_data_reg[13]  ( .D(N90), .CP(clk), .Q(s_out_data[13]) );
  DFQD1 \s_out_data_reg[12]  ( .D(N89), .CP(clk), .Q(s_out_data[12]) );
  DFQD1 \s_out_data_reg[11]  ( .D(N88), .CP(clk), .Q(s_out_data[11]) );
  DFQD1 \s_out_data_reg[10]  ( .D(N87), .CP(clk), .Q(s_out_data[10]) );
  DFQD1 \s_out_data_reg[9]  ( .D(N86), .CP(clk), .Q(s_out_data[9]) );
  DFQD1 \s_out_data_reg[8]  ( .D(N85), .CP(clk), .Q(s_out_data[8]) );
  DFQD1 \s_out_data_reg[7]  ( .D(N84), .CP(clk), .Q(s_out_data[7]) );
  DFQD1 \s_out_data_reg[5]  ( .D(N82), .CP(clk), .Q(s_out_data[5]) );
  DFQD1 \s_out_data_reg[4]  ( .D(N81), .CP(clk), .Q(s_out_data[4]) );
  DFQD1 \s_out_data_reg[3]  ( .D(N80), .CP(clk), .Q(s_out_data[3]) );
  DFQD1 \s_out_data_reg[2]  ( .D(N79), .CP(clk), .Q(s_out_data[2]) );
  DFQD1 \s_out_data_reg[1]  ( .D(N78), .CP(clk), .Q(s_out_data[1]) );
  DFQD1 \s_out_x_reg[0]  ( .D(N111), .CP(clk), .Q(s_out_x[0]) );
  DFQD1 \s_out_y_reg[1]  ( .D(N110), .CP(clk), .Q(s_out_y[1]) );
  DFQD1 \s_out_x_reg[1]  ( .D(N112), .CP(clk), .Q(s_out_x[1]) );
  DFQD1 \s_out_data_reg[0]  ( .D(N77), .CP(clk), .Q(s_out_data[0]) );
  DFQD1 \s_out_y_reg[0]  ( .D(N109), .CP(clk), .Q(s_out_y[0]) );
  DFQD1 s_out_v_reg ( .D(N113), .CP(clk), .Q(s_out_v) );
  DFQD1 \e_out_data_reg[31]  ( .D(N145), .CP(clk), .Q(e_out_data[31]) );
  DFQD1 \e_out_data_reg[30]  ( .D(N144), .CP(clk), .Q(e_out_data[30]) );
  DFQD1 \e_out_data_reg[29]  ( .D(N143), .CP(clk), .Q(e_out_data[29]) );
  DFQD1 \e_out_data_reg[28]  ( .D(N142), .CP(clk), .Q(e_out_data[28]) );
  DFQD1 \e_out_data_reg[27]  ( .D(N141), .CP(clk), .Q(e_out_data[27]) );
  DFQD1 \e_out_data_reg[26]  ( .D(N140), .CP(clk), .Q(e_out_data[26]) );
  DFQD1 \e_out_data_reg[25]  ( .D(N139), .CP(clk), .Q(e_out_data[25]) );
  DFQD1 \e_out_data_reg[24]  ( .D(N138), .CP(clk), .Q(e_out_data[24]) );
  DFQD1 \e_out_data_reg[23]  ( .D(N137), .CP(clk), .Q(e_out_data[23]) );
  DFQD1 \e_out_data_reg[22]  ( .D(N136), .CP(clk), .Q(e_out_data[22]) );
  DFQD1 \e_out_data_reg[21]  ( .D(N135), .CP(clk), .Q(e_out_data[21]) );
  DFQD1 \e_out_data_reg[20]  ( .D(N134), .CP(clk), .Q(e_out_data[20]) );
  DFQD1 \e_out_data_reg[19]  ( .D(N133), .CP(clk), .Q(e_out_data[19]) );
  DFQD1 \e_out_data_reg[18]  ( .D(N132), .CP(clk), .Q(e_out_data[18]) );
  DFQD1 \e_out_data_reg[17]  ( .D(N131), .CP(clk), .Q(e_out_data[17]) );
  DFQD1 \e_out_data_reg[16]  ( .D(N130), .CP(clk), .Q(e_out_data[16]) );
  DFQD1 \e_out_data_reg[15]  ( .D(N129), .CP(clk), .Q(e_out_data[15]) );
  DFQD1 \e_out_data_reg[14]  ( .D(N128), .CP(clk), .Q(e_out_data[14]) );
  DFQD1 \e_out_data_reg[13]  ( .D(N127), .CP(clk), .Q(e_out_data[13]) );
  DFQD1 \e_out_data_reg[12]  ( .D(N126), .CP(clk), .Q(e_out_data[12]) );
  DFQD1 \e_out_data_reg[11]  ( .D(N125), .CP(clk), .Q(e_out_data[11]) );
  DFQD1 \e_out_data_reg[10]  ( .D(N124), .CP(clk), .Q(e_out_data[10]) );
  DFQD1 \e_out_data_reg[9]  ( .D(N123), .CP(clk), .Q(e_out_data[9]) );
  DFQD1 \e_out_data_reg[8]  ( .D(N122), .CP(clk), .Q(e_out_data[8]) );
  DFQD1 \e_out_data_reg[7]  ( .D(N121), .CP(clk), .Q(e_out_data[7]) );
  DFQD1 \e_out_data_reg[6]  ( .D(N120), .CP(clk), .Q(e_out_data[6]) );
  DFQD1 \e_out_data_reg[5]  ( .D(N119), .CP(clk), .Q(e_out_data[5]) );
  DFQD1 \e_out_data_reg[4]  ( .D(N118), .CP(clk), .Q(e_out_data[4]) );
  DFQD1 \e_out_data_reg[3]  ( .D(N117), .CP(clk), .Q(e_out_data[3]) );
  DFQD1 \e_out_data_reg[2]  ( .D(N116), .CP(clk), .Q(e_out_data[2]) );
  DFQD1 \e_out_data_reg[1]  ( .D(N115), .CP(clk), .Q(e_out_data[1]) );
  DFQD1 \e_out_data_reg[0]  ( .D(N114), .CP(clk), .Q(e_out_data[0]) );
  DFQD1 \e_out_y_reg[1]  ( .D(N147), .CP(clk), .Q(e_out_y[1]) );
  DFQD1 \e_out_y_reg[0]  ( .D(N146), .CP(clk), .Q(e_out_y[0]) );
  DFQD1 \e_out_x_reg[1]  ( .D(N149), .CP(clk), .Q(e_out_x[1]) );
  DFQD1 \e_out_x_reg[0]  ( .D(N148), .CP(clk), .Q(e_out_x[0]) );
  DFQD1 e_out_v_reg ( .D(N150), .CP(clk), .Q(e_out_v) );
  DFKCNQD1 \w_reg[19]  ( .CN(n1), .D(w_in_data[19]), .CP(clk), .Q(w[19]) );
  DFKCNQD1 \w_reg[18]  ( .CN(n1), .D(w_in_data[18]), .CP(clk), .Q(w[18]) );
  DFKCNQD1 \w_reg[17]  ( .CN(n1), .D(w_in_data[17]), .CP(clk), .Q(w[17]) );
  DFKCNQD1 \w_reg[16]  ( .CN(n1), .D(w_in_data[16]), .CP(clk), .Q(w[16]) );
  DFKCNQD1 \w_reg[15]  ( .CN(n1), .D(w_in_data[15]), .CP(clk), .Q(w[15]) );
  DFKCNQD1 \w_reg[14]  ( .CN(n1), .D(w_in_data[14]), .CP(clk), .Q(w[14]) );
  DFKCNQD1 \w_reg[13]  ( .CN(n1), .D(w_in_data[13]), .CP(clk), .Q(w[13]) );
  DFKCNQD1 \w_reg[12]  ( .CN(n1), .D(w_in_data[12]), .CP(clk), .Q(w[12]) );
  DFKCNQD1 \w_reg[11]  ( .CN(n1), .D(w_in_data[11]), .CP(clk), .Q(w[11]) );
  DFKCNQD1 \w_reg[10]  ( .CN(n1), .D(w_in_data[10]), .CP(clk), .Q(w[10]) );
  DFKCNQD1 \w_reg[9]  ( .CN(n1), .D(w_in_data[9]), .CP(clk), .Q(w[9]) );
  DFKCNQD1 \w_reg[35]  ( .CN(n1), .D(w_in_x[1]), .CP(clk), .Q(w[35]) );
  DFKCNQD1 \w_reg[34]  ( .CN(n1), .D(w_in_x[0]), .CP(clk), .Q(w[34]) );
  DFKCNQD1 \w_reg[33]  ( .CN(n1), .D(w_in_y[1]), .CP(clk), .Q(w[33]) );
  DFKCNQD1 \w_reg[32]  ( .CN(n1), .D(w_in_y[0]), .CP(clk), .Q(w[32]) );
  DFKCNQD1 \w_reg[31]  ( .CN(n1), .D(w_in_data[31]), .CP(clk), .Q(w[31]) );
  DFKCNQD1 \w_reg[30]  ( .CN(n1), .D(w_in_data[30]), .CP(clk), .Q(w[30]) );
  DFKCNQD1 \w_reg[29]  ( .CN(n1), .D(w_in_data[29]), .CP(clk), .Q(w[29]) );
  DFKCNQD1 \w_reg[28]  ( .CN(n1), .D(w_in_data[28]), .CP(clk), .Q(w[28]) );
  DFKCNQD1 \w_reg[27]  ( .CN(n1), .D(w_in_data[27]), .CP(clk), .Q(w[27]) );
  DFKCNQD1 \w_reg[26]  ( .CN(n1), .D(w_in_data[26]), .CP(clk), .Q(w[26]) );
  DFKCNQD1 \w_reg[25]  ( .CN(n1), .D(w_in_data[25]), .CP(clk), .Q(w[25]) );
  DFKCNQD1 \w_reg[24]  ( .CN(n1), .D(w_in_data[24]), .CP(clk), .Q(w[24]) );
  DFKCNQD1 \w_reg[23]  ( .CN(n1), .D(w_in_data[23]), .CP(clk), .Q(w[23]) );
  DFKCNQD1 \w_reg[22]  ( .CN(n1), .D(w_in_data[22]), .CP(clk), .Q(w[22]) );
  DFKCNQD1 \w_reg[21]  ( .CN(n1), .D(w_in_data[21]), .CP(clk), .Q(w[21]) );
  DFKCNQD1 \w_reg[20]  ( .CN(n1), .D(w_in_data[20]), .CP(clk), .Q(w[20]) );
  DFKCNQD1 \w_reg[8]  ( .CN(n1), .D(w_in_data[8]), .CP(clk), .Q(w[8]) );
  DFKCNQD1 \w_reg[7]  ( .CN(n1), .D(w_in_data[7]), .CP(clk), .Q(w[7]) );
  DFKCNQD1 \w_reg[6]  ( .CN(n1), .D(w_in_data[6]), .CP(clk), .Q(w[6]) );
  DFKCNQD1 \w_reg[5]  ( .CN(n1), .D(w_in_data[5]), .CP(clk), .Q(w[5]) );
  DFKCNQD1 \w_reg[4]  ( .CN(n1), .D(w_in_data[4]), .CP(clk), .Q(w[4]) );
  DFKCNQD1 \w_reg[3]  ( .CN(n1), .D(w_in_data[3]), .CP(clk), .Q(w[3]) );
  DFKCNQD1 \w_reg[2]  ( .CN(n1), .D(w_in_data[2]), .CP(clk), .Q(w[2]) );
  DFKCNQD1 \w_reg[1]  ( .CN(n1), .D(w_in_data[1]), .CP(clk), .Q(w[1]) );
  DFKCNQD1 \w_reg[0]  ( .CN(n1), .D(w_in_data[0]), .CP(clk), .Q(w[0]) );
  DFKCNQD1 \n_reg[6]  ( .CN(n1), .D(n_in_data[6]), .CP(clk), .Q(n[6]) );
  DFKCNQD1 \n_reg[10]  ( .CN(n1), .D(n_in_data[10]), .CP(clk), .Q(n[10]) );
  DFKCNQD1 \n_reg[9]  ( .CN(n1), .D(n_in_data[9]), .CP(clk), .Q(n[9]) );
  DFKCNQD1 \n_reg[7]  ( .CN(n1), .D(n_in_data[7]), .CP(clk), .Q(n[7]) );
  DFKCNQD1 \n_reg[12]  ( .CN(n1), .D(n_in_data[12]), .CP(clk), .Q(n[12]) );
  DFKCNQD1 \n_reg[11]  ( .CN(n1), .D(n_in_data[11]), .CP(clk), .Q(n[11]) );
  DFKCNQD1 \n_reg[8]  ( .CN(n1), .D(n_in_data[8]), .CP(clk), .Q(n[8]) );
  DFKCNQD1 \n_reg[30]  ( .CN(n1), .D(n_in_data[30]), .CP(clk), .Q(n[30]) );
  DFKCNQD1 \n_reg[29]  ( .CN(n1), .D(n_in_data[29]), .CP(clk), .Q(n[29]) );
  DFKCNQD1 \n_reg[28]  ( .CN(n1), .D(n_in_data[28]), .CP(clk), .Q(n[28]) );
  DFKCNQD1 \n_reg[27]  ( .CN(n1), .D(n_in_data[27]), .CP(clk), .Q(n[27]) );
  DFKCNQD1 \n_reg[26]  ( .CN(n1), .D(n_in_data[26]), .CP(clk), .Q(n[26]) );
  DFKCNQD1 \n_reg[25]  ( .CN(n1), .D(n_in_data[25]), .CP(clk), .Q(n[25]) );
  DFKCNQD1 \n_reg[24]  ( .CN(n1), .D(n_in_data[24]), .CP(clk), .Q(n[24]) );
  DFKCNQD1 \n_reg[1]  ( .CN(n1), .D(n_in_data[1]), .CP(clk), .Q(n[1]) );
  DFKCNQD1 \n_reg[3]  ( .CN(n1), .D(n_in_data[3]), .CP(clk), .Q(n[3]) );
  DFKCNQD1 \n_reg[31]  ( .CN(n1), .D(n_in_data[31]), .CP(clk), .Q(n[31]) );
  DFKCNQD1 \n_reg[23]  ( .CN(n1), .D(n_in_data[23]), .CP(clk), .Q(n[23]) );
  DFKCNQD1 \n_reg[22]  ( .CN(n1), .D(n_in_data[22]), .CP(clk), .Q(n[22]) );
  DFKCNQD1 \n_reg[21]  ( .CN(n1), .D(n_in_data[21]), .CP(clk), .Q(n[21]) );
  DFKCNQD1 \n_reg[20]  ( .CN(n1), .D(n_in_data[20]), .CP(clk), .Q(n[20]) );
  DFKCNQD1 \n_reg[19]  ( .CN(n1), .D(n_in_data[19]), .CP(clk), .Q(n[19]) );
  DFKCNQD1 \n_reg[18]  ( .CN(n1), .D(n_in_data[18]), .CP(clk), .Q(n[18]) );
  DFKCNQD1 \n_reg[17]  ( .CN(n1), .D(n_in_data[17]), .CP(clk), .Q(n[17]) );
  DFKCNQD1 \n_reg[16]  ( .CN(n1), .D(n_in_data[16]), .CP(clk), .Q(n[16]) );
  DFKCNQD1 \n_reg[15]  ( .CN(n1), .D(n_in_data[15]), .CP(clk), .Q(n[15]) );
  DFKCNQD1 \n_reg[14]  ( .CN(n1), .D(n_in_data[14]), .CP(clk), .Q(n[14]) );
  DFKCNQD1 \n_reg[13]  ( .CN(n1), .D(n_in_data[13]), .CP(clk), .Q(n[13]) );
  DFKCNQD1 \n_reg[5]  ( .CN(n1), .D(n_in_data[5]), .CP(clk), .Q(n[5]) );
  DFKCNQD1 \n_reg[4]  ( .CN(n1), .D(n_in_data[4]), .CP(clk), .Q(n[4]) );
  DFKCNQD1 \n_reg[2]  ( .CN(n1), .D(n_in_data[2]), .CP(clk), .Q(n[2]) );
  DFKCNQD1 \n_reg[36]  ( .CN(n1), .D(n_in_v), .CP(clk), .Q(n[36]) );
  DFKCNQD1 \w_reg[36]  ( .CN(n1), .D(w_in_v), .CP(clk), .Q(w[36]) );
  DFKCNQD1 \n_reg[0]  ( .CN(n1), .D(n_in_data[0]), .CP(clk), .Q(n[0]) );
  DFKCNQD2 \n_reg[34]  ( .CN(n1), .D(n_in_x[0]), .CP(clk), .Q(n[34]) );
  DFKCNQD2 \n_reg[32]  ( .CN(n1), .D(n_in_y[0]), .CP(clk), .Q(n[32]) );
  DFKCNQD2 \n_reg[35]  ( .CN(n1), .D(n_in_x[1]), .CP(clk), .Q(n[35]) );
  DFKCNQD2 \n_reg[33]  ( .CN(n1), .D(n_in_y[1]), .CP(clk), .Q(n[33]) );
  INVD1 U3 ( .I(rst), .ZN(n1) );
  INR2D1 U5 ( .A1(e[36]), .B1(n19), .ZN(N150) );
  low_swing_rx U6 ( .i(n6), .o(n16) );
  low_swing_rx U7 ( .i(n9), .o(n21) );
  low_swing_rx U8 ( .i(n6), .o(n17) );
  low_swing_rx U9 ( .i(n7), .o(n18) );
  low_swing_rx U10 ( .i(n8), .o(n19) );
  low_swing_rx U11 ( .i(n9), .o(n20) );
  NR2D1 U12 ( .A1(n22), .A2(n23), .ZN(N113) );
  NR2D1 U13 ( .A1(n22), .A2(n24), .ZN(N151) );
  NR4D0 U14 ( .A1(n3), .A2(n4), .A3(e_out_v), .A4(e[36]), .ZN(done) );
  low_swing_rx U15 ( .i(n2), .o(n15) );
  low_swing_rx U16 ( .i(n2), .o(n14) );
  low_swing_rx U17 ( .i(n12), .o(n6) );
  low_swing_rx U18 ( .i(n12), .o(n7) );
  low_swing_rx U19 ( .i(n12), .o(n8) );
  low_swing_rx U20 ( .i(n11), .o(n9) );
  low_swing_rx U21 ( .i(n10), .o(n22) );
  low_swing_rx U22 ( .i(n11), .o(n10) );
  INVD1 U23 ( .I(s[36]), .ZN(n23) );
  INVD1 U24 ( .I(o_v_c), .ZN(n24) );
  INR2D0 U25 ( .A1(s[0]), .B1(n13), .ZN(N77) );
  INR2D0 U26 ( .A1(s[1]), .B1(n14), .ZN(N78) );
  INR2D0 U27 ( .A1(s[2]), .B1(n22), .ZN(N79) );
  INR2D0 U28 ( .A1(s[3]), .B1(n22), .ZN(N80) );
  INR2D0 U29 ( .A1(s[4]), .B1(n21), .ZN(N81) );
  INR2D0 U30 ( .A1(s[5]), .B1(n21), .ZN(N82) );
  INR2D0 U31 ( .A1(s[6]), .B1(n21), .ZN(N83) );
  INR2D0 U32 ( .A1(s[7]), .B1(n21), .ZN(N84) );
  INR2D0 U33 ( .A1(s[8]), .B1(n21), .ZN(N85) );
  INR2D0 U34 ( .A1(s[9]), .B1(n21), .ZN(N86) );
  INR2D0 U35 ( .A1(s[10]), .B1(n21), .ZN(N87) );
  INR2D0 U36 ( .A1(s[11]), .B1(n21), .ZN(N88) );
  INR2D0 U37 ( .A1(s[12]), .B1(n21), .ZN(N89) );
  INR2D0 U38 ( .A1(s[13]), .B1(n21), .ZN(N90) );
  INR2D0 U39 ( .A1(s[14]), .B1(n21), .ZN(N91) );
  INR2D0 U40 ( .A1(s[15]), .B1(n20), .ZN(N92) );
  INR2D0 U41 ( .A1(s[16]), .B1(n20), .ZN(N93) );
  INR2D0 U42 ( .A1(s[17]), .B1(n20), .ZN(N94) );
  INR2D0 U43 ( .A1(s[18]), .B1(n20), .ZN(N95) );
  INR2D0 U44 ( .A1(s[19]), .B1(n20), .ZN(N96) );
  INR2D0 U45 ( .A1(s[20]), .B1(n20), .ZN(N97) );
  INR2D0 U46 ( .A1(s[21]), .B1(n20), .ZN(N98) );
  INR2D0 U47 ( .A1(s[22]), .B1(n18), .ZN(N99) );
  INR2D0 U48 ( .A1(s[23]), .B1(n19), .ZN(N100) );
  INR2D0 U49 ( .A1(s[24]), .B1(n14), .ZN(N101) );
  INR2D0 U50 ( .A1(s[25]), .B1(n16), .ZN(N102) );
  INR2D0 U51 ( .A1(s[26]), .B1(n14), .ZN(N103) );
  INR2D0 U52 ( .A1(s[27]), .B1(n15), .ZN(N104) );
  INR2D0 U53 ( .A1(s[28]), .B1(n16), .ZN(N105) );
  INR2D0 U54 ( .A1(s[29]), .B1(n15), .ZN(N106) );
  INR2D0 U55 ( .A1(s[30]), .B1(n16), .ZN(N107) );
  INR2D0 U56 ( .A1(s[31]), .B1(n15), .ZN(N108) );
  INR2D0 U57 ( .A1(s[32]), .B1(n15), .ZN(N109) );
  INR2D0 U58 ( .A1(s[35]), .B1(n15), .ZN(N112) );
  INR2D0 U59 ( .A1(s[34]), .B1(n15), .ZN(N111) );
  INR2D0 U60 ( .A1(s[33]), .B1(n15), .ZN(N110) );
  INR2D0 U61 ( .A1(e[0]), .B1(n15), .ZN(N114) );
  INR2D0 U62 ( .A1(e[1]), .B1(n15), .ZN(N115) );
  INR2D0 U63 ( .A1(e[2]), .B1(n15), .ZN(N116) );
  INR2D0 U64 ( .A1(e[3]), .B1(n14), .ZN(N117) );
  INR2D0 U65 ( .A1(e[4]), .B1(n15), .ZN(N118) );
  INR2D0 U66 ( .A1(e[5]), .B1(n14), .ZN(N119) );
  INR2D0 U67 ( .A1(e[6]), .B1(n14), .ZN(N120) );
  INR2D0 U68 ( .A1(e[7]), .B1(n14), .ZN(N121) );
  INR2D0 U69 ( .A1(e[8]), .B1(n14), .ZN(N122) );
  INR2D0 U70 ( .A1(e[9]), .B1(n14), .ZN(N123) );
  INR2D0 U71 ( .A1(e[10]), .B1(n14), .ZN(N124) );
  INR2D0 U72 ( .A1(e[11]), .B1(n14), .ZN(N125) );
  INR2D0 U73 ( .A1(e[12]), .B1(n18), .ZN(N126) );
  INR2D0 U74 ( .A1(e[13]), .B1(n18), .ZN(N127) );
  INR2D0 U75 ( .A1(e[14]), .B1(n17), .ZN(N128) );
  INR2D0 U76 ( .A1(e[15]), .B1(n18), .ZN(N129) );
  INR2D0 U77 ( .A1(e[16]), .B1(n17), .ZN(N130) );
  INR2D0 U78 ( .A1(e[17]), .B1(n17), .ZN(N131) );
  INR2D0 U79 ( .A1(e[18]), .B1(n17), .ZN(N132) );
  INR2D0 U80 ( .A1(e[19]), .B1(n17), .ZN(N133) );
  INR2D0 U81 ( .A1(e[20]), .B1(n17), .ZN(N134) );
  INR2D0 U82 ( .A1(e[21]), .B1(n17), .ZN(N135) );
  INR2D0 U83 ( .A1(e[22]), .B1(n17), .ZN(N136) );
  INR2D0 U84 ( .A1(e[23]), .B1(n17), .ZN(N137) );
  INR2D0 U85 ( .A1(e[24]), .B1(n17), .ZN(N138) );
  INR2D0 U86 ( .A1(e[25]), .B1(n16), .ZN(N139) );
  INR2D0 U87 ( .A1(e[26]), .B1(n16), .ZN(N140) );
  INR2D0 U88 ( .A1(e[27]), .B1(n16), .ZN(N141) );
  INR2D0 U89 ( .A1(e[28]), .B1(n16), .ZN(N142) );
  INR2D0 U90 ( .A1(e[29]), .B1(n16), .ZN(N143) );
  INR2D0 U91 ( .A1(e[30]), .B1(n16), .ZN(N144) );
  INR2D0 U92 ( .A1(e[31]), .B1(n16), .ZN(N145) );
  INR2D0 U93 ( .A1(e[35]), .B1(n19), .ZN(N149) );
  INR2D0 U94 ( .A1(e[34]), .B1(n19), .ZN(N148) );
  INR2D0 U95 ( .A1(e[32]), .B1(n16), .ZN(N146) );
  INR2D0 U96 ( .A1(e[33]), .B1(n16), .ZN(N147) );
  IND4D1 U97 ( .A1(o_v), .B1(n23), .B2(n24), .B3(n5), .ZN(n3) );
  NR3D0 U98 ( .A1(s_out_v), .A2(w_in_v), .A3(w[36]), .ZN(n5) );
  low_swing_rx U99 ( .i(n13), .o(n2) );
  low_swing_rx U100 ( .i(rst), .o(n13) );
  low_swing_rx U101 ( .i(rst), .o(n12) );
  low_swing_rx U102 ( .i(rst), .o(n11) );
  TIEL U103 ( .ZN(net2784) );
endmodule


module token_bucket_SIGMA3_RATE20_7 ( clk, rst, consume, token_available );
  input clk, rst, consume;
  output token_available;
  wire   N4, N5, N6, N7, N8, N9, N34, N35, N36, N37, \r62/carry[4] ,
         \r62/carry[3] , \r62/carry[2] , n1, n2, n3, n11, n12, n13, n14, n15,
         n16, n17, n18;
  wire   [4:0] rate_counter;
  wire   [1:0] number_tokens;

  OR2D1 U3 ( .A1(number_tokens[0]), .A2(number_tokens[1]), .Z(token_available)
         );
  CKXOR2D1 U6 ( .A1(n15), .A2(number_tokens[1]), .Z(n17) );
  XNR2D1 U11 ( .A1(number_tokens[0]), .A2(N9), .ZN(n14) );
  DFQD1 \number_tokens_reg[0]  ( .D(n12), .CP(clk), .Q(number_tokens[0]) );
  DFQD1 \number_tokens_reg[1]  ( .D(n13), .CP(clk), .Q(number_tokens[1]) );
  DFQD1 \rate_counter_reg[3]  ( .D(N37), .CP(clk), .Q(rate_counter[3]) );
  DFQD1 \rate_counter_reg[2]  ( .D(N36), .CP(clk), .Q(rate_counter[2]) );
  DFQD1 \rate_counter_reg[1]  ( .D(N35), .CP(clk), .Q(rate_counter[1]) );
  DFQD1 \rate_counter_reg[0]  ( .D(N34), .CP(clk), .Q(rate_counter[0]) );
  DFKCNQD1 \rate_counter_reg[4]  ( .CN(n1), .D(N8), .CP(clk), .Q(
        rate_counter[4]) );
  CKND0 U4 ( .I(rst), .ZN(n1) );
  ND2D1 U5 ( .A1(consume), .A2(n14), .ZN(n15) );
  OAI211D1 U7 ( .A1(consume), .A2(n14), .B(n15), .C(n16), .ZN(n12) );
  INVD1 U8 ( .I(n18), .ZN(n11) );
  INR2D1 U9 ( .A1(N7), .B1(n2), .ZN(N37) );
  INR2D1 U10 ( .A1(N6), .B1(n2), .ZN(N36) );
  INR2D1 U12 ( .A1(N5), .B1(n2), .ZN(N35) );
  INR2D1 U13 ( .A1(N4), .B1(n2), .ZN(N34) );
  OAI221D0 U14 ( .A1(consume), .A2(n18), .B1(n11), .B2(n17), .C(n16), .ZN(n13)
         );
  HA1D0 U15 ( .A(rate_counter[2]), .B(\r62/carry[2] ), .CO(\r62/carry[3] ), 
        .S(N6) );
  HA1D0 U16 ( .A(rate_counter[1]), .B(rate_counter[0]), .CO(\r62/carry[2] ), 
        .S(N5) );
  HA1D0 U17 ( .A(rate_counter[3]), .B(\r62/carry[3] ), .CO(\r62/carry[4] ), 
        .S(N7) );
  AOI21D1 U18 ( .A1(n11), .A2(number_tokens[1]), .B(n2), .ZN(n16) );
  ND2D1 U19 ( .A1(number_tokens[0]), .A2(N9), .ZN(n18) );
  INVD1 U20 ( .I(rate_counter[0]), .ZN(N4) );
  low_swing_rx U21 ( .i(rst), .o(n2) );
  CKXOR2D0 U22 ( .A1(\r62/carry[4] ), .A2(rate_counter[4]), .Z(N8) );
  CKND2D0 U23 ( .A1(N8), .A2(N6), .ZN(n3) );
  NR4D0 U24 ( .A1(n3), .A2(N4), .A3(N7), .A4(N5), .ZN(N9) );
endmodule


module client_SIGMA3_RATE20_VC_W3_X_W2_Y_W2_X1_Y2_D_W32_N_PACKETS128 ( clk, 
        rst, i_ack, i_v, i_vc, i_x, i_y, i_data, i_b, done, o_v, o_x, o_y, 
        o_data );
  output [2:0] i_vc;
  output [1:0] i_x;
  output [1:0] i_y;
  output [31:0] i_data;
  output [2:0] i_b;
  input [1:0] o_x;
  input [1:0] o_y;
  input [31:0] o_data;
  input clk, rst, i_ack, o_v;
  output i_v, done;
  wire   \*Logic0* , i_v, token_avail, n9, n10, n11, n12, n13, n14, n15, n16,
         n17, n18, n19, n20, n21, n22, n23, n24, n25, n26, n27, n28, n29, n30,
         n31, n32, n33, n34, n35, n36, n37, n38, n39, n40, n41, n42, n43, n44,
         n45, n46, n47, n48, n49, n50, n51, n52, n53, n54, n55, n56, n57, n58,
         n59, n60, n61, n62, n1, n2, n3, n4, n5, n6, n7, n8;
  assign done = \*Logic0* ;
  assign i_b[1] = \*Logic0* ;
  assign i_b[2] = \*Logic0* ;
  assign i_b[0] = i_v;

  MOAI22D1 U3 ( .A1(n9), .A2(n8), .B1(i_y[0]), .B2(n10), .ZN(n23) );
  CKXOR2D1 U4 ( .A1(n11), .A2(o_y[0]), .Z(n9) );
  MOAI22D1 U5 ( .A1(n12), .A2(n8), .B1(i_y[1]), .B2(n10), .ZN(n24) );
  CKXOR2D1 U6 ( .A1(o_y[1]), .A2(n13), .Z(n12) );
  MOAI22D1 U10 ( .A1(n16), .A2(n8), .B1(i_x[1]), .B2(n10), .ZN(n26) );
  CKXOR2D1 U11 ( .A1(o_x[1]), .A2(n17), .Z(n16) );
  CKXOR2D1 U17 ( .A1(n7), .A2(o_data[0]), .Z(n18) );
  AN2XD1 U51 ( .A1(o_v), .A2(n14), .Z(n21) );
  AO21D1 U52 ( .A1(n7), .A2(n14), .B(n10), .Z(n62) );
  token_bucket_SIGMA3_RATE20_7 regulator ( .clk(clk), .rst(rst), .consume(n7), 
        .token_available(token_avail) );
  DFQD1 \i_vc_r_reg[2]  ( .D(n29), .CP(clk), .Q(i_vc[2]) );
  DFQD1 \i_vc_r_reg[1]  ( .D(n28), .CP(clk), .Q(i_vc[1]) );
  DFQD1 \i_vc_r_reg[0]  ( .D(n27), .CP(clk), .Q(i_vc[0]) );
  DFQD1 \i_d_r_reg[31]  ( .D(n30), .CP(clk), .Q(i_data[31]) );
  DFQD1 \i_d_r_reg[30]  ( .D(n31), .CP(clk), .Q(i_data[30]) );
  DFQD1 \i_d_r_reg[29]  ( .D(n32), .CP(clk), .Q(i_data[29]) );
  DFQD1 \i_d_r_reg[28]  ( .D(n33), .CP(clk), .Q(i_data[28]) );
  DFQD1 \i_d_r_reg[27]  ( .D(n34), .CP(clk), .Q(i_data[27]) );
  DFQD1 \i_d_r_reg[26]  ( .D(n35), .CP(clk), .Q(i_data[26]) );
  DFQD1 \i_d_r_reg[25]  ( .D(n36), .CP(clk), .Q(i_data[25]) );
  DFQD1 \i_d_r_reg[24]  ( .D(n37), .CP(clk), .Q(i_data[24]) );
  DFQD1 \i_d_r_reg[23]  ( .D(n38), .CP(clk), .Q(i_data[23]) );
  DFQD1 \i_d_r_reg[22]  ( .D(n39), .CP(clk), .Q(i_data[22]) );
  DFQD1 \i_d_r_reg[21]  ( .D(n40), .CP(clk), .Q(i_data[21]) );
  DFQD1 \i_d_r_reg[20]  ( .D(n41), .CP(clk), .Q(i_data[20]) );
  DFQD1 \i_d_r_reg[19]  ( .D(n42), .CP(clk), .Q(i_data[19]) );
  DFQD1 \i_d_r_reg[18]  ( .D(n43), .CP(clk), .Q(i_data[18]) );
  DFQD1 \i_d_r_reg[17]  ( .D(n44), .CP(clk), .Q(i_data[17]) );
  DFQD1 \i_d_r_reg[16]  ( .D(n45), .CP(clk), .Q(i_data[16]) );
  DFQD1 \i_d_r_reg[15]  ( .D(n46), .CP(clk), .Q(i_data[15]) );
  DFQD1 \i_d_r_reg[14]  ( .D(n47), .CP(clk), .Q(i_data[14]) );
  DFQD1 \i_d_r_reg[13]  ( .D(n48), .CP(clk), .Q(i_data[13]) );
  DFQD1 \i_d_r_reg[12]  ( .D(n49), .CP(clk), .Q(i_data[12]) );
  DFQD1 \i_d_r_reg[11]  ( .D(n50), .CP(clk), .Q(i_data[11]) );
  DFQD1 \i_d_r_reg[10]  ( .D(n51), .CP(clk), .Q(i_data[10]) );
  DFQD1 \i_d_r_reg[9]  ( .D(n52), .CP(clk), .Q(i_data[9]) );
  DFQD1 \i_d_r_reg[8]  ( .D(n53), .CP(clk), .Q(i_data[8]) );
  DFQD1 \i_d_r_reg[7]  ( .D(n54), .CP(clk), .Q(i_data[7]) );
  DFQD1 \i_d_r_reg[6]  ( .D(n55), .CP(clk), .Q(i_data[6]) );
  DFQD1 \i_d_r_reg[5]  ( .D(n56), .CP(clk), .Q(i_data[5]) );
  DFQD1 \i_d_r_reg[4]  ( .D(n57), .CP(clk), .Q(i_data[4]) );
  DFQD1 \i_d_r_reg[3]  ( .D(n58), .CP(clk), .Q(i_data[3]) );
  DFQD1 \i_d_r_reg[2]  ( .D(n59), .CP(clk), .Q(i_data[2]) );
  DFQD1 \i_d_r_reg[1]  ( .D(n60), .CP(clk), .Q(i_data[1]) );
  DFQD1 \i_d_r_reg[0]  ( .D(n61), .CP(clk), .Q(i_data[0]) );
  DFQD1 \i_x_r_reg[1]  ( .D(n26), .CP(clk), .Q(i_x[1]) );
  DFQD1 \i_y_r_reg[1]  ( .D(n24), .CP(clk), .Q(i_y[1]) );
  DFQD1 \i_y_r_reg[0]  ( .D(n23), .CP(clk), .Q(i_y[0]) );
  DFQD1 \i_x_r_reg[0]  ( .D(n25), .CP(clk), .Q(i_x[0]) );
  DFQD1 waiting_for_ack_reg ( .D(n62), .CP(clk), .Q(i_v) );
  low_swing_rx U7 ( .i(n21), .o(n1) );
  low_swing_rx U8 ( .i(n21), .o(n2) );
  low_swing_rx U9 ( .i(n21), .o(n3) );
  low_swing_rx U12 ( .i(n20), .o(n6) );
  low_swing_rx U13 ( .i(n20), .o(n5) );
  low_swing_rx U14 ( .i(n20), .o(n4) );
  INVD1 U15 ( .I(n11), .ZN(n7) );
  OAI21D1 U16 ( .A1(n7), .A2(n18), .B(n14), .ZN(n19) );
  INVD1 U18 ( .I(n14), .ZN(n8) );
  INR2D1 U19 ( .A1(n22), .B1(rst), .ZN(n14) );
  IND2D1 U20 ( .A1(i_ack), .B1(i_v), .ZN(n22) );
  AO22D0 U21 ( .A1(i_data[1]), .A2(n6), .B1(o_data[1]), .B2(n1), .Z(n60) );
  AO22D0 U22 ( .A1(i_data[2]), .A2(n6), .B1(o_data[2]), .B2(n1), .Z(n59) );
  AO22D0 U23 ( .A1(i_data[3]), .A2(n6), .B1(o_data[3]), .B2(n1), .Z(n58) );
  AO22D0 U24 ( .A1(i_data[4]), .A2(n6), .B1(o_data[4]), .B2(n1), .Z(n57) );
  AO22D0 U25 ( .A1(i_data[5]), .A2(n6), .B1(o_data[5]), .B2(n1), .Z(n56) );
  AO22D0 U26 ( .A1(i_data[6]), .A2(n6), .B1(o_data[6]), .B2(n1), .Z(n55) );
  AO22D0 U27 ( .A1(i_data[7]), .A2(n6), .B1(o_data[7]), .B2(n1), .Z(n54) );
  AO22D0 U28 ( .A1(i_data[8]), .A2(n5), .B1(o_data[8]), .B2(n1), .Z(n53) );
  AO22D0 U29 ( .A1(i_data[9]), .A2(n5), .B1(o_data[9]), .B2(n1), .Z(n52) );
  AO22D0 U30 ( .A1(i_data[10]), .A2(n5), .B1(o_data[10]), .B2(n1), .Z(n51) );
  AO22D0 U31 ( .A1(i_data[11]), .A2(n5), .B1(o_data[11]), .B2(n1), .Z(n50) );
  AO22D0 U32 ( .A1(i_data[12]), .A2(n5), .B1(o_data[12]), .B2(n1), .Z(n49) );
  AO22D0 U33 ( .A1(i_data[13]), .A2(n5), .B1(o_data[13]), .B2(n2), .Z(n48) );
  AO22D0 U34 ( .A1(i_data[14]), .A2(n5), .B1(o_data[14]), .B2(n2), .Z(n47) );
  AO22D0 U35 ( .A1(i_data[15]), .A2(n5), .B1(o_data[15]), .B2(n2), .Z(n46) );
  AO22D0 U36 ( .A1(i_data[16]), .A2(n5), .B1(o_data[16]), .B2(n2), .Z(n45) );
  AO22D0 U37 ( .A1(i_data[17]), .A2(n5), .B1(o_data[17]), .B2(n2), .Z(n44) );
  AO22D0 U38 ( .A1(i_data[18]), .A2(n5), .B1(o_data[18]), .B2(n2), .Z(n43) );
  AO22D0 U39 ( .A1(i_data[19]), .A2(n5), .B1(o_data[19]), .B2(n2), .Z(n42) );
  AO22D0 U40 ( .A1(i_data[20]), .A2(n4), .B1(o_data[20]), .B2(n2), .Z(n41) );
  AO22D0 U41 ( .A1(i_data[21]), .A2(n4), .B1(o_data[21]), .B2(n2), .Z(n40) );
  AO22D0 U42 ( .A1(i_data[22]), .A2(n4), .B1(o_data[22]), .B2(n2), .Z(n39) );
  AO22D0 U43 ( .A1(i_data[23]), .A2(n4), .B1(o_data[23]), .B2(n2), .Z(n38) );
  AO22D0 U44 ( .A1(i_data[24]), .A2(n4), .B1(o_data[24]), .B2(n2), .Z(n37) );
  AO22D0 U45 ( .A1(i_data[25]), .A2(n4), .B1(o_data[25]), .B2(n2), .Z(n36) );
  AO22D0 U46 ( .A1(i_data[26]), .A2(n4), .B1(o_data[26]), .B2(n3), .Z(n35) );
  AO22D0 U47 ( .A1(i_data[27]), .A2(n4), .B1(o_data[27]), .B2(n3), .Z(n34) );
  AO22D0 U48 ( .A1(i_data[28]), .A2(n4), .B1(o_data[28]), .B2(n3), .Z(n33) );
  AO22D0 U49 ( .A1(i_data[29]), .A2(n4), .B1(o_data[29]), .B2(n3), .Z(n32) );
  AO22D0 U50 ( .A1(i_data[30]), .A2(n4), .B1(o_data[30]), .B2(n3), .Z(n31) );
  AO22D0 U53 ( .A1(i_data[31]), .A2(n4), .B1(o_data[31]), .B2(n3), .Z(n30) );
  AO22D0 U54 ( .A1(o_data[0]), .A2(n1), .B1(i_data[0]), .B2(n6), .Z(n61) );
  NR2D1 U55 ( .A1(rst), .A2(n14), .ZN(n20) );
  ND2D1 U56 ( .A1(token_avail), .A2(n22), .ZN(n11) );
  ND2D1 U57 ( .A1(n7), .A2(o_y[0]), .ZN(n13) );
  IOA21D1 U58 ( .A1(i_vc[1]), .A2(n10), .B(n19), .ZN(n28) );
  IOA21D1 U59 ( .A1(i_vc[2]), .A2(n10), .B(n19), .ZN(n29) );
  AO22D0 U60 ( .A1(n18), .A2(n14), .B1(i_vc[0]), .B2(n10), .Z(n27) );
  AO22D0 U61 ( .A1(i_x[0]), .A2(n10), .B1(n14), .B2(n15), .Z(n25) );
  XOR3D1 U62 ( .A1(o_x[0]), .A2(o_v), .A3(i_ack), .Z(n15) );
  NR2D1 U63 ( .A1(n22), .A2(rst), .ZN(n10) );
  ND2D1 U64 ( .A1(i_ack), .A2(o_v), .ZN(n17) );
  TIEL U65 ( .ZN(\*Logic0* ) );
endmodule


module dor_X_W2_Y_W2_X2_Y2 ( n_x, n_y, n_v, w_x, w_y, w_v, i_x, i_y, i_v, e_v, 
        s_v, o_v, n2s, w2s, w2e, i_ack );
  input [1:0] n_x;
  input [1:0] n_y;
  input [1:0] w_x;
  input [1:0] w_y;
  input [1:0] i_x;
  input [1:0] i_y;
  input n_v, w_v, i_v;
  output e_v, s_v, o_v, n2s, w2s, w2e, i_ack;
  wire   i_v, n6, n7, n8, n9, n10, n11, n12, n13, n1, n2, n5, n14, n15;
  assign i_ack = i_v;

  IIND4D0 U3 ( .A1(n_y[0]), .A2(n_x[0]), .B1(n_y[1]), .B2(n_x[1]), .ZN(n9) );
  INVD1 U4 ( .I(n1), .ZN(w2s) );
  ND2D1 U5 ( .A1(n10), .A2(n11), .ZN(n8) );
  OR2D1 U6 ( .A1(n14), .A2(n13), .Z(n1) );
  OAI21D1 U7 ( .A1(n14), .A2(n2), .B(n6), .ZN(w2e) );
  OAI211D1 U8 ( .A1(n10), .A2(n5), .B(n6), .C(n2), .ZN(e_v) );
  INVD1 U9 ( .I(n2s), .ZN(n2) );
  IND3D1 U10 ( .A1(i_y[0]), .B1(n10), .B2(i_y[1]), .ZN(n11) );
  INR2D1 U11 ( .A1(i_x[1]), .B1(i_x[0]), .ZN(n10) );
  OAI222D0 U12 ( .A1(n7), .A2(n1), .B1(n5), .B2(n8), .C1(n15), .C2(n2), .ZN(
        s_v) );
  INR2D1 U13 ( .A1(w_y[1]), .B1(w_y[0]), .ZN(n7) );
  INVD1 U14 ( .I(n9), .ZN(n15) );
  OAI222D0 U15 ( .A1(n1), .A2(n12), .B1(n5), .B2(n11), .C1(n2), .C2(n9), .ZN(
        o_v) );
  IND2D1 U16 ( .A1(w_y[0]), .B1(w_y[1]), .ZN(n12) );
  IND2D1 U17 ( .A1(w_x[0]), .B1(w_x[1]), .ZN(n13) );
  INVD1 U18 ( .I(w_v), .ZN(n14) );
  ND2D1 U19 ( .A1(w_v), .A2(n13), .ZN(n6) );
  low_swing_rx U20 ( .i(n_v), .o(n2s) );
  INVD1 U21 ( .I(i_v), .ZN(n5) );
endmodule


module torus_switch_X_W2_Y_W2_D_W32_X2_Y2 ( clk, rst, n_in_v, n_in_x, n_in_y, 
        n_in_data, w_in_v, w_in_x, w_in_y, w_in_data, i_v, i_x, i_y, i_data, 
        i_ack, o_v, s_out_v, s_out_x, s_out_y, s_out_data, e_out_v, e_out_x, 
        e_out_y, e_out_data, done );
  input [1:0] n_in_x;
  input [1:0] n_in_y;
  input [31:0] n_in_data;
  input [1:0] w_in_x;
  input [1:0] w_in_y;
  input [31:0] w_in_data;
  input [1:0] i_x;
  input [1:0] i_y;
  input [31:0] i_data;
  output [1:0] s_out_x;
  output [1:0] s_out_y;
  output [31:0] s_out_data;
  output [1:0] e_out_x;
  output [1:0] e_out_y;
  output [31:0] e_out_data;
  input clk, rst, n_in_v, w_in_v, i_v;
  output i_ack, o_v, s_out_v, e_out_v, done;
  wire   o_v_c, n2s, w2s, w2e, N77, N78, N79, N80, N81, N82, N83, N84, N85,
         N86, N87, N88, N89, N90, N91, N92, N93, N94, N95, N96, N97, N98, N99,
         N100, N101, N102, N103, N104, N105, N106, N107, N108, N109, N110,
         N111, N112, N113, N114, N115, N116, N117, N118, N119, N120, N121,
         N122, N123, N124, N125, N126, N127, N128, N129, N130, N131, N132,
         N133, N134, N135, N136, N137, N138, N139, N140, N141, N142, N143,
         N144, N145, N146, N147, N148, N149, N150, N151, net2712, n3, n4, n5,
         n1, n2, n6, n7, n8, n9, n10, n11, n12, n13, n14, n15, n16, n17, n18,
         n19, n20, n21, n22, n23, n24;
  wire   [36:0] n;
  wire   [36:0] w;
  tri   [36:0] e;
  tri   [36:0] s;

  torus_xbar_1b \genblk1[0].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[0]), .p2e(
        net2712), .p2s(net2712), .pi(i_data[0]), .w2e(w2e), .w2s(w2s), .wi(
        w[0]), .eo(e[0]), .so(s[0]) );
  torus_xbar_1b \genblk1[1].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[1]), .p2e(
        net2712), .p2s(net2712), .pi(i_data[1]), .w2e(w2e), .w2s(w2s), .wi(
        w[1]), .eo(e[1]), .so(s[1]) );
  torus_xbar_1b \genblk1[2].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[2]), .p2e(
        net2712), .p2s(net2712), .pi(i_data[2]), .w2e(w2e), .w2s(w2s), .wi(
        w[2]), .eo(e[2]), .so(s[2]) );
  torus_xbar_1b \genblk1[3].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[3]), .p2e(
        net2712), .p2s(net2712), .pi(i_data[3]), .w2e(w2e), .w2s(w2s), .wi(
        w[3]), .eo(e[3]), .so(s[3]) );
  torus_xbar_1b \genblk1[4].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[4]), .p2e(
        net2712), .p2s(net2712), .pi(i_data[4]), .w2e(w2e), .w2s(w2s), .wi(
        w[4]), .eo(e[4]), .so(s[4]) );
  torus_xbar_1b \genblk1[5].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[5]), .p2e(
        net2712), .p2s(net2712), .pi(i_data[5]), .w2e(w2e), .w2s(w2s), .wi(
        w[5]), .eo(e[5]), .so(s[5]) );
  torus_xbar_1b \genblk1[6].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[6]), .p2e(
        net2712), .p2s(net2712), .pi(i_data[6]), .w2e(w2e), .w2s(w2s), .wi(
        w[6]), .eo(e[6]), .so(s[6]) );
  torus_xbar_1b \genblk1[7].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[7]), .p2e(
        net2712), .p2s(net2712), .pi(i_data[7]), .w2e(w2e), .w2s(w2s), .wi(
        w[7]), .eo(e[7]), .so(s[7]) );
  torus_xbar_1b \genblk1[8].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[8]), .p2e(
        net2712), .p2s(net2712), .pi(i_data[8]), .w2e(w2e), .w2s(w2s), .wi(
        w[8]), .eo(e[8]), .so(s[8]) );
  torus_xbar_1b \genblk1[9].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[9]), .p2e(
        net2712), .p2s(net2712), .pi(i_data[9]), .w2e(w2e), .w2s(w2s), .wi(
        w[9]), .eo(e[9]), .so(s[9]) );
  torus_xbar_1b \genblk1[10].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[10]), .p2e(
        net2712), .p2s(net2712), .pi(i_data[10]), .w2e(w2e), .w2s(w2s), .wi(
        w[10]), .eo(e[10]), .so(s[10]) );
  torus_xbar_1b \genblk1[11].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[11]), .p2e(
        net2712), .p2s(net2712), .pi(i_data[11]), .w2e(w2e), .w2s(w2s), .wi(
        w[11]), .eo(e[11]), .so(s[11]) );
  torus_xbar_1b \genblk1[12].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[12]), .p2e(
        net2712), .p2s(net2712), .pi(i_data[12]), .w2e(w2e), .w2s(w2s), .wi(
        w[12]), .eo(e[12]), .so(s[12]) );
  torus_xbar_1b \genblk1[13].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[13]), .p2e(
        net2712), .p2s(net2712), .pi(i_data[13]), .w2e(w2e), .w2s(w2s), .wi(
        w[13]), .eo(e[13]), .so(s[13]) );
  torus_xbar_1b \genblk1[14].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[14]), .p2e(
        net2712), .p2s(net2712), .pi(i_data[14]), .w2e(w2e), .w2s(w2s), .wi(
        w[14]), .eo(e[14]), .so(s[14]) );
  torus_xbar_1b \genblk1[15].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[15]), .p2e(
        net2712), .p2s(net2712), .pi(i_data[15]), .w2e(w2e), .w2s(w2s), .wi(
        w[15]), .eo(e[15]), .so(s[15]) );
  torus_xbar_1b \genblk1[16].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[16]), .p2e(
        net2712), .p2s(net2712), .pi(i_data[16]), .w2e(w2e), .w2s(w2s), .wi(
        w[16]), .eo(e[16]), .so(s[16]) );
  torus_xbar_1b \genblk1[17].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[17]), .p2e(
        net2712), .p2s(net2712), .pi(i_data[17]), .w2e(w2e), .w2s(w2s), .wi(
        w[17]), .eo(e[17]), .so(s[17]) );
  torus_xbar_1b \genblk1[18].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[18]), .p2e(
        net2712), .p2s(net2712), .pi(i_data[18]), .w2e(w2e), .w2s(w2s), .wi(
        w[18]), .eo(e[18]), .so(s[18]) );
  torus_xbar_1b \genblk1[19].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[19]), .p2e(
        net2712), .p2s(net2712), .pi(i_data[19]), .w2e(w2e), .w2s(w2s), .wi(
        w[19]), .eo(e[19]), .so(s[19]) );
  torus_xbar_1b \genblk1[20].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[20]), .p2e(
        net2712), .p2s(net2712), .pi(i_data[20]), .w2e(w2e), .w2s(w2s), .wi(
        w[20]), .eo(e[20]), .so(s[20]) );
  torus_xbar_1b \genblk1[21].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[21]), .p2e(
        net2712), .p2s(net2712), .pi(i_data[21]), .w2e(w2e), .w2s(w2s), .wi(
        w[21]), .eo(e[21]), .so(s[21]) );
  torus_xbar_1b \genblk1[22].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[22]), .p2e(
        net2712), .p2s(net2712), .pi(i_data[22]), .w2e(w2e), .w2s(w2s), .wi(
        w[22]), .eo(e[22]), .so(s[22]) );
  torus_xbar_1b \genblk1[23].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[23]), .p2e(
        net2712), .p2s(net2712), .pi(i_data[23]), .w2e(w2e), .w2s(w2s), .wi(
        w[23]), .eo(e[23]), .so(s[23]) );
  torus_xbar_1b \genblk1[24].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[24]), .p2e(
        net2712), .p2s(net2712), .pi(i_data[24]), .w2e(w2e), .w2s(w2s), .wi(
        w[24]), .eo(e[24]), .so(s[24]) );
  torus_xbar_1b \genblk1[25].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[25]), .p2e(
        net2712), .p2s(net2712), .pi(i_data[25]), .w2e(w2e), .w2s(w2s), .wi(
        w[25]), .eo(e[25]), .so(s[25]) );
  torus_xbar_1b \genblk1[26].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[26]), .p2e(
        net2712), .p2s(net2712), .pi(i_data[26]), .w2e(w2e), .w2s(w2s), .wi(
        w[26]), .eo(e[26]), .so(s[26]) );
  torus_xbar_1b \genblk1[27].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[27]), .p2e(
        net2712), .p2s(net2712), .pi(i_data[27]), .w2e(w2e), .w2s(w2s), .wi(
        w[27]), .eo(e[27]), .so(s[27]) );
  torus_xbar_1b \genblk1[28].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[28]), .p2e(
        net2712), .p2s(net2712), .pi(i_data[28]), .w2e(w2e), .w2s(w2s), .wi(
        w[28]), .eo(e[28]), .so(s[28]) );
  torus_xbar_1b \genblk1[29].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[29]), .p2e(
        net2712), .p2s(net2712), .pi(i_data[29]), .w2e(w2e), .w2s(w2s), .wi(
        w[29]), .eo(e[29]), .so(s[29]) );
  torus_xbar_1b \genblk1[30].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[30]), .p2e(
        net2712), .p2s(net2712), .pi(i_data[30]), .w2e(w2e), .w2s(w2s), .wi(
        w[30]), .eo(e[30]), .so(s[30]) );
  torus_xbar_1b \genblk1[31].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[31]), .p2e(
        net2712), .p2s(net2712), .pi(i_data[31]), .w2e(w2e), .w2s(w2s), .wi(
        w[31]), .eo(e[31]), .so(s[31]) );
  torus_xbar_1b \genblk1[32].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[32]), .p2e(
        net2712), .p2s(net2712), .pi(i_y[0]), .w2e(w2e), .w2s(w2s), .wi(w[32]), 
        .eo(e[32]), .so(s[32]) );
  torus_xbar_1b \genblk1[33].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[33]), .p2e(
        net2712), .p2s(net2712), .pi(i_y[1]), .w2e(w2e), .w2s(w2s), .wi(w[33]), 
        .eo(e[33]), .so(s[33]) );
  torus_xbar_1b \genblk1[34].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[34]), .p2e(
        net2712), .p2s(net2712), .pi(i_x[0]), .w2e(w2e), .w2s(w2s), .wi(w[34]), 
        .eo(e[34]), .so(s[34]) );
  torus_xbar_1b \genblk1[35].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[35]), .p2e(
        net2712), .p2s(net2712), .pi(i_x[1]), .w2e(w2e), .w2s(w2s), .wi(w[35]), 
        .eo(e[35]), .so(s[35]) );
  OR3D1 U4 ( .A1(n_in_v), .A2(n[36]), .A3(i_v), .Z(n4) );
  dor_X_W2_Y_W2_X2_Y2 u_dor ( .n_x(n[35:34]), .n_y(n[33:32]), .n_v(n[36]), 
        .w_x(w[35:34]), .w_y(w[33:32]), .w_v(w[36]), .i_x(i_x), .i_y(i_y), 
        .i_v(i_v), .e_v(e[36]), .s_v(s[36]), .o_v(o_v_c), .n2s(n2s), .w2s(w2s), 
        .w2e(w2e), .i_ack(i_ack) );
  DFQD1 o_v_reg ( .D(N151), .CP(clk), .Q(o_v) );
  DFQD1 \s_out_data_reg[6]  ( .D(N83), .CP(clk), .Q(s_out_data[6]) );
  DFQD1 \s_out_data_reg[31]  ( .D(N108), .CP(clk), .Q(s_out_data[31]) );
  DFQD1 \s_out_data_reg[30]  ( .D(N107), .CP(clk), .Q(s_out_data[30]) );
  DFQD1 \s_out_data_reg[29]  ( .D(N106), .CP(clk), .Q(s_out_data[29]) );
  DFQD1 \s_out_data_reg[28]  ( .D(N105), .CP(clk), .Q(s_out_data[28]) );
  DFQD1 \s_out_data_reg[27]  ( .D(N104), .CP(clk), .Q(s_out_data[27]) );
  DFQD1 \s_out_data_reg[26]  ( .D(N103), .CP(clk), .Q(s_out_data[26]) );
  DFQD1 \s_out_data_reg[25]  ( .D(N102), .CP(clk), .Q(s_out_data[25]) );
  DFQD1 \s_out_data_reg[24]  ( .D(N101), .CP(clk), .Q(s_out_data[24]) );
  DFQD1 \s_out_data_reg[23]  ( .D(N100), .CP(clk), .Q(s_out_data[23]) );
  DFQD1 \s_out_data_reg[22]  ( .D(N99), .CP(clk), .Q(s_out_data[22]) );
  DFQD1 \s_out_data_reg[21]  ( .D(N98), .CP(clk), .Q(s_out_data[21]) );
  DFQD1 \s_out_data_reg[20]  ( .D(N97), .CP(clk), .Q(s_out_data[20]) );
  DFQD1 \s_out_data_reg[19]  ( .D(N96), .CP(clk), .Q(s_out_data[19]) );
  DFQD1 \s_out_data_reg[18]  ( .D(N95), .CP(clk), .Q(s_out_data[18]) );
  DFQD1 \s_out_data_reg[17]  ( .D(N94), .CP(clk), .Q(s_out_data[17]) );
  DFQD1 \s_out_data_reg[16]  ( .D(N93), .CP(clk), .Q(s_out_data[16]) );
  DFQD1 \s_out_data_reg[15]  ( .D(N92), .CP(clk), .Q(s_out_data[15]) );
  DFQD1 \s_out_data_reg[14]  ( .D(N91), .CP(clk), .Q(s_out_data[14]) );
  DFQD1 \s_out_data_reg[13]  ( .D(N90), .CP(clk), .Q(s_out_data[13]) );
  DFQD1 \s_out_data_reg[12]  ( .D(N89), .CP(clk), .Q(s_out_data[12]) );
  DFQD1 \s_out_data_reg[11]  ( .D(N88), .CP(clk), .Q(s_out_data[11]) );
  DFQD1 \s_out_data_reg[10]  ( .D(N87), .CP(clk), .Q(s_out_data[10]) );
  DFQD1 \s_out_data_reg[9]  ( .D(N86), .CP(clk), .Q(s_out_data[9]) );
  DFQD1 \s_out_data_reg[8]  ( .D(N85), .CP(clk), .Q(s_out_data[8]) );
  DFQD1 \s_out_data_reg[7]  ( .D(N84), .CP(clk), .Q(s_out_data[7]) );
  DFQD1 \s_out_data_reg[5]  ( .D(N82), .CP(clk), .Q(s_out_data[5]) );
  DFQD1 \s_out_data_reg[4]  ( .D(N81), .CP(clk), .Q(s_out_data[4]) );
  DFQD1 \s_out_data_reg[3]  ( .D(N80), .CP(clk), .Q(s_out_data[3]) );
  DFQD1 \s_out_data_reg[2]  ( .D(N79), .CP(clk), .Q(s_out_data[2]) );
  DFQD1 \s_out_data_reg[1]  ( .D(N78), .CP(clk), .Q(s_out_data[1]) );
  DFQD1 \s_out_x_reg[0]  ( .D(N111), .CP(clk), .Q(s_out_x[0]) );
  DFQD1 \s_out_y_reg[1]  ( .D(N110), .CP(clk), .Q(s_out_y[1]) );
  DFQD1 \s_out_x_reg[1]  ( .D(N112), .CP(clk), .Q(s_out_x[1]) );
  DFQD1 \s_out_data_reg[0]  ( .D(N77), .CP(clk), .Q(s_out_data[0]) );
  DFQD1 \s_out_y_reg[0]  ( .D(N109), .CP(clk), .Q(s_out_y[0]) );
  DFQD1 s_out_v_reg ( .D(N113), .CP(clk), .Q(s_out_v) );
  DFQD1 \e_out_data_reg[31]  ( .D(N145), .CP(clk), .Q(e_out_data[31]) );
  DFQD1 \e_out_data_reg[30]  ( .D(N144), .CP(clk), .Q(e_out_data[30]) );
  DFQD1 \e_out_data_reg[29]  ( .D(N143), .CP(clk), .Q(e_out_data[29]) );
  DFQD1 \e_out_data_reg[28]  ( .D(N142), .CP(clk), .Q(e_out_data[28]) );
  DFQD1 \e_out_data_reg[27]  ( .D(N141), .CP(clk), .Q(e_out_data[27]) );
  DFQD1 \e_out_data_reg[26]  ( .D(N140), .CP(clk), .Q(e_out_data[26]) );
  DFQD1 \e_out_data_reg[25]  ( .D(N139), .CP(clk), .Q(e_out_data[25]) );
  DFQD1 \e_out_data_reg[24]  ( .D(N138), .CP(clk), .Q(e_out_data[24]) );
  DFQD1 \e_out_data_reg[23]  ( .D(N137), .CP(clk), .Q(e_out_data[23]) );
  DFQD1 \e_out_data_reg[22]  ( .D(N136), .CP(clk), .Q(e_out_data[22]) );
  DFQD1 \e_out_data_reg[21]  ( .D(N135), .CP(clk), .Q(e_out_data[21]) );
  DFQD1 \e_out_data_reg[20]  ( .D(N134), .CP(clk), .Q(e_out_data[20]) );
  DFQD1 \e_out_data_reg[19]  ( .D(N133), .CP(clk), .Q(e_out_data[19]) );
  DFQD1 \e_out_data_reg[18]  ( .D(N132), .CP(clk), .Q(e_out_data[18]) );
  DFQD1 \e_out_data_reg[17]  ( .D(N131), .CP(clk), .Q(e_out_data[17]) );
  DFQD1 \e_out_data_reg[16]  ( .D(N130), .CP(clk), .Q(e_out_data[16]) );
  DFQD1 \e_out_data_reg[15]  ( .D(N129), .CP(clk), .Q(e_out_data[15]) );
  DFQD1 \e_out_data_reg[14]  ( .D(N128), .CP(clk), .Q(e_out_data[14]) );
  DFQD1 \e_out_data_reg[13]  ( .D(N127), .CP(clk), .Q(e_out_data[13]) );
  DFQD1 \e_out_data_reg[12]  ( .D(N126), .CP(clk), .Q(e_out_data[12]) );
  DFQD1 \e_out_data_reg[11]  ( .D(N125), .CP(clk), .Q(e_out_data[11]) );
  DFQD1 \e_out_data_reg[10]  ( .D(N124), .CP(clk), .Q(e_out_data[10]) );
  DFQD1 \e_out_data_reg[9]  ( .D(N123), .CP(clk), .Q(e_out_data[9]) );
  DFQD1 \e_out_data_reg[8]  ( .D(N122), .CP(clk), .Q(e_out_data[8]) );
  DFQD1 \e_out_data_reg[7]  ( .D(N121), .CP(clk), .Q(e_out_data[7]) );
  DFQD1 \e_out_data_reg[6]  ( .D(N120), .CP(clk), .Q(e_out_data[6]) );
  DFQD1 \e_out_data_reg[5]  ( .D(N119), .CP(clk), .Q(e_out_data[5]) );
  DFQD1 \e_out_data_reg[4]  ( .D(N118), .CP(clk), .Q(e_out_data[4]) );
  DFQD1 \e_out_data_reg[3]  ( .D(N117), .CP(clk), .Q(e_out_data[3]) );
  DFQD1 \e_out_data_reg[2]  ( .D(N116), .CP(clk), .Q(e_out_data[2]) );
  DFQD1 \e_out_data_reg[1]  ( .D(N115), .CP(clk), .Q(e_out_data[1]) );
  DFQD1 \e_out_data_reg[0]  ( .D(N114), .CP(clk), .Q(e_out_data[0]) );
  DFQD1 \e_out_y_reg[1]  ( .D(N147), .CP(clk), .Q(e_out_y[1]) );
  DFQD1 \e_out_y_reg[0]  ( .D(N146), .CP(clk), .Q(e_out_y[0]) );
  DFQD1 \e_out_x_reg[1]  ( .D(N149), .CP(clk), .Q(e_out_x[1]) );
  DFQD1 \e_out_x_reg[0]  ( .D(N148), .CP(clk), .Q(e_out_x[0]) );
  DFQD1 e_out_v_reg ( .D(N150), .CP(clk), .Q(e_out_v) );
  DFKCNQD1 \w_reg[19]  ( .CN(n1), .D(w_in_data[19]), .CP(clk), .Q(w[19]) );
  DFKCNQD1 \w_reg[18]  ( .CN(n1), .D(w_in_data[18]), .CP(clk), .Q(w[18]) );
  DFKCNQD1 \w_reg[17]  ( .CN(n1), .D(w_in_data[17]), .CP(clk), .Q(w[17]) );
  DFKCNQD1 \w_reg[16]  ( .CN(n1), .D(w_in_data[16]), .CP(clk), .Q(w[16]) );
  DFKCNQD1 \w_reg[15]  ( .CN(n1), .D(w_in_data[15]), .CP(clk), .Q(w[15]) );
  DFKCNQD1 \w_reg[14]  ( .CN(n1), .D(w_in_data[14]), .CP(clk), .Q(w[14]) );
  DFKCNQD1 \w_reg[13]  ( .CN(n1), .D(w_in_data[13]), .CP(clk), .Q(w[13]) );
  DFKCNQD1 \w_reg[12]  ( .CN(n1), .D(w_in_data[12]), .CP(clk), .Q(w[12]) );
  DFKCNQD1 \w_reg[11]  ( .CN(n1), .D(w_in_data[11]), .CP(clk), .Q(w[11]) );
  DFKCNQD1 \w_reg[10]  ( .CN(n1), .D(w_in_data[10]), .CP(clk), .Q(w[10]) );
  DFKCNQD1 \w_reg[9]  ( .CN(n1), .D(w_in_data[9]), .CP(clk), .Q(w[9]) );
  DFKCNQD1 \w_reg[35]  ( .CN(n1), .D(w_in_x[1]), .CP(clk), .Q(w[35]) );
  DFKCNQD1 \w_reg[34]  ( .CN(n1), .D(w_in_x[0]), .CP(clk), .Q(w[34]) );
  DFKCNQD1 \w_reg[33]  ( .CN(n1), .D(w_in_y[1]), .CP(clk), .Q(w[33]) );
  DFKCNQD1 \w_reg[32]  ( .CN(n1), .D(w_in_y[0]), .CP(clk), .Q(w[32]) );
  DFKCNQD1 \w_reg[31]  ( .CN(n1), .D(w_in_data[31]), .CP(clk), .Q(w[31]) );
  DFKCNQD1 \w_reg[30]  ( .CN(n1), .D(w_in_data[30]), .CP(clk), .Q(w[30]) );
  DFKCNQD1 \w_reg[29]  ( .CN(n1), .D(w_in_data[29]), .CP(clk), .Q(w[29]) );
  DFKCNQD1 \w_reg[28]  ( .CN(n1), .D(w_in_data[28]), .CP(clk), .Q(w[28]) );
  DFKCNQD1 \w_reg[27]  ( .CN(n1), .D(w_in_data[27]), .CP(clk), .Q(w[27]) );
  DFKCNQD1 \w_reg[26]  ( .CN(n1), .D(w_in_data[26]), .CP(clk), .Q(w[26]) );
  DFKCNQD1 \w_reg[25]  ( .CN(n1), .D(w_in_data[25]), .CP(clk), .Q(w[25]) );
  DFKCNQD1 \w_reg[24]  ( .CN(n1), .D(w_in_data[24]), .CP(clk), .Q(w[24]) );
  DFKCNQD1 \w_reg[23]  ( .CN(n1), .D(w_in_data[23]), .CP(clk), .Q(w[23]) );
  DFKCNQD1 \w_reg[22]  ( .CN(n1), .D(w_in_data[22]), .CP(clk), .Q(w[22]) );
  DFKCNQD1 \w_reg[21]  ( .CN(n1), .D(w_in_data[21]), .CP(clk), .Q(w[21]) );
  DFKCNQD1 \w_reg[20]  ( .CN(n1), .D(w_in_data[20]), .CP(clk), .Q(w[20]) );
  DFKCNQD1 \w_reg[8]  ( .CN(n1), .D(w_in_data[8]), .CP(clk), .Q(w[8]) );
  DFKCNQD1 \w_reg[7]  ( .CN(n1), .D(w_in_data[7]), .CP(clk), .Q(w[7]) );
  DFKCNQD1 \w_reg[6]  ( .CN(n1), .D(w_in_data[6]), .CP(clk), .Q(w[6]) );
  DFKCNQD1 \w_reg[5]  ( .CN(n1), .D(w_in_data[5]), .CP(clk), .Q(w[5]) );
  DFKCNQD1 \w_reg[4]  ( .CN(n1), .D(w_in_data[4]), .CP(clk), .Q(w[4]) );
  DFKCNQD1 \w_reg[3]  ( .CN(n1), .D(w_in_data[3]), .CP(clk), .Q(w[3]) );
  DFKCNQD1 \w_reg[2]  ( .CN(n1), .D(w_in_data[2]), .CP(clk), .Q(w[2]) );
  DFKCNQD1 \w_reg[1]  ( .CN(n1), .D(w_in_data[1]), .CP(clk), .Q(w[1]) );
  DFKCNQD1 \w_reg[0]  ( .CN(n1), .D(w_in_data[0]), .CP(clk), .Q(w[0]) );
  DFKCNQD1 \n_reg[6]  ( .CN(n1), .D(n_in_data[6]), .CP(clk), .Q(n[6]) );
  DFKCNQD1 \n_reg[10]  ( .CN(n1), .D(n_in_data[10]), .CP(clk), .Q(n[10]) );
  DFKCNQD1 \n_reg[9]  ( .CN(n1), .D(n_in_data[9]), .CP(clk), .Q(n[9]) );
  DFKCNQD1 \n_reg[7]  ( .CN(n1), .D(n_in_data[7]), .CP(clk), .Q(n[7]) );
  DFKCNQD1 \n_reg[12]  ( .CN(n1), .D(n_in_data[12]), .CP(clk), .Q(n[12]) );
  DFKCNQD1 \n_reg[11]  ( .CN(n1), .D(n_in_data[11]), .CP(clk), .Q(n[11]) );
  DFKCNQD1 \n_reg[8]  ( .CN(n1), .D(n_in_data[8]), .CP(clk), .Q(n[8]) );
  DFKCNQD1 \n_reg[30]  ( .CN(n1), .D(n_in_data[30]), .CP(clk), .Q(n[30]) );
  DFKCNQD1 \n_reg[29]  ( .CN(n1), .D(n_in_data[29]), .CP(clk), .Q(n[29]) );
  DFKCNQD1 \n_reg[28]  ( .CN(n1), .D(n_in_data[28]), .CP(clk), .Q(n[28]) );
  DFKCNQD1 \n_reg[27]  ( .CN(n1), .D(n_in_data[27]), .CP(clk), .Q(n[27]) );
  DFKCNQD1 \n_reg[26]  ( .CN(n1), .D(n_in_data[26]), .CP(clk), .Q(n[26]) );
  DFKCNQD1 \n_reg[25]  ( .CN(n1), .D(n_in_data[25]), .CP(clk), .Q(n[25]) );
  DFKCNQD1 \n_reg[24]  ( .CN(n1), .D(n_in_data[24]), .CP(clk), .Q(n[24]) );
  DFKCNQD1 \n_reg[1]  ( .CN(n1), .D(n_in_data[1]), .CP(clk), .Q(n[1]) );
  DFKCNQD1 \n_reg[3]  ( .CN(n1), .D(n_in_data[3]), .CP(clk), .Q(n[3]) );
  DFKCNQD1 \n_reg[31]  ( .CN(n1), .D(n_in_data[31]), .CP(clk), .Q(n[31]) );
  DFKCNQD1 \n_reg[23]  ( .CN(n1), .D(n_in_data[23]), .CP(clk), .Q(n[23]) );
  DFKCNQD1 \n_reg[22]  ( .CN(n1), .D(n_in_data[22]), .CP(clk), .Q(n[22]) );
  DFKCNQD1 \n_reg[21]  ( .CN(n1), .D(n_in_data[21]), .CP(clk), .Q(n[21]) );
  DFKCNQD1 \n_reg[20]  ( .CN(n1), .D(n_in_data[20]), .CP(clk), .Q(n[20]) );
  DFKCNQD1 \n_reg[19]  ( .CN(n1), .D(n_in_data[19]), .CP(clk), .Q(n[19]) );
  DFKCNQD1 \n_reg[18]  ( .CN(n1), .D(n_in_data[18]), .CP(clk), .Q(n[18]) );
  DFKCNQD1 \n_reg[17]  ( .CN(n1), .D(n_in_data[17]), .CP(clk), .Q(n[17]) );
  DFKCNQD1 \n_reg[16]  ( .CN(n1), .D(n_in_data[16]), .CP(clk), .Q(n[16]) );
  DFKCNQD1 \n_reg[15]  ( .CN(n1), .D(n_in_data[15]), .CP(clk), .Q(n[15]) );
  DFKCNQD1 \n_reg[14]  ( .CN(n1), .D(n_in_data[14]), .CP(clk), .Q(n[14]) );
  DFKCNQD1 \n_reg[13]  ( .CN(n1), .D(n_in_data[13]), .CP(clk), .Q(n[13]) );
  DFKCNQD1 \n_reg[5]  ( .CN(n1), .D(n_in_data[5]), .CP(clk), .Q(n[5]) );
  DFKCNQD1 \n_reg[4]  ( .CN(n1), .D(n_in_data[4]), .CP(clk), .Q(n[4]) );
  DFKCNQD1 \n_reg[2]  ( .CN(n1), .D(n_in_data[2]), .CP(clk), .Q(n[2]) );
  DFKCNQD1 \n_reg[36]  ( .CN(n1), .D(n_in_v), .CP(clk), .Q(n[36]) );
  DFKCNQD1 \w_reg[36]  ( .CN(n1), .D(w_in_v), .CP(clk), .Q(w[36]) );
  DFKCNQD1 \n_reg[0]  ( .CN(n1), .D(n_in_data[0]), .CP(clk), .Q(n[0]) );
  DFKCNQD2 \n_reg[35]  ( .CN(n1), .D(n_in_x[1]), .CP(clk), .Q(n[35]) );
  DFKCNQD2 \n_reg[32]  ( .CN(n1), .D(n_in_y[0]), .CP(clk), .Q(n[32]) );
  DFKCNQD2 \n_reg[34]  ( .CN(n1), .D(n_in_x[0]), .CP(clk), .Q(n[34]) );
  DFKCNQD2 \n_reg[33]  ( .CN(n1), .D(n_in_y[1]), .CP(clk), .Q(n[33]) );
  INVD1 U3 ( .I(rst), .ZN(n1) );
  INR2D1 U5 ( .A1(e[36]), .B1(n19), .ZN(N150) );
  low_swing_rx U6 ( .i(n6), .o(n16) );
  low_swing_rx U7 ( .i(n9), .o(n21) );
  low_swing_rx U8 ( .i(n6), .o(n17) );
  low_swing_rx U9 ( .i(n7), .o(n18) );
  low_swing_rx U10 ( .i(n8), .o(n19) );
  low_swing_rx U11 ( .i(n9), .o(n20) );
  NR2D1 U12 ( .A1(n22), .A2(n23), .ZN(N113) );
  NR2D1 U13 ( .A1(n22), .A2(n24), .ZN(N151) );
  NR4D0 U14 ( .A1(n3), .A2(n4), .A3(e_out_v), .A4(e[36]), .ZN(done) );
  low_swing_rx U15 ( .i(n2), .o(n15) );
  low_swing_rx U16 ( .i(n2), .o(n14) );
  low_swing_rx U17 ( .i(n12), .o(n6) );
  low_swing_rx U18 ( .i(n12), .o(n7) );
  low_swing_rx U19 ( .i(n12), .o(n8) );
  low_swing_rx U20 ( .i(n11), .o(n9) );
  low_swing_rx U21 ( .i(n10), .o(n22) );
  low_swing_rx U22 ( .i(n11), .o(n10) );
  INVD1 U23 ( .I(s[36]), .ZN(n23) );
  INVD1 U24 ( .I(o_v_c), .ZN(n24) );
  INR2D0 U25 ( .A1(s[0]), .B1(n13), .ZN(N77) );
  INR2D0 U26 ( .A1(s[1]), .B1(n14), .ZN(N78) );
  INR2D0 U27 ( .A1(s[2]), .B1(n22), .ZN(N79) );
  INR2D0 U28 ( .A1(s[3]), .B1(n22), .ZN(N80) );
  INR2D0 U29 ( .A1(s[4]), .B1(n21), .ZN(N81) );
  INR2D0 U30 ( .A1(s[5]), .B1(n21), .ZN(N82) );
  INR2D0 U31 ( .A1(s[6]), .B1(n21), .ZN(N83) );
  INR2D0 U32 ( .A1(s[7]), .B1(n21), .ZN(N84) );
  INR2D0 U33 ( .A1(s[8]), .B1(n21), .ZN(N85) );
  INR2D0 U34 ( .A1(s[9]), .B1(n21), .ZN(N86) );
  INR2D0 U35 ( .A1(s[10]), .B1(n21), .ZN(N87) );
  INR2D0 U36 ( .A1(s[11]), .B1(n21), .ZN(N88) );
  INR2D0 U37 ( .A1(s[12]), .B1(n21), .ZN(N89) );
  INR2D0 U38 ( .A1(s[13]), .B1(n21), .ZN(N90) );
  INR2D0 U39 ( .A1(s[14]), .B1(n21), .ZN(N91) );
  INR2D0 U40 ( .A1(s[15]), .B1(n20), .ZN(N92) );
  INR2D0 U41 ( .A1(s[16]), .B1(n20), .ZN(N93) );
  INR2D0 U42 ( .A1(s[17]), .B1(n20), .ZN(N94) );
  INR2D0 U43 ( .A1(s[18]), .B1(n20), .ZN(N95) );
  INR2D0 U44 ( .A1(s[19]), .B1(n20), .ZN(N96) );
  INR2D0 U45 ( .A1(s[20]), .B1(n20), .ZN(N97) );
  INR2D0 U46 ( .A1(s[21]), .B1(n20), .ZN(N98) );
  INR2D0 U47 ( .A1(s[22]), .B1(n18), .ZN(N99) );
  INR2D0 U48 ( .A1(s[23]), .B1(n19), .ZN(N100) );
  INR2D0 U49 ( .A1(s[24]), .B1(n14), .ZN(N101) );
  INR2D0 U50 ( .A1(s[25]), .B1(n16), .ZN(N102) );
  INR2D0 U51 ( .A1(s[26]), .B1(n14), .ZN(N103) );
  INR2D0 U52 ( .A1(s[27]), .B1(n15), .ZN(N104) );
  INR2D0 U53 ( .A1(s[28]), .B1(n16), .ZN(N105) );
  INR2D0 U54 ( .A1(s[29]), .B1(n15), .ZN(N106) );
  INR2D0 U55 ( .A1(s[30]), .B1(n16), .ZN(N107) );
  INR2D0 U56 ( .A1(s[31]), .B1(n15), .ZN(N108) );
  INR2D0 U57 ( .A1(s[32]), .B1(n15), .ZN(N109) );
  INR2D0 U58 ( .A1(s[34]), .B1(n15), .ZN(N111) );
  INR2D0 U59 ( .A1(s[35]), .B1(n15), .ZN(N112) );
  INR2D0 U60 ( .A1(s[33]), .B1(n15), .ZN(N110) );
  INR2D0 U61 ( .A1(e[0]), .B1(n15), .ZN(N114) );
  INR2D0 U62 ( .A1(e[1]), .B1(n15), .ZN(N115) );
  INR2D0 U63 ( .A1(e[2]), .B1(n15), .ZN(N116) );
  INR2D0 U64 ( .A1(e[3]), .B1(n14), .ZN(N117) );
  INR2D0 U65 ( .A1(e[4]), .B1(n15), .ZN(N118) );
  INR2D0 U66 ( .A1(e[5]), .B1(n14), .ZN(N119) );
  INR2D0 U67 ( .A1(e[6]), .B1(n14), .ZN(N120) );
  INR2D0 U68 ( .A1(e[7]), .B1(n14), .ZN(N121) );
  INR2D0 U69 ( .A1(e[8]), .B1(n14), .ZN(N122) );
  INR2D0 U70 ( .A1(e[9]), .B1(n14), .ZN(N123) );
  INR2D0 U71 ( .A1(e[10]), .B1(n14), .ZN(N124) );
  INR2D0 U72 ( .A1(e[11]), .B1(n14), .ZN(N125) );
  INR2D0 U73 ( .A1(e[12]), .B1(n18), .ZN(N126) );
  INR2D0 U74 ( .A1(e[13]), .B1(n18), .ZN(N127) );
  INR2D0 U75 ( .A1(e[14]), .B1(n17), .ZN(N128) );
  INR2D0 U76 ( .A1(e[15]), .B1(n18), .ZN(N129) );
  INR2D0 U77 ( .A1(e[16]), .B1(n17), .ZN(N130) );
  INR2D0 U78 ( .A1(e[17]), .B1(n17), .ZN(N131) );
  INR2D0 U79 ( .A1(e[18]), .B1(n17), .ZN(N132) );
  INR2D0 U80 ( .A1(e[19]), .B1(n17), .ZN(N133) );
  INR2D0 U81 ( .A1(e[20]), .B1(n17), .ZN(N134) );
  INR2D0 U82 ( .A1(e[21]), .B1(n17), .ZN(N135) );
  INR2D0 U83 ( .A1(e[22]), .B1(n17), .ZN(N136) );
  INR2D0 U84 ( .A1(e[23]), .B1(n17), .ZN(N137) );
  INR2D0 U85 ( .A1(e[24]), .B1(n17), .ZN(N138) );
  INR2D0 U86 ( .A1(e[25]), .B1(n16), .ZN(N139) );
  INR2D0 U87 ( .A1(e[26]), .B1(n16), .ZN(N140) );
  INR2D0 U88 ( .A1(e[27]), .B1(n16), .ZN(N141) );
  INR2D0 U89 ( .A1(e[28]), .B1(n16), .ZN(N142) );
  INR2D0 U90 ( .A1(e[29]), .B1(n16), .ZN(N143) );
  INR2D0 U91 ( .A1(e[30]), .B1(n16), .ZN(N144) );
  INR2D0 U92 ( .A1(e[31]), .B1(n16), .ZN(N145) );
  INR2D0 U93 ( .A1(e[34]), .B1(n19), .ZN(N148) );
  INR2D0 U94 ( .A1(e[35]), .B1(n19), .ZN(N149) );
  INR2D0 U95 ( .A1(e[32]), .B1(n16), .ZN(N146) );
  INR2D0 U96 ( .A1(e[33]), .B1(n16), .ZN(N147) );
  IND4D1 U97 ( .A1(o_v), .B1(n23), .B2(n24), .B3(n5), .ZN(n3) );
  NR3D0 U98 ( .A1(s_out_v), .A2(w_in_v), .A3(w[36]), .ZN(n5) );
  low_swing_rx U99 ( .i(n13), .o(n2) );
  low_swing_rx U100 ( .i(rst), .o(n13) );
  low_swing_rx U101 ( .i(rst), .o(n12) );
  low_swing_rx U102 ( .i(rst), .o(n11) );
  TIEL U103 ( .ZN(net2712) );
endmodule


module token_bucket_SIGMA3_RATE20_6 ( clk, rst, consume, token_available );
  input clk, rst, consume;
  output token_available;
  wire   N4, N5, N6, N7, N8, N9, N34, N35, N36, N37, \r62/carry[4] ,
         \r62/carry[3] , \r62/carry[2] , n1, n2, n3, n11, n12, n13, n14, n15,
         n16, n17, n18;
  wire   [4:0] rate_counter;
  wire   [1:0] number_tokens;

  OR2D1 U3 ( .A1(number_tokens[0]), .A2(number_tokens[1]), .Z(token_available)
         );
  CKXOR2D1 U6 ( .A1(n15), .A2(number_tokens[1]), .Z(n17) );
  XNR2D1 U11 ( .A1(number_tokens[0]), .A2(N9), .ZN(n14) );
  DFQD1 \number_tokens_reg[0]  ( .D(n12), .CP(clk), .Q(number_tokens[0]) );
  DFQD1 \number_tokens_reg[1]  ( .D(n13), .CP(clk), .Q(number_tokens[1]) );
  DFQD1 \rate_counter_reg[3]  ( .D(N37), .CP(clk), .Q(rate_counter[3]) );
  DFQD1 \rate_counter_reg[2]  ( .D(N36), .CP(clk), .Q(rate_counter[2]) );
  DFQD1 \rate_counter_reg[1]  ( .D(N35), .CP(clk), .Q(rate_counter[1]) );
  DFQD1 \rate_counter_reg[0]  ( .D(N34), .CP(clk), .Q(rate_counter[0]) );
  DFKCNQD1 \rate_counter_reg[4]  ( .CN(n1), .D(N8), .CP(clk), .Q(
        rate_counter[4]) );
  CKND0 U4 ( .I(n2), .ZN(n1) );
  ND2D1 U5 ( .A1(consume), .A2(n14), .ZN(n15) );
  OAI211D1 U7 ( .A1(consume), .A2(n14), .B(n15), .C(n16), .ZN(n12) );
  INVD1 U8 ( .I(n18), .ZN(n11) );
  INR2D1 U9 ( .A1(N7), .B1(n2), .ZN(N37) );
  INR2D1 U10 ( .A1(N6), .B1(n2), .ZN(N36) );
  INR2D1 U12 ( .A1(N5), .B1(n2), .ZN(N35) );
  INR2D1 U13 ( .A1(N4), .B1(n2), .ZN(N34) );
  OAI221D0 U14 ( .A1(consume), .A2(n18), .B1(n11), .B2(n17), .C(n16), .ZN(n13)
         );
  HA1D0 U15 ( .A(rate_counter[2]), .B(\r62/carry[2] ), .CO(\r62/carry[3] ), 
        .S(N6) );
  HA1D0 U16 ( .A(rate_counter[1]), .B(rate_counter[0]), .CO(\r62/carry[2] ), 
        .S(N5) );
  HA1D0 U17 ( .A(rate_counter[3]), .B(\r62/carry[3] ), .CO(\r62/carry[4] ), 
        .S(N7) );
  AOI21D1 U18 ( .A1(n11), .A2(number_tokens[1]), .B(n2), .ZN(n16) );
  ND2D1 U19 ( .A1(number_tokens[0]), .A2(N9), .ZN(n18) );
  INVD1 U20 ( .I(rate_counter[0]), .ZN(N4) );
  low_swing_rx U21 ( .i(rst), .o(n2) );
  CKXOR2D0 U22 ( .A1(\r62/carry[4] ), .A2(rate_counter[4]), .Z(N8) );
  CKND2D0 U23 ( .A1(N8), .A2(N6), .ZN(n3) );
  NR4D0 U24 ( .A1(n3), .A2(N4), .A3(N7), .A4(N5), .ZN(N9) );
endmodule


module client_SIGMA3_RATE20_VC_W3_X_W2_Y_W2_X2_Y2_D_W32_N_PACKETS128 ( clk, 
        rst, i_ack, i_v, i_vc, i_x, i_y, i_data, i_b, done, o_v, o_x, o_y, 
        o_data );
  output [2:0] i_vc;
  output [1:0] i_x;
  output [1:0] i_y;
  output [31:0] i_data;
  output [2:0] i_b;
  input [1:0] o_x;
  input [1:0] o_y;
  input [31:0] o_data;
  input clk, rst, i_ack, o_v;
  output i_v, done;
  wire   \*Logic0* , i_v, token_avail, n9, n10, n11, n12, n13, n14, n15, n16,
         n17, n18, n19, n20, n21, n22, n23, n24, n25, n26, n27, n28, n29, n30,
         n31, n32, n33, n34, n35, n36, n37, n38, n39, n40, n41, n42, n43, n44,
         n45, n46, n47, n48, n49, n50, n51, n52, n53, n54, n55, n56, n57, n58,
         n59, n60, n61, n62, n1, n2, n3, n4, n5, n6, n7, n8;
  assign done = \*Logic0* ;
  assign i_b[1] = \*Logic0* ;
  assign i_b[2] = \*Logic0* ;
  assign i_b[0] = i_v;

  MOAI22D1 U3 ( .A1(n9), .A2(n8), .B1(i_y[0]), .B2(n10), .ZN(n23) );
  CKXOR2D1 U4 ( .A1(n11), .A2(o_y[0]), .Z(n9) );
  MOAI22D1 U5 ( .A1(n12), .A2(n8), .B1(i_y[1]), .B2(n10), .ZN(n24) );
  CKXOR2D1 U6 ( .A1(o_y[1]), .A2(n13), .Z(n12) );
  MOAI22D1 U10 ( .A1(n16), .A2(n8), .B1(i_x[1]), .B2(n10), .ZN(n26) );
  CKXOR2D1 U11 ( .A1(o_x[1]), .A2(n17), .Z(n16) );
  CKXOR2D1 U17 ( .A1(n7), .A2(o_data[0]), .Z(n18) );
  AN2XD1 U51 ( .A1(o_v), .A2(n14), .Z(n21) );
  AO21D1 U52 ( .A1(n7), .A2(n14), .B(n10), .Z(n62) );
  token_bucket_SIGMA3_RATE20_6 regulator ( .clk(clk), .rst(rst), .consume(n7), 
        .token_available(token_avail) );
  DFQD1 \i_vc_r_reg[2]  ( .D(n29), .CP(clk), .Q(i_vc[2]) );
  DFQD1 \i_vc_r_reg[1]  ( .D(n28), .CP(clk), .Q(i_vc[1]) );
  DFQD1 \i_vc_r_reg[0]  ( .D(n27), .CP(clk), .Q(i_vc[0]) );
  DFQD1 \i_d_r_reg[31]  ( .D(n30), .CP(clk), .Q(i_data[31]) );
  DFQD1 \i_d_r_reg[30]  ( .D(n31), .CP(clk), .Q(i_data[30]) );
  DFQD1 \i_d_r_reg[29]  ( .D(n32), .CP(clk), .Q(i_data[29]) );
  DFQD1 \i_d_r_reg[28]  ( .D(n33), .CP(clk), .Q(i_data[28]) );
  DFQD1 \i_d_r_reg[27]  ( .D(n34), .CP(clk), .Q(i_data[27]) );
  DFQD1 \i_d_r_reg[26]  ( .D(n35), .CP(clk), .Q(i_data[26]) );
  DFQD1 \i_d_r_reg[25]  ( .D(n36), .CP(clk), .Q(i_data[25]) );
  DFQD1 \i_d_r_reg[24]  ( .D(n37), .CP(clk), .Q(i_data[24]) );
  DFQD1 \i_d_r_reg[23]  ( .D(n38), .CP(clk), .Q(i_data[23]) );
  DFQD1 \i_d_r_reg[22]  ( .D(n39), .CP(clk), .Q(i_data[22]) );
  DFQD1 \i_d_r_reg[21]  ( .D(n40), .CP(clk), .Q(i_data[21]) );
  DFQD1 \i_d_r_reg[20]  ( .D(n41), .CP(clk), .Q(i_data[20]) );
  DFQD1 \i_d_r_reg[19]  ( .D(n42), .CP(clk), .Q(i_data[19]) );
  DFQD1 \i_d_r_reg[18]  ( .D(n43), .CP(clk), .Q(i_data[18]) );
  DFQD1 \i_d_r_reg[17]  ( .D(n44), .CP(clk), .Q(i_data[17]) );
  DFQD1 \i_d_r_reg[16]  ( .D(n45), .CP(clk), .Q(i_data[16]) );
  DFQD1 \i_d_r_reg[15]  ( .D(n46), .CP(clk), .Q(i_data[15]) );
  DFQD1 \i_d_r_reg[14]  ( .D(n47), .CP(clk), .Q(i_data[14]) );
  DFQD1 \i_d_r_reg[13]  ( .D(n48), .CP(clk), .Q(i_data[13]) );
  DFQD1 \i_d_r_reg[12]  ( .D(n49), .CP(clk), .Q(i_data[12]) );
  DFQD1 \i_d_r_reg[11]  ( .D(n50), .CP(clk), .Q(i_data[11]) );
  DFQD1 \i_d_r_reg[10]  ( .D(n51), .CP(clk), .Q(i_data[10]) );
  DFQD1 \i_d_r_reg[9]  ( .D(n52), .CP(clk), .Q(i_data[9]) );
  DFQD1 \i_d_r_reg[8]  ( .D(n53), .CP(clk), .Q(i_data[8]) );
  DFQD1 \i_d_r_reg[7]  ( .D(n54), .CP(clk), .Q(i_data[7]) );
  DFQD1 \i_d_r_reg[6]  ( .D(n55), .CP(clk), .Q(i_data[6]) );
  DFQD1 \i_d_r_reg[5]  ( .D(n56), .CP(clk), .Q(i_data[5]) );
  DFQD1 \i_d_r_reg[4]  ( .D(n57), .CP(clk), .Q(i_data[4]) );
  DFQD1 \i_d_r_reg[3]  ( .D(n58), .CP(clk), .Q(i_data[3]) );
  DFQD1 \i_d_r_reg[2]  ( .D(n59), .CP(clk), .Q(i_data[2]) );
  DFQD1 \i_d_r_reg[1]  ( .D(n60), .CP(clk), .Q(i_data[1]) );
  DFQD1 \i_d_r_reg[0]  ( .D(n61), .CP(clk), .Q(i_data[0]) );
  DFQD1 \i_x_r_reg[0]  ( .D(n25), .CP(clk), .Q(i_x[0]) );
  DFQD1 \i_y_r_reg[1]  ( .D(n24), .CP(clk), .Q(i_y[1]) );
  DFQD1 \i_y_r_reg[0]  ( .D(n23), .CP(clk), .Q(i_y[0]) );
  DFQD1 \i_x_r_reg[1]  ( .D(n26), .CP(clk), .Q(i_x[1]) );
  DFQD1 waiting_for_ack_reg ( .D(n62), .CP(clk), .Q(i_v) );
  low_swing_rx U7 ( .i(n21), .o(n1) );
  low_swing_rx U8 ( .i(n21), .o(n2) );
  low_swing_rx U9 ( .i(n21), .o(n3) );
  low_swing_rx U12 ( .i(n20), .o(n6) );
  low_swing_rx U13 ( .i(n20), .o(n5) );
  low_swing_rx U14 ( .i(n20), .o(n4) );
  INVD1 U15 ( .I(n11), .ZN(n7) );
  OAI21D1 U16 ( .A1(n7), .A2(n18), .B(n14), .ZN(n19) );
  INVD1 U18 ( .I(n14), .ZN(n8) );
  INR2D1 U19 ( .A1(n22), .B1(rst), .ZN(n14) );
  IND2D1 U20 ( .A1(i_ack), .B1(i_v), .ZN(n22) );
  AO22D0 U21 ( .A1(i_data[1]), .A2(n6), .B1(o_data[1]), .B2(n1), .Z(n60) );
  AO22D0 U22 ( .A1(i_data[2]), .A2(n6), .B1(o_data[2]), .B2(n1), .Z(n59) );
  AO22D0 U23 ( .A1(i_data[3]), .A2(n6), .B1(o_data[3]), .B2(n1), .Z(n58) );
  AO22D0 U24 ( .A1(i_data[4]), .A2(n6), .B1(o_data[4]), .B2(n1), .Z(n57) );
  AO22D0 U25 ( .A1(i_data[5]), .A2(n6), .B1(o_data[5]), .B2(n1), .Z(n56) );
  AO22D0 U26 ( .A1(i_data[6]), .A2(n6), .B1(o_data[6]), .B2(n1), .Z(n55) );
  AO22D0 U27 ( .A1(i_data[7]), .A2(n6), .B1(o_data[7]), .B2(n1), .Z(n54) );
  AO22D0 U28 ( .A1(i_data[8]), .A2(n5), .B1(o_data[8]), .B2(n1), .Z(n53) );
  AO22D0 U29 ( .A1(i_data[9]), .A2(n5), .B1(o_data[9]), .B2(n1), .Z(n52) );
  AO22D0 U30 ( .A1(i_data[10]), .A2(n5), .B1(o_data[10]), .B2(n1), .Z(n51) );
  AO22D0 U31 ( .A1(i_data[11]), .A2(n5), .B1(o_data[11]), .B2(n1), .Z(n50) );
  AO22D0 U32 ( .A1(i_data[12]), .A2(n5), .B1(o_data[12]), .B2(n1), .Z(n49) );
  AO22D0 U33 ( .A1(i_data[13]), .A2(n5), .B1(o_data[13]), .B2(n2), .Z(n48) );
  AO22D0 U34 ( .A1(i_data[14]), .A2(n5), .B1(o_data[14]), .B2(n2), .Z(n47) );
  AO22D0 U35 ( .A1(i_data[15]), .A2(n5), .B1(o_data[15]), .B2(n2), .Z(n46) );
  AO22D0 U36 ( .A1(i_data[16]), .A2(n5), .B1(o_data[16]), .B2(n2), .Z(n45) );
  AO22D0 U37 ( .A1(i_data[17]), .A2(n5), .B1(o_data[17]), .B2(n2), .Z(n44) );
  AO22D0 U38 ( .A1(i_data[18]), .A2(n5), .B1(o_data[18]), .B2(n2), .Z(n43) );
  AO22D0 U39 ( .A1(i_data[19]), .A2(n5), .B1(o_data[19]), .B2(n2), .Z(n42) );
  AO22D0 U40 ( .A1(i_data[20]), .A2(n4), .B1(o_data[20]), .B2(n2), .Z(n41) );
  AO22D0 U41 ( .A1(i_data[21]), .A2(n4), .B1(o_data[21]), .B2(n2), .Z(n40) );
  AO22D0 U42 ( .A1(i_data[22]), .A2(n4), .B1(o_data[22]), .B2(n2), .Z(n39) );
  AO22D0 U43 ( .A1(i_data[23]), .A2(n4), .B1(o_data[23]), .B2(n2), .Z(n38) );
  AO22D0 U44 ( .A1(i_data[24]), .A2(n4), .B1(o_data[24]), .B2(n2), .Z(n37) );
  AO22D0 U45 ( .A1(i_data[25]), .A2(n4), .B1(o_data[25]), .B2(n2), .Z(n36) );
  AO22D0 U46 ( .A1(i_data[26]), .A2(n4), .B1(o_data[26]), .B2(n3), .Z(n35) );
  AO22D0 U47 ( .A1(i_data[27]), .A2(n4), .B1(o_data[27]), .B2(n3), .Z(n34) );
  AO22D0 U48 ( .A1(i_data[28]), .A2(n4), .B1(o_data[28]), .B2(n3), .Z(n33) );
  AO22D0 U49 ( .A1(i_data[29]), .A2(n4), .B1(o_data[29]), .B2(n3), .Z(n32) );
  AO22D0 U50 ( .A1(i_data[30]), .A2(n4), .B1(o_data[30]), .B2(n3), .Z(n31) );
  AO22D0 U53 ( .A1(i_data[31]), .A2(n4), .B1(o_data[31]), .B2(n3), .Z(n30) );
  AO22D0 U54 ( .A1(o_data[0]), .A2(n1), .B1(i_data[0]), .B2(n6), .Z(n61) );
  NR2D1 U55 ( .A1(rst), .A2(n14), .ZN(n20) );
  ND2D1 U56 ( .A1(token_avail), .A2(n22), .ZN(n11) );
  ND2D1 U57 ( .A1(n7), .A2(o_y[0]), .ZN(n13) );
  IOA21D1 U58 ( .A1(i_vc[1]), .A2(n10), .B(n19), .ZN(n28) );
  IOA21D1 U59 ( .A1(i_vc[2]), .A2(n10), .B(n19), .ZN(n29) );
  AO22D0 U60 ( .A1(n18), .A2(n14), .B1(i_vc[0]), .B2(n10), .Z(n27) );
  AO22D0 U61 ( .A1(i_x[0]), .A2(n10), .B1(n14), .B2(n15), .Z(n25) );
  XOR3D1 U62 ( .A1(o_x[0]), .A2(o_v), .A3(i_ack), .Z(n15) );
  NR2D1 U63 ( .A1(n22), .A2(rst), .ZN(n10) );
  ND2D1 U64 ( .A1(i_ack), .A2(o_v), .ZN(n17) );
  TIEL U65 ( .ZN(\*Logic0* ) );
endmodule


module dor_X_W2_Y_W2_X3_Y2 ( n_x, n_y, n_v, w_x, w_y, w_v, i_x, i_y, i_v, e_v, 
        s_v, o_v, n2s, w2s, w2e, i_ack );
  input [1:0] n_x;
  input [1:0] n_y;
  input [1:0] w_x;
  input [1:0] w_y;
  input [1:0] i_x;
  input [1:0] i_y;
  input n_v, w_v, i_v;
  output e_v, s_v, o_v, n2s, w2s, w2e, i_ack;
  wire   i_v, n6, n7, n8, n9, n10, n11, n12, n13, n1, n2, n5, n14, n15;
  assign i_ack = i_v;

  AN2XD1 U15 ( .A1(i_x[1]), .A2(i_x[0]), .Z(n10) );
  IND4D0 U3 ( .A1(n_y[0]), .B1(n_x[0]), .B2(n_y[1]), .B3(n_x[1]), .ZN(n9) );
  INVD1 U4 ( .I(n1), .ZN(w2s) );
  ND2D1 U5 ( .A1(n10), .A2(n11), .ZN(n8) );
  OR2D1 U6 ( .A1(n14), .A2(n13), .Z(n1) );
  OAI211D1 U7 ( .A1(n10), .A2(n5), .B(n6), .C(n2), .ZN(e_v) );
  INVD1 U8 ( .I(n2s), .ZN(n2) );
  OAI21D1 U9 ( .A1(n14), .A2(n2), .B(n6), .ZN(w2e) );
  IND3D1 U10 ( .A1(i_y[0]), .B1(n10), .B2(i_y[1]), .ZN(n11) );
  OAI222D0 U11 ( .A1(n7), .A2(n1), .B1(n5), .B2(n8), .C1(n15), .C2(n2), .ZN(
        s_v) );
  INR2D1 U12 ( .A1(w_y[1]), .B1(w_y[0]), .ZN(n7) );
  INVD1 U13 ( .I(n9), .ZN(n15) );
  OAI222D0 U14 ( .A1(n1), .A2(n12), .B1(n5), .B2(n11), .C1(n2), .C2(n9), .ZN(
        o_v) );
  IND2D1 U16 ( .A1(w_y[0]), .B1(w_y[1]), .ZN(n12) );
  ND2D1 U17 ( .A1(w_x[1]), .A2(w_x[0]), .ZN(n13) );
  INVD1 U18 ( .I(w_v), .ZN(n14) );
  ND2D1 U19 ( .A1(w_v), .A2(n13), .ZN(n6) );
  low_swing_rx U20 ( .i(n_v), .o(n2s) );
  INVD1 U21 ( .I(i_v), .ZN(n5) );
endmodule


module torus_switch_X_W2_Y_W2_D_W32_X3_Y2 ( clk, rst, n_in_v, n_in_x, n_in_y, 
        n_in_data, w_in_v, w_in_x, w_in_y, w_in_data, i_v, i_x, i_y, i_data, 
        i_ack, o_v, s_out_v, s_out_x, s_out_y, s_out_data, e_out_v, e_out_x, 
        e_out_y, e_out_data, done );
  input [1:0] n_in_x;
  input [1:0] n_in_y;
  input [31:0] n_in_data;
  input [1:0] w_in_x;
  input [1:0] w_in_y;
  input [31:0] w_in_data;
  input [1:0] i_x;
  input [1:0] i_y;
  input [31:0] i_data;
  output [1:0] s_out_x;
  output [1:0] s_out_y;
  output [31:0] s_out_data;
  output [1:0] e_out_x;
  output [1:0] e_out_y;
  output [31:0] e_out_data;
  input clk, rst, n_in_v, w_in_v, i_v;
  output i_ack, o_v, s_out_v, e_out_v, done;
  wire   o_v_c, n2s, w2s, w2e, N77, N78, N79, N80, N81, N82, N83, N84, N85,
         N86, N87, N88, N89, N90, N91, N92, N93, N94, N95, N96, N97, N98, N99,
         N100, N101, N102, N103, N104, N105, N106, N107, N108, N109, N110,
         N111, N112, N113, N150, N151, net2640, n3, n4, n5, n1, n2, n6, n7, n8,
         n9, n10, n11, n12, n13, n14, n15, n16, n17, n18, n19, n20, n21, n22,
         n23;
  wire   [36:0] n;
  wire   [36:0] w;
  tri   [36:0] e;
  tri   [36:0] s;

  torus_xbar_1b \genblk1[0].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[0]), .p2e(
        net2640), .p2s(net2640), .pi(i_data[0]), .w2e(w2e), .w2s(w2s), .wi(
        w[0]), .eo(e[0]), .so(s[0]) );
  torus_xbar_1b \genblk1[1].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[1]), .p2e(
        net2640), .p2s(net2640), .pi(i_data[1]), .w2e(w2e), .w2s(w2s), .wi(
        w[1]), .eo(e[1]), .so(s[1]) );
  torus_xbar_1b \genblk1[2].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[2]), .p2e(
        net2640), .p2s(net2640), .pi(i_data[2]), .w2e(w2e), .w2s(w2s), .wi(
        w[2]), .eo(e[2]), .so(s[2]) );
  torus_xbar_1b \genblk1[3].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[3]), .p2e(
        net2640), .p2s(net2640), .pi(i_data[3]), .w2e(w2e), .w2s(w2s), .wi(
        w[3]), .eo(e[3]), .so(s[3]) );
  torus_xbar_1b \genblk1[4].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[4]), .p2e(
        net2640), .p2s(net2640), .pi(i_data[4]), .w2e(w2e), .w2s(w2s), .wi(
        w[4]), .eo(e[4]), .so(s[4]) );
  torus_xbar_1b \genblk1[5].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[5]), .p2e(
        net2640), .p2s(net2640), .pi(i_data[5]), .w2e(w2e), .w2s(w2s), .wi(
        w[5]), .eo(e[5]), .so(s[5]) );
  torus_xbar_1b \genblk1[6].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[6]), .p2e(
        net2640), .p2s(net2640), .pi(i_data[6]), .w2e(w2e), .w2s(w2s), .wi(
        w[6]), .eo(e[6]), .so(s[6]) );
  torus_xbar_1b \genblk1[7].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[7]), .p2e(
        net2640), .p2s(net2640), .pi(i_data[7]), .w2e(w2e), .w2s(w2s), .wi(
        w[7]), .eo(e[7]), .so(s[7]) );
  torus_xbar_1b \genblk1[8].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[8]), .p2e(
        net2640), .p2s(net2640), .pi(i_data[8]), .w2e(w2e), .w2s(w2s), .wi(
        w[8]), .eo(e[8]), .so(s[8]) );
  torus_xbar_1b \genblk1[9].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[9]), .p2e(
        net2640), .p2s(net2640), .pi(i_data[9]), .w2e(w2e), .w2s(w2s), .wi(
        w[9]), .eo(e[9]), .so(s[9]) );
  torus_xbar_1b \genblk1[10].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[10]), .p2e(
        net2640), .p2s(net2640), .pi(i_data[10]), .w2e(w2e), .w2s(w2s), .wi(
        w[10]), .eo(e[10]), .so(s[10]) );
  torus_xbar_1b \genblk1[11].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[11]), .p2e(
        net2640), .p2s(net2640), .pi(i_data[11]), .w2e(w2e), .w2s(w2s), .wi(
        w[11]), .eo(e[11]), .so(s[11]) );
  torus_xbar_1b \genblk1[12].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[12]), .p2e(
        net2640), .p2s(net2640), .pi(i_data[12]), .w2e(w2e), .w2s(w2s), .wi(
        w[12]), .eo(e[12]), .so(s[12]) );
  torus_xbar_1b \genblk1[13].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[13]), .p2e(
        net2640), .p2s(net2640), .pi(i_data[13]), .w2e(w2e), .w2s(w2s), .wi(
        w[13]), .eo(e[13]), .so(s[13]) );
  torus_xbar_1b \genblk1[14].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[14]), .p2e(
        net2640), .p2s(net2640), .pi(i_data[14]), .w2e(w2e), .w2s(w2s), .wi(
        w[14]), .eo(e[14]), .so(s[14]) );
  torus_xbar_1b \genblk1[15].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[15]), .p2e(
        net2640), .p2s(net2640), .pi(i_data[15]), .w2e(w2e), .w2s(w2s), .wi(
        w[15]), .eo(e[15]), .so(s[15]) );
  torus_xbar_1b \genblk1[16].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[16]), .p2e(
        net2640), .p2s(net2640), .pi(i_data[16]), .w2e(w2e), .w2s(w2s), .wi(
        w[16]), .eo(e[16]), .so(s[16]) );
  torus_xbar_1b \genblk1[17].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[17]), .p2e(
        net2640), .p2s(net2640), .pi(i_data[17]), .w2e(w2e), .w2s(w2s), .wi(
        w[17]), .eo(e[17]), .so(s[17]) );
  torus_xbar_1b \genblk1[18].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[18]), .p2e(
        net2640), .p2s(net2640), .pi(i_data[18]), .w2e(w2e), .w2s(w2s), .wi(
        w[18]), .eo(e[18]), .so(s[18]) );
  torus_xbar_1b \genblk1[19].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[19]), .p2e(
        net2640), .p2s(net2640), .pi(i_data[19]), .w2e(w2e), .w2s(w2s), .wi(
        w[19]), .eo(e[19]), .so(s[19]) );
  torus_xbar_1b \genblk1[20].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[20]), .p2e(
        net2640), .p2s(net2640), .pi(i_data[20]), .w2e(w2e), .w2s(w2s), .wi(
        w[20]), .eo(e[20]), .so(s[20]) );
  torus_xbar_1b \genblk1[21].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[21]), .p2e(
        net2640), .p2s(net2640), .pi(i_data[21]), .w2e(w2e), .w2s(w2s), .wi(
        w[21]), .eo(e[21]), .so(s[21]) );
  torus_xbar_1b \genblk1[22].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[22]), .p2e(
        net2640), .p2s(net2640), .pi(i_data[22]), .w2e(w2e), .w2s(w2s), .wi(
        w[22]), .eo(e[22]), .so(s[22]) );
  torus_xbar_1b \genblk1[23].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[23]), .p2e(
        net2640), .p2s(net2640), .pi(i_data[23]), .w2e(w2e), .w2s(w2s), .wi(
        w[23]), .eo(e[23]), .so(s[23]) );
  torus_xbar_1b \genblk1[24].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[24]), .p2e(
        net2640), .p2s(net2640), .pi(i_data[24]), .w2e(w2e), .w2s(w2s), .wi(
        w[24]), .eo(e[24]), .so(s[24]) );
  torus_xbar_1b \genblk1[25].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[25]), .p2e(
        net2640), .p2s(net2640), .pi(i_data[25]), .w2e(w2e), .w2s(w2s), .wi(
        w[25]), .eo(e[25]), .so(s[25]) );
  torus_xbar_1b \genblk1[26].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[26]), .p2e(
        net2640), .p2s(net2640), .pi(i_data[26]), .w2e(w2e), .w2s(w2s), .wi(
        w[26]), .eo(e[26]), .so(s[26]) );
  torus_xbar_1b \genblk1[27].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[27]), .p2e(
        net2640), .p2s(net2640), .pi(i_data[27]), .w2e(w2e), .w2s(w2s), .wi(
        w[27]), .eo(e[27]), .so(s[27]) );
  torus_xbar_1b \genblk1[28].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[28]), .p2e(
        net2640), .p2s(net2640), .pi(i_data[28]), .w2e(w2e), .w2s(w2s), .wi(
        w[28]), .eo(e[28]), .so(s[28]) );
  torus_xbar_1b \genblk1[29].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[29]), .p2e(
        net2640), .p2s(net2640), .pi(i_data[29]), .w2e(w2e), .w2s(w2s), .wi(
        w[29]), .eo(e[29]), .so(s[29]) );
  torus_xbar_1b \genblk1[30].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[30]), .p2e(
        net2640), .p2s(net2640), .pi(i_data[30]), .w2e(w2e), .w2s(w2s), .wi(
        w[30]), .eo(e[30]), .so(s[30]) );
  torus_xbar_1b \genblk1[31].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[31]), .p2e(
        net2640), .p2s(net2640), .pi(i_data[31]), .w2e(w2e), .w2s(w2s), .wi(
        w[31]), .eo(e[31]), .so(s[31]) );
  torus_xbar_1b \genblk1[32].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[32]), .p2e(
        net2640), .p2s(net2640), .pi(i_y[0]), .w2e(w2e), .w2s(w2s), .wi(w[32]), 
        .eo(e[32]), .so(s[32]) );
  torus_xbar_1b \genblk1[33].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[33]), .p2e(
        net2640), .p2s(net2640), .pi(i_y[1]), .w2e(w2e), .w2s(w2s), .wi(w[33]), 
        .eo(e[33]), .so(s[33]) );
  torus_xbar_1b \genblk1[34].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[34]), .p2e(
        net2640), .p2s(net2640), .pi(i_x[0]), .w2e(w2e), .w2s(w2s), .wi(w[34]), 
        .eo(e[34]), .so(s[34]) );
  torus_xbar_1b \genblk1[35].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[35]), .p2e(
        net2640), .p2s(net2640), .pi(i_x[1]), .w2e(w2e), .w2s(w2s), .wi(w[35]), 
        .eo(e[35]), .so(s[35]) );
  OR3D1 U4 ( .A1(n_in_v), .A2(n[36]), .A3(i_v), .Z(n4) );
  dor_X_W2_Y_W2_X3_Y2 u_dor ( .n_x(n[35:34]), .n_y(n[33:32]), .n_v(n[36]), 
        .w_x(w[35:34]), .w_y(w[33:32]), .w_v(w[36]), .i_x(i_x), .i_y(i_y), 
        .i_v(i_v), .e_v(e[36]), .s_v(s[36]), .o_v(o_v_c), .n2s(n2s), .w2s(w2s), 
        .w2e(w2e), .i_ack(i_ack) );
  DFQD1 o_v_reg ( .D(N151), .CP(clk), .Q(o_v) );
  DFQD1 \s_out_data_reg[6]  ( .D(N83), .CP(clk), .Q(s_out_data[6]) );
  DFQD1 \s_out_data_reg[31]  ( .D(N108), .CP(clk), .Q(s_out_data[31]) );
  DFQD1 \s_out_data_reg[30]  ( .D(N107), .CP(clk), .Q(s_out_data[30]) );
  DFQD1 \s_out_data_reg[29]  ( .D(N106), .CP(clk), .Q(s_out_data[29]) );
  DFQD1 \s_out_data_reg[28]  ( .D(N105), .CP(clk), .Q(s_out_data[28]) );
  DFQD1 \s_out_data_reg[27]  ( .D(N104), .CP(clk), .Q(s_out_data[27]) );
  DFQD1 \s_out_data_reg[26]  ( .D(N103), .CP(clk), .Q(s_out_data[26]) );
  DFQD1 \s_out_data_reg[25]  ( .D(N102), .CP(clk), .Q(s_out_data[25]) );
  DFQD1 \s_out_data_reg[24]  ( .D(N101), .CP(clk), .Q(s_out_data[24]) );
  DFQD1 \s_out_data_reg[23]  ( .D(N100), .CP(clk), .Q(s_out_data[23]) );
  DFQD1 \s_out_data_reg[22]  ( .D(N99), .CP(clk), .Q(s_out_data[22]) );
  DFQD1 \s_out_data_reg[21]  ( .D(N98), .CP(clk), .Q(s_out_data[21]) );
  DFQD1 \s_out_data_reg[20]  ( .D(N97), .CP(clk), .Q(s_out_data[20]) );
  DFQD1 \s_out_data_reg[19]  ( .D(N96), .CP(clk), .Q(s_out_data[19]) );
  DFQD1 \s_out_data_reg[18]  ( .D(N95), .CP(clk), .Q(s_out_data[18]) );
  DFQD1 \s_out_data_reg[17]  ( .D(N94), .CP(clk), .Q(s_out_data[17]) );
  DFQD1 \s_out_data_reg[16]  ( .D(N93), .CP(clk), .Q(s_out_data[16]) );
  DFQD1 \s_out_data_reg[15]  ( .D(N92), .CP(clk), .Q(s_out_data[15]) );
  DFQD1 \s_out_data_reg[14]  ( .D(N91), .CP(clk), .Q(s_out_data[14]) );
  DFQD1 \s_out_data_reg[13]  ( .D(N90), .CP(clk), .Q(s_out_data[13]) );
  DFQD1 \s_out_data_reg[12]  ( .D(N89), .CP(clk), .Q(s_out_data[12]) );
  DFQD1 \s_out_data_reg[11]  ( .D(N88), .CP(clk), .Q(s_out_data[11]) );
  DFQD1 \s_out_data_reg[10]  ( .D(N87), .CP(clk), .Q(s_out_data[10]) );
  DFQD1 \s_out_data_reg[9]  ( .D(N86), .CP(clk), .Q(s_out_data[9]) );
  DFQD1 \s_out_data_reg[8]  ( .D(N85), .CP(clk), .Q(s_out_data[8]) );
  DFQD1 \s_out_data_reg[7]  ( .D(N84), .CP(clk), .Q(s_out_data[7]) );
  DFQD1 \s_out_data_reg[5]  ( .D(N82), .CP(clk), .Q(s_out_data[5]) );
  DFQD1 \s_out_data_reg[4]  ( .D(N81), .CP(clk), .Q(s_out_data[4]) );
  DFQD1 \s_out_data_reg[3]  ( .D(N80), .CP(clk), .Q(s_out_data[3]) );
  DFQD1 \s_out_data_reg[2]  ( .D(N79), .CP(clk), .Q(s_out_data[2]) );
  DFQD1 \s_out_data_reg[1]  ( .D(N78), .CP(clk), .Q(s_out_data[1]) );
  DFQD1 \s_out_x_reg[0]  ( .D(N111), .CP(clk), .Q(s_out_x[0]) );
  DFQD1 \s_out_y_reg[1]  ( .D(N110), .CP(clk), .Q(s_out_y[1]) );
  DFQD1 \s_out_x_reg[1]  ( .D(N112), .CP(clk), .Q(s_out_x[1]) );
  DFQD1 \s_out_data_reg[0]  ( .D(N77), .CP(clk), .Q(s_out_data[0]) );
  DFQD1 \s_out_y_reg[0]  ( .D(N109), .CP(clk), .Q(s_out_y[0]) );
  DFQD1 s_out_v_reg ( .D(N113), .CP(clk), .Q(s_out_v) );
  DFQD1 e_out_v_reg ( .D(N150), .CP(clk), .Q(e_out_v) );
  DFKCNQD1 \e_out_y_reg[1]  ( .CN(n1), .D(e[33]), .CP(clk), .Q(e_out_y[1]) );
  DFKCNQD1 \e_out_y_reg[0]  ( .CN(n1), .D(e[32]), .CP(clk), .Q(e_out_y[0]) );
  DFKCNQD1 \e_out_x_reg[0]  ( .CN(n1), .D(e[34]), .CP(clk), .Q(e_out_x[0]) );
  DFKCNQD1 \e_out_x_reg[1]  ( .CN(n1), .D(e[35]), .CP(clk), .Q(e_out_x[1]) );
  DFKCNQD1 \e_out_data_reg[31]  ( .CN(n1), .D(e[31]), .CP(clk), .Q(
        e_out_data[31]) );
  DFKCNQD1 \e_out_data_reg[30]  ( .CN(n1), .D(e[30]), .CP(clk), .Q(
        e_out_data[30]) );
  DFKCNQD1 \e_out_data_reg[29]  ( .CN(n1), .D(e[29]), .CP(clk), .Q(
        e_out_data[29]) );
  DFKCNQD1 \e_out_data_reg[28]  ( .CN(n1), .D(e[28]), .CP(clk), .Q(
        e_out_data[28]) );
  DFKCNQD1 \e_out_data_reg[27]  ( .CN(n1), .D(e[27]), .CP(clk), .Q(
        e_out_data[27]) );
  DFKCNQD1 \e_out_data_reg[26]  ( .CN(n1), .D(e[26]), .CP(clk), .Q(
        e_out_data[26]) );
  DFKCNQD1 \e_out_data_reg[25]  ( .CN(n1), .D(e[25]), .CP(clk), .Q(
        e_out_data[25]) );
  DFKCNQD1 \e_out_data_reg[24]  ( .CN(n1), .D(e[24]), .CP(clk), .Q(
        e_out_data[24]) );
  DFKCNQD1 \e_out_data_reg[23]  ( .CN(n1), .D(e[23]), .CP(clk), .Q(
        e_out_data[23]) );
  DFKCNQD1 \e_out_data_reg[22]  ( .CN(n1), .D(e[22]), .CP(clk), .Q(
        e_out_data[22]) );
  DFKCNQD1 \e_out_data_reg[21]  ( .CN(n1), .D(e[21]), .CP(clk), .Q(
        e_out_data[21]) );
  DFKCNQD1 \e_out_data_reg[20]  ( .CN(n1), .D(e[20]), .CP(clk), .Q(
        e_out_data[20]) );
  DFKCNQD1 \e_out_data_reg[19]  ( .CN(n1), .D(e[19]), .CP(clk), .Q(
        e_out_data[19]) );
  DFKCNQD1 \e_out_data_reg[18]  ( .CN(n1), .D(e[18]), .CP(clk), .Q(
        e_out_data[18]) );
  DFKCNQD1 \e_out_data_reg[17]  ( .CN(n1), .D(e[17]), .CP(clk), .Q(
        e_out_data[17]) );
  DFKCNQD1 \e_out_data_reg[16]  ( .CN(n1), .D(e[16]), .CP(clk), .Q(
        e_out_data[16]) );
  DFKCNQD1 \e_out_data_reg[15]  ( .CN(n1), .D(e[15]), .CP(clk), .Q(
        e_out_data[15]) );
  DFKCNQD1 \e_out_data_reg[14]  ( .CN(n1), .D(e[14]), .CP(clk), .Q(
        e_out_data[14]) );
  DFKCNQD1 \e_out_data_reg[13]  ( .CN(n1), .D(e[13]), .CP(clk), .Q(
        e_out_data[13]) );
  DFKCNQD1 \e_out_data_reg[12]  ( .CN(n1), .D(e[12]), .CP(clk), .Q(
        e_out_data[12]) );
  DFKCNQD1 \e_out_data_reg[11]  ( .CN(n1), .D(e[11]), .CP(clk), .Q(
        e_out_data[11]) );
  DFKCNQD1 \e_out_data_reg[10]  ( .CN(n1), .D(e[10]), .CP(clk), .Q(
        e_out_data[10]) );
  DFKCNQD1 \e_out_data_reg[9]  ( .CN(n1), .D(e[9]), .CP(clk), .Q(e_out_data[9]) );
  DFKCNQD1 \e_out_data_reg[8]  ( .CN(n1), .D(e[8]), .CP(clk), .Q(e_out_data[8]) );
  DFKCNQD1 \e_out_data_reg[7]  ( .CN(n1), .D(e[7]), .CP(clk), .Q(e_out_data[7]) );
  DFKCNQD1 \e_out_data_reg[6]  ( .CN(n1), .D(e[6]), .CP(clk), .Q(e_out_data[6]) );
  DFKCNQD1 \e_out_data_reg[5]  ( .CN(n1), .D(e[5]), .CP(clk), .Q(e_out_data[5]) );
  DFKCNQD1 \e_out_data_reg[4]  ( .CN(n1), .D(e[4]), .CP(clk), .Q(e_out_data[4]) );
  DFKCNQD1 \e_out_data_reg[3]  ( .CN(n1), .D(e[3]), .CP(clk), .Q(e_out_data[3]) );
  DFKCNQD1 \e_out_data_reg[2]  ( .CN(n1), .D(e[2]), .CP(clk), .Q(e_out_data[2]) );
  DFKCNQD1 \e_out_data_reg[1]  ( .CN(n1), .D(e[1]), .CP(clk), .Q(e_out_data[1]) );
  DFKCNQD1 \e_out_data_reg[0]  ( .CN(n1), .D(e[0]), .CP(clk), .Q(e_out_data[0]) );
  DFKCNQD1 \w_reg[19]  ( .CN(n1), .D(w_in_data[19]), .CP(clk), .Q(w[19]) );
  DFKCNQD1 \w_reg[18]  ( .CN(n1), .D(w_in_data[18]), .CP(clk), .Q(w[18]) );
  DFKCNQD1 \w_reg[17]  ( .CN(n1), .D(w_in_data[17]), .CP(clk), .Q(w[17]) );
  DFKCNQD1 \w_reg[16]  ( .CN(n1), .D(w_in_data[16]), .CP(clk), .Q(w[16]) );
  DFKCNQD1 \w_reg[15]  ( .CN(n1), .D(w_in_data[15]), .CP(clk), .Q(w[15]) );
  DFKCNQD1 \w_reg[14]  ( .CN(n1), .D(w_in_data[14]), .CP(clk), .Q(w[14]) );
  DFKCNQD1 \w_reg[13]  ( .CN(n1), .D(w_in_data[13]), .CP(clk), .Q(w[13]) );
  DFKCNQD1 \w_reg[12]  ( .CN(n1), .D(w_in_data[12]), .CP(clk), .Q(w[12]) );
  DFKCNQD1 \w_reg[11]  ( .CN(n1), .D(w_in_data[11]), .CP(clk), .Q(w[11]) );
  DFKCNQD1 \w_reg[10]  ( .CN(n1), .D(w_in_data[10]), .CP(clk), .Q(w[10]) );
  DFKCNQD1 \w_reg[9]  ( .CN(n1), .D(w_in_data[9]), .CP(clk), .Q(w[9]) );
  DFKCNQD1 \w_reg[35]  ( .CN(n1), .D(w_in_x[1]), .CP(clk), .Q(w[35]) );
  DFKCNQD1 \w_reg[34]  ( .CN(n1), .D(w_in_x[0]), .CP(clk), .Q(w[34]) );
  DFKCNQD1 \w_reg[33]  ( .CN(n1), .D(w_in_y[1]), .CP(clk), .Q(w[33]) );
  DFKCNQD1 \w_reg[32]  ( .CN(n1), .D(w_in_y[0]), .CP(clk), .Q(w[32]) );
  DFKCNQD1 \w_reg[31]  ( .CN(n1), .D(w_in_data[31]), .CP(clk), .Q(w[31]) );
  DFKCNQD1 \w_reg[30]  ( .CN(n1), .D(w_in_data[30]), .CP(clk), .Q(w[30]) );
  DFKCNQD1 \w_reg[29]  ( .CN(n1), .D(w_in_data[29]), .CP(clk), .Q(w[29]) );
  DFKCNQD1 \w_reg[28]  ( .CN(n1), .D(w_in_data[28]), .CP(clk), .Q(w[28]) );
  DFKCNQD1 \w_reg[27]  ( .CN(n1), .D(w_in_data[27]), .CP(clk), .Q(w[27]) );
  DFKCNQD1 \w_reg[26]  ( .CN(n1), .D(w_in_data[26]), .CP(clk), .Q(w[26]) );
  DFKCNQD1 \w_reg[25]  ( .CN(n1), .D(w_in_data[25]), .CP(clk), .Q(w[25]) );
  DFKCNQD1 \w_reg[24]  ( .CN(n1), .D(w_in_data[24]), .CP(clk), .Q(w[24]) );
  DFKCNQD1 \w_reg[23]  ( .CN(n1), .D(w_in_data[23]), .CP(clk), .Q(w[23]) );
  DFKCNQD1 \w_reg[22]  ( .CN(n1), .D(w_in_data[22]), .CP(clk), .Q(w[22]) );
  DFKCNQD1 \w_reg[21]  ( .CN(n1), .D(w_in_data[21]), .CP(clk), .Q(w[21]) );
  DFKCNQD1 \w_reg[20]  ( .CN(n1), .D(w_in_data[20]), .CP(clk), .Q(w[20]) );
  DFKCNQD1 \w_reg[8]  ( .CN(n1), .D(w_in_data[8]), .CP(clk), .Q(w[8]) );
  DFKCNQD1 \w_reg[7]  ( .CN(n1), .D(w_in_data[7]), .CP(clk), .Q(w[7]) );
  DFKCNQD1 \w_reg[6]  ( .CN(n1), .D(w_in_data[6]), .CP(clk), .Q(w[6]) );
  DFKCNQD1 \w_reg[5]  ( .CN(n1), .D(w_in_data[5]), .CP(clk), .Q(w[5]) );
  DFKCNQD1 \w_reg[4]  ( .CN(n1), .D(w_in_data[4]), .CP(clk), .Q(w[4]) );
  DFKCNQD1 \w_reg[3]  ( .CN(n1), .D(w_in_data[3]), .CP(clk), .Q(w[3]) );
  DFKCNQD1 \w_reg[2]  ( .CN(n1), .D(w_in_data[2]), .CP(clk), .Q(w[2]) );
  DFKCNQD1 \w_reg[1]  ( .CN(n1), .D(w_in_data[1]), .CP(clk), .Q(w[1]) );
  DFKCNQD1 \w_reg[0]  ( .CN(n1), .D(w_in_data[0]), .CP(clk), .Q(w[0]) );
  DFKCNQD1 \n_reg[6]  ( .CN(n1), .D(n_in_data[6]), .CP(clk), .Q(n[6]) );
  DFKCNQD1 \n_reg[10]  ( .CN(n1), .D(n_in_data[10]), .CP(clk), .Q(n[10]) );
  DFKCNQD1 \n_reg[9]  ( .CN(n1), .D(n_in_data[9]), .CP(clk), .Q(n[9]) );
  DFKCNQD1 \n_reg[7]  ( .CN(n1), .D(n_in_data[7]), .CP(clk), .Q(n[7]) );
  DFKCNQD1 \n_reg[12]  ( .CN(n1), .D(n_in_data[12]), .CP(clk), .Q(n[12]) );
  DFKCNQD1 \n_reg[11]  ( .CN(n1), .D(n_in_data[11]), .CP(clk), .Q(n[11]) );
  DFKCNQD1 \n_reg[8]  ( .CN(n1), .D(n_in_data[8]), .CP(clk), .Q(n[8]) );
  DFKCNQD1 \n_reg[30]  ( .CN(n1), .D(n_in_data[30]), .CP(clk), .Q(n[30]) );
  DFKCNQD1 \n_reg[29]  ( .CN(n1), .D(n_in_data[29]), .CP(clk), .Q(n[29]) );
  DFKCNQD1 \n_reg[28]  ( .CN(n1), .D(n_in_data[28]), .CP(clk), .Q(n[28]) );
  DFKCNQD1 \n_reg[27]  ( .CN(n1), .D(n_in_data[27]), .CP(clk), .Q(n[27]) );
  DFKCNQD1 \n_reg[26]  ( .CN(n1), .D(n_in_data[26]), .CP(clk), .Q(n[26]) );
  DFKCNQD1 \n_reg[25]  ( .CN(n1), .D(n_in_data[25]), .CP(clk), .Q(n[25]) );
  DFKCNQD1 \n_reg[24]  ( .CN(n1), .D(n_in_data[24]), .CP(clk), .Q(n[24]) );
  DFKCNQD1 \n_reg[1]  ( .CN(n1), .D(n_in_data[1]), .CP(clk), .Q(n[1]) );
  DFKCNQD1 \n_reg[3]  ( .CN(n1), .D(n_in_data[3]), .CP(clk), .Q(n[3]) );
  DFKCNQD1 \n_reg[31]  ( .CN(n1), .D(n_in_data[31]), .CP(clk), .Q(n[31]) );
  DFKCNQD1 \n_reg[23]  ( .CN(n1), .D(n_in_data[23]), .CP(clk), .Q(n[23]) );
  DFKCNQD1 \n_reg[22]  ( .CN(n1), .D(n_in_data[22]), .CP(clk), .Q(n[22]) );
  DFKCNQD1 \n_reg[21]  ( .CN(n1), .D(n_in_data[21]), .CP(clk), .Q(n[21]) );
  DFKCNQD1 \n_reg[20]  ( .CN(n1), .D(n_in_data[20]), .CP(clk), .Q(n[20]) );
  DFKCNQD1 \n_reg[19]  ( .CN(n1), .D(n_in_data[19]), .CP(clk), .Q(n[19]) );
  DFKCNQD1 \n_reg[18]  ( .CN(n1), .D(n_in_data[18]), .CP(clk), .Q(n[18]) );
  DFKCNQD1 \n_reg[17]  ( .CN(n1), .D(n_in_data[17]), .CP(clk), .Q(n[17]) );
  DFKCNQD1 \n_reg[16]  ( .CN(n1), .D(n_in_data[16]), .CP(clk), .Q(n[16]) );
  DFKCNQD1 \n_reg[15]  ( .CN(n1), .D(n_in_data[15]), .CP(clk), .Q(n[15]) );
  DFKCNQD1 \n_reg[14]  ( .CN(n1), .D(n_in_data[14]), .CP(clk), .Q(n[14]) );
  DFKCNQD1 \n_reg[13]  ( .CN(n1), .D(n_in_data[13]), .CP(clk), .Q(n[13]) );
  DFKCNQD1 \n_reg[5]  ( .CN(n1), .D(n_in_data[5]), .CP(clk), .Q(n[5]) );
  DFKCNQD1 \n_reg[4]  ( .CN(n1), .D(n_in_data[4]), .CP(clk), .Q(n[4]) );
  DFKCNQD1 \n_reg[2]  ( .CN(n1), .D(n_in_data[2]), .CP(clk), .Q(n[2]) );
  DFKCNQD1 \n_reg[36]  ( .CN(n1), .D(n_in_v), .CP(clk), .Q(n[36]) );
  DFKCNQD1 \w_reg[36]  ( .CN(n1), .D(w_in_v), .CP(clk), .Q(w[36]) );
  DFKCNQD1 \n_reg[0]  ( .CN(n1), .D(n_in_data[0]), .CP(clk), .Q(n[0]) );
  DFKCNQD2 \n_reg[35]  ( .CN(n1), .D(n_in_x[1]), .CP(clk), .Q(n[35]) );
  DFKCNQD2 \n_reg[32]  ( .CN(n1), .D(n_in_y[0]), .CP(clk), .Q(n[32]) );
  DFKCNQD2 \n_reg[33]  ( .CN(n1), .D(n_in_y[1]), .CP(clk), .Q(n[33]) );
  DFKCNQD2 \n_reg[34]  ( .CN(n1), .D(n_in_x[0]), .CP(clk), .Q(n[34]) );
  INVD2 U3 ( .I(rst), .ZN(n1) );
  INR2D1 U5 ( .A1(e[36]), .B1(n17), .ZN(N150) );
  low_swing_rx U6 ( .i(n6), .o(n16) );
  low_swing_rx U7 ( .i(n9), .o(n20) );
  low_swing_rx U8 ( .i(n7), .o(n17) );
  low_swing_rx U9 ( .i(n9), .o(n19) );
  low_swing_rx U10 ( .i(n8), .o(n18) );
  NR2D1 U11 ( .A1(n21), .A2(n22), .ZN(N113) );
  NR2D1 U12 ( .A1(n21), .A2(n23), .ZN(N151) );
  NR4D0 U13 ( .A1(n3), .A2(n4), .A3(e_out_v), .A4(e[36]), .ZN(done) );
  low_swing_rx U14 ( .i(n2), .o(n15) );
  low_swing_rx U15 ( .i(n2), .o(n14) );
  low_swing_rx U16 ( .i(n12), .o(n6) );
  low_swing_rx U17 ( .i(n12), .o(n7) );
  low_swing_rx U18 ( .i(n11), .o(n9) );
  low_swing_rx U19 ( .i(n11), .o(n8) );
  low_swing_rx U20 ( .i(n10), .o(n21) );
  low_swing_rx U21 ( .i(n11), .o(n10) );
  INVD1 U22 ( .I(s[36]), .ZN(n22) );
  INVD1 U23 ( .I(o_v_c), .ZN(n23) );
  INR2D0 U24 ( .A1(s[0]), .B1(n18), .ZN(N77) );
  INR2D0 U25 ( .A1(s[1]), .B1(n14), .ZN(N78) );
  INR2D0 U26 ( .A1(s[2]), .B1(n21), .ZN(N79) );
  INR2D0 U27 ( .A1(s[3]), .B1(n21), .ZN(N80) );
  INR2D0 U28 ( .A1(s[4]), .B1(n20), .ZN(N81) );
  INR2D0 U29 ( .A1(s[5]), .B1(n20), .ZN(N82) );
  INR2D0 U30 ( .A1(s[6]), .B1(n20), .ZN(N83) );
  INR2D0 U31 ( .A1(s[7]), .B1(n20), .ZN(N84) );
  INR2D0 U32 ( .A1(s[8]), .B1(n20), .ZN(N85) );
  INR2D0 U33 ( .A1(s[9]), .B1(n20), .ZN(N86) );
  INR2D0 U34 ( .A1(s[10]), .B1(n20), .ZN(N87) );
  INR2D0 U35 ( .A1(s[11]), .B1(n20), .ZN(N88) );
  INR2D0 U36 ( .A1(s[12]), .B1(n20), .ZN(N89) );
  INR2D0 U37 ( .A1(s[13]), .B1(n20), .ZN(N90) );
  INR2D0 U38 ( .A1(s[14]), .B1(n20), .ZN(N91) );
  INR2D0 U39 ( .A1(s[15]), .B1(n19), .ZN(N92) );
  INR2D0 U40 ( .A1(s[16]), .B1(n19), .ZN(N93) );
  INR2D0 U41 ( .A1(s[17]), .B1(n19), .ZN(N94) );
  INR2D0 U42 ( .A1(s[18]), .B1(n19), .ZN(N95) );
  INR2D0 U43 ( .A1(s[19]), .B1(n19), .ZN(N96) );
  INR2D0 U44 ( .A1(s[20]), .B1(n19), .ZN(N97) );
  INR2D0 U45 ( .A1(s[21]), .B1(n19), .ZN(N98) );
  INR2D0 U46 ( .A1(s[22]), .B1(n18), .ZN(N99) );
  INR2D0 U47 ( .A1(s[23]), .B1(n17), .ZN(N100) );
  INR2D0 U48 ( .A1(s[24]), .B1(n14), .ZN(N101) );
  INR2D0 U49 ( .A1(s[25]), .B1(n16), .ZN(N102) );
  INR2D0 U50 ( .A1(s[26]), .B1(n14), .ZN(N103) );
  INR2D0 U51 ( .A1(s[27]), .B1(n15), .ZN(N104) );
  INR2D0 U52 ( .A1(s[28]), .B1(n16), .ZN(N105) );
  INR2D0 U53 ( .A1(s[29]), .B1(n15), .ZN(N106) );
  INR2D0 U54 ( .A1(s[30]), .B1(n16), .ZN(N107) );
  INR2D0 U55 ( .A1(s[31]), .B1(n15), .ZN(N108) );
  INR2D0 U56 ( .A1(s[32]), .B1(n15), .ZN(N109) );
  INR2D0 U57 ( .A1(s[34]), .B1(n15), .ZN(N111) );
  INR2D0 U58 ( .A1(s[35]), .B1(n15), .ZN(N112) );
  INR2D0 U59 ( .A1(s[33]), .B1(n15), .ZN(N110) );
  IND4D1 U60 ( .A1(o_v), .B1(n22), .B2(n23), .B3(n5), .ZN(n3) );
  NR3D0 U61 ( .A1(s_out_v), .A2(w_in_v), .A3(w[36]), .ZN(n5) );
  low_swing_rx U62 ( .i(n13), .o(n2) );
  low_swing_rx U63 ( .i(rst), .o(n13) );
  low_swing_rx U64 ( .i(rst), .o(n12) );
  low_swing_rx U65 ( .i(rst), .o(n11) );
  TIEL U66 ( .ZN(net2640) );
endmodule


module token_bucket_SIGMA3_RATE20_5 ( clk, rst, consume, token_available );
  input clk, rst, consume;
  output token_available;
  wire   N4, N5, N6, N7, N8, N9, N34, N35, N36, N37, N38, \r62/carry[4] ,
         \r62/carry[3] , \r62/carry[2] , n1, n2, n3, n11, n12, n13, n14, n15,
         n16, n17;
  wire   [4:0] rate_counter;
  wire   [1:0] number_tokens;

  OR2D1 U3 ( .A1(number_tokens[0]), .A2(number_tokens[1]), .Z(token_available)
         );
  CKXOR2D1 U6 ( .A1(n14), .A2(number_tokens[1]), .Z(n16) );
  XNR2D1 U11 ( .A1(number_tokens[0]), .A2(N9), .ZN(n13) );
  DFQD1 \number_tokens_reg[0]  ( .D(n11), .CP(clk), .Q(number_tokens[0]) );
  DFQD1 \number_tokens_reg[1]  ( .D(n12), .CP(clk), .Q(number_tokens[1]) );
  DFQD1 \rate_counter_reg[4]  ( .D(N38), .CP(clk), .Q(rate_counter[4]) );
  DFQD1 \rate_counter_reg[3]  ( .D(N37), .CP(clk), .Q(rate_counter[3]) );
  DFQD1 \rate_counter_reg[2]  ( .D(N36), .CP(clk), .Q(rate_counter[2]) );
  DFQD1 \rate_counter_reg[1]  ( .D(N35), .CP(clk), .Q(rate_counter[1]) );
  DFQD1 \rate_counter_reg[0]  ( .D(N34), .CP(clk), .Q(rate_counter[0]) );
  ND2D1 U4 ( .A1(consume), .A2(n13), .ZN(n14) );
  OAI211D1 U5 ( .A1(consume), .A2(n13), .B(n14), .C(n15), .ZN(n11) );
  INVD1 U7 ( .I(n17), .ZN(n3) );
  INR2D1 U8 ( .A1(N8), .B1(n1), .ZN(N38) );
  INR2D1 U9 ( .A1(N7), .B1(n1), .ZN(N37) );
  INR2D1 U10 ( .A1(N6), .B1(n1), .ZN(N36) );
  INR2D1 U12 ( .A1(N5), .B1(n1), .ZN(N35) );
  INR2D1 U13 ( .A1(N4), .B1(n1), .ZN(N34) );
  OAI221D0 U14 ( .A1(consume), .A2(n17), .B1(n3), .B2(n16), .C(n15), .ZN(n12)
         );
  HA1D0 U15 ( .A(rate_counter[2]), .B(\r62/carry[2] ), .CO(\r62/carry[3] ), 
        .S(N6) );
  HA1D0 U16 ( .A(rate_counter[1]), .B(rate_counter[0]), .CO(\r62/carry[2] ), 
        .S(N5) );
  HA1D0 U17 ( .A(rate_counter[3]), .B(\r62/carry[3] ), .CO(\r62/carry[4] ), 
        .S(N7) );
  AOI21D1 U18 ( .A1(n3), .A2(number_tokens[1]), .B(n1), .ZN(n15) );
  ND2D1 U19 ( .A1(number_tokens[0]), .A2(N9), .ZN(n17) );
  INVD1 U20 ( .I(rate_counter[0]), .ZN(N4) );
  low_swing_rx U21 ( .i(rst), .o(n1) );
  CKXOR2D0 U22 ( .A1(\r62/carry[4] ), .A2(rate_counter[4]), .Z(N8) );
  CKND2D0 U23 ( .A1(N8), .A2(N6), .ZN(n2) );
  NR4D0 U24 ( .A1(n2), .A2(N4), .A3(N7), .A4(N5), .ZN(N9) );
endmodule


module client_SIGMA3_RATE20_VC_W3_X_W2_Y_W2_X3_Y2_D_W32_N_PACKETS128 ( clk, 
        rst, i_ack, i_v, i_vc, i_x, i_y, i_data, i_b, done, o_v, o_x, o_y, 
        o_data );
  output [2:0] i_vc;
  output [1:0] i_x;
  output [1:0] i_y;
  output [31:0] i_data;
  output [2:0] i_b;
  input [1:0] o_x;
  input [1:0] o_y;
  input [31:0] o_data;
  input clk, rst, i_ack, o_v;
  output i_v, done;
  wire   \*Logic0* , i_v, token_avail, n9, n10, n11, n12, n13, n14, n15, n16,
         n17, n18, n19, n20, n21, n22, n23, n24, n25, n26, n27, n28, n29, n30,
         n31, n32, n33, n34, n35, n36, n37, n38, n39, n40, n41, n42, n43, n44,
         n45, n46, n47, n48, n49, n50, n51, n52, n53, n54, n55, n56, n57, n58,
         n59, n60, n61, n62, n1, n2, n3, n4, n5, n6, n7, n8;
  assign done = \*Logic0* ;
  assign i_b[1] = \*Logic0* ;
  assign i_b[2] = \*Logic0* ;
  assign i_b[0] = i_v;

  MOAI22D1 U3 ( .A1(n9), .A2(n8), .B1(i_y[0]), .B2(n10), .ZN(n23) );
  CKXOR2D1 U4 ( .A1(n11), .A2(o_y[0]), .Z(n9) );
  MOAI22D1 U5 ( .A1(n12), .A2(n8), .B1(i_y[1]), .B2(n10), .ZN(n24) );
  CKXOR2D1 U6 ( .A1(o_y[1]), .A2(n13), .Z(n12) );
  MOAI22D1 U10 ( .A1(n16), .A2(n8), .B1(i_x[1]), .B2(n10), .ZN(n26) );
  CKXOR2D1 U11 ( .A1(o_x[1]), .A2(n17), .Z(n16) );
  CKXOR2D1 U17 ( .A1(n7), .A2(o_data[0]), .Z(n18) );
  AN2XD1 U51 ( .A1(o_v), .A2(n14), .Z(n21) );
  AO21D1 U52 ( .A1(n7), .A2(n14), .B(n10), .Z(n62) );
  token_bucket_SIGMA3_RATE20_5 regulator ( .clk(clk), .rst(rst), .consume(n7), 
        .token_available(token_avail) );
  DFQD1 \i_vc_r_reg[2]  ( .D(n29), .CP(clk), .Q(i_vc[2]) );
  DFQD1 \i_vc_r_reg[1]  ( .D(n28), .CP(clk), .Q(i_vc[1]) );
  DFQD1 \i_vc_r_reg[0]  ( .D(n27), .CP(clk), .Q(i_vc[0]) );
  DFQD1 \i_d_r_reg[31]  ( .D(n30), .CP(clk), .Q(i_data[31]) );
  DFQD1 \i_d_r_reg[30]  ( .D(n31), .CP(clk), .Q(i_data[30]) );
  DFQD1 \i_d_r_reg[29]  ( .D(n32), .CP(clk), .Q(i_data[29]) );
  DFQD1 \i_d_r_reg[28]  ( .D(n33), .CP(clk), .Q(i_data[28]) );
  DFQD1 \i_d_r_reg[27]  ( .D(n34), .CP(clk), .Q(i_data[27]) );
  DFQD1 \i_d_r_reg[26]  ( .D(n35), .CP(clk), .Q(i_data[26]) );
  DFQD1 \i_d_r_reg[25]  ( .D(n36), .CP(clk), .Q(i_data[25]) );
  DFQD1 \i_d_r_reg[24]  ( .D(n37), .CP(clk), .Q(i_data[24]) );
  DFQD1 \i_d_r_reg[23]  ( .D(n38), .CP(clk), .Q(i_data[23]) );
  DFQD1 \i_d_r_reg[22]  ( .D(n39), .CP(clk), .Q(i_data[22]) );
  DFQD1 \i_d_r_reg[21]  ( .D(n40), .CP(clk), .Q(i_data[21]) );
  DFQD1 \i_d_r_reg[20]  ( .D(n41), .CP(clk), .Q(i_data[20]) );
  DFQD1 \i_d_r_reg[19]  ( .D(n42), .CP(clk), .Q(i_data[19]) );
  DFQD1 \i_d_r_reg[18]  ( .D(n43), .CP(clk), .Q(i_data[18]) );
  DFQD1 \i_d_r_reg[17]  ( .D(n44), .CP(clk), .Q(i_data[17]) );
  DFQD1 \i_d_r_reg[16]  ( .D(n45), .CP(clk), .Q(i_data[16]) );
  DFQD1 \i_d_r_reg[15]  ( .D(n46), .CP(clk), .Q(i_data[15]) );
  DFQD1 \i_d_r_reg[14]  ( .D(n47), .CP(clk), .Q(i_data[14]) );
  DFQD1 \i_d_r_reg[13]  ( .D(n48), .CP(clk), .Q(i_data[13]) );
  DFQD1 \i_d_r_reg[12]  ( .D(n49), .CP(clk), .Q(i_data[12]) );
  DFQD1 \i_d_r_reg[11]  ( .D(n50), .CP(clk), .Q(i_data[11]) );
  DFQD1 \i_d_r_reg[10]  ( .D(n51), .CP(clk), .Q(i_data[10]) );
  DFQD1 \i_d_r_reg[9]  ( .D(n52), .CP(clk), .Q(i_data[9]) );
  DFQD1 \i_d_r_reg[8]  ( .D(n53), .CP(clk), .Q(i_data[8]) );
  DFQD1 \i_d_r_reg[7]  ( .D(n54), .CP(clk), .Q(i_data[7]) );
  DFQD1 \i_d_r_reg[6]  ( .D(n55), .CP(clk), .Q(i_data[6]) );
  DFQD1 \i_d_r_reg[5]  ( .D(n56), .CP(clk), .Q(i_data[5]) );
  DFQD1 \i_d_r_reg[4]  ( .D(n57), .CP(clk), .Q(i_data[4]) );
  DFQD1 \i_d_r_reg[3]  ( .D(n58), .CP(clk), .Q(i_data[3]) );
  DFQD1 \i_d_r_reg[2]  ( .D(n59), .CP(clk), .Q(i_data[2]) );
  DFQD1 \i_d_r_reg[1]  ( .D(n60), .CP(clk), .Q(i_data[1]) );
  DFQD1 \i_d_r_reg[0]  ( .D(n61), .CP(clk), .Q(i_data[0]) );
  DFQD1 \i_y_r_reg[1]  ( .D(n24), .CP(clk), .Q(i_y[1]) );
  DFQD1 \i_y_r_reg[0]  ( .D(n23), .CP(clk), .Q(i_y[0]) );
  DFQD1 \i_x_r_reg[0]  ( .D(n25), .CP(clk), .Q(i_x[0]) );
  DFQD1 \i_x_r_reg[1]  ( .D(n26), .CP(clk), .Q(i_x[1]) );
  DFQD1 waiting_for_ack_reg ( .D(n62), .CP(clk), .Q(i_v) );
  low_swing_rx U7 ( .i(n21), .o(n1) );
  low_swing_rx U8 ( .i(n21), .o(n2) );
  low_swing_rx U9 ( .i(n21), .o(n3) );
  low_swing_rx U12 ( .i(n20), .o(n6) );
  low_swing_rx U13 ( .i(n20), .o(n5) );
  low_swing_rx U14 ( .i(n20), .o(n4) );
  INVD1 U15 ( .I(n11), .ZN(n7) );
  OAI21D1 U16 ( .A1(n7), .A2(n18), .B(n14), .ZN(n19) );
  INVD1 U18 ( .I(n14), .ZN(n8) );
  INR2D1 U19 ( .A1(n22), .B1(rst), .ZN(n14) );
  IND2D1 U20 ( .A1(i_ack), .B1(i_v), .ZN(n22) );
  AO22D0 U21 ( .A1(i_data[1]), .A2(n6), .B1(o_data[1]), .B2(n1), .Z(n60) );
  AO22D0 U22 ( .A1(i_data[2]), .A2(n6), .B1(o_data[2]), .B2(n1), .Z(n59) );
  AO22D0 U23 ( .A1(i_data[3]), .A2(n6), .B1(o_data[3]), .B2(n1), .Z(n58) );
  AO22D0 U24 ( .A1(i_data[4]), .A2(n6), .B1(o_data[4]), .B2(n1), .Z(n57) );
  AO22D0 U25 ( .A1(i_data[5]), .A2(n6), .B1(o_data[5]), .B2(n1), .Z(n56) );
  AO22D0 U26 ( .A1(i_data[6]), .A2(n6), .B1(o_data[6]), .B2(n1), .Z(n55) );
  AO22D0 U27 ( .A1(i_data[7]), .A2(n6), .B1(o_data[7]), .B2(n1), .Z(n54) );
  AO22D0 U28 ( .A1(i_data[8]), .A2(n5), .B1(o_data[8]), .B2(n1), .Z(n53) );
  AO22D0 U29 ( .A1(i_data[9]), .A2(n5), .B1(o_data[9]), .B2(n1), .Z(n52) );
  AO22D0 U30 ( .A1(i_data[10]), .A2(n5), .B1(o_data[10]), .B2(n1), .Z(n51) );
  AO22D0 U31 ( .A1(i_data[11]), .A2(n5), .B1(o_data[11]), .B2(n1), .Z(n50) );
  AO22D0 U32 ( .A1(i_data[12]), .A2(n5), .B1(o_data[12]), .B2(n1), .Z(n49) );
  AO22D0 U33 ( .A1(i_data[13]), .A2(n5), .B1(o_data[13]), .B2(n2), .Z(n48) );
  AO22D0 U34 ( .A1(i_data[14]), .A2(n5), .B1(o_data[14]), .B2(n2), .Z(n47) );
  AO22D0 U35 ( .A1(i_data[15]), .A2(n5), .B1(o_data[15]), .B2(n2), .Z(n46) );
  AO22D0 U36 ( .A1(i_data[16]), .A2(n5), .B1(o_data[16]), .B2(n2), .Z(n45) );
  AO22D0 U37 ( .A1(i_data[17]), .A2(n5), .B1(o_data[17]), .B2(n2), .Z(n44) );
  AO22D0 U38 ( .A1(i_data[18]), .A2(n5), .B1(o_data[18]), .B2(n2), .Z(n43) );
  AO22D0 U39 ( .A1(i_data[19]), .A2(n5), .B1(o_data[19]), .B2(n2), .Z(n42) );
  AO22D0 U40 ( .A1(i_data[20]), .A2(n4), .B1(o_data[20]), .B2(n2), .Z(n41) );
  AO22D0 U41 ( .A1(i_data[21]), .A2(n4), .B1(o_data[21]), .B2(n2), .Z(n40) );
  AO22D0 U42 ( .A1(i_data[22]), .A2(n4), .B1(o_data[22]), .B2(n2), .Z(n39) );
  AO22D0 U43 ( .A1(i_data[23]), .A2(n4), .B1(o_data[23]), .B2(n2), .Z(n38) );
  AO22D0 U44 ( .A1(i_data[24]), .A2(n4), .B1(o_data[24]), .B2(n2), .Z(n37) );
  AO22D0 U45 ( .A1(i_data[25]), .A2(n4), .B1(o_data[25]), .B2(n2), .Z(n36) );
  AO22D0 U46 ( .A1(i_data[26]), .A2(n4), .B1(o_data[26]), .B2(n3), .Z(n35) );
  AO22D0 U47 ( .A1(i_data[27]), .A2(n4), .B1(o_data[27]), .B2(n3), .Z(n34) );
  AO22D0 U48 ( .A1(i_data[28]), .A2(n4), .B1(o_data[28]), .B2(n3), .Z(n33) );
  AO22D0 U49 ( .A1(i_data[29]), .A2(n4), .B1(o_data[29]), .B2(n3), .Z(n32) );
  AO22D0 U50 ( .A1(i_data[30]), .A2(n4), .B1(o_data[30]), .B2(n3), .Z(n31) );
  AO22D0 U53 ( .A1(i_data[31]), .A2(n4), .B1(o_data[31]), .B2(n3), .Z(n30) );
  AO22D0 U54 ( .A1(o_data[0]), .A2(n1), .B1(i_data[0]), .B2(n6), .Z(n61) );
  NR2D1 U55 ( .A1(rst), .A2(n14), .ZN(n20) );
  ND2D1 U56 ( .A1(token_avail), .A2(n22), .ZN(n11) );
  ND2D1 U57 ( .A1(n7), .A2(o_y[0]), .ZN(n13) );
  IOA21D1 U58 ( .A1(i_vc[1]), .A2(n10), .B(n19), .ZN(n28) );
  IOA21D1 U59 ( .A1(i_vc[2]), .A2(n10), .B(n19), .ZN(n29) );
  AO22D0 U60 ( .A1(n18), .A2(n14), .B1(i_vc[0]), .B2(n10), .Z(n27) );
  AO22D0 U61 ( .A1(i_x[0]), .A2(n10), .B1(n14), .B2(n15), .Z(n25) );
  XOR3D1 U62 ( .A1(o_x[0]), .A2(o_v), .A3(i_ack), .Z(n15) );
  NR2D1 U63 ( .A1(n22), .A2(rst), .ZN(n10) );
  ND2D1 U64 ( .A1(i_ack), .A2(o_v), .ZN(n17) );
  TIEL U65 ( .ZN(\*Logic0* ) );
endmodule


module dor_X_W2_Y_W2_X0_Y3 ( n_x, n_y, n_v, w_x, w_y, w_v, i_x, i_y, i_v, e_v, 
        s_v, o_v, n2s, w2s, w2e, i_ack );
  input [1:0] n_x;
  input [1:0] n_y;
  input [1:0] w_x;
  input [1:0] w_y;
  input [1:0] i_x;
  input [1:0] i_y;
  input n_v, w_v, i_v;
  output e_v, s_v, o_v, n2s, w2s, w2e, i_ack;
  wire   i_v, n6, n7, n8, n9, n10, n11, n12, n13, n1, n2, n5, n14, n15;
  assign i_ack = i_v;

  AN2XD1 U6 ( .A1(w_y[0]), .A2(w_y[1]), .Z(n7) );
  OR2D1 U14 ( .A1(w_x[0]), .A2(w_x[1]), .Z(n13) );
  IIND4D0 U3 ( .A1(n_x[1]), .A2(n_x[0]), .B1(n_y[1]), .B2(n_y[0]), .ZN(n9) );
  INVD1 U4 ( .I(n1), .ZN(w2s) );
  OR2D1 U5 ( .A1(n14), .A2(n13), .Z(n1) );
  ND2D1 U7 ( .A1(n10), .A2(n11), .ZN(n8) );
  OAI21D1 U8 ( .A1(n14), .A2(n2), .B(n6), .ZN(w2e) );
  OAI211D1 U9 ( .A1(n10), .A2(n5), .B(n6), .C(n2), .ZN(e_v) );
  INVD1 U10 ( .I(n2s), .ZN(n2) );
  OAI222D0 U11 ( .A1(n7), .A2(n1), .B1(n5), .B2(n8), .C1(n15), .C2(n2), .ZN(
        s_v) );
  INVD1 U12 ( .I(n9), .ZN(n15) );
  OAI222D0 U13 ( .A1(n1), .A2(n12), .B1(n5), .B2(n11), .C1(n2), .C2(n9), .ZN(
        o_v) );
  ND2D1 U15 ( .A1(w_y[1]), .A2(w_y[0]), .ZN(n12) );
  NR2D1 U16 ( .A1(i_x[1]), .A2(i_x[0]), .ZN(n10) );
  ND3D1 U17 ( .A1(i_y[0]), .A2(n10), .A3(i_y[1]), .ZN(n11) );
  ND2D1 U18 ( .A1(w_v), .A2(n13), .ZN(n6) );
  INVD1 U19 ( .I(w_v), .ZN(n14) );
  low_swing_rx U20 ( .i(n_v), .o(n2s) );
  INVD1 U21 ( .I(i_v), .ZN(n5) );
endmodule


module torus_switch_X_W2_Y_W2_D_W32_X0_Y3 ( clk, rst, n_in_v, n_in_x, n_in_y, 
        n_in_data, w_in_v, w_in_x, w_in_y, w_in_data, i_v, i_x, i_y, i_data, 
        i_ack, o_v, s_out_v, s_out_x, s_out_y, s_out_data, e_out_v, e_out_x, 
        e_out_y, e_out_data, done );
  input [1:0] n_in_x;
  input [1:0] n_in_y;
  input [31:0] n_in_data;
  input [1:0] w_in_x;
  input [1:0] w_in_y;
  input [31:0] w_in_data;
  input [1:0] i_x;
  input [1:0] i_y;
  input [31:0] i_data;
  output [1:0] s_out_x;
  output [1:0] s_out_y;
  output [31:0] s_out_data;
  output [1:0] e_out_x;
  output [1:0] e_out_y;
  output [31:0] e_out_data;
  input clk, rst, n_in_v, w_in_v, i_v;
  output i_ack, o_v, s_out_v, e_out_v, done;
  wire   o_v_c, n2s, w2s, w2e, N77, N78, N79, N80, N81, N82, N83, N84, N85,
         N86, N87, N88, N89, N90, N91, N92, N93, N94, N95, N96, N97, N98, N99,
         N100, N101, N102, N103, N104, N105, N106, N107, N108, N109, N110,
         N111, N112, N113, N114, N115, N116, N117, N118, N119, N120, N121,
         N122, N123, N124, N125, N126, N127, N128, N129, N130, N131, N132,
         N133, N134, N135, N136, N137, N138, N139, N140, N141, N142, N143,
         N144, N145, N146, N147, N148, N149, N150, N151, net2568, n3, n4, n5,
         n1, n2, n6, n7, n8, n9, n10, n11, n12, n13, n14, n15, n16, n17, n18,
         n19, n20, n21, n22, n23, n24;
  wire   [36:0] n;
  wire   [36:0] w;
  tri   [36:0] e;
  tri   [36:0] s;

  torus_xbar_1b \genblk1[0].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[0]), .p2e(
        net2568), .p2s(net2568), .pi(i_data[0]), .w2e(w2e), .w2s(w2s), .wi(
        w[0]), .eo(e[0]), .so(s[0]) );
  torus_xbar_1b \genblk1[1].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[1]), .p2e(
        net2568), .p2s(net2568), .pi(i_data[1]), .w2e(w2e), .w2s(w2s), .wi(
        w[1]), .eo(e[1]), .so(s[1]) );
  torus_xbar_1b \genblk1[2].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[2]), .p2e(
        net2568), .p2s(net2568), .pi(i_data[2]), .w2e(w2e), .w2s(w2s), .wi(
        w[2]), .eo(e[2]), .so(s[2]) );
  torus_xbar_1b \genblk1[3].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[3]), .p2e(
        net2568), .p2s(net2568), .pi(i_data[3]), .w2e(w2e), .w2s(w2s), .wi(
        w[3]), .eo(e[3]), .so(s[3]) );
  torus_xbar_1b \genblk1[4].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[4]), .p2e(
        net2568), .p2s(net2568), .pi(i_data[4]), .w2e(w2e), .w2s(w2s), .wi(
        w[4]), .eo(e[4]), .so(s[4]) );
  torus_xbar_1b \genblk1[5].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[5]), .p2e(
        net2568), .p2s(net2568), .pi(i_data[5]), .w2e(w2e), .w2s(w2s), .wi(
        w[5]), .eo(e[5]), .so(s[5]) );
  torus_xbar_1b \genblk1[6].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[6]), .p2e(
        net2568), .p2s(net2568), .pi(i_data[6]), .w2e(w2e), .w2s(w2s), .wi(
        w[6]), .eo(e[6]), .so(s[6]) );
  torus_xbar_1b \genblk1[7].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[7]), .p2e(
        net2568), .p2s(net2568), .pi(i_data[7]), .w2e(w2e), .w2s(w2s), .wi(
        w[7]), .eo(e[7]), .so(s[7]) );
  torus_xbar_1b \genblk1[8].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[8]), .p2e(
        net2568), .p2s(net2568), .pi(i_data[8]), .w2e(w2e), .w2s(w2s), .wi(
        w[8]), .eo(e[8]), .so(s[8]) );
  torus_xbar_1b \genblk1[9].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[9]), .p2e(
        net2568), .p2s(net2568), .pi(i_data[9]), .w2e(w2e), .w2s(w2s), .wi(
        w[9]), .eo(e[9]), .so(s[9]) );
  torus_xbar_1b \genblk1[10].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[10]), .p2e(
        net2568), .p2s(net2568), .pi(i_data[10]), .w2e(w2e), .w2s(w2s), .wi(
        w[10]), .eo(e[10]), .so(s[10]) );
  torus_xbar_1b \genblk1[11].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[11]), .p2e(
        net2568), .p2s(net2568), .pi(i_data[11]), .w2e(w2e), .w2s(w2s), .wi(
        w[11]), .eo(e[11]), .so(s[11]) );
  torus_xbar_1b \genblk1[12].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[12]), .p2e(
        net2568), .p2s(net2568), .pi(i_data[12]), .w2e(w2e), .w2s(w2s), .wi(
        w[12]), .eo(e[12]), .so(s[12]) );
  torus_xbar_1b \genblk1[13].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[13]), .p2e(
        net2568), .p2s(net2568), .pi(i_data[13]), .w2e(w2e), .w2s(w2s), .wi(
        w[13]), .eo(e[13]), .so(s[13]) );
  torus_xbar_1b \genblk1[14].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[14]), .p2e(
        net2568), .p2s(net2568), .pi(i_data[14]), .w2e(w2e), .w2s(w2s), .wi(
        w[14]), .eo(e[14]), .so(s[14]) );
  torus_xbar_1b \genblk1[15].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[15]), .p2e(
        net2568), .p2s(net2568), .pi(i_data[15]), .w2e(w2e), .w2s(w2s), .wi(
        w[15]), .eo(e[15]), .so(s[15]) );
  torus_xbar_1b \genblk1[16].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[16]), .p2e(
        net2568), .p2s(net2568), .pi(i_data[16]), .w2e(w2e), .w2s(w2s), .wi(
        w[16]), .eo(e[16]), .so(s[16]) );
  torus_xbar_1b \genblk1[17].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[17]), .p2e(
        net2568), .p2s(net2568), .pi(i_data[17]), .w2e(w2e), .w2s(w2s), .wi(
        w[17]), .eo(e[17]), .so(s[17]) );
  torus_xbar_1b \genblk1[18].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[18]), .p2e(
        net2568), .p2s(net2568), .pi(i_data[18]), .w2e(w2e), .w2s(w2s), .wi(
        w[18]), .eo(e[18]), .so(s[18]) );
  torus_xbar_1b \genblk1[19].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[19]), .p2e(
        net2568), .p2s(net2568), .pi(i_data[19]), .w2e(w2e), .w2s(w2s), .wi(
        w[19]), .eo(e[19]), .so(s[19]) );
  torus_xbar_1b \genblk1[20].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[20]), .p2e(
        net2568), .p2s(net2568), .pi(i_data[20]), .w2e(w2e), .w2s(w2s), .wi(
        w[20]), .eo(e[20]), .so(s[20]) );
  torus_xbar_1b \genblk1[21].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[21]), .p2e(
        net2568), .p2s(net2568), .pi(i_data[21]), .w2e(w2e), .w2s(w2s), .wi(
        w[21]), .eo(e[21]), .so(s[21]) );
  torus_xbar_1b \genblk1[22].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[22]), .p2e(
        net2568), .p2s(net2568), .pi(i_data[22]), .w2e(w2e), .w2s(w2s), .wi(
        w[22]), .eo(e[22]), .so(s[22]) );
  torus_xbar_1b \genblk1[23].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[23]), .p2e(
        net2568), .p2s(net2568), .pi(i_data[23]), .w2e(w2e), .w2s(w2s), .wi(
        w[23]), .eo(e[23]), .so(s[23]) );
  torus_xbar_1b \genblk1[24].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[24]), .p2e(
        net2568), .p2s(net2568), .pi(i_data[24]), .w2e(w2e), .w2s(w2s), .wi(
        w[24]), .eo(e[24]), .so(s[24]) );
  torus_xbar_1b \genblk1[25].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[25]), .p2e(
        net2568), .p2s(net2568), .pi(i_data[25]), .w2e(w2e), .w2s(w2s), .wi(
        w[25]), .eo(e[25]), .so(s[25]) );
  torus_xbar_1b \genblk1[26].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[26]), .p2e(
        net2568), .p2s(net2568), .pi(i_data[26]), .w2e(w2e), .w2s(w2s), .wi(
        w[26]), .eo(e[26]), .so(s[26]) );
  torus_xbar_1b \genblk1[27].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[27]), .p2e(
        net2568), .p2s(net2568), .pi(i_data[27]), .w2e(w2e), .w2s(w2s), .wi(
        w[27]), .eo(e[27]), .so(s[27]) );
  torus_xbar_1b \genblk1[28].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[28]), .p2e(
        net2568), .p2s(net2568), .pi(i_data[28]), .w2e(w2e), .w2s(w2s), .wi(
        w[28]), .eo(e[28]), .so(s[28]) );
  torus_xbar_1b \genblk1[29].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[29]), .p2e(
        net2568), .p2s(net2568), .pi(i_data[29]), .w2e(w2e), .w2s(w2s), .wi(
        w[29]), .eo(e[29]), .so(s[29]) );
  torus_xbar_1b \genblk1[30].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[30]), .p2e(
        net2568), .p2s(net2568), .pi(i_data[30]), .w2e(w2e), .w2s(w2s), .wi(
        w[30]), .eo(e[30]), .so(s[30]) );
  torus_xbar_1b \genblk1[31].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[31]), .p2e(
        net2568), .p2s(net2568), .pi(i_data[31]), .w2e(w2e), .w2s(w2s), .wi(
        w[31]), .eo(e[31]), .so(s[31]) );
  torus_xbar_1b \genblk1[32].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[32]), .p2e(
        net2568), .p2s(net2568), .pi(i_y[0]), .w2e(w2e), .w2s(w2s), .wi(w[32]), 
        .eo(e[32]), .so(s[32]) );
  torus_xbar_1b \genblk1[33].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[33]), .p2e(
        net2568), .p2s(net2568), .pi(i_y[1]), .w2e(w2e), .w2s(w2s), .wi(w[33]), 
        .eo(e[33]), .so(s[33]) );
  torus_xbar_1b \genblk1[34].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[34]), .p2e(
        net2568), .p2s(net2568), .pi(i_x[0]), .w2e(w2e), .w2s(w2s), .wi(w[34]), 
        .eo(e[34]), .so(s[34]) );
  torus_xbar_1b \genblk1[35].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[35]), .p2e(
        net2568), .p2s(net2568), .pi(i_x[1]), .w2e(w2e), .w2s(w2s), .wi(w[35]), 
        .eo(e[35]), .so(s[35]) );
  OR3D1 U4 ( .A1(n_in_v), .A2(n[36]), .A3(i_v), .Z(n4) );
  dor_X_W2_Y_W2_X0_Y3 u_dor ( .n_x(n[35:34]), .n_y(n[33:32]), .n_v(n[36]), 
        .w_x(w[35:34]), .w_y(w[33:32]), .w_v(w[36]), .i_x(i_x), .i_y(i_y), 
        .i_v(i_v), .e_v(e[36]), .s_v(s[36]), .o_v(o_v_c), .n2s(n2s), .w2s(w2s), 
        .w2e(w2e), .i_ack(i_ack) );
  DFQD1 o_v_reg ( .D(N151), .CP(clk), .Q(o_v) );
  DFQD1 \s_out_data_reg[6]  ( .D(N83), .CP(clk), .Q(s_out_data[6]) );
  DFQD1 \s_out_data_reg[31]  ( .D(N108), .CP(clk), .Q(s_out_data[31]) );
  DFQD1 \s_out_data_reg[30]  ( .D(N107), .CP(clk), .Q(s_out_data[30]) );
  DFQD1 \s_out_data_reg[29]  ( .D(N106), .CP(clk), .Q(s_out_data[29]) );
  DFQD1 \s_out_data_reg[28]  ( .D(N105), .CP(clk), .Q(s_out_data[28]) );
  DFQD1 \s_out_data_reg[27]  ( .D(N104), .CP(clk), .Q(s_out_data[27]) );
  DFQD1 \s_out_data_reg[26]  ( .D(N103), .CP(clk), .Q(s_out_data[26]) );
  DFQD1 \s_out_data_reg[25]  ( .D(N102), .CP(clk), .Q(s_out_data[25]) );
  DFQD1 \s_out_data_reg[24]  ( .D(N101), .CP(clk), .Q(s_out_data[24]) );
  DFQD1 \s_out_data_reg[23]  ( .D(N100), .CP(clk), .Q(s_out_data[23]) );
  DFQD1 \s_out_data_reg[22]  ( .D(N99), .CP(clk), .Q(s_out_data[22]) );
  DFQD1 \s_out_data_reg[21]  ( .D(N98), .CP(clk), .Q(s_out_data[21]) );
  DFQD1 \s_out_data_reg[20]  ( .D(N97), .CP(clk), .Q(s_out_data[20]) );
  DFQD1 \s_out_data_reg[19]  ( .D(N96), .CP(clk), .Q(s_out_data[19]) );
  DFQD1 \s_out_data_reg[18]  ( .D(N95), .CP(clk), .Q(s_out_data[18]) );
  DFQD1 \s_out_data_reg[17]  ( .D(N94), .CP(clk), .Q(s_out_data[17]) );
  DFQD1 \s_out_data_reg[16]  ( .D(N93), .CP(clk), .Q(s_out_data[16]) );
  DFQD1 \s_out_data_reg[15]  ( .D(N92), .CP(clk), .Q(s_out_data[15]) );
  DFQD1 \s_out_data_reg[14]  ( .D(N91), .CP(clk), .Q(s_out_data[14]) );
  DFQD1 \s_out_data_reg[13]  ( .D(N90), .CP(clk), .Q(s_out_data[13]) );
  DFQD1 \s_out_data_reg[12]  ( .D(N89), .CP(clk), .Q(s_out_data[12]) );
  DFQD1 \s_out_data_reg[11]  ( .D(N88), .CP(clk), .Q(s_out_data[11]) );
  DFQD1 \s_out_data_reg[10]  ( .D(N87), .CP(clk), .Q(s_out_data[10]) );
  DFQD1 \s_out_data_reg[9]  ( .D(N86), .CP(clk), .Q(s_out_data[9]) );
  DFQD1 \s_out_data_reg[8]  ( .D(N85), .CP(clk), .Q(s_out_data[8]) );
  DFQD1 \s_out_data_reg[7]  ( .D(N84), .CP(clk), .Q(s_out_data[7]) );
  DFQD1 \s_out_data_reg[5]  ( .D(N82), .CP(clk), .Q(s_out_data[5]) );
  DFQD1 \s_out_data_reg[4]  ( .D(N81), .CP(clk), .Q(s_out_data[4]) );
  DFQD1 \s_out_data_reg[3]  ( .D(N80), .CP(clk), .Q(s_out_data[3]) );
  DFQD1 \s_out_data_reg[2]  ( .D(N79), .CP(clk), .Q(s_out_data[2]) );
  DFQD1 \s_out_data_reg[1]  ( .D(N78), .CP(clk), .Q(s_out_data[1]) );
  DFQD1 \s_out_x_reg[0]  ( .D(N111), .CP(clk), .Q(s_out_x[0]) );
  DFQD1 \s_out_y_reg[1]  ( .D(N110), .CP(clk), .Q(s_out_y[1]) );
  DFQD1 \s_out_x_reg[1]  ( .D(N112), .CP(clk), .Q(s_out_x[1]) );
  DFQD1 \s_out_data_reg[0]  ( .D(N77), .CP(clk), .Q(s_out_data[0]) );
  DFQD1 \s_out_y_reg[0]  ( .D(N109), .CP(clk), .Q(s_out_y[0]) );
  DFQD1 s_out_v_reg ( .D(N113), .CP(clk), .Q(s_out_v) );
  DFQD1 \e_out_data_reg[31]  ( .D(N145), .CP(clk), .Q(e_out_data[31]) );
  DFQD1 \e_out_data_reg[30]  ( .D(N144), .CP(clk), .Q(e_out_data[30]) );
  DFQD1 \e_out_data_reg[29]  ( .D(N143), .CP(clk), .Q(e_out_data[29]) );
  DFQD1 \e_out_data_reg[28]  ( .D(N142), .CP(clk), .Q(e_out_data[28]) );
  DFQD1 \e_out_data_reg[27]  ( .D(N141), .CP(clk), .Q(e_out_data[27]) );
  DFQD1 \e_out_data_reg[26]  ( .D(N140), .CP(clk), .Q(e_out_data[26]) );
  DFQD1 \e_out_data_reg[25]  ( .D(N139), .CP(clk), .Q(e_out_data[25]) );
  DFQD1 \e_out_data_reg[24]  ( .D(N138), .CP(clk), .Q(e_out_data[24]) );
  DFQD1 \e_out_data_reg[23]  ( .D(N137), .CP(clk), .Q(e_out_data[23]) );
  DFQD1 \e_out_data_reg[22]  ( .D(N136), .CP(clk), .Q(e_out_data[22]) );
  DFQD1 \e_out_data_reg[21]  ( .D(N135), .CP(clk), .Q(e_out_data[21]) );
  DFQD1 \e_out_data_reg[20]  ( .D(N134), .CP(clk), .Q(e_out_data[20]) );
  DFQD1 \e_out_data_reg[19]  ( .D(N133), .CP(clk), .Q(e_out_data[19]) );
  DFQD1 \e_out_data_reg[18]  ( .D(N132), .CP(clk), .Q(e_out_data[18]) );
  DFQD1 \e_out_data_reg[17]  ( .D(N131), .CP(clk), .Q(e_out_data[17]) );
  DFQD1 \e_out_data_reg[16]  ( .D(N130), .CP(clk), .Q(e_out_data[16]) );
  DFQD1 \e_out_data_reg[15]  ( .D(N129), .CP(clk), .Q(e_out_data[15]) );
  DFQD1 \e_out_data_reg[14]  ( .D(N128), .CP(clk), .Q(e_out_data[14]) );
  DFQD1 \e_out_data_reg[13]  ( .D(N127), .CP(clk), .Q(e_out_data[13]) );
  DFQD1 \e_out_data_reg[12]  ( .D(N126), .CP(clk), .Q(e_out_data[12]) );
  DFQD1 \e_out_data_reg[11]  ( .D(N125), .CP(clk), .Q(e_out_data[11]) );
  DFQD1 \e_out_data_reg[10]  ( .D(N124), .CP(clk), .Q(e_out_data[10]) );
  DFQD1 \e_out_data_reg[9]  ( .D(N123), .CP(clk), .Q(e_out_data[9]) );
  DFQD1 \e_out_data_reg[8]  ( .D(N122), .CP(clk), .Q(e_out_data[8]) );
  DFQD1 \e_out_data_reg[7]  ( .D(N121), .CP(clk), .Q(e_out_data[7]) );
  DFQD1 \e_out_data_reg[6]  ( .D(N120), .CP(clk), .Q(e_out_data[6]) );
  DFQD1 \e_out_data_reg[5]  ( .D(N119), .CP(clk), .Q(e_out_data[5]) );
  DFQD1 \e_out_data_reg[4]  ( .D(N118), .CP(clk), .Q(e_out_data[4]) );
  DFQD1 \e_out_data_reg[3]  ( .D(N117), .CP(clk), .Q(e_out_data[3]) );
  DFQD1 \e_out_data_reg[2]  ( .D(N116), .CP(clk), .Q(e_out_data[2]) );
  DFQD1 \e_out_data_reg[1]  ( .D(N115), .CP(clk), .Q(e_out_data[1]) );
  DFQD1 \e_out_data_reg[0]  ( .D(N114), .CP(clk), .Q(e_out_data[0]) );
  DFQD1 \e_out_y_reg[1]  ( .D(N147), .CP(clk), .Q(e_out_y[1]) );
  DFQD1 \e_out_y_reg[0]  ( .D(N146), .CP(clk), .Q(e_out_y[0]) );
  DFQD1 \e_out_x_reg[1]  ( .D(N149), .CP(clk), .Q(e_out_x[1]) );
  DFQD1 \e_out_x_reg[0]  ( .D(N148), .CP(clk), .Q(e_out_x[0]) );
  DFQD1 e_out_v_reg ( .D(N150), .CP(clk), .Q(e_out_v) );
  DFKCNQD1 \w_reg[19]  ( .CN(n1), .D(w_in_data[19]), .CP(clk), .Q(w[19]) );
  DFKCNQD1 \w_reg[18]  ( .CN(n1), .D(w_in_data[18]), .CP(clk), .Q(w[18]) );
  DFKCNQD1 \w_reg[17]  ( .CN(n1), .D(w_in_data[17]), .CP(clk), .Q(w[17]) );
  DFKCNQD1 \w_reg[16]  ( .CN(n1), .D(w_in_data[16]), .CP(clk), .Q(w[16]) );
  DFKCNQD1 \w_reg[15]  ( .CN(n1), .D(w_in_data[15]), .CP(clk), .Q(w[15]) );
  DFKCNQD1 \w_reg[14]  ( .CN(n1), .D(w_in_data[14]), .CP(clk), .Q(w[14]) );
  DFKCNQD1 \w_reg[13]  ( .CN(n1), .D(w_in_data[13]), .CP(clk), .Q(w[13]) );
  DFKCNQD1 \w_reg[12]  ( .CN(n1), .D(w_in_data[12]), .CP(clk), .Q(w[12]) );
  DFKCNQD1 \w_reg[11]  ( .CN(n1), .D(w_in_data[11]), .CP(clk), .Q(w[11]) );
  DFKCNQD1 \w_reg[10]  ( .CN(n1), .D(w_in_data[10]), .CP(clk), .Q(w[10]) );
  DFKCNQD1 \w_reg[9]  ( .CN(n1), .D(w_in_data[9]), .CP(clk), .Q(w[9]) );
  DFKCNQD1 \w_reg[35]  ( .CN(n1), .D(w_in_x[1]), .CP(clk), .Q(w[35]) );
  DFKCNQD1 \w_reg[34]  ( .CN(n1), .D(w_in_x[0]), .CP(clk), .Q(w[34]) );
  DFKCNQD1 \w_reg[33]  ( .CN(n1), .D(w_in_y[1]), .CP(clk), .Q(w[33]) );
  DFKCNQD1 \w_reg[32]  ( .CN(n1), .D(w_in_y[0]), .CP(clk), .Q(w[32]) );
  DFKCNQD1 \w_reg[31]  ( .CN(n1), .D(w_in_data[31]), .CP(clk), .Q(w[31]) );
  DFKCNQD1 \w_reg[30]  ( .CN(n1), .D(w_in_data[30]), .CP(clk), .Q(w[30]) );
  DFKCNQD1 \w_reg[29]  ( .CN(n1), .D(w_in_data[29]), .CP(clk), .Q(w[29]) );
  DFKCNQD1 \w_reg[28]  ( .CN(n1), .D(w_in_data[28]), .CP(clk), .Q(w[28]) );
  DFKCNQD1 \w_reg[27]  ( .CN(n1), .D(w_in_data[27]), .CP(clk), .Q(w[27]) );
  DFKCNQD1 \w_reg[26]  ( .CN(n1), .D(w_in_data[26]), .CP(clk), .Q(w[26]) );
  DFKCNQD1 \w_reg[25]  ( .CN(n1), .D(w_in_data[25]), .CP(clk), .Q(w[25]) );
  DFKCNQD1 \w_reg[24]  ( .CN(n1), .D(w_in_data[24]), .CP(clk), .Q(w[24]) );
  DFKCNQD1 \w_reg[23]  ( .CN(n1), .D(w_in_data[23]), .CP(clk), .Q(w[23]) );
  DFKCNQD1 \w_reg[22]  ( .CN(n1), .D(w_in_data[22]), .CP(clk), .Q(w[22]) );
  DFKCNQD1 \w_reg[21]  ( .CN(n1), .D(w_in_data[21]), .CP(clk), .Q(w[21]) );
  DFKCNQD1 \w_reg[20]  ( .CN(n1), .D(w_in_data[20]), .CP(clk), .Q(w[20]) );
  DFKCNQD1 \w_reg[8]  ( .CN(n1), .D(w_in_data[8]), .CP(clk), .Q(w[8]) );
  DFKCNQD1 \w_reg[7]  ( .CN(n1), .D(w_in_data[7]), .CP(clk), .Q(w[7]) );
  DFKCNQD1 \w_reg[6]  ( .CN(n1), .D(w_in_data[6]), .CP(clk), .Q(w[6]) );
  DFKCNQD1 \w_reg[5]  ( .CN(n1), .D(w_in_data[5]), .CP(clk), .Q(w[5]) );
  DFKCNQD1 \w_reg[4]  ( .CN(n1), .D(w_in_data[4]), .CP(clk), .Q(w[4]) );
  DFKCNQD1 \w_reg[3]  ( .CN(n1), .D(w_in_data[3]), .CP(clk), .Q(w[3]) );
  DFKCNQD1 \w_reg[2]  ( .CN(n1), .D(w_in_data[2]), .CP(clk), .Q(w[2]) );
  DFKCNQD1 \w_reg[1]  ( .CN(n1), .D(w_in_data[1]), .CP(clk), .Q(w[1]) );
  DFKCNQD1 \w_reg[0]  ( .CN(n1), .D(w_in_data[0]), .CP(clk), .Q(w[0]) );
  DFKCNQD1 \n_reg[6]  ( .CN(n1), .D(n_in_data[6]), .CP(clk), .Q(n[6]) );
  DFKCNQD1 \n_reg[10]  ( .CN(n1), .D(n_in_data[10]), .CP(clk), .Q(n[10]) );
  DFKCNQD1 \n_reg[9]  ( .CN(n1), .D(n_in_data[9]), .CP(clk), .Q(n[9]) );
  DFKCNQD1 \n_reg[7]  ( .CN(n1), .D(n_in_data[7]), .CP(clk), .Q(n[7]) );
  DFKCNQD1 \n_reg[12]  ( .CN(n1), .D(n_in_data[12]), .CP(clk), .Q(n[12]) );
  DFKCNQD1 \n_reg[11]  ( .CN(n1), .D(n_in_data[11]), .CP(clk), .Q(n[11]) );
  DFKCNQD1 \n_reg[8]  ( .CN(n1), .D(n_in_data[8]), .CP(clk), .Q(n[8]) );
  DFKCNQD1 \n_reg[30]  ( .CN(n1), .D(n_in_data[30]), .CP(clk), .Q(n[30]) );
  DFKCNQD1 \n_reg[29]  ( .CN(n1), .D(n_in_data[29]), .CP(clk), .Q(n[29]) );
  DFKCNQD1 \n_reg[28]  ( .CN(n1), .D(n_in_data[28]), .CP(clk), .Q(n[28]) );
  DFKCNQD1 \n_reg[27]  ( .CN(n1), .D(n_in_data[27]), .CP(clk), .Q(n[27]) );
  DFKCNQD1 \n_reg[26]  ( .CN(n1), .D(n_in_data[26]), .CP(clk), .Q(n[26]) );
  DFKCNQD1 \n_reg[25]  ( .CN(n1), .D(n_in_data[25]), .CP(clk), .Q(n[25]) );
  DFKCNQD1 \n_reg[24]  ( .CN(n1), .D(n_in_data[24]), .CP(clk), .Q(n[24]) );
  DFKCNQD1 \n_reg[1]  ( .CN(n1), .D(n_in_data[1]), .CP(clk), .Q(n[1]) );
  DFKCNQD1 \n_reg[3]  ( .CN(n1), .D(n_in_data[3]), .CP(clk), .Q(n[3]) );
  DFKCNQD1 \n_reg[31]  ( .CN(n1), .D(n_in_data[31]), .CP(clk), .Q(n[31]) );
  DFKCNQD1 \n_reg[23]  ( .CN(n1), .D(n_in_data[23]), .CP(clk), .Q(n[23]) );
  DFKCNQD1 \n_reg[22]  ( .CN(n1), .D(n_in_data[22]), .CP(clk), .Q(n[22]) );
  DFKCNQD1 \n_reg[21]  ( .CN(n1), .D(n_in_data[21]), .CP(clk), .Q(n[21]) );
  DFKCNQD1 \n_reg[20]  ( .CN(n1), .D(n_in_data[20]), .CP(clk), .Q(n[20]) );
  DFKCNQD1 \n_reg[19]  ( .CN(n1), .D(n_in_data[19]), .CP(clk), .Q(n[19]) );
  DFKCNQD1 \n_reg[18]  ( .CN(n1), .D(n_in_data[18]), .CP(clk), .Q(n[18]) );
  DFKCNQD1 \n_reg[17]  ( .CN(n1), .D(n_in_data[17]), .CP(clk), .Q(n[17]) );
  DFKCNQD1 \n_reg[16]  ( .CN(n1), .D(n_in_data[16]), .CP(clk), .Q(n[16]) );
  DFKCNQD1 \n_reg[15]  ( .CN(n1), .D(n_in_data[15]), .CP(clk), .Q(n[15]) );
  DFKCNQD1 \n_reg[14]  ( .CN(n1), .D(n_in_data[14]), .CP(clk), .Q(n[14]) );
  DFKCNQD1 \n_reg[13]  ( .CN(n1), .D(n_in_data[13]), .CP(clk), .Q(n[13]) );
  DFKCNQD1 \n_reg[5]  ( .CN(n1), .D(n_in_data[5]), .CP(clk), .Q(n[5]) );
  DFKCNQD1 \n_reg[4]  ( .CN(n1), .D(n_in_data[4]), .CP(clk), .Q(n[4]) );
  DFKCNQD1 \n_reg[2]  ( .CN(n1), .D(n_in_data[2]), .CP(clk), .Q(n[2]) );
  DFKCNQD1 \n_reg[36]  ( .CN(n1), .D(n_in_v), .CP(clk), .Q(n[36]) );
  DFKCNQD1 \w_reg[36]  ( .CN(n1), .D(w_in_v), .CP(clk), .Q(w[36]) );
  DFKCNQD1 \n_reg[0]  ( .CN(n1), .D(n_in_data[0]), .CP(clk), .Q(n[0]) );
  DFKCNQD2 \n_reg[32]  ( .CN(n1), .D(n_in_y[0]), .CP(clk), .Q(n[32]) );
  DFKCNQD2 \n_reg[35]  ( .CN(n1), .D(n_in_x[1]), .CP(clk), .Q(n[35]) );
  DFKCNQD2 \n_reg[34]  ( .CN(n1), .D(n_in_x[0]), .CP(clk), .Q(n[34]) );
  DFKCNQD2 \n_reg[33]  ( .CN(n1), .D(n_in_y[1]), .CP(clk), .Q(n[33]) );
  INVD1 U3 ( .I(rst), .ZN(n1) );
  INR2D1 U5 ( .A1(e[36]), .B1(n19), .ZN(N150) );
  low_swing_rx U6 ( .i(n6), .o(n16) );
  low_swing_rx U7 ( .i(n9), .o(n21) );
  low_swing_rx U8 ( .i(n6), .o(n17) );
  low_swing_rx U9 ( .i(n7), .o(n18) );
  low_swing_rx U10 ( .i(n8), .o(n19) );
  low_swing_rx U11 ( .i(n9), .o(n20) );
  NR2D1 U12 ( .A1(n22), .A2(n23), .ZN(N113) );
  NR2D1 U13 ( .A1(n22), .A2(n24), .ZN(N151) );
  NR4D0 U14 ( .A1(n3), .A2(n4), .A3(e_out_v), .A4(e[36]), .ZN(done) );
  low_swing_rx U15 ( .i(n2), .o(n15) );
  low_swing_rx U16 ( .i(n2), .o(n14) );
  low_swing_rx U17 ( .i(n12), .o(n6) );
  low_swing_rx U18 ( .i(n12), .o(n7) );
  low_swing_rx U19 ( .i(n12), .o(n8) );
  low_swing_rx U20 ( .i(n11), .o(n9) );
  low_swing_rx U21 ( .i(n10), .o(n22) );
  low_swing_rx U22 ( .i(n11), .o(n10) );
  INVD1 U23 ( .I(s[36]), .ZN(n23) );
  INVD1 U24 ( .I(o_v_c), .ZN(n24) );
  INR2D0 U25 ( .A1(e[34]), .B1(n19), .ZN(N148) );
  INR2D0 U26 ( .A1(e[35]), .B1(n19), .ZN(N149) );
  INR2D0 U27 ( .A1(e[0]), .B1(n15), .ZN(N114) );
  INR2D0 U28 ( .A1(e[1]), .B1(n15), .ZN(N115) );
  INR2D0 U29 ( .A1(e[2]), .B1(n15), .ZN(N116) );
  INR2D0 U30 ( .A1(e[3]), .B1(n14), .ZN(N117) );
  INR2D0 U31 ( .A1(e[4]), .B1(n15), .ZN(N118) );
  INR2D0 U32 ( .A1(e[5]), .B1(n14), .ZN(N119) );
  INR2D0 U33 ( .A1(e[6]), .B1(n14), .ZN(N120) );
  INR2D0 U34 ( .A1(e[7]), .B1(n14), .ZN(N121) );
  INR2D0 U35 ( .A1(e[8]), .B1(n14), .ZN(N122) );
  INR2D0 U36 ( .A1(e[9]), .B1(n14), .ZN(N123) );
  INR2D0 U37 ( .A1(e[10]), .B1(n14), .ZN(N124) );
  INR2D0 U38 ( .A1(e[11]), .B1(n14), .ZN(N125) );
  INR2D0 U39 ( .A1(e[12]), .B1(n18), .ZN(N126) );
  INR2D0 U40 ( .A1(e[13]), .B1(n18), .ZN(N127) );
  INR2D0 U41 ( .A1(e[14]), .B1(n17), .ZN(N128) );
  INR2D0 U42 ( .A1(e[15]), .B1(n18), .ZN(N129) );
  INR2D0 U43 ( .A1(e[16]), .B1(n17), .ZN(N130) );
  INR2D0 U44 ( .A1(e[17]), .B1(n17), .ZN(N131) );
  INR2D0 U45 ( .A1(e[18]), .B1(n17), .ZN(N132) );
  INR2D0 U46 ( .A1(e[19]), .B1(n17), .ZN(N133) );
  INR2D0 U47 ( .A1(e[20]), .B1(n17), .ZN(N134) );
  INR2D0 U48 ( .A1(e[21]), .B1(n17), .ZN(N135) );
  INR2D0 U49 ( .A1(e[22]), .B1(n17), .ZN(N136) );
  INR2D0 U50 ( .A1(e[23]), .B1(n17), .ZN(N137) );
  INR2D0 U51 ( .A1(e[24]), .B1(n17), .ZN(N138) );
  INR2D0 U52 ( .A1(e[25]), .B1(n16), .ZN(N139) );
  INR2D0 U53 ( .A1(e[26]), .B1(n16), .ZN(N140) );
  INR2D0 U54 ( .A1(e[27]), .B1(n16), .ZN(N141) );
  INR2D0 U55 ( .A1(e[28]), .B1(n16), .ZN(N142) );
  INR2D0 U56 ( .A1(e[29]), .B1(n16), .ZN(N143) );
  INR2D0 U57 ( .A1(e[30]), .B1(n16), .ZN(N144) );
  INR2D0 U58 ( .A1(e[31]), .B1(n16), .ZN(N145) );
  INR2D0 U59 ( .A1(e[32]), .B1(n16), .ZN(N146) );
  INR2D0 U60 ( .A1(e[33]), .B1(n16), .ZN(N147) );
  INR2D0 U61 ( .A1(s[0]), .B1(n13), .ZN(N77) );
  INR2D0 U62 ( .A1(s[1]), .B1(n14), .ZN(N78) );
  INR2D0 U63 ( .A1(s[2]), .B1(n22), .ZN(N79) );
  INR2D0 U64 ( .A1(s[3]), .B1(n22), .ZN(N80) );
  INR2D0 U65 ( .A1(s[4]), .B1(n21), .ZN(N81) );
  INR2D0 U66 ( .A1(s[5]), .B1(n21), .ZN(N82) );
  INR2D0 U67 ( .A1(s[6]), .B1(n21), .ZN(N83) );
  INR2D0 U68 ( .A1(s[7]), .B1(n21), .ZN(N84) );
  INR2D0 U69 ( .A1(s[8]), .B1(n21), .ZN(N85) );
  INR2D0 U70 ( .A1(s[9]), .B1(n21), .ZN(N86) );
  INR2D0 U71 ( .A1(s[10]), .B1(n21), .ZN(N87) );
  INR2D0 U72 ( .A1(s[11]), .B1(n21), .ZN(N88) );
  INR2D0 U73 ( .A1(s[12]), .B1(n21), .ZN(N89) );
  INR2D0 U74 ( .A1(s[13]), .B1(n21), .ZN(N90) );
  INR2D0 U75 ( .A1(s[14]), .B1(n21), .ZN(N91) );
  INR2D0 U76 ( .A1(s[15]), .B1(n20), .ZN(N92) );
  INR2D0 U77 ( .A1(s[16]), .B1(n20), .ZN(N93) );
  INR2D0 U78 ( .A1(s[17]), .B1(n20), .ZN(N94) );
  INR2D0 U79 ( .A1(s[18]), .B1(n20), .ZN(N95) );
  INR2D0 U80 ( .A1(s[19]), .B1(n20), .ZN(N96) );
  INR2D0 U81 ( .A1(s[20]), .B1(n20), .ZN(N97) );
  INR2D0 U82 ( .A1(s[21]), .B1(n20), .ZN(N98) );
  INR2D0 U83 ( .A1(s[22]), .B1(n18), .ZN(N99) );
  INR2D0 U84 ( .A1(s[23]), .B1(n19), .ZN(N100) );
  INR2D0 U85 ( .A1(s[24]), .B1(n14), .ZN(N101) );
  INR2D0 U86 ( .A1(s[25]), .B1(n16), .ZN(N102) );
  INR2D0 U87 ( .A1(s[26]), .B1(n14), .ZN(N103) );
  INR2D0 U88 ( .A1(s[27]), .B1(n15), .ZN(N104) );
  INR2D0 U89 ( .A1(s[28]), .B1(n16), .ZN(N105) );
  INR2D0 U90 ( .A1(s[29]), .B1(n15), .ZN(N106) );
  INR2D0 U91 ( .A1(s[30]), .B1(n16), .ZN(N107) );
  INR2D0 U92 ( .A1(s[31]), .B1(n15), .ZN(N108) );
  INR2D0 U93 ( .A1(s[35]), .B1(n15), .ZN(N112) );
  INR2D0 U94 ( .A1(s[34]), .B1(n15), .ZN(N111) );
  INR2D0 U95 ( .A1(s[32]), .B1(n15), .ZN(N109) );
  INR2D0 U96 ( .A1(s[33]), .B1(n15), .ZN(N110) );
  IND4D1 U97 ( .A1(o_v), .B1(n23), .B2(n24), .B3(n5), .ZN(n3) );
  NR3D0 U98 ( .A1(s_out_v), .A2(w_in_v), .A3(w[36]), .ZN(n5) );
  low_swing_rx U99 ( .i(n13), .o(n2) );
  low_swing_rx U100 ( .i(rst), .o(n13) );
  low_swing_rx U101 ( .i(rst), .o(n12) );
  low_swing_rx U102 ( .i(rst), .o(n11) );
  TIEL U103 ( .ZN(net2568) );
endmodule


module token_bucket_SIGMA3_RATE20_4 ( clk, rst, consume, token_available );
  input clk, rst, consume;
  output token_available;
  wire   N4, N5, N6, N7, N8, N9, N34, N35, N36, N37, N38, \r62/carry[4] ,
         \r62/carry[3] , \r62/carry[2] , n1, n2, n3, n11, n12, n13, n14, n15,
         n16, n17;
  wire   [4:0] rate_counter;
  wire   [1:0] number_tokens;

  OR2D1 U3 ( .A1(number_tokens[0]), .A2(number_tokens[1]), .Z(token_available)
         );
  CKXOR2D1 U6 ( .A1(n14), .A2(number_tokens[1]), .Z(n16) );
  XNR2D1 U11 ( .A1(number_tokens[0]), .A2(N9), .ZN(n13) );
  DFQD1 \number_tokens_reg[0]  ( .D(n11), .CP(clk), .Q(number_tokens[0]) );
  DFQD1 \number_tokens_reg[1]  ( .D(n12), .CP(clk), .Q(number_tokens[1]) );
  DFQD1 \rate_counter_reg[4]  ( .D(N38), .CP(clk), .Q(rate_counter[4]) );
  DFQD1 \rate_counter_reg[3]  ( .D(N37), .CP(clk), .Q(rate_counter[3]) );
  DFQD1 \rate_counter_reg[2]  ( .D(N36), .CP(clk), .Q(rate_counter[2]) );
  DFQD1 \rate_counter_reg[1]  ( .D(N35), .CP(clk), .Q(rate_counter[1]) );
  DFQD1 \rate_counter_reg[0]  ( .D(N34), .CP(clk), .Q(rate_counter[0]) );
  ND2D1 U4 ( .A1(consume), .A2(n13), .ZN(n14) );
  OAI211D1 U5 ( .A1(consume), .A2(n13), .B(n14), .C(n15), .ZN(n11) );
  INVD1 U7 ( .I(n17), .ZN(n3) );
  INR2D1 U8 ( .A1(N8), .B1(n1), .ZN(N38) );
  INR2D1 U9 ( .A1(N7), .B1(n1), .ZN(N37) );
  INR2D1 U10 ( .A1(N6), .B1(n1), .ZN(N36) );
  INR2D1 U12 ( .A1(N5), .B1(n1), .ZN(N35) );
  INR2D1 U13 ( .A1(N4), .B1(n1), .ZN(N34) );
  OAI221D0 U14 ( .A1(consume), .A2(n17), .B1(n3), .B2(n16), .C(n15), .ZN(n12)
         );
  HA1D0 U15 ( .A(rate_counter[2]), .B(\r62/carry[2] ), .CO(\r62/carry[3] ), 
        .S(N6) );
  HA1D0 U16 ( .A(rate_counter[1]), .B(rate_counter[0]), .CO(\r62/carry[2] ), 
        .S(N5) );
  HA1D0 U17 ( .A(rate_counter[3]), .B(\r62/carry[3] ), .CO(\r62/carry[4] ), 
        .S(N7) );
  AOI21D1 U18 ( .A1(n3), .A2(number_tokens[1]), .B(n1), .ZN(n15) );
  ND2D1 U19 ( .A1(number_tokens[0]), .A2(N9), .ZN(n17) );
  INVD1 U20 ( .I(rate_counter[0]), .ZN(N4) );
  low_swing_rx U21 ( .i(rst), .o(n1) );
  CKXOR2D0 U22 ( .A1(\r62/carry[4] ), .A2(rate_counter[4]), .Z(N8) );
  CKND2D0 U23 ( .A1(N8), .A2(N6), .ZN(n2) );
  NR4D0 U24 ( .A1(n2), .A2(N4), .A3(N7), .A4(N5), .ZN(N9) );
endmodule


module client_SIGMA3_RATE20_VC_W3_X_W2_Y_W2_X0_Y3_D_W32_N_PACKETS128 ( clk, 
        rst, i_ack, i_v, i_vc, i_x, i_y, i_data, i_b, done, o_v, o_x, o_y, 
        o_data );
  output [2:0] i_vc;
  output [1:0] i_x;
  output [1:0] i_y;
  output [31:0] i_data;
  output [2:0] i_b;
  input [1:0] o_x;
  input [1:0] o_y;
  input [31:0] o_data;
  input clk, rst, i_ack, o_v;
  output i_v, done;
  wire   \*Logic0* , i_v, token_avail, n9, n10, n11, n12, n13, n14, n15, n16,
         n17, n18, n19, n20, n21, n22, n23, n24, n25, n26, n27, n28, n29, n30,
         n31, n32, n33, n34, n35, n36, n37, n38, n39, n40, n41, n42, n43, n44,
         n45, n46, n47, n48, n49, n50, n51, n52, n53, n54, n55, n56, n57, n58,
         n59, n60, n61, n62, n1, n2, n3, n4, n5, n6, n7, n8;
  assign done = \*Logic0* ;
  assign i_b[1] = \*Logic0* ;
  assign i_b[2] = \*Logic0* ;
  assign i_b[0] = i_v;

  MOAI22D1 U3 ( .A1(n9), .A2(n8), .B1(i_y[0]), .B2(n10), .ZN(n23) );
  CKXOR2D1 U4 ( .A1(n11), .A2(o_y[0]), .Z(n9) );
  MOAI22D1 U5 ( .A1(n12), .A2(n8), .B1(i_y[1]), .B2(n10), .ZN(n24) );
  CKXOR2D1 U6 ( .A1(o_y[1]), .A2(n13), .Z(n12) );
  MOAI22D1 U10 ( .A1(n16), .A2(n8), .B1(i_x[1]), .B2(n10), .ZN(n26) );
  CKXOR2D1 U11 ( .A1(o_x[1]), .A2(n17), .Z(n16) );
  CKXOR2D1 U17 ( .A1(n7), .A2(o_data[0]), .Z(n18) );
  AN2XD1 U51 ( .A1(o_v), .A2(n14), .Z(n21) );
  AO21D1 U52 ( .A1(n7), .A2(n14), .B(n10), .Z(n62) );
  token_bucket_SIGMA3_RATE20_4 regulator ( .clk(clk), .rst(rst), .consume(n7), 
        .token_available(token_avail) );
  DFQD1 \i_vc_r_reg[2]  ( .D(n29), .CP(clk), .Q(i_vc[2]) );
  DFQD1 \i_vc_r_reg[1]  ( .D(n28), .CP(clk), .Q(i_vc[1]) );
  DFQD1 \i_vc_r_reg[0]  ( .D(n27), .CP(clk), .Q(i_vc[0]) );
  DFQD1 \i_d_r_reg[31]  ( .D(n30), .CP(clk), .Q(i_data[31]) );
  DFQD1 \i_d_r_reg[30]  ( .D(n31), .CP(clk), .Q(i_data[30]) );
  DFQD1 \i_d_r_reg[29]  ( .D(n32), .CP(clk), .Q(i_data[29]) );
  DFQD1 \i_d_r_reg[28]  ( .D(n33), .CP(clk), .Q(i_data[28]) );
  DFQD1 \i_d_r_reg[27]  ( .D(n34), .CP(clk), .Q(i_data[27]) );
  DFQD1 \i_d_r_reg[26]  ( .D(n35), .CP(clk), .Q(i_data[26]) );
  DFQD1 \i_d_r_reg[25]  ( .D(n36), .CP(clk), .Q(i_data[25]) );
  DFQD1 \i_d_r_reg[24]  ( .D(n37), .CP(clk), .Q(i_data[24]) );
  DFQD1 \i_d_r_reg[23]  ( .D(n38), .CP(clk), .Q(i_data[23]) );
  DFQD1 \i_d_r_reg[22]  ( .D(n39), .CP(clk), .Q(i_data[22]) );
  DFQD1 \i_d_r_reg[21]  ( .D(n40), .CP(clk), .Q(i_data[21]) );
  DFQD1 \i_d_r_reg[20]  ( .D(n41), .CP(clk), .Q(i_data[20]) );
  DFQD1 \i_d_r_reg[19]  ( .D(n42), .CP(clk), .Q(i_data[19]) );
  DFQD1 \i_d_r_reg[18]  ( .D(n43), .CP(clk), .Q(i_data[18]) );
  DFQD1 \i_d_r_reg[17]  ( .D(n44), .CP(clk), .Q(i_data[17]) );
  DFQD1 \i_d_r_reg[16]  ( .D(n45), .CP(clk), .Q(i_data[16]) );
  DFQD1 \i_d_r_reg[15]  ( .D(n46), .CP(clk), .Q(i_data[15]) );
  DFQD1 \i_d_r_reg[14]  ( .D(n47), .CP(clk), .Q(i_data[14]) );
  DFQD1 \i_d_r_reg[13]  ( .D(n48), .CP(clk), .Q(i_data[13]) );
  DFQD1 \i_d_r_reg[12]  ( .D(n49), .CP(clk), .Q(i_data[12]) );
  DFQD1 \i_d_r_reg[11]  ( .D(n50), .CP(clk), .Q(i_data[11]) );
  DFQD1 \i_d_r_reg[10]  ( .D(n51), .CP(clk), .Q(i_data[10]) );
  DFQD1 \i_d_r_reg[9]  ( .D(n52), .CP(clk), .Q(i_data[9]) );
  DFQD1 \i_d_r_reg[8]  ( .D(n53), .CP(clk), .Q(i_data[8]) );
  DFQD1 \i_d_r_reg[7]  ( .D(n54), .CP(clk), .Q(i_data[7]) );
  DFQD1 \i_d_r_reg[6]  ( .D(n55), .CP(clk), .Q(i_data[6]) );
  DFQD1 \i_d_r_reg[5]  ( .D(n56), .CP(clk), .Q(i_data[5]) );
  DFQD1 \i_d_r_reg[4]  ( .D(n57), .CP(clk), .Q(i_data[4]) );
  DFQD1 \i_d_r_reg[3]  ( .D(n58), .CP(clk), .Q(i_data[3]) );
  DFQD1 \i_d_r_reg[2]  ( .D(n59), .CP(clk), .Q(i_data[2]) );
  DFQD1 \i_d_r_reg[1]  ( .D(n60), .CP(clk), .Q(i_data[1]) );
  DFQD1 \i_d_r_reg[0]  ( .D(n61), .CP(clk), .Q(i_data[0]) );
  DFQD1 \i_y_r_reg[1]  ( .D(n24), .CP(clk), .Q(i_y[1]) );
  DFQD1 \i_y_r_reg[0]  ( .D(n23), .CP(clk), .Q(i_y[0]) );
  DFQD1 \i_x_r_reg[1]  ( .D(n26), .CP(clk), .Q(i_x[1]) );
  DFQD1 \i_x_r_reg[0]  ( .D(n25), .CP(clk), .Q(i_x[0]) );
  DFQD1 waiting_for_ack_reg ( .D(n62), .CP(clk), .Q(i_v) );
  low_swing_rx U7 ( .i(n21), .o(n1) );
  low_swing_rx U8 ( .i(n21), .o(n2) );
  low_swing_rx U9 ( .i(n21), .o(n3) );
  low_swing_rx U12 ( .i(n20), .o(n6) );
  low_swing_rx U13 ( .i(n20), .o(n5) );
  low_swing_rx U14 ( .i(n20), .o(n4) );
  INVD1 U15 ( .I(n11), .ZN(n7) );
  OAI21D1 U16 ( .A1(n7), .A2(n18), .B(n14), .ZN(n19) );
  INVD1 U18 ( .I(n14), .ZN(n8) );
  INR2D1 U19 ( .A1(n22), .B1(rst), .ZN(n14) );
  IND2D1 U20 ( .A1(i_ack), .B1(i_v), .ZN(n22) );
  AO22D0 U21 ( .A1(i_data[1]), .A2(n6), .B1(o_data[1]), .B2(n1), .Z(n60) );
  AO22D0 U22 ( .A1(i_data[2]), .A2(n6), .B1(o_data[2]), .B2(n1), .Z(n59) );
  AO22D0 U23 ( .A1(i_data[3]), .A2(n6), .B1(o_data[3]), .B2(n1), .Z(n58) );
  AO22D0 U24 ( .A1(i_data[4]), .A2(n6), .B1(o_data[4]), .B2(n1), .Z(n57) );
  AO22D0 U25 ( .A1(i_data[5]), .A2(n6), .B1(o_data[5]), .B2(n1), .Z(n56) );
  AO22D0 U26 ( .A1(i_data[6]), .A2(n6), .B1(o_data[6]), .B2(n1), .Z(n55) );
  AO22D0 U27 ( .A1(i_data[7]), .A2(n6), .B1(o_data[7]), .B2(n1), .Z(n54) );
  AO22D0 U28 ( .A1(i_data[8]), .A2(n5), .B1(o_data[8]), .B2(n1), .Z(n53) );
  AO22D0 U29 ( .A1(i_data[9]), .A2(n5), .B1(o_data[9]), .B2(n1), .Z(n52) );
  AO22D0 U30 ( .A1(i_data[10]), .A2(n5), .B1(o_data[10]), .B2(n1), .Z(n51) );
  AO22D0 U31 ( .A1(i_data[11]), .A2(n5), .B1(o_data[11]), .B2(n1), .Z(n50) );
  AO22D0 U32 ( .A1(i_data[12]), .A2(n5), .B1(o_data[12]), .B2(n1), .Z(n49) );
  AO22D0 U33 ( .A1(i_data[13]), .A2(n5), .B1(o_data[13]), .B2(n2), .Z(n48) );
  AO22D0 U34 ( .A1(i_data[14]), .A2(n5), .B1(o_data[14]), .B2(n2), .Z(n47) );
  AO22D0 U35 ( .A1(i_data[15]), .A2(n5), .B1(o_data[15]), .B2(n2), .Z(n46) );
  AO22D0 U36 ( .A1(i_data[16]), .A2(n5), .B1(o_data[16]), .B2(n2), .Z(n45) );
  AO22D0 U37 ( .A1(i_data[17]), .A2(n5), .B1(o_data[17]), .B2(n2), .Z(n44) );
  AO22D0 U38 ( .A1(i_data[18]), .A2(n5), .B1(o_data[18]), .B2(n2), .Z(n43) );
  AO22D0 U39 ( .A1(i_data[19]), .A2(n5), .B1(o_data[19]), .B2(n2), .Z(n42) );
  AO22D0 U40 ( .A1(i_data[20]), .A2(n4), .B1(o_data[20]), .B2(n2), .Z(n41) );
  AO22D0 U41 ( .A1(i_data[21]), .A2(n4), .B1(o_data[21]), .B2(n2), .Z(n40) );
  AO22D0 U42 ( .A1(i_data[22]), .A2(n4), .B1(o_data[22]), .B2(n2), .Z(n39) );
  AO22D0 U43 ( .A1(i_data[23]), .A2(n4), .B1(o_data[23]), .B2(n2), .Z(n38) );
  AO22D0 U44 ( .A1(i_data[24]), .A2(n4), .B1(o_data[24]), .B2(n2), .Z(n37) );
  AO22D0 U45 ( .A1(i_data[25]), .A2(n4), .B1(o_data[25]), .B2(n2), .Z(n36) );
  AO22D0 U46 ( .A1(i_data[26]), .A2(n4), .B1(o_data[26]), .B2(n3), .Z(n35) );
  AO22D0 U47 ( .A1(i_data[27]), .A2(n4), .B1(o_data[27]), .B2(n3), .Z(n34) );
  AO22D0 U48 ( .A1(i_data[28]), .A2(n4), .B1(o_data[28]), .B2(n3), .Z(n33) );
  AO22D0 U49 ( .A1(i_data[29]), .A2(n4), .B1(o_data[29]), .B2(n3), .Z(n32) );
  AO22D0 U50 ( .A1(i_data[30]), .A2(n4), .B1(o_data[30]), .B2(n3), .Z(n31) );
  AO22D0 U53 ( .A1(i_data[31]), .A2(n4), .B1(o_data[31]), .B2(n3), .Z(n30) );
  AO22D0 U54 ( .A1(o_data[0]), .A2(n1), .B1(i_data[0]), .B2(n6), .Z(n61) );
  NR2D1 U55 ( .A1(rst), .A2(n14), .ZN(n20) );
  ND2D1 U56 ( .A1(token_avail), .A2(n22), .ZN(n11) );
  ND2D1 U57 ( .A1(n7), .A2(o_y[0]), .ZN(n13) );
  IOA21D1 U58 ( .A1(i_vc[1]), .A2(n10), .B(n19), .ZN(n28) );
  IOA21D1 U59 ( .A1(i_vc[2]), .A2(n10), .B(n19), .ZN(n29) );
  AO22D0 U60 ( .A1(n18), .A2(n14), .B1(i_vc[0]), .B2(n10), .Z(n27) );
  AO22D0 U61 ( .A1(i_x[0]), .A2(n10), .B1(n14), .B2(n15), .Z(n25) );
  XOR3D1 U62 ( .A1(o_x[0]), .A2(o_v), .A3(i_ack), .Z(n15) );
  NR2D1 U63 ( .A1(n22), .A2(rst), .ZN(n10) );
  ND2D1 U64 ( .A1(i_ack), .A2(o_v), .ZN(n17) );
  TIEL U65 ( .ZN(\*Logic0* ) );
endmodule


module dor_X_W2_Y_W2_X1_Y3 ( n_x, n_y, n_v, w_x, w_y, w_v, i_x, i_y, i_v, e_v, 
        s_v, o_v, n2s, w2s, w2e, i_ack );
  input [1:0] n_x;
  input [1:0] n_y;
  input [1:0] w_x;
  input [1:0] w_y;
  input [1:0] i_x;
  input [1:0] i_y;
  input n_v, w_v, i_v;
  output e_v, s_v, o_v, n2s, w2s, w2e, i_ack;
  wire   i_v, n6, n7, n8, n9, n10, n11, n12, n13, n1, n2, n5, n14, n15;
  assign i_ack = i_v;

  AN2XD1 U6 ( .A1(w_y[0]), .A2(w_y[1]), .Z(n7) );
  IND4D0 U3 ( .A1(n_x[1]), .B1(n_x[0]), .B2(n_y[1]), .B3(n_y[0]), .ZN(n9) );
  INVD1 U4 ( .I(n1), .ZN(w2s) );
  ND2D1 U5 ( .A1(n10), .A2(n11), .ZN(n8) );
  OR2D1 U7 ( .A1(n14), .A2(n13), .Z(n1) );
  OAI21D1 U8 ( .A1(n14), .A2(n2), .B(n6), .ZN(w2e) );
  OAI211D1 U9 ( .A1(n10), .A2(n5), .B(n6), .C(n2), .ZN(e_v) );
  INVD1 U10 ( .I(n2s), .ZN(n2) );
  ND3D1 U11 ( .A1(i_y[0]), .A2(n10), .A3(i_y[1]), .ZN(n11) );
  INR2D1 U12 ( .A1(i_x[0]), .B1(i_x[1]), .ZN(n10) );
  OAI222D0 U13 ( .A1(n7), .A2(n1), .B1(n5), .B2(n8), .C1(n15), .C2(n2), .ZN(
        s_v) );
  INVD1 U14 ( .I(n9), .ZN(n15) );
  OAI222D0 U15 ( .A1(n1), .A2(n12), .B1(n5), .B2(n11), .C1(n2), .C2(n9), .ZN(
        o_v) );
  ND2D1 U16 ( .A1(w_y[1]), .A2(w_y[0]), .ZN(n12) );
  IND2D1 U17 ( .A1(w_x[1]), .B1(w_x[0]), .ZN(n13) );
  INVD1 U18 ( .I(w_v), .ZN(n14) );
  ND2D1 U19 ( .A1(w_v), .A2(n13), .ZN(n6) );
  low_swing_rx U20 ( .i(n_v), .o(n2s) );
  INVD1 U21 ( .I(i_v), .ZN(n5) );
endmodule


module torus_switch_X_W2_Y_W2_D_W32_X1_Y3 ( clk, rst, n_in_v, n_in_x, n_in_y, 
        n_in_data, w_in_v, w_in_x, w_in_y, w_in_data, i_v, i_x, i_y, i_data, 
        i_ack, o_v, s_out_v, s_out_x, s_out_y, s_out_data, e_out_v, e_out_x, 
        e_out_y, e_out_data, done );
  input [1:0] n_in_x;
  input [1:0] n_in_y;
  input [31:0] n_in_data;
  input [1:0] w_in_x;
  input [1:0] w_in_y;
  input [31:0] w_in_data;
  input [1:0] i_x;
  input [1:0] i_y;
  input [31:0] i_data;
  output [1:0] s_out_x;
  output [1:0] s_out_y;
  output [31:0] s_out_data;
  output [1:0] e_out_x;
  output [1:0] e_out_y;
  output [31:0] e_out_data;
  input clk, rst, n_in_v, w_in_v, i_v;
  output i_ack, o_v, s_out_v, e_out_v, done;
  wire   o_v_c, n2s, w2s, w2e, N77, N78, N79, N80, N81, N82, N83, N84, N85,
         N86, N87, N88, N89, N90, N91, N92, N93, N94, N95, N96, N97, N98, N99,
         N100, N101, N102, N103, N104, N105, N106, N107, N108, N109, N110,
         N111, N112, N113, N114, N115, N116, N117, N118, N119, N120, N121,
         N122, N123, N124, N125, N126, N127, N128, N129, N130, N131, N132,
         N133, N134, N135, N136, N137, N138, N139, N140, N141, N142, N143,
         N144, N145, N146, N147, N148, N149, N150, N151, net2496, n3, n4, n5,
         n1, n2, n6, n7, n8, n9, n10, n11, n12, n13, n14, n15, n16, n17, n18,
         n19, n20, n21, n22, n23, n24;
  wire   [36:0] n;
  wire   [36:0] w;
  tri   [36:0] e;
  tri   [36:0] s;

  torus_xbar_1b \genblk1[0].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[0]), .p2e(
        net2496), .p2s(net2496), .pi(i_data[0]), .w2e(w2e), .w2s(w2s), .wi(
        w[0]), .eo(e[0]), .so(s[0]) );
  torus_xbar_1b \genblk1[1].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[1]), .p2e(
        net2496), .p2s(net2496), .pi(i_data[1]), .w2e(w2e), .w2s(w2s), .wi(
        w[1]), .eo(e[1]), .so(s[1]) );
  torus_xbar_1b \genblk1[2].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[2]), .p2e(
        net2496), .p2s(net2496), .pi(i_data[2]), .w2e(w2e), .w2s(w2s), .wi(
        w[2]), .eo(e[2]), .so(s[2]) );
  torus_xbar_1b \genblk1[3].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[3]), .p2e(
        net2496), .p2s(net2496), .pi(i_data[3]), .w2e(w2e), .w2s(w2s), .wi(
        w[3]), .eo(e[3]), .so(s[3]) );
  torus_xbar_1b \genblk1[4].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[4]), .p2e(
        net2496), .p2s(net2496), .pi(i_data[4]), .w2e(w2e), .w2s(w2s), .wi(
        w[4]), .eo(e[4]), .so(s[4]) );
  torus_xbar_1b \genblk1[5].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[5]), .p2e(
        net2496), .p2s(net2496), .pi(i_data[5]), .w2e(w2e), .w2s(w2s), .wi(
        w[5]), .eo(e[5]), .so(s[5]) );
  torus_xbar_1b \genblk1[6].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[6]), .p2e(
        net2496), .p2s(net2496), .pi(i_data[6]), .w2e(w2e), .w2s(w2s), .wi(
        w[6]), .eo(e[6]), .so(s[6]) );
  torus_xbar_1b \genblk1[7].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[7]), .p2e(
        net2496), .p2s(net2496), .pi(i_data[7]), .w2e(w2e), .w2s(w2s), .wi(
        w[7]), .eo(e[7]), .so(s[7]) );
  torus_xbar_1b \genblk1[8].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[8]), .p2e(
        net2496), .p2s(net2496), .pi(i_data[8]), .w2e(w2e), .w2s(w2s), .wi(
        w[8]), .eo(e[8]), .so(s[8]) );
  torus_xbar_1b \genblk1[9].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[9]), .p2e(
        net2496), .p2s(net2496), .pi(i_data[9]), .w2e(w2e), .w2s(w2s), .wi(
        w[9]), .eo(e[9]), .so(s[9]) );
  torus_xbar_1b \genblk1[10].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[10]), .p2e(
        net2496), .p2s(net2496), .pi(i_data[10]), .w2e(w2e), .w2s(w2s), .wi(
        w[10]), .eo(e[10]), .so(s[10]) );
  torus_xbar_1b \genblk1[11].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[11]), .p2e(
        net2496), .p2s(net2496), .pi(i_data[11]), .w2e(w2e), .w2s(w2s), .wi(
        w[11]), .eo(e[11]), .so(s[11]) );
  torus_xbar_1b \genblk1[12].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[12]), .p2e(
        net2496), .p2s(net2496), .pi(i_data[12]), .w2e(w2e), .w2s(w2s), .wi(
        w[12]), .eo(e[12]), .so(s[12]) );
  torus_xbar_1b \genblk1[13].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[13]), .p2e(
        net2496), .p2s(net2496), .pi(i_data[13]), .w2e(w2e), .w2s(w2s), .wi(
        w[13]), .eo(e[13]), .so(s[13]) );
  torus_xbar_1b \genblk1[14].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[14]), .p2e(
        net2496), .p2s(net2496), .pi(i_data[14]), .w2e(w2e), .w2s(w2s), .wi(
        w[14]), .eo(e[14]), .so(s[14]) );
  torus_xbar_1b \genblk1[15].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[15]), .p2e(
        net2496), .p2s(net2496), .pi(i_data[15]), .w2e(w2e), .w2s(w2s), .wi(
        w[15]), .eo(e[15]), .so(s[15]) );
  torus_xbar_1b \genblk1[16].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[16]), .p2e(
        net2496), .p2s(net2496), .pi(i_data[16]), .w2e(w2e), .w2s(w2s), .wi(
        w[16]), .eo(e[16]), .so(s[16]) );
  torus_xbar_1b \genblk1[17].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[17]), .p2e(
        net2496), .p2s(net2496), .pi(i_data[17]), .w2e(w2e), .w2s(w2s), .wi(
        w[17]), .eo(e[17]), .so(s[17]) );
  torus_xbar_1b \genblk1[18].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[18]), .p2e(
        net2496), .p2s(net2496), .pi(i_data[18]), .w2e(w2e), .w2s(w2s), .wi(
        w[18]), .eo(e[18]), .so(s[18]) );
  torus_xbar_1b \genblk1[19].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[19]), .p2e(
        net2496), .p2s(net2496), .pi(i_data[19]), .w2e(w2e), .w2s(w2s), .wi(
        w[19]), .eo(e[19]), .so(s[19]) );
  torus_xbar_1b \genblk1[20].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[20]), .p2e(
        net2496), .p2s(net2496), .pi(i_data[20]), .w2e(w2e), .w2s(w2s), .wi(
        w[20]), .eo(e[20]), .so(s[20]) );
  torus_xbar_1b \genblk1[21].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[21]), .p2e(
        net2496), .p2s(net2496), .pi(i_data[21]), .w2e(w2e), .w2s(w2s), .wi(
        w[21]), .eo(e[21]), .so(s[21]) );
  torus_xbar_1b \genblk1[22].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[22]), .p2e(
        net2496), .p2s(net2496), .pi(i_data[22]), .w2e(w2e), .w2s(w2s), .wi(
        w[22]), .eo(e[22]), .so(s[22]) );
  torus_xbar_1b \genblk1[23].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[23]), .p2e(
        net2496), .p2s(net2496), .pi(i_data[23]), .w2e(w2e), .w2s(w2s), .wi(
        w[23]), .eo(e[23]), .so(s[23]) );
  torus_xbar_1b \genblk1[24].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[24]), .p2e(
        net2496), .p2s(net2496), .pi(i_data[24]), .w2e(w2e), .w2s(w2s), .wi(
        w[24]), .eo(e[24]), .so(s[24]) );
  torus_xbar_1b \genblk1[25].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[25]), .p2e(
        net2496), .p2s(net2496), .pi(i_data[25]), .w2e(w2e), .w2s(w2s), .wi(
        w[25]), .eo(e[25]), .so(s[25]) );
  torus_xbar_1b \genblk1[26].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[26]), .p2e(
        net2496), .p2s(net2496), .pi(i_data[26]), .w2e(w2e), .w2s(w2s), .wi(
        w[26]), .eo(e[26]), .so(s[26]) );
  torus_xbar_1b \genblk1[27].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[27]), .p2e(
        net2496), .p2s(net2496), .pi(i_data[27]), .w2e(w2e), .w2s(w2s), .wi(
        w[27]), .eo(e[27]), .so(s[27]) );
  torus_xbar_1b \genblk1[28].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[28]), .p2e(
        net2496), .p2s(net2496), .pi(i_data[28]), .w2e(w2e), .w2s(w2s), .wi(
        w[28]), .eo(e[28]), .so(s[28]) );
  torus_xbar_1b \genblk1[29].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[29]), .p2e(
        net2496), .p2s(net2496), .pi(i_data[29]), .w2e(w2e), .w2s(w2s), .wi(
        w[29]), .eo(e[29]), .so(s[29]) );
  torus_xbar_1b \genblk1[30].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[30]), .p2e(
        net2496), .p2s(net2496), .pi(i_data[30]), .w2e(w2e), .w2s(w2s), .wi(
        w[30]), .eo(e[30]), .so(s[30]) );
  torus_xbar_1b \genblk1[31].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[31]), .p2e(
        net2496), .p2s(net2496), .pi(i_data[31]), .w2e(w2e), .w2s(w2s), .wi(
        w[31]), .eo(e[31]), .so(s[31]) );
  torus_xbar_1b \genblk1[32].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[32]), .p2e(
        net2496), .p2s(net2496), .pi(i_y[0]), .w2e(w2e), .w2s(w2s), .wi(w[32]), 
        .eo(e[32]), .so(s[32]) );
  torus_xbar_1b \genblk1[33].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[33]), .p2e(
        net2496), .p2s(net2496), .pi(i_y[1]), .w2e(w2e), .w2s(w2s), .wi(w[33]), 
        .eo(e[33]), .so(s[33]) );
  torus_xbar_1b \genblk1[34].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[34]), .p2e(
        net2496), .p2s(net2496), .pi(i_x[0]), .w2e(w2e), .w2s(w2s), .wi(w[34]), 
        .eo(e[34]), .so(s[34]) );
  torus_xbar_1b \genblk1[35].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[35]), .p2e(
        net2496), .p2s(net2496), .pi(i_x[1]), .w2e(w2e), .w2s(w2s), .wi(w[35]), 
        .eo(e[35]), .so(s[35]) );
  OR3D1 U4 ( .A1(n_in_v), .A2(n[36]), .A3(i_v), .Z(n4) );
  dor_X_W2_Y_W2_X1_Y3 u_dor ( .n_x(n[35:34]), .n_y(n[33:32]), .n_v(n[36]), 
        .w_x(w[35:34]), .w_y(w[33:32]), .w_v(w[36]), .i_x(i_x), .i_y(i_y), 
        .i_v(i_v), .e_v(e[36]), .s_v(s[36]), .o_v(o_v_c), .n2s(n2s), .w2s(w2s), 
        .w2e(w2e), .i_ack(i_ack) );
  DFQD1 o_v_reg ( .D(N151), .CP(clk), .Q(o_v) );
  DFQD1 \s_out_data_reg[6]  ( .D(N83), .CP(clk), .Q(s_out_data[6]) );
  DFQD1 \s_out_data_reg[31]  ( .D(N108), .CP(clk), .Q(s_out_data[31]) );
  DFQD1 \s_out_data_reg[30]  ( .D(N107), .CP(clk), .Q(s_out_data[30]) );
  DFQD1 \s_out_data_reg[29]  ( .D(N106), .CP(clk), .Q(s_out_data[29]) );
  DFQD1 \s_out_data_reg[28]  ( .D(N105), .CP(clk), .Q(s_out_data[28]) );
  DFQD1 \s_out_data_reg[27]  ( .D(N104), .CP(clk), .Q(s_out_data[27]) );
  DFQD1 \s_out_data_reg[26]  ( .D(N103), .CP(clk), .Q(s_out_data[26]) );
  DFQD1 \s_out_data_reg[25]  ( .D(N102), .CP(clk), .Q(s_out_data[25]) );
  DFQD1 \s_out_data_reg[24]  ( .D(N101), .CP(clk), .Q(s_out_data[24]) );
  DFQD1 \s_out_data_reg[23]  ( .D(N100), .CP(clk), .Q(s_out_data[23]) );
  DFQD1 \s_out_data_reg[22]  ( .D(N99), .CP(clk), .Q(s_out_data[22]) );
  DFQD1 \s_out_data_reg[21]  ( .D(N98), .CP(clk), .Q(s_out_data[21]) );
  DFQD1 \s_out_data_reg[20]  ( .D(N97), .CP(clk), .Q(s_out_data[20]) );
  DFQD1 \s_out_data_reg[19]  ( .D(N96), .CP(clk), .Q(s_out_data[19]) );
  DFQD1 \s_out_data_reg[18]  ( .D(N95), .CP(clk), .Q(s_out_data[18]) );
  DFQD1 \s_out_data_reg[17]  ( .D(N94), .CP(clk), .Q(s_out_data[17]) );
  DFQD1 \s_out_data_reg[16]  ( .D(N93), .CP(clk), .Q(s_out_data[16]) );
  DFQD1 \s_out_data_reg[15]  ( .D(N92), .CP(clk), .Q(s_out_data[15]) );
  DFQD1 \s_out_data_reg[14]  ( .D(N91), .CP(clk), .Q(s_out_data[14]) );
  DFQD1 \s_out_data_reg[13]  ( .D(N90), .CP(clk), .Q(s_out_data[13]) );
  DFQD1 \s_out_data_reg[12]  ( .D(N89), .CP(clk), .Q(s_out_data[12]) );
  DFQD1 \s_out_data_reg[11]  ( .D(N88), .CP(clk), .Q(s_out_data[11]) );
  DFQD1 \s_out_data_reg[10]  ( .D(N87), .CP(clk), .Q(s_out_data[10]) );
  DFQD1 \s_out_data_reg[9]  ( .D(N86), .CP(clk), .Q(s_out_data[9]) );
  DFQD1 \s_out_data_reg[8]  ( .D(N85), .CP(clk), .Q(s_out_data[8]) );
  DFQD1 \s_out_data_reg[7]  ( .D(N84), .CP(clk), .Q(s_out_data[7]) );
  DFQD1 \s_out_data_reg[5]  ( .D(N82), .CP(clk), .Q(s_out_data[5]) );
  DFQD1 \s_out_data_reg[4]  ( .D(N81), .CP(clk), .Q(s_out_data[4]) );
  DFQD1 \s_out_data_reg[3]  ( .D(N80), .CP(clk), .Q(s_out_data[3]) );
  DFQD1 \s_out_data_reg[2]  ( .D(N79), .CP(clk), .Q(s_out_data[2]) );
  DFQD1 \s_out_data_reg[1]  ( .D(N78), .CP(clk), .Q(s_out_data[1]) );
  DFQD1 \s_out_x_reg[0]  ( .D(N111), .CP(clk), .Q(s_out_x[0]) );
  DFQD1 \s_out_y_reg[1]  ( .D(N110), .CP(clk), .Q(s_out_y[1]) );
  DFQD1 \s_out_x_reg[1]  ( .D(N112), .CP(clk), .Q(s_out_x[1]) );
  DFQD1 \s_out_data_reg[0]  ( .D(N77), .CP(clk), .Q(s_out_data[0]) );
  DFQD1 \s_out_y_reg[0]  ( .D(N109), .CP(clk), .Q(s_out_y[0]) );
  DFQD1 s_out_v_reg ( .D(N113), .CP(clk), .Q(s_out_v) );
  DFQD1 \e_out_data_reg[31]  ( .D(N145), .CP(clk), .Q(e_out_data[31]) );
  DFQD1 \e_out_data_reg[30]  ( .D(N144), .CP(clk), .Q(e_out_data[30]) );
  DFQD1 \e_out_data_reg[29]  ( .D(N143), .CP(clk), .Q(e_out_data[29]) );
  DFQD1 \e_out_data_reg[28]  ( .D(N142), .CP(clk), .Q(e_out_data[28]) );
  DFQD1 \e_out_data_reg[27]  ( .D(N141), .CP(clk), .Q(e_out_data[27]) );
  DFQD1 \e_out_data_reg[26]  ( .D(N140), .CP(clk), .Q(e_out_data[26]) );
  DFQD1 \e_out_data_reg[25]  ( .D(N139), .CP(clk), .Q(e_out_data[25]) );
  DFQD1 \e_out_data_reg[24]  ( .D(N138), .CP(clk), .Q(e_out_data[24]) );
  DFQD1 \e_out_data_reg[23]  ( .D(N137), .CP(clk), .Q(e_out_data[23]) );
  DFQD1 \e_out_data_reg[22]  ( .D(N136), .CP(clk), .Q(e_out_data[22]) );
  DFQD1 \e_out_data_reg[21]  ( .D(N135), .CP(clk), .Q(e_out_data[21]) );
  DFQD1 \e_out_data_reg[20]  ( .D(N134), .CP(clk), .Q(e_out_data[20]) );
  DFQD1 \e_out_data_reg[19]  ( .D(N133), .CP(clk), .Q(e_out_data[19]) );
  DFQD1 \e_out_data_reg[18]  ( .D(N132), .CP(clk), .Q(e_out_data[18]) );
  DFQD1 \e_out_data_reg[17]  ( .D(N131), .CP(clk), .Q(e_out_data[17]) );
  DFQD1 \e_out_data_reg[16]  ( .D(N130), .CP(clk), .Q(e_out_data[16]) );
  DFQD1 \e_out_data_reg[15]  ( .D(N129), .CP(clk), .Q(e_out_data[15]) );
  DFQD1 \e_out_data_reg[14]  ( .D(N128), .CP(clk), .Q(e_out_data[14]) );
  DFQD1 \e_out_data_reg[13]  ( .D(N127), .CP(clk), .Q(e_out_data[13]) );
  DFQD1 \e_out_data_reg[12]  ( .D(N126), .CP(clk), .Q(e_out_data[12]) );
  DFQD1 \e_out_data_reg[11]  ( .D(N125), .CP(clk), .Q(e_out_data[11]) );
  DFQD1 \e_out_data_reg[10]  ( .D(N124), .CP(clk), .Q(e_out_data[10]) );
  DFQD1 \e_out_data_reg[9]  ( .D(N123), .CP(clk), .Q(e_out_data[9]) );
  DFQD1 \e_out_data_reg[8]  ( .D(N122), .CP(clk), .Q(e_out_data[8]) );
  DFQD1 \e_out_data_reg[7]  ( .D(N121), .CP(clk), .Q(e_out_data[7]) );
  DFQD1 \e_out_data_reg[6]  ( .D(N120), .CP(clk), .Q(e_out_data[6]) );
  DFQD1 \e_out_data_reg[5]  ( .D(N119), .CP(clk), .Q(e_out_data[5]) );
  DFQD1 \e_out_data_reg[4]  ( .D(N118), .CP(clk), .Q(e_out_data[4]) );
  DFQD1 \e_out_data_reg[3]  ( .D(N117), .CP(clk), .Q(e_out_data[3]) );
  DFQD1 \e_out_data_reg[2]  ( .D(N116), .CP(clk), .Q(e_out_data[2]) );
  DFQD1 \e_out_data_reg[1]  ( .D(N115), .CP(clk), .Q(e_out_data[1]) );
  DFQD1 \e_out_data_reg[0]  ( .D(N114), .CP(clk), .Q(e_out_data[0]) );
  DFQD1 \e_out_y_reg[1]  ( .D(N147), .CP(clk), .Q(e_out_y[1]) );
  DFQD1 \e_out_y_reg[0]  ( .D(N146), .CP(clk), .Q(e_out_y[0]) );
  DFQD1 \e_out_x_reg[1]  ( .D(N149), .CP(clk), .Q(e_out_x[1]) );
  DFQD1 \e_out_x_reg[0]  ( .D(N148), .CP(clk), .Q(e_out_x[0]) );
  DFQD1 e_out_v_reg ( .D(N150), .CP(clk), .Q(e_out_v) );
  DFKCNQD1 \w_reg[19]  ( .CN(n1), .D(w_in_data[19]), .CP(clk), .Q(w[19]) );
  DFKCNQD1 \w_reg[18]  ( .CN(n1), .D(w_in_data[18]), .CP(clk), .Q(w[18]) );
  DFKCNQD1 \w_reg[17]  ( .CN(n1), .D(w_in_data[17]), .CP(clk), .Q(w[17]) );
  DFKCNQD1 \w_reg[16]  ( .CN(n1), .D(w_in_data[16]), .CP(clk), .Q(w[16]) );
  DFKCNQD1 \w_reg[15]  ( .CN(n1), .D(w_in_data[15]), .CP(clk), .Q(w[15]) );
  DFKCNQD1 \w_reg[14]  ( .CN(n1), .D(w_in_data[14]), .CP(clk), .Q(w[14]) );
  DFKCNQD1 \w_reg[13]  ( .CN(n1), .D(w_in_data[13]), .CP(clk), .Q(w[13]) );
  DFKCNQD1 \w_reg[12]  ( .CN(n1), .D(w_in_data[12]), .CP(clk), .Q(w[12]) );
  DFKCNQD1 \w_reg[11]  ( .CN(n1), .D(w_in_data[11]), .CP(clk), .Q(w[11]) );
  DFKCNQD1 \w_reg[10]  ( .CN(n1), .D(w_in_data[10]), .CP(clk), .Q(w[10]) );
  DFKCNQD1 \w_reg[9]  ( .CN(n1), .D(w_in_data[9]), .CP(clk), .Q(w[9]) );
  DFKCNQD1 \w_reg[35]  ( .CN(n1), .D(w_in_x[1]), .CP(clk), .Q(w[35]) );
  DFKCNQD1 \w_reg[34]  ( .CN(n1), .D(w_in_x[0]), .CP(clk), .Q(w[34]) );
  DFKCNQD1 \w_reg[33]  ( .CN(n1), .D(w_in_y[1]), .CP(clk), .Q(w[33]) );
  DFKCNQD1 \w_reg[32]  ( .CN(n1), .D(w_in_y[0]), .CP(clk), .Q(w[32]) );
  DFKCNQD1 \w_reg[31]  ( .CN(n1), .D(w_in_data[31]), .CP(clk), .Q(w[31]) );
  DFKCNQD1 \w_reg[30]  ( .CN(n1), .D(w_in_data[30]), .CP(clk), .Q(w[30]) );
  DFKCNQD1 \w_reg[29]  ( .CN(n1), .D(w_in_data[29]), .CP(clk), .Q(w[29]) );
  DFKCNQD1 \w_reg[28]  ( .CN(n1), .D(w_in_data[28]), .CP(clk), .Q(w[28]) );
  DFKCNQD1 \w_reg[27]  ( .CN(n1), .D(w_in_data[27]), .CP(clk), .Q(w[27]) );
  DFKCNQD1 \w_reg[26]  ( .CN(n1), .D(w_in_data[26]), .CP(clk), .Q(w[26]) );
  DFKCNQD1 \w_reg[25]  ( .CN(n1), .D(w_in_data[25]), .CP(clk), .Q(w[25]) );
  DFKCNQD1 \w_reg[24]  ( .CN(n1), .D(w_in_data[24]), .CP(clk), .Q(w[24]) );
  DFKCNQD1 \w_reg[23]  ( .CN(n1), .D(w_in_data[23]), .CP(clk), .Q(w[23]) );
  DFKCNQD1 \w_reg[22]  ( .CN(n1), .D(w_in_data[22]), .CP(clk), .Q(w[22]) );
  DFKCNQD1 \w_reg[21]  ( .CN(n1), .D(w_in_data[21]), .CP(clk), .Q(w[21]) );
  DFKCNQD1 \w_reg[20]  ( .CN(n1), .D(w_in_data[20]), .CP(clk), .Q(w[20]) );
  DFKCNQD1 \w_reg[8]  ( .CN(n1), .D(w_in_data[8]), .CP(clk), .Q(w[8]) );
  DFKCNQD1 \w_reg[7]  ( .CN(n1), .D(w_in_data[7]), .CP(clk), .Q(w[7]) );
  DFKCNQD1 \w_reg[6]  ( .CN(n1), .D(w_in_data[6]), .CP(clk), .Q(w[6]) );
  DFKCNQD1 \w_reg[5]  ( .CN(n1), .D(w_in_data[5]), .CP(clk), .Q(w[5]) );
  DFKCNQD1 \w_reg[4]  ( .CN(n1), .D(w_in_data[4]), .CP(clk), .Q(w[4]) );
  DFKCNQD1 \w_reg[3]  ( .CN(n1), .D(w_in_data[3]), .CP(clk), .Q(w[3]) );
  DFKCNQD1 \w_reg[2]  ( .CN(n1), .D(w_in_data[2]), .CP(clk), .Q(w[2]) );
  DFKCNQD1 \w_reg[1]  ( .CN(n1), .D(w_in_data[1]), .CP(clk), .Q(w[1]) );
  DFKCNQD1 \w_reg[0]  ( .CN(n1), .D(w_in_data[0]), .CP(clk), .Q(w[0]) );
  DFKCNQD1 \n_reg[6]  ( .CN(n1), .D(n_in_data[6]), .CP(clk), .Q(n[6]) );
  DFKCNQD1 \n_reg[10]  ( .CN(n1), .D(n_in_data[10]), .CP(clk), .Q(n[10]) );
  DFKCNQD1 \n_reg[9]  ( .CN(n1), .D(n_in_data[9]), .CP(clk), .Q(n[9]) );
  DFKCNQD1 \n_reg[7]  ( .CN(n1), .D(n_in_data[7]), .CP(clk), .Q(n[7]) );
  DFKCNQD1 \n_reg[12]  ( .CN(n1), .D(n_in_data[12]), .CP(clk), .Q(n[12]) );
  DFKCNQD1 \n_reg[11]  ( .CN(n1), .D(n_in_data[11]), .CP(clk), .Q(n[11]) );
  DFKCNQD1 \n_reg[8]  ( .CN(n1), .D(n_in_data[8]), .CP(clk), .Q(n[8]) );
  DFKCNQD1 \n_reg[30]  ( .CN(n1), .D(n_in_data[30]), .CP(clk), .Q(n[30]) );
  DFKCNQD1 \n_reg[29]  ( .CN(n1), .D(n_in_data[29]), .CP(clk), .Q(n[29]) );
  DFKCNQD1 \n_reg[28]  ( .CN(n1), .D(n_in_data[28]), .CP(clk), .Q(n[28]) );
  DFKCNQD1 \n_reg[27]  ( .CN(n1), .D(n_in_data[27]), .CP(clk), .Q(n[27]) );
  DFKCNQD1 \n_reg[26]  ( .CN(n1), .D(n_in_data[26]), .CP(clk), .Q(n[26]) );
  DFKCNQD1 \n_reg[25]  ( .CN(n1), .D(n_in_data[25]), .CP(clk), .Q(n[25]) );
  DFKCNQD1 \n_reg[24]  ( .CN(n1), .D(n_in_data[24]), .CP(clk), .Q(n[24]) );
  DFKCNQD1 \n_reg[1]  ( .CN(n1), .D(n_in_data[1]), .CP(clk), .Q(n[1]) );
  DFKCNQD1 \n_reg[3]  ( .CN(n1), .D(n_in_data[3]), .CP(clk), .Q(n[3]) );
  DFKCNQD1 \n_reg[31]  ( .CN(n1), .D(n_in_data[31]), .CP(clk), .Q(n[31]) );
  DFKCNQD1 \n_reg[23]  ( .CN(n1), .D(n_in_data[23]), .CP(clk), .Q(n[23]) );
  DFKCNQD1 \n_reg[22]  ( .CN(n1), .D(n_in_data[22]), .CP(clk), .Q(n[22]) );
  DFKCNQD1 \n_reg[21]  ( .CN(n1), .D(n_in_data[21]), .CP(clk), .Q(n[21]) );
  DFKCNQD1 \n_reg[20]  ( .CN(n1), .D(n_in_data[20]), .CP(clk), .Q(n[20]) );
  DFKCNQD1 \n_reg[19]  ( .CN(n1), .D(n_in_data[19]), .CP(clk), .Q(n[19]) );
  DFKCNQD1 \n_reg[18]  ( .CN(n1), .D(n_in_data[18]), .CP(clk), .Q(n[18]) );
  DFKCNQD1 \n_reg[17]  ( .CN(n1), .D(n_in_data[17]), .CP(clk), .Q(n[17]) );
  DFKCNQD1 \n_reg[16]  ( .CN(n1), .D(n_in_data[16]), .CP(clk), .Q(n[16]) );
  DFKCNQD1 \n_reg[15]  ( .CN(n1), .D(n_in_data[15]), .CP(clk), .Q(n[15]) );
  DFKCNQD1 \n_reg[14]  ( .CN(n1), .D(n_in_data[14]), .CP(clk), .Q(n[14]) );
  DFKCNQD1 \n_reg[13]  ( .CN(n1), .D(n_in_data[13]), .CP(clk), .Q(n[13]) );
  DFKCNQD1 \n_reg[5]  ( .CN(n1), .D(n_in_data[5]), .CP(clk), .Q(n[5]) );
  DFKCNQD1 \n_reg[4]  ( .CN(n1), .D(n_in_data[4]), .CP(clk), .Q(n[4]) );
  DFKCNQD1 \n_reg[2]  ( .CN(n1), .D(n_in_data[2]), .CP(clk), .Q(n[2]) );
  DFKCNQD1 \n_reg[36]  ( .CN(n1), .D(n_in_v), .CP(clk), .Q(n[36]) );
  DFKCNQD1 \w_reg[36]  ( .CN(n1), .D(w_in_v), .CP(clk), .Q(w[36]) );
  DFKCNQD1 \n_reg[0]  ( .CN(n1), .D(n_in_data[0]), .CP(clk), .Q(n[0]) );
  DFKCNQD2 \n_reg[32]  ( .CN(n1), .D(n_in_y[0]), .CP(clk), .Q(n[32]) );
  DFKCNQD2 \n_reg[35]  ( .CN(n1), .D(n_in_x[1]), .CP(clk), .Q(n[35]) );
  DFKCNQD2 \n_reg[33]  ( .CN(n1), .D(n_in_y[1]), .CP(clk), .Q(n[33]) );
  DFKCNQD2 \n_reg[34]  ( .CN(n1), .D(n_in_x[0]), .CP(clk), .Q(n[34]) );
  INVD1 U3 ( .I(rst), .ZN(n1) );
  INR2D1 U5 ( .A1(e[36]), .B1(n19), .ZN(N150) );
  low_swing_rx U6 ( .i(n6), .o(n16) );
  low_swing_rx U7 ( .i(n9), .o(n21) );
  low_swing_rx U8 ( .i(n6), .o(n17) );
  low_swing_rx U9 ( .i(n7), .o(n18) );
  low_swing_rx U10 ( .i(n8), .o(n19) );
  low_swing_rx U11 ( .i(n9), .o(n20) );
  NR2D1 U12 ( .A1(n22), .A2(n23), .ZN(N113) );
  NR2D1 U13 ( .A1(n22), .A2(n24), .ZN(N151) );
  NR4D0 U14 ( .A1(n3), .A2(n4), .A3(e_out_v), .A4(e[36]), .ZN(done) );
  low_swing_rx U15 ( .i(n2), .o(n15) );
  low_swing_rx U16 ( .i(n2), .o(n14) );
  low_swing_rx U17 ( .i(n12), .o(n6) );
  low_swing_rx U18 ( .i(n12), .o(n7) );
  low_swing_rx U19 ( .i(n12), .o(n8) );
  low_swing_rx U20 ( .i(n11), .o(n9) );
  low_swing_rx U21 ( .i(n10), .o(n22) );
  low_swing_rx U22 ( .i(n11), .o(n10) );
  INVD1 U23 ( .I(s[36]), .ZN(n23) );
  INVD1 U24 ( .I(o_v_c), .ZN(n24) );
  INR2D0 U25 ( .A1(s[0]), .B1(n13), .ZN(N77) );
  INR2D0 U26 ( .A1(s[1]), .B1(n14), .ZN(N78) );
  INR2D0 U27 ( .A1(s[2]), .B1(n22), .ZN(N79) );
  INR2D0 U28 ( .A1(s[3]), .B1(n22), .ZN(N80) );
  INR2D0 U29 ( .A1(s[4]), .B1(n21), .ZN(N81) );
  INR2D0 U30 ( .A1(s[5]), .B1(n21), .ZN(N82) );
  INR2D0 U31 ( .A1(s[6]), .B1(n21), .ZN(N83) );
  INR2D0 U32 ( .A1(s[7]), .B1(n21), .ZN(N84) );
  INR2D0 U33 ( .A1(s[8]), .B1(n21), .ZN(N85) );
  INR2D0 U34 ( .A1(s[9]), .B1(n21), .ZN(N86) );
  INR2D0 U35 ( .A1(s[10]), .B1(n21), .ZN(N87) );
  INR2D0 U36 ( .A1(s[11]), .B1(n21), .ZN(N88) );
  INR2D0 U37 ( .A1(s[12]), .B1(n21), .ZN(N89) );
  INR2D0 U38 ( .A1(s[13]), .B1(n21), .ZN(N90) );
  INR2D0 U39 ( .A1(s[14]), .B1(n21), .ZN(N91) );
  INR2D0 U40 ( .A1(s[15]), .B1(n20), .ZN(N92) );
  INR2D0 U41 ( .A1(s[16]), .B1(n20), .ZN(N93) );
  INR2D0 U42 ( .A1(s[17]), .B1(n20), .ZN(N94) );
  INR2D0 U43 ( .A1(s[18]), .B1(n20), .ZN(N95) );
  INR2D0 U44 ( .A1(s[19]), .B1(n20), .ZN(N96) );
  INR2D0 U45 ( .A1(s[20]), .B1(n20), .ZN(N97) );
  INR2D0 U46 ( .A1(s[21]), .B1(n20), .ZN(N98) );
  INR2D0 U47 ( .A1(s[22]), .B1(n18), .ZN(N99) );
  INR2D0 U48 ( .A1(s[23]), .B1(n19), .ZN(N100) );
  INR2D0 U49 ( .A1(s[24]), .B1(n14), .ZN(N101) );
  INR2D0 U50 ( .A1(s[25]), .B1(n16), .ZN(N102) );
  INR2D0 U51 ( .A1(s[26]), .B1(n14), .ZN(N103) );
  INR2D0 U52 ( .A1(s[27]), .B1(n15), .ZN(N104) );
  INR2D0 U53 ( .A1(s[28]), .B1(n16), .ZN(N105) );
  INR2D0 U54 ( .A1(s[29]), .B1(n15), .ZN(N106) );
  INR2D0 U55 ( .A1(s[30]), .B1(n16), .ZN(N107) );
  INR2D0 U56 ( .A1(s[31]), .B1(n15), .ZN(N108) );
  INR2D0 U57 ( .A1(s[35]), .B1(n15), .ZN(N112) );
  INR2D0 U58 ( .A1(s[34]), .B1(n15), .ZN(N111) );
  INR2D0 U59 ( .A1(s[32]), .B1(n15), .ZN(N109) );
  INR2D0 U60 ( .A1(s[33]), .B1(n15), .ZN(N110) );
  INR2D0 U61 ( .A1(e[0]), .B1(n15), .ZN(N114) );
  INR2D0 U62 ( .A1(e[1]), .B1(n15), .ZN(N115) );
  INR2D0 U63 ( .A1(e[2]), .B1(n15), .ZN(N116) );
  INR2D0 U64 ( .A1(e[3]), .B1(n14), .ZN(N117) );
  INR2D0 U65 ( .A1(e[4]), .B1(n15), .ZN(N118) );
  INR2D0 U66 ( .A1(e[5]), .B1(n14), .ZN(N119) );
  INR2D0 U67 ( .A1(e[6]), .B1(n14), .ZN(N120) );
  INR2D0 U68 ( .A1(e[7]), .B1(n14), .ZN(N121) );
  INR2D0 U69 ( .A1(e[8]), .B1(n14), .ZN(N122) );
  INR2D0 U70 ( .A1(e[9]), .B1(n14), .ZN(N123) );
  INR2D0 U71 ( .A1(e[10]), .B1(n14), .ZN(N124) );
  INR2D0 U72 ( .A1(e[11]), .B1(n14), .ZN(N125) );
  INR2D0 U73 ( .A1(e[12]), .B1(n18), .ZN(N126) );
  INR2D0 U74 ( .A1(e[13]), .B1(n18), .ZN(N127) );
  INR2D0 U75 ( .A1(e[14]), .B1(n17), .ZN(N128) );
  INR2D0 U76 ( .A1(e[15]), .B1(n18), .ZN(N129) );
  INR2D0 U77 ( .A1(e[16]), .B1(n17), .ZN(N130) );
  INR2D0 U78 ( .A1(e[17]), .B1(n17), .ZN(N131) );
  INR2D0 U79 ( .A1(e[18]), .B1(n17), .ZN(N132) );
  INR2D0 U80 ( .A1(e[19]), .B1(n17), .ZN(N133) );
  INR2D0 U81 ( .A1(e[20]), .B1(n17), .ZN(N134) );
  INR2D0 U82 ( .A1(e[21]), .B1(n17), .ZN(N135) );
  INR2D0 U83 ( .A1(e[22]), .B1(n17), .ZN(N136) );
  INR2D0 U84 ( .A1(e[23]), .B1(n17), .ZN(N137) );
  INR2D0 U85 ( .A1(e[24]), .B1(n17), .ZN(N138) );
  INR2D0 U86 ( .A1(e[25]), .B1(n16), .ZN(N139) );
  INR2D0 U87 ( .A1(e[26]), .B1(n16), .ZN(N140) );
  INR2D0 U88 ( .A1(e[27]), .B1(n16), .ZN(N141) );
  INR2D0 U89 ( .A1(e[28]), .B1(n16), .ZN(N142) );
  INR2D0 U90 ( .A1(e[29]), .B1(n16), .ZN(N143) );
  INR2D0 U91 ( .A1(e[30]), .B1(n16), .ZN(N144) );
  INR2D0 U92 ( .A1(e[31]), .B1(n16), .ZN(N145) );
  INR2D0 U93 ( .A1(e[35]), .B1(n19), .ZN(N149) );
  INR2D0 U94 ( .A1(e[32]), .B1(n16), .ZN(N146) );
  INR2D0 U95 ( .A1(e[33]), .B1(n16), .ZN(N147) );
  INR2D0 U96 ( .A1(e[34]), .B1(n19), .ZN(N148) );
  IND4D1 U97 ( .A1(o_v), .B1(n23), .B2(n24), .B3(n5), .ZN(n3) );
  NR3D0 U98 ( .A1(s_out_v), .A2(w_in_v), .A3(w[36]), .ZN(n5) );
  low_swing_rx U99 ( .i(n13), .o(n2) );
  low_swing_rx U100 ( .i(rst), .o(n13) );
  low_swing_rx U101 ( .i(rst), .o(n12) );
  low_swing_rx U102 ( .i(rst), .o(n11) );
  TIEL U103 ( .ZN(net2496) );
endmodule


module token_bucket_SIGMA3_RATE20_3 ( clk, rst, consume, token_available );
  input clk, rst, consume;
  output token_available;
  wire   N4, N5, N6, N7, N8, N9, N34, N35, N36, N37, N38, \r62/carry[4] ,
         \r62/carry[3] , \r62/carry[2] , n1, n2, n3, n11, n12, n13, n14, n15,
         n16, n17;
  wire   [4:0] rate_counter;
  wire   [1:0] number_tokens;

  OR2D1 U3 ( .A1(number_tokens[0]), .A2(number_tokens[1]), .Z(token_available)
         );
  CKXOR2D1 U6 ( .A1(n14), .A2(number_tokens[1]), .Z(n16) );
  XNR2D1 U11 ( .A1(number_tokens[0]), .A2(N9), .ZN(n13) );
  DFQD1 \number_tokens_reg[0]  ( .D(n11), .CP(clk), .Q(number_tokens[0]) );
  DFQD1 \number_tokens_reg[1]  ( .D(n12), .CP(clk), .Q(number_tokens[1]) );
  DFQD1 \rate_counter_reg[4]  ( .D(N38), .CP(clk), .Q(rate_counter[4]) );
  DFQD1 \rate_counter_reg[3]  ( .D(N37), .CP(clk), .Q(rate_counter[3]) );
  DFQD1 \rate_counter_reg[2]  ( .D(N36), .CP(clk), .Q(rate_counter[2]) );
  DFQD1 \rate_counter_reg[1]  ( .D(N35), .CP(clk), .Q(rate_counter[1]) );
  DFQD1 \rate_counter_reg[0]  ( .D(N34), .CP(clk), .Q(rate_counter[0]) );
  ND2D1 U4 ( .A1(consume), .A2(n13), .ZN(n14) );
  OAI211D1 U5 ( .A1(consume), .A2(n13), .B(n14), .C(n15), .ZN(n11) );
  INVD1 U7 ( .I(n17), .ZN(n3) );
  INR2D1 U8 ( .A1(N8), .B1(n1), .ZN(N38) );
  INR2D1 U9 ( .A1(N7), .B1(n1), .ZN(N37) );
  INR2D1 U10 ( .A1(N6), .B1(n1), .ZN(N36) );
  INR2D1 U12 ( .A1(N5), .B1(n1), .ZN(N35) );
  INR2D1 U13 ( .A1(N4), .B1(n1), .ZN(N34) );
  OAI221D0 U14 ( .A1(consume), .A2(n17), .B1(n3), .B2(n16), .C(n15), .ZN(n12)
         );
  HA1D0 U15 ( .A(rate_counter[2]), .B(\r62/carry[2] ), .CO(\r62/carry[3] ), 
        .S(N6) );
  HA1D0 U16 ( .A(rate_counter[1]), .B(rate_counter[0]), .CO(\r62/carry[2] ), 
        .S(N5) );
  HA1D0 U17 ( .A(rate_counter[3]), .B(\r62/carry[3] ), .CO(\r62/carry[4] ), 
        .S(N7) );
  AOI21D1 U18 ( .A1(n3), .A2(number_tokens[1]), .B(n1), .ZN(n15) );
  ND2D1 U19 ( .A1(number_tokens[0]), .A2(N9), .ZN(n17) );
  INVD1 U20 ( .I(rate_counter[0]), .ZN(N4) );
  low_swing_rx U21 ( .i(rst), .o(n1) );
  CKXOR2D0 U22 ( .A1(\r62/carry[4] ), .A2(rate_counter[4]), .Z(N8) );
  CKND2D0 U23 ( .A1(N8), .A2(N6), .ZN(n2) );
  NR4D0 U24 ( .A1(n2), .A2(N4), .A3(N7), .A4(N5), .ZN(N9) );
endmodule


module client_SIGMA3_RATE20_VC_W3_X_W2_Y_W2_X1_Y3_D_W32_N_PACKETS128 ( clk, 
        rst, i_ack, i_v, i_vc, i_x, i_y, i_data, i_b, done, o_v, o_x, o_y, 
        o_data );
  output [2:0] i_vc;
  output [1:0] i_x;
  output [1:0] i_y;
  output [31:0] i_data;
  output [2:0] i_b;
  input [1:0] o_x;
  input [1:0] o_y;
  input [31:0] o_data;
  input clk, rst, i_ack, o_v;
  output i_v, done;
  wire   \*Logic0* , i_v, token_avail, n9, n10, n11, n12, n13, n14, n15, n16,
         n17, n18, n19, n20, n21, n22, n23, n24, n25, n26, n27, n28, n29, n30,
         n31, n32, n33, n34, n35, n36, n37, n38, n39, n40, n41, n42, n43, n44,
         n45, n46, n47, n48, n49, n50, n51, n52, n53, n54, n55, n56, n57, n58,
         n59, n60, n61, n62, n1, n2, n3, n4, n5, n6, n7, n8;
  assign done = \*Logic0* ;
  assign i_b[1] = \*Logic0* ;
  assign i_b[2] = \*Logic0* ;
  assign i_b[0] = i_v;

  MOAI22D1 U3 ( .A1(n9), .A2(n8), .B1(i_y[0]), .B2(n10), .ZN(n23) );
  CKXOR2D1 U4 ( .A1(n11), .A2(o_y[0]), .Z(n9) );
  MOAI22D1 U5 ( .A1(n12), .A2(n8), .B1(i_y[1]), .B2(n10), .ZN(n24) );
  CKXOR2D1 U6 ( .A1(o_y[1]), .A2(n13), .Z(n12) );
  MOAI22D1 U10 ( .A1(n16), .A2(n8), .B1(i_x[1]), .B2(n10), .ZN(n26) );
  CKXOR2D1 U11 ( .A1(o_x[1]), .A2(n17), .Z(n16) );
  CKXOR2D1 U17 ( .A1(n7), .A2(o_data[0]), .Z(n18) );
  AN2XD1 U51 ( .A1(o_v), .A2(n14), .Z(n21) );
  AO21D1 U52 ( .A1(n7), .A2(n14), .B(n10), .Z(n62) );
  token_bucket_SIGMA3_RATE20_3 regulator ( .clk(clk), .rst(rst), .consume(n7), 
        .token_available(token_avail) );
  DFQD1 \i_vc_r_reg[2]  ( .D(n29), .CP(clk), .Q(i_vc[2]) );
  DFQD1 \i_vc_r_reg[1]  ( .D(n28), .CP(clk), .Q(i_vc[1]) );
  DFQD1 \i_vc_r_reg[0]  ( .D(n27), .CP(clk), .Q(i_vc[0]) );
  DFQD1 \i_d_r_reg[31]  ( .D(n30), .CP(clk), .Q(i_data[31]) );
  DFQD1 \i_d_r_reg[30]  ( .D(n31), .CP(clk), .Q(i_data[30]) );
  DFQD1 \i_d_r_reg[29]  ( .D(n32), .CP(clk), .Q(i_data[29]) );
  DFQD1 \i_d_r_reg[28]  ( .D(n33), .CP(clk), .Q(i_data[28]) );
  DFQD1 \i_d_r_reg[27]  ( .D(n34), .CP(clk), .Q(i_data[27]) );
  DFQD1 \i_d_r_reg[26]  ( .D(n35), .CP(clk), .Q(i_data[26]) );
  DFQD1 \i_d_r_reg[25]  ( .D(n36), .CP(clk), .Q(i_data[25]) );
  DFQD1 \i_d_r_reg[24]  ( .D(n37), .CP(clk), .Q(i_data[24]) );
  DFQD1 \i_d_r_reg[23]  ( .D(n38), .CP(clk), .Q(i_data[23]) );
  DFQD1 \i_d_r_reg[22]  ( .D(n39), .CP(clk), .Q(i_data[22]) );
  DFQD1 \i_d_r_reg[21]  ( .D(n40), .CP(clk), .Q(i_data[21]) );
  DFQD1 \i_d_r_reg[20]  ( .D(n41), .CP(clk), .Q(i_data[20]) );
  DFQD1 \i_d_r_reg[19]  ( .D(n42), .CP(clk), .Q(i_data[19]) );
  DFQD1 \i_d_r_reg[18]  ( .D(n43), .CP(clk), .Q(i_data[18]) );
  DFQD1 \i_d_r_reg[17]  ( .D(n44), .CP(clk), .Q(i_data[17]) );
  DFQD1 \i_d_r_reg[16]  ( .D(n45), .CP(clk), .Q(i_data[16]) );
  DFQD1 \i_d_r_reg[15]  ( .D(n46), .CP(clk), .Q(i_data[15]) );
  DFQD1 \i_d_r_reg[14]  ( .D(n47), .CP(clk), .Q(i_data[14]) );
  DFQD1 \i_d_r_reg[13]  ( .D(n48), .CP(clk), .Q(i_data[13]) );
  DFQD1 \i_d_r_reg[12]  ( .D(n49), .CP(clk), .Q(i_data[12]) );
  DFQD1 \i_d_r_reg[11]  ( .D(n50), .CP(clk), .Q(i_data[11]) );
  DFQD1 \i_d_r_reg[10]  ( .D(n51), .CP(clk), .Q(i_data[10]) );
  DFQD1 \i_d_r_reg[9]  ( .D(n52), .CP(clk), .Q(i_data[9]) );
  DFQD1 \i_d_r_reg[8]  ( .D(n53), .CP(clk), .Q(i_data[8]) );
  DFQD1 \i_d_r_reg[7]  ( .D(n54), .CP(clk), .Q(i_data[7]) );
  DFQD1 \i_d_r_reg[6]  ( .D(n55), .CP(clk), .Q(i_data[6]) );
  DFQD1 \i_d_r_reg[5]  ( .D(n56), .CP(clk), .Q(i_data[5]) );
  DFQD1 \i_d_r_reg[4]  ( .D(n57), .CP(clk), .Q(i_data[4]) );
  DFQD1 \i_d_r_reg[3]  ( .D(n58), .CP(clk), .Q(i_data[3]) );
  DFQD1 \i_d_r_reg[2]  ( .D(n59), .CP(clk), .Q(i_data[2]) );
  DFQD1 \i_d_r_reg[1]  ( .D(n60), .CP(clk), .Q(i_data[1]) );
  DFQD1 \i_d_r_reg[0]  ( .D(n61), .CP(clk), .Q(i_data[0]) );
  DFQD1 \i_y_r_reg[1]  ( .D(n24), .CP(clk), .Q(i_y[1]) );
  DFQD1 \i_y_r_reg[0]  ( .D(n23), .CP(clk), .Q(i_y[0]) );
  DFQD1 \i_x_r_reg[1]  ( .D(n26), .CP(clk), .Q(i_x[1]) );
  DFQD1 \i_x_r_reg[0]  ( .D(n25), .CP(clk), .Q(i_x[0]) );
  DFQD1 waiting_for_ack_reg ( .D(n62), .CP(clk), .Q(i_v) );
  low_swing_rx U7 ( .i(n21), .o(n1) );
  low_swing_rx U8 ( .i(n21), .o(n2) );
  low_swing_rx U9 ( .i(n21), .o(n3) );
  low_swing_rx U12 ( .i(n20), .o(n6) );
  low_swing_rx U13 ( .i(n20), .o(n5) );
  low_swing_rx U14 ( .i(n20), .o(n4) );
  INVD1 U15 ( .I(n11), .ZN(n7) );
  OAI21D1 U16 ( .A1(n7), .A2(n18), .B(n14), .ZN(n19) );
  INVD1 U18 ( .I(n14), .ZN(n8) );
  INR2D1 U19 ( .A1(n22), .B1(rst), .ZN(n14) );
  IND2D1 U20 ( .A1(i_ack), .B1(i_v), .ZN(n22) );
  AO22D0 U21 ( .A1(i_data[1]), .A2(n6), .B1(o_data[1]), .B2(n1), .Z(n60) );
  AO22D0 U22 ( .A1(i_data[2]), .A2(n6), .B1(o_data[2]), .B2(n1), .Z(n59) );
  AO22D0 U23 ( .A1(i_data[3]), .A2(n6), .B1(o_data[3]), .B2(n1), .Z(n58) );
  AO22D0 U24 ( .A1(i_data[4]), .A2(n6), .B1(o_data[4]), .B2(n1), .Z(n57) );
  AO22D0 U25 ( .A1(i_data[5]), .A2(n6), .B1(o_data[5]), .B2(n1), .Z(n56) );
  AO22D0 U26 ( .A1(i_data[6]), .A2(n6), .B1(o_data[6]), .B2(n1), .Z(n55) );
  AO22D0 U27 ( .A1(i_data[7]), .A2(n6), .B1(o_data[7]), .B2(n1), .Z(n54) );
  AO22D0 U28 ( .A1(i_data[8]), .A2(n5), .B1(o_data[8]), .B2(n1), .Z(n53) );
  AO22D0 U29 ( .A1(i_data[9]), .A2(n5), .B1(o_data[9]), .B2(n1), .Z(n52) );
  AO22D0 U30 ( .A1(i_data[10]), .A2(n5), .B1(o_data[10]), .B2(n1), .Z(n51) );
  AO22D0 U31 ( .A1(i_data[11]), .A2(n5), .B1(o_data[11]), .B2(n1), .Z(n50) );
  AO22D0 U32 ( .A1(i_data[12]), .A2(n5), .B1(o_data[12]), .B2(n1), .Z(n49) );
  AO22D0 U33 ( .A1(i_data[13]), .A2(n5), .B1(o_data[13]), .B2(n2), .Z(n48) );
  AO22D0 U34 ( .A1(i_data[14]), .A2(n5), .B1(o_data[14]), .B2(n2), .Z(n47) );
  AO22D0 U35 ( .A1(i_data[15]), .A2(n5), .B1(o_data[15]), .B2(n2), .Z(n46) );
  AO22D0 U36 ( .A1(i_data[16]), .A2(n5), .B1(o_data[16]), .B2(n2), .Z(n45) );
  AO22D0 U37 ( .A1(i_data[17]), .A2(n5), .B1(o_data[17]), .B2(n2), .Z(n44) );
  AO22D0 U38 ( .A1(i_data[18]), .A2(n5), .B1(o_data[18]), .B2(n2), .Z(n43) );
  AO22D0 U39 ( .A1(i_data[19]), .A2(n5), .B1(o_data[19]), .B2(n2), .Z(n42) );
  AO22D0 U40 ( .A1(i_data[20]), .A2(n4), .B1(o_data[20]), .B2(n2), .Z(n41) );
  AO22D0 U41 ( .A1(i_data[21]), .A2(n4), .B1(o_data[21]), .B2(n2), .Z(n40) );
  AO22D0 U42 ( .A1(i_data[22]), .A2(n4), .B1(o_data[22]), .B2(n2), .Z(n39) );
  AO22D0 U43 ( .A1(i_data[23]), .A2(n4), .B1(o_data[23]), .B2(n2), .Z(n38) );
  AO22D0 U44 ( .A1(i_data[24]), .A2(n4), .B1(o_data[24]), .B2(n2), .Z(n37) );
  AO22D0 U45 ( .A1(i_data[25]), .A2(n4), .B1(o_data[25]), .B2(n2), .Z(n36) );
  AO22D0 U46 ( .A1(i_data[26]), .A2(n4), .B1(o_data[26]), .B2(n3), .Z(n35) );
  AO22D0 U47 ( .A1(i_data[27]), .A2(n4), .B1(o_data[27]), .B2(n3), .Z(n34) );
  AO22D0 U48 ( .A1(i_data[28]), .A2(n4), .B1(o_data[28]), .B2(n3), .Z(n33) );
  AO22D0 U49 ( .A1(i_data[29]), .A2(n4), .B1(o_data[29]), .B2(n3), .Z(n32) );
  AO22D0 U50 ( .A1(i_data[30]), .A2(n4), .B1(o_data[30]), .B2(n3), .Z(n31) );
  AO22D0 U53 ( .A1(i_data[31]), .A2(n4), .B1(o_data[31]), .B2(n3), .Z(n30) );
  AO22D0 U54 ( .A1(o_data[0]), .A2(n1), .B1(i_data[0]), .B2(n6), .Z(n61) );
  NR2D1 U55 ( .A1(rst), .A2(n14), .ZN(n20) );
  ND2D1 U56 ( .A1(token_avail), .A2(n22), .ZN(n11) );
  ND2D1 U57 ( .A1(n7), .A2(o_y[0]), .ZN(n13) );
  IOA21D1 U58 ( .A1(i_vc[1]), .A2(n10), .B(n19), .ZN(n28) );
  IOA21D1 U59 ( .A1(i_vc[2]), .A2(n10), .B(n19), .ZN(n29) );
  AO22D0 U60 ( .A1(n18), .A2(n14), .B1(i_vc[0]), .B2(n10), .Z(n27) );
  AO22D0 U61 ( .A1(i_x[0]), .A2(n10), .B1(n14), .B2(n15), .Z(n25) );
  XOR3D1 U62 ( .A1(o_x[0]), .A2(o_v), .A3(i_ack), .Z(n15) );
  NR2D1 U63 ( .A1(n22), .A2(rst), .ZN(n10) );
  ND2D1 U64 ( .A1(i_ack), .A2(o_v), .ZN(n17) );
  TIEL U65 ( .ZN(\*Logic0* ) );
endmodule


module dor_X_W2_Y_W2_X2_Y3 ( n_x, n_y, n_v, w_x, w_y, w_v, i_x, i_y, i_v, e_v, 
        s_v, o_v, n2s, w2s, w2e, i_ack );
  input [1:0] n_x;
  input [1:0] n_y;
  input [1:0] w_x;
  input [1:0] w_y;
  input [1:0] i_x;
  input [1:0] i_y;
  input n_v, w_v, i_v;
  output e_v, s_v, o_v, n2s, w2s, w2e, i_ack;
  wire   i_v, n6, n7, n8, n9, n10, n11, n12, n13, n1, n2, n5, n14, n15;
  assign i_ack = i_v;

  AN2XD1 U6 ( .A1(w_y[0]), .A2(w_y[1]), .Z(n7) );
  IND4D0 U3 ( .A1(n_x[0]), .B1(n_x[1]), .B2(n_y[1]), .B3(n_y[0]), .ZN(n9) );
  INVD1 U4 ( .I(n1), .ZN(w2s) );
  ND2D1 U5 ( .A1(n10), .A2(n11), .ZN(n8) );
  OR2D1 U7 ( .A1(n14), .A2(n13), .Z(n1) );
  OAI21D1 U8 ( .A1(n14), .A2(n2), .B(n6), .ZN(w2e) );
  OAI211D1 U9 ( .A1(n10), .A2(n5), .B(n6), .C(n2), .ZN(e_v) );
  INVD1 U10 ( .I(n2s), .ZN(n2) );
  ND3D1 U11 ( .A1(i_y[0]), .A2(n10), .A3(i_y[1]), .ZN(n11) );
  INR2D1 U12 ( .A1(i_x[1]), .B1(i_x[0]), .ZN(n10) );
  OAI222D0 U13 ( .A1(n7), .A2(n1), .B1(n5), .B2(n8), .C1(n15), .C2(n2), .ZN(
        s_v) );
  INVD1 U14 ( .I(n9), .ZN(n15) );
  OAI222D0 U15 ( .A1(n1), .A2(n12), .B1(n5), .B2(n11), .C1(n2), .C2(n9), .ZN(
        o_v) );
  ND2D1 U16 ( .A1(w_y[1]), .A2(w_y[0]), .ZN(n12) );
  IND2D1 U17 ( .A1(w_x[0]), .B1(w_x[1]), .ZN(n13) );
  INVD1 U18 ( .I(w_v), .ZN(n14) );
  ND2D1 U19 ( .A1(w_v), .A2(n13), .ZN(n6) );
  low_swing_rx U20 ( .i(n_v), .o(n2s) );
  INVD1 U21 ( .I(i_v), .ZN(n5) );
endmodule


module torus_switch_X_W2_Y_W2_D_W32_X2_Y3 ( clk, rst, n_in_v, n_in_x, n_in_y, 
        n_in_data, w_in_v, w_in_x, w_in_y, w_in_data, i_v, i_x, i_y, i_data, 
        i_ack, o_v, s_out_v, s_out_x, s_out_y, s_out_data, e_out_v, e_out_x, 
        e_out_y, e_out_data, done );
  input [1:0] n_in_x;
  input [1:0] n_in_y;
  input [31:0] n_in_data;
  input [1:0] w_in_x;
  input [1:0] w_in_y;
  input [31:0] w_in_data;
  input [1:0] i_x;
  input [1:0] i_y;
  input [31:0] i_data;
  output [1:0] s_out_x;
  output [1:0] s_out_y;
  output [31:0] s_out_data;
  output [1:0] e_out_x;
  output [1:0] e_out_y;
  output [31:0] e_out_data;
  input clk, rst, n_in_v, w_in_v, i_v;
  output i_ack, o_v, s_out_v, e_out_v, done;
  wire   o_v_c, n2s, w2s, w2e, N77, N78, N79, N80, N81, N82, N83, N84, N85,
         N86, N87, N88, N89, N90, N91, N92, N93, N94, N95, N96, N97, N98, N99,
         N100, N101, N102, N103, N104, N105, N106, N107, N108, N109, N110,
         N111, N112, N113, N114, N115, N116, N117, N118, N119, N120, N121,
         N122, N123, N124, N125, N126, N127, N128, N129, N130, N131, N132,
         N133, N134, N135, N136, N137, N138, N139, N140, N141, N142, N143,
         N144, N145, N146, N147, N148, N149, N150, N151, net2424, n3, n4, n5,
         n1, n2, n6, n7, n8, n9, n10, n11, n12, n13, n14, n15, n16, n17, n18,
         n19, n20, n21, n22, n23, n24;
  wire   [36:0] n;
  wire   [36:0] w;
  tri   [36:0] e;
  tri   [36:0] s;

  torus_xbar_1b \genblk1[0].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[0]), .p2e(
        net2424), .p2s(net2424), .pi(i_data[0]), .w2e(w2e), .w2s(w2s), .wi(
        w[0]), .eo(e[0]), .so(s[0]) );
  torus_xbar_1b \genblk1[1].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[1]), .p2e(
        net2424), .p2s(net2424), .pi(i_data[1]), .w2e(w2e), .w2s(w2s), .wi(
        w[1]), .eo(e[1]), .so(s[1]) );
  torus_xbar_1b \genblk1[2].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[2]), .p2e(
        net2424), .p2s(net2424), .pi(i_data[2]), .w2e(w2e), .w2s(w2s), .wi(
        w[2]), .eo(e[2]), .so(s[2]) );
  torus_xbar_1b \genblk1[3].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[3]), .p2e(
        net2424), .p2s(net2424), .pi(i_data[3]), .w2e(w2e), .w2s(w2s), .wi(
        w[3]), .eo(e[3]), .so(s[3]) );
  torus_xbar_1b \genblk1[4].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[4]), .p2e(
        net2424), .p2s(net2424), .pi(i_data[4]), .w2e(w2e), .w2s(w2s), .wi(
        w[4]), .eo(e[4]), .so(s[4]) );
  torus_xbar_1b \genblk1[5].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[5]), .p2e(
        net2424), .p2s(net2424), .pi(i_data[5]), .w2e(w2e), .w2s(w2s), .wi(
        w[5]), .eo(e[5]), .so(s[5]) );
  torus_xbar_1b \genblk1[6].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[6]), .p2e(
        net2424), .p2s(net2424), .pi(i_data[6]), .w2e(w2e), .w2s(w2s), .wi(
        w[6]), .eo(e[6]), .so(s[6]) );
  torus_xbar_1b \genblk1[7].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[7]), .p2e(
        net2424), .p2s(net2424), .pi(i_data[7]), .w2e(w2e), .w2s(w2s), .wi(
        w[7]), .eo(e[7]), .so(s[7]) );
  torus_xbar_1b \genblk1[8].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[8]), .p2e(
        net2424), .p2s(net2424), .pi(i_data[8]), .w2e(w2e), .w2s(w2s), .wi(
        w[8]), .eo(e[8]), .so(s[8]) );
  torus_xbar_1b \genblk1[9].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[9]), .p2e(
        net2424), .p2s(net2424), .pi(i_data[9]), .w2e(w2e), .w2s(w2s), .wi(
        w[9]), .eo(e[9]), .so(s[9]) );
  torus_xbar_1b \genblk1[10].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[10]), .p2e(
        net2424), .p2s(net2424), .pi(i_data[10]), .w2e(w2e), .w2s(w2s), .wi(
        w[10]), .eo(e[10]), .so(s[10]) );
  torus_xbar_1b \genblk1[11].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[11]), .p2e(
        net2424), .p2s(net2424), .pi(i_data[11]), .w2e(w2e), .w2s(w2s), .wi(
        w[11]), .eo(e[11]), .so(s[11]) );
  torus_xbar_1b \genblk1[12].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[12]), .p2e(
        net2424), .p2s(net2424), .pi(i_data[12]), .w2e(w2e), .w2s(w2s), .wi(
        w[12]), .eo(e[12]), .so(s[12]) );
  torus_xbar_1b \genblk1[13].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[13]), .p2e(
        net2424), .p2s(net2424), .pi(i_data[13]), .w2e(w2e), .w2s(w2s), .wi(
        w[13]), .eo(e[13]), .so(s[13]) );
  torus_xbar_1b \genblk1[14].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[14]), .p2e(
        net2424), .p2s(net2424), .pi(i_data[14]), .w2e(w2e), .w2s(w2s), .wi(
        w[14]), .eo(e[14]), .so(s[14]) );
  torus_xbar_1b \genblk1[15].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[15]), .p2e(
        net2424), .p2s(net2424), .pi(i_data[15]), .w2e(w2e), .w2s(w2s), .wi(
        w[15]), .eo(e[15]), .so(s[15]) );
  torus_xbar_1b \genblk1[16].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[16]), .p2e(
        net2424), .p2s(net2424), .pi(i_data[16]), .w2e(w2e), .w2s(w2s), .wi(
        w[16]), .eo(e[16]), .so(s[16]) );
  torus_xbar_1b \genblk1[17].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[17]), .p2e(
        net2424), .p2s(net2424), .pi(i_data[17]), .w2e(w2e), .w2s(w2s), .wi(
        w[17]), .eo(e[17]), .so(s[17]) );
  torus_xbar_1b \genblk1[18].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[18]), .p2e(
        net2424), .p2s(net2424), .pi(i_data[18]), .w2e(w2e), .w2s(w2s), .wi(
        w[18]), .eo(e[18]), .so(s[18]) );
  torus_xbar_1b \genblk1[19].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[19]), .p2e(
        net2424), .p2s(net2424), .pi(i_data[19]), .w2e(w2e), .w2s(w2s), .wi(
        w[19]), .eo(e[19]), .so(s[19]) );
  torus_xbar_1b \genblk1[20].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[20]), .p2e(
        net2424), .p2s(net2424), .pi(i_data[20]), .w2e(w2e), .w2s(w2s), .wi(
        w[20]), .eo(e[20]), .so(s[20]) );
  torus_xbar_1b \genblk1[21].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[21]), .p2e(
        net2424), .p2s(net2424), .pi(i_data[21]), .w2e(w2e), .w2s(w2s), .wi(
        w[21]), .eo(e[21]), .so(s[21]) );
  torus_xbar_1b \genblk1[22].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[22]), .p2e(
        net2424), .p2s(net2424), .pi(i_data[22]), .w2e(w2e), .w2s(w2s), .wi(
        w[22]), .eo(e[22]), .so(s[22]) );
  torus_xbar_1b \genblk1[23].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[23]), .p2e(
        net2424), .p2s(net2424), .pi(i_data[23]), .w2e(w2e), .w2s(w2s), .wi(
        w[23]), .eo(e[23]), .so(s[23]) );
  torus_xbar_1b \genblk1[24].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[24]), .p2e(
        net2424), .p2s(net2424), .pi(i_data[24]), .w2e(w2e), .w2s(w2s), .wi(
        w[24]), .eo(e[24]), .so(s[24]) );
  torus_xbar_1b \genblk1[25].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[25]), .p2e(
        net2424), .p2s(net2424), .pi(i_data[25]), .w2e(w2e), .w2s(w2s), .wi(
        w[25]), .eo(e[25]), .so(s[25]) );
  torus_xbar_1b \genblk1[26].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[26]), .p2e(
        net2424), .p2s(net2424), .pi(i_data[26]), .w2e(w2e), .w2s(w2s), .wi(
        w[26]), .eo(e[26]), .so(s[26]) );
  torus_xbar_1b \genblk1[27].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[27]), .p2e(
        net2424), .p2s(net2424), .pi(i_data[27]), .w2e(w2e), .w2s(w2s), .wi(
        w[27]), .eo(e[27]), .so(s[27]) );
  torus_xbar_1b \genblk1[28].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[28]), .p2e(
        net2424), .p2s(net2424), .pi(i_data[28]), .w2e(w2e), .w2s(w2s), .wi(
        w[28]), .eo(e[28]), .so(s[28]) );
  torus_xbar_1b \genblk1[29].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[29]), .p2e(
        net2424), .p2s(net2424), .pi(i_data[29]), .w2e(w2e), .w2s(w2s), .wi(
        w[29]), .eo(e[29]), .so(s[29]) );
  torus_xbar_1b \genblk1[30].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[30]), .p2e(
        net2424), .p2s(net2424), .pi(i_data[30]), .w2e(w2e), .w2s(w2s), .wi(
        w[30]), .eo(e[30]), .so(s[30]) );
  torus_xbar_1b \genblk1[31].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[31]), .p2e(
        net2424), .p2s(net2424), .pi(i_data[31]), .w2e(w2e), .w2s(w2s), .wi(
        w[31]), .eo(e[31]), .so(s[31]) );
  torus_xbar_1b \genblk1[32].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[32]), .p2e(
        net2424), .p2s(net2424), .pi(i_y[0]), .w2e(w2e), .w2s(w2s), .wi(w[32]), 
        .eo(e[32]), .so(s[32]) );
  torus_xbar_1b \genblk1[33].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[33]), .p2e(
        net2424), .p2s(net2424), .pi(i_y[1]), .w2e(w2e), .w2s(w2s), .wi(w[33]), 
        .eo(e[33]), .so(s[33]) );
  torus_xbar_1b \genblk1[34].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[34]), .p2e(
        net2424), .p2s(net2424), .pi(i_x[0]), .w2e(w2e), .w2s(w2s), .wi(w[34]), 
        .eo(e[34]), .so(s[34]) );
  torus_xbar_1b \genblk1[35].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[35]), .p2e(
        net2424), .p2s(net2424), .pi(i_x[1]), .w2e(w2e), .w2s(w2s), .wi(w[35]), 
        .eo(e[35]), .so(s[35]) );
  OR3D1 U4 ( .A1(n_in_v), .A2(n[36]), .A3(i_v), .Z(n4) );
  dor_X_W2_Y_W2_X2_Y3 u_dor ( .n_x(n[35:34]), .n_y(n[33:32]), .n_v(n[36]), 
        .w_x(w[35:34]), .w_y(w[33:32]), .w_v(w[36]), .i_x(i_x), .i_y(i_y), 
        .i_v(i_v), .e_v(e[36]), .s_v(s[36]), .o_v(o_v_c), .n2s(n2s), .w2s(w2s), 
        .w2e(w2e), .i_ack(i_ack) );
  DFQD1 o_v_reg ( .D(N151), .CP(clk), .Q(o_v) );
  DFQD1 \s_out_data_reg[6]  ( .D(N83), .CP(clk), .Q(s_out_data[6]) );
  DFQD1 \s_out_data_reg[31]  ( .D(N108), .CP(clk), .Q(s_out_data[31]) );
  DFQD1 \s_out_data_reg[30]  ( .D(N107), .CP(clk), .Q(s_out_data[30]) );
  DFQD1 \s_out_data_reg[29]  ( .D(N106), .CP(clk), .Q(s_out_data[29]) );
  DFQD1 \s_out_data_reg[28]  ( .D(N105), .CP(clk), .Q(s_out_data[28]) );
  DFQD1 \s_out_data_reg[27]  ( .D(N104), .CP(clk), .Q(s_out_data[27]) );
  DFQD1 \s_out_data_reg[26]  ( .D(N103), .CP(clk), .Q(s_out_data[26]) );
  DFQD1 \s_out_data_reg[25]  ( .D(N102), .CP(clk), .Q(s_out_data[25]) );
  DFQD1 \s_out_data_reg[24]  ( .D(N101), .CP(clk), .Q(s_out_data[24]) );
  DFQD1 \s_out_data_reg[23]  ( .D(N100), .CP(clk), .Q(s_out_data[23]) );
  DFQD1 \s_out_data_reg[22]  ( .D(N99), .CP(clk), .Q(s_out_data[22]) );
  DFQD1 \s_out_data_reg[21]  ( .D(N98), .CP(clk), .Q(s_out_data[21]) );
  DFQD1 \s_out_data_reg[20]  ( .D(N97), .CP(clk), .Q(s_out_data[20]) );
  DFQD1 \s_out_data_reg[19]  ( .D(N96), .CP(clk), .Q(s_out_data[19]) );
  DFQD1 \s_out_data_reg[18]  ( .D(N95), .CP(clk), .Q(s_out_data[18]) );
  DFQD1 \s_out_data_reg[17]  ( .D(N94), .CP(clk), .Q(s_out_data[17]) );
  DFQD1 \s_out_data_reg[16]  ( .D(N93), .CP(clk), .Q(s_out_data[16]) );
  DFQD1 \s_out_data_reg[15]  ( .D(N92), .CP(clk), .Q(s_out_data[15]) );
  DFQD1 \s_out_data_reg[14]  ( .D(N91), .CP(clk), .Q(s_out_data[14]) );
  DFQD1 \s_out_data_reg[13]  ( .D(N90), .CP(clk), .Q(s_out_data[13]) );
  DFQD1 \s_out_data_reg[12]  ( .D(N89), .CP(clk), .Q(s_out_data[12]) );
  DFQD1 \s_out_data_reg[11]  ( .D(N88), .CP(clk), .Q(s_out_data[11]) );
  DFQD1 \s_out_data_reg[10]  ( .D(N87), .CP(clk), .Q(s_out_data[10]) );
  DFQD1 \s_out_data_reg[9]  ( .D(N86), .CP(clk), .Q(s_out_data[9]) );
  DFQD1 \s_out_data_reg[8]  ( .D(N85), .CP(clk), .Q(s_out_data[8]) );
  DFQD1 \s_out_data_reg[7]  ( .D(N84), .CP(clk), .Q(s_out_data[7]) );
  DFQD1 \s_out_data_reg[5]  ( .D(N82), .CP(clk), .Q(s_out_data[5]) );
  DFQD1 \s_out_data_reg[4]  ( .D(N81), .CP(clk), .Q(s_out_data[4]) );
  DFQD1 \s_out_data_reg[3]  ( .D(N80), .CP(clk), .Q(s_out_data[3]) );
  DFQD1 \s_out_data_reg[2]  ( .D(N79), .CP(clk), .Q(s_out_data[2]) );
  DFQD1 \s_out_data_reg[1]  ( .D(N78), .CP(clk), .Q(s_out_data[1]) );
  DFQD1 \s_out_x_reg[0]  ( .D(N111), .CP(clk), .Q(s_out_x[0]) );
  DFQD1 \s_out_y_reg[1]  ( .D(N110), .CP(clk), .Q(s_out_y[1]) );
  DFQD1 \s_out_x_reg[1]  ( .D(N112), .CP(clk), .Q(s_out_x[1]) );
  DFQD1 \s_out_data_reg[0]  ( .D(N77), .CP(clk), .Q(s_out_data[0]) );
  DFQD1 \s_out_y_reg[0]  ( .D(N109), .CP(clk), .Q(s_out_y[0]) );
  DFQD1 s_out_v_reg ( .D(N113), .CP(clk), .Q(s_out_v) );
  DFQD1 \e_out_data_reg[31]  ( .D(N145), .CP(clk), .Q(e_out_data[31]) );
  DFQD1 \e_out_data_reg[30]  ( .D(N144), .CP(clk), .Q(e_out_data[30]) );
  DFQD1 \e_out_data_reg[29]  ( .D(N143), .CP(clk), .Q(e_out_data[29]) );
  DFQD1 \e_out_data_reg[28]  ( .D(N142), .CP(clk), .Q(e_out_data[28]) );
  DFQD1 \e_out_data_reg[27]  ( .D(N141), .CP(clk), .Q(e_out_data[27]) );
  DFQD1 \e_out_data_reg[26]  ( .D(N140), .CP(clk), .Q(e_out_data[26]) );
  DFQD1 \e_out_data_reg[25]  ( .D(N139), .CP(clk), .Q(e_out_data[25]) );
  DFQD1 \e_out_data_reg[24]  ( .D(N138), .CP(clk), .Q(e_out_data[24]) );
  DFQD1 \e_out_data_reg[23]  ( .D(N137), .CP(clk), .Q(e_out_data[23]) );
  DFQD1 \e_out_data_reg[22]  ( .D(N136), .CP(clk), .Q(e_out_data[22]) );
  DFQD1 \e_out_data_reg[21]  ( .D(N135), .CP(clk), .Q(e_out_data[21]) );
  DFQD1 \e_out_data_reg[20]  ( .D(N134), .CP(clk), .Q(e_out_data[20]) );
  DFQD1 \e_out_data_reg[19]  ( .D(N133), .CP(clk), .Q(e_out_data[19]) );
  DFQD1 \e_out_data_reg[18]  ( .D(N132), .CP(clk), .Q(e_out_data[18]) );
  DFQD1 \e_out_data_reg[17]  ( .D(N131), .CP(clk), .Q(e_out_data[17]) );
  DFQD1 \e_out_data_reg[16]  ( .D(N130), .CP(clk), .Q(e_out_data[16]) );
  DFQD1 \e_out_data_reg[15]  ( .D(N129), .CP(clk), .Q(e_out_data[15]) );
  DFQD1 \e_out_data_reg[14]  ( .D(N128), .CP(clk), .Q(e_out_data[14]) );
  DFQD1 \e_out_data_reg[13]  ( .D(N127), .CP(clk), .Q(e_out_data[13]) );
  DFQD1 \e_out_data_reg[12]  ( .D(N126), .CP(clk), .Q(e_out_data[12]) );
  DFQD1 \e_out_data_reg[11]  ( .D(N125), .CP(clk), .Q(e_out_data[11]) );
  DFQD1 \e_out_data_reg[10]  ( .D(N124), .CP(clk), .Q(e_out_data[10]) );
  DFQD1 \e_out_data_reg[9]  ( .D(N123), .CP(clk), .Q(e_out_data[9]) );
  DFQD1 \e_out_data_reg[8]  ( .D(N122), .CP(clk), .Q(e_out_data[8]) );
  DFQD1 \e_out_data_reg[7]  ( .D(N121), .CP(clk), .Q(e_out_data[7]) );
  DFQD1 \e_out_data_reg[6]  ( .D(N120), .CP(clk), .Q(e_out_data[6]) );
  DFQD1 \e_out_data_reg[5]  ( .D(N119), .CP(clk), .Q(e_out_data[5]) );
  DFQD1 \e_out_data_reg[4]  ( .D(N118), .CP(clk), .Q(e_out_data[4]) );
  DFQD1 \e_out_data_reg[3]  ( .D(N117), .CP(clk), .Q(e_out_data[3]) );
  DFQD1 \e_out_data_reg[2]  ( .D(N116), .CP(clk), .Q(e_out_data[2]) );
  DFQD1 \e_out_data_reg[1]  ( .D(N115), .CP(clk), .Q(e_out_data[1]) );
  DFQD1 \e_out_data_reg[0]  ( .D(N114), .CP(clk), .Q(e_out_data[0]) );
  DFQD1 \e_out_y_reg[1]  ( .D(N147), .CP(clk), .Q(e_out_y[1]) );
  DFQD1 \e_out_y_reg[0]  ( .D(N146), .CP(clk), .Q(e_out_y[0]) );
  DFQD1 \e_out_x_reg[1]  ( .D(N149), .CP(clk), .Q(e_out_x[1]) );
  DFQD1 \e_out_x_reg[0]  ( .D(N148), .CP(clk), .Q(e_out_x[0]) );
  DFQD1 e_out_v_reg ( .D(N150), .CP(clk), .Q(e_out_v) );
  DFKCNQD1 \w_reg[19]  ( .CN(n1), .D(w_in_data[19]), .CP(clk), .Q(w[19]) );
  DFKCNQD1 \w_reg[18]  ( .CN(n1), .D(w_in_data[18]), .CP(clk), .Q(w[18]) );
  DFKCNQD1 \w_reg[17]  ( .CN(n1), .D(w_in_data[17]), .CP(clk), .Q(w[17]) );
  DFKCNQD1 \w_reg[16]  ( .CN(n1), .D(w_in_data[16]), .CP(clk), .Q(w[16]) );
  DFKCNQD1 \w_reg[15]  ( .CN(n1), .D(w_in_data[15]), .CP(clk), .Q(w[15]) );
  DFKCNQD1 \w_reg[14]  ( .CN(n1), .D(w_in_data[14]), .CP(clk), .Q(w[14]) );
  DFKCNQD1 \w_reg[13]  ( .CN(n1), .D(w_in_data[13]), .CP(clk), .Q(w[13]) );
  DFKCNQD1 \w_reg[12]  ( .CN(n1), .D(w_in_data[12]), .CP(clk), .Q(w[12]) );
  DFKCNQD1 \w_reg[11]  ( .CN(n1), .D(w_in_data[11]), .CP(clk), .Q(w[11]) );
  DFKCNQD1 \w_reg[10]  ( .CN(n1), .D(w_in_data[10]), .CP(clk), .Q(w[10]) );
  DFKCNQD1 \w_reg[9]  ( .CN(n1), .D(w_in_data[9]), .CP(clk), .Q(w[9]) );
  DFKCNQD1 \w_reg[35]  ( .CN(n1), .D(w_in_x[1]), .CP(clk), .Q(w[35]) );
  DFKCNQD1 \w_reg[34]  ( .CN(n1), .D(w_in_x[0]), .CP(clk), .Q(w[34]) );
  DFKCNQD1 \w_reg[33]  ( .CN(n1), .D(w_in_y[1]), .CP(clk), .Q(w[33]) );
  DFKCNQD1 \w_reg[32]  ( .CN(n1), .D(w_in_y[0]), .CP(clk), .Q(w[32]) );
  DFKCNQD1 \w_reg[31]  ( .CN(n1), .D(w_in_data[31]), .CP(clk), .Q(w[31]) );
  DFKCNQD1 \w_reg[30]  ( .CN(n1), .D(w_in_data[30]), .CP(clk), .Q(w[30]) );
  DFKCNQD1 \w_reg[29]  ( .CN(n1), .D(w_in_data[29]), .CP(clk), .Q(w[29]) );
  DFKCNQD1 \w_reg[28]  ( .CN(n1), .D(w_in_data[28]), .CP(clk), .Q(w[28]) );
  DFKCNQD1 \w_reg[27]  ( .CN(n1), .D(w_in_data[27]), .CP(clk), .Q(w[27]) );
  DFKCNQD1 \w_reg[26]  ( .CN(n1), .D(w_in_data[26]), .CP(clk), .Q(w[26]) );
  DFKCNQD1 \w_reg[25]  ( .CN(n1), .D(w_in_data[25]), .CP(clk), .Q(w[25]) );
  DFKCNQD1 \w_reg[24]  ( .CN(n1), .D(w_in_data[24]), .CP(clk), .Q(w[24]) );
  DFKCNQD1 \w_reg[23]  ( .CN(n1), .D(w_in_data[23]), .CP(clk), .Q(w[23]) );
  DFKCNQD1 \w_reg[22]  ( .CN(n1), .D(w_in_data[22]), .CP(clk), .Q(w[22]) );
  DFKCNQD1 \w_reg[21]  ( .CN(n1), .D(w_in_data[21]), .CP(clk), .Q(w[21]) );
  DFKCNQD1 \w_reg[20]  ( .CN(n1), .D(w_in_data[20]), .CP(clk), .Q(w[20]) );
  DFKCNQD1 \w_reg[8]  ( .CN(n1), .D(w_in_data[8]), .CP(clk), .Q(w[8]) );
  DFKCNQD1 \w_reg[7]  ( .CN(n1), .D(w_in_data[7]), .CP(clk), .Q(w[7]) );
  DFKCNQD1 \w_reg[6]  ( .CN(n1), .D(w_in_data[6]), .CP(clk), .Q(w[6]) );
  DFKCNQD1 \w_reg[5]  ( .CN(n1), .D(w_in_data[5]), .CP(clk), .Q(w[5]) );
  DFKCNQD1 \w_reg[4]  ( .CN(n1), .D(w_in_data[4]), .CP(clk), .Q(w[4]) );
  DFKCNQD1 \w_reg[3]  ( .CN(n1), .D(w_in_data[3]), .CP(clk), .Q(w[3]) );
  DFKCNQD1 \w_reg[2]  ( .CN(n1), .D(w_in_data[2]), .CP(clk), .Q(w[2]) );
  DFKCNQD1 \w_reg[1]  ( .CN(n1), .D(w_in_data[1]), .CP(clk), .Q(w[1]) );
  DFKCNQD1 \w_reg[0]  ( .CN(n1), .D(w_in_data[0]), .CP(clk), .Q(w[0]) );
  DFKCNQD1 \n_reg[6]  ( .CN(n1), .D(n_in_data[6]), .CP(clk), .Q(n[6]) );
  DFKCNQD1 \n_reg[10]  ( .CN(n1), .D(n_in_data[10]), .CP(clk), .Q(n[10]) );
  DFKCNQD1 \n_reg[9]  ( .CN(n1), .D(n_in_data[9]), .CP(clk), .Q(n[9]) );
  DFKCNQD1 \n_reg[7]  ( .CN(n1), .D(n_in_data[7]), .CP(clk), .Q(n[7]) );
  DFKCNQD1 \n_reg[12]  ( .CN(n1), .D(n_in_data[12]), .CP(clk), .Q(n[12]) );
  DFKCNQD1 \n_reg[11]  ( .CN(n1), .D(n_in_data[11]), .CP(clk), .Q(n[11]) );
  DFKCNQD1 \n_reg[8]  ( .CN(n1), .D(n_in_data[8]), .CP(clk), .Q(n[8]) );
  DFKCNQD1 \n_reg[30]  ( .CN(n1), .D(n_in_data[30]), .CP(clk), .Q(n[30]) );
  DFKCNQD1 \n_reg[29]  ( .CN(n1), .D(n_in_data[29]), .CP(clk), .Q(n[29]) );
  DFKCNQD1 \n_reg[28]  ( .CN(n1), .D(n_in_data[28]), .CP(clk), .Q(n[28]) );
  DFKCNQD1 \n_reg[27]  ( .CN(n1), .D(n_in_data[27]), .CP(clk), .Q(n[27]) );
  DFKCNQD1 \n_reg[26]  ( .CN(n1), .D(n_in_data[26]), .CP(clk), .Q(n[26]) );
  DFKCNQD1 \n_reg[25]  ( .CN(n1), .D(n_in_data[25]), .CP(clk), .Q(n[25]) );
  DFKCNQD1 \n_reg[24]  ( .CN(n1), .D(n_in_data[24]), .CP(clk), .Q(n[24]) );
  DFKCNQD1 \n_reg[1]  ( .CN(n1), .D(n_in_data[1]), .CP(clk), .Q(n[1]) );
  DFKCNQD1 \n_reg[3]  ( .CN(n1), .D(n_in_data[3]), .CP(clk), .Q(n[3]) );
  DFKCNQD1 \n_reg[31]  ( .CN(n1), .D(n_in_data[31]), .CP(clk), .Q(n[31]) );
  DFKCNQD1 \n_reg[23]  ( .CN(n1), .D(n_in_data[23]), .CP(clk), .Q(n[23]) );
  DFKCNQD1 \n_reg[22]  ( .CN(n1), .D(n_in_data[22]), .CP(clk), .Q(n[22]) );
  DFKCNQD1 \n_reg[21]  ( .CN(n1), .D(n_in_data[21]), .CP(clk), .Q(n[21]) );
  DFKCNQD1 \n_reg[20]  ( .CN(n1), .D(n_in_data[20]), .CP(clk), .Q(n[20]) );
  DFKCNQD1 \n_reg[19]  ( .CN(n1), .D(n_in_data[19]), .CP(clk), .Q(n[19]) );
  DFKCNQD1 \n_reg[18]  ( .CN(n1), .D(n_in_data[18]), .CP(clk), .Q(n[18]) );
  DFKCNQD1 \n_reg[17]  ( .CN(n1), .D(n_in_data[17]), .CP(clk), .Q(n[17]) );
  DFKCNQD1 \n_reg[16]  ( .CN(n1), .D(n_in_data[16]), .CP(clk), .Q(n[16]) );
  DFKCNQD1 \n_reg[15]  ( .CN(n1), .D(n_in_data[15]), .CP(clk), .Q(n[15]) );
  DFKCNQD1 \n_reg[14]  ( .CN(n1), .D(n_in_data[14]), .CP(clk), .Q(n[14]) );
  DFKCNQD1 \n_reg[13]  ( .CN(n1), .D(n_in_data[13]), .CP(clk), .Q(n[13]) );
  DFKCNQD1 \n_reg[5]  ( .CN(n1), .D(n_in_data[5]), .CP(clk), .Q(n[5]) );
  DFKCNQD1 \n_reg[4]  ( .CN(n1), .D(n_in_data[4]), .CP(clk), .Q(n[4]) );
  DFKCNQD1 \n_reg[2]  ( .CN(n1), .D(n_in_data[2]), .CP(clk), .Q(n[2]) );
  DFKCNQD1 \n_reg[36]  ( .CN(n1), .D(n_in_v), .CP(clk), .Q(n[36]) );
  DFKCNQD1 \w_reg[36]  ( .CN(n1), .D(w_in_v), .CP(clk), .Q(w[36]) );
  DFKCNQD1 \n_reg[0]  ( .CN(n1), .D(n_in_data[0]), .CP(clk), .Q(n[0]) );
  DFKCNQD2 \n_reg[32]  ( .CN(n1), .D(n_in_y[0]), .CP(clk), .Q(n[32]) );
  DFKCNQD2 \n_reg[34]  ( .CN(n1), .D(n_in_x[0]), .CP(clk), .Q(n[34]) );
  DFKCNQD2 \n_reg[33]  ( .CN(n1), .D(n_in_y[1]), .CP(clk), .Q(n[33]) );
  DFKCNQD2 \n_reg[35]  ( .CN(n1), .D(n_in_x[1]), .CP(clk), .Q(n[35]) );
  INVD1 U3 ( .I(rst), .ZN(n1) );
  INR2D1 U5 ( .A1(e[36]), .B1(n19), .ZN(N150) );
  low_swing_rx U6 ( .i(n6), .o(n16) );
  low_swing_rx U7 ( .i(n9), .o(n21) );
  low_swing_rx U8 ( .i(n6), .o(n17) );
  low_swing_rx U9 ( .i(n7), .o(n18) );
  low_swing_rx U10 ( .i(n8), .o(n19) );
  low_swing_rx U11 ( .i(n9), .o(n20) );
  NR2D1 U12 ( .A1(n22), .A2(n23), .ZN(N113) );
  NR2D1 U13 ( .A1(n22), .A2(n24), .ZN(N151) );
  NR4D0 U14 ( .A1(n3), .A2(n4), .A3(e_out_v), .A4(e[36]), .ZN(done) );
  low_swing_rx U15 ( .i(n2), .o(n15) );
  low_swing_rx U16 ( .i(n2), .o(n14) );
  low_swing_rx U17 ( .i(n12), .o(n6) );
  low_swing_rx U18 ( .i(n12), .o(n7) );
  low_swing_rx U19 ( .i(n12), .o(n8) );
  low_swing_rx U20 ( .i(n11), .o(n9) );
  low_swing_rx U21 ( .i(n10), .o(n22) );
  low_swing_rx U22 ( .i(n11), .o(n10) );
  INVD1 U23 ( .I(s[36]), .ZN(n23) );
  INVD1 U24 ( .I(o_v_c), .ZN(n24) );
  INR2D0 U25 ( .A1(s[0]), .B1(n13), .ZN(N77) );
  INR2D0 U26 ( .A1(s[1]), .B1(n14), .ZN(N78) );
  INR2D0 U27 ( .A1(s[2]), .B1(n22), .ZN(N79) );
  INR2D0 U28 ( .A1(s[3]), .B1(n22), .ZN(N80) );
  INR2D0 U29 ( .A1(s[4]), .B1(n21), .ZN(N81) );
  INR2D0 U30 ( .A1(s[5]), .B1(n21), .ZN(N82) );
  INR2D0 U31 ( .A1(s[6]), .B1(n21), .ZN(N83) );
  INR2D0 U32 ( .A1(s[7]), .B1(n21), .ZN(N84) );
  INR2D0 U33 ( .A1(s[8]), .B1(n21), .ZN(N85) );
  INR2D0 U34 ( .A1(s[9]), .B1(n21), .ZN(N86) );
  INR2D0 U35 ( .A1(s[10]), .B1(n21), .ZN(N87) );
  INR2D0 U36 ( .A1(s[11]), .B1(n21), .ZN(N88) );
  INR2D0 U37 ( .A1(s[12]), .B1(n21), .ZN(N89) );
  INR2D0 U38 ( .A1(s[13]), .B1(n21), .ZN(N90) );
  INR2D0 U39 ( .A1(s[14]), .B1(n21), .ZN(N91) );
  INR2D0 U40 ( .A1(s[15]), .B1(n20), .ZN(N92) );
  INR2D0 U41 ( .A1(s[16]), .B1(n20), .ZN(N93) );
  INR2D0 U42 ( .A1(s[17]), .B1(n20), .ZN(N94) );
  INR2D0 U43 ( .A1(s[18]), .B1(n20), .ZN(N95) );
  INR2D0 U44 ( .A1(s[19]), .B1(n20), .ZN(N96) );
  INR2D0 U45 ( .A1(s[20]), .B1(n20), .ZN(N97) );
  INR2D0 U46 ( .A1(s[21]), .B1(n20), .ZN(N98) );
  INR2D0 U47 ( .A1(s[22]), .B1(n18), .ZN(N99) );
  INR2D0 U48 ( .A1(s[23]), .B1(n19), .ZN(N100) );
  INR2D0 U49 ( .A1(s[24]), .B1(n14), .ZN(N101) );
  INR2D0 U50 ( .A1(s[25]), .B1(n16), .ZN(N102) );
  INR2D0 U51 ( .A1(s[26]), .B1(n14), .ZN(N103) );
  INR2D0 U52 ( .A1(s[27]), .B1(n15), .ZN(N104) );
  INR2D0 U53 ( .A1(s[28]), .B1(n16), .ZN(N105) );
  INR2D0 U54 ( .A1(s[29]), .B1(n15), .ZN(N106) );
  INR2D0 U55 ( .A1(s[30]), .B1(n16), .ZN(N107) );
  INR2D0 U56 ( .A1(s[31]), .B1(n15), .ZN(N108) );
  INR2D0 U57 ( .A1(s[34]), .B1(n15), .ZN(N111) );
  INR2D0 U58 ( .A1(s[35]), .B1(n15), .ZN(N112) );
  INR2D0 U59 ( .A1(s[32]), .B1(n15), .ZN(N109) );
  INR2D0 U60 ( .A1(s[33]), .B1(n15), .ZN(N110) );
  INR2D0 U61 ( .A1(e[0]), .B1(n15), .ZN(N114) );
  INR2D0 U62 ( .A1(e[1]), .B1(n15), .ZN(N115) );
  INR2D0 U63 ( .A1(e[2]), .B1(n15), .ZN(N116) );
  INR2D0 U64 ( .A1(e[3]), .B1(n14), .ZN(N117) );
  INR2D0 U65 ( .A1(e[4]), .B1(n15), .ZN(N118) );
  INR2D0 U66 ( .A1(e[5]), .B1(n14), .ZN(N119) );
  INR2D0 U67 ( .A1(e[6]), .B1(n14), .ZN(N120) );
  INR2D0 U68 ( .A1(e[7]), .B1(n14), .ZN(N121) );
  INR2D0 U69 ( .A1(e[8]), .B1(n14), .ZN(N122) );
  INR2D0 U70 ( .A1(e[9]), .B1(n14), .ZN(N123) );
  INR2D0 U71 ( .A1(e[10]), .B1(n14), .ZN(N124) );
  INR2D0 U72 ( .A1(e[11]), .B1(n14), .ZN(N125) );
  INR2D0 U73 ( .A1(e[12]), .B1(n18), .ZN(N126) );
  INR2D0 U74 ( .A1(e[13]), .B1(n18), .ZN(N127) );
  INR2D0 U75 ( .A1(e[14]), .B1(n17), .ZN(N128) );
  INR2D0 U76 ( .A1(e[15]), .B1(n18), .ZN(N129) );
  INR2D0 U77 ( .A1(e[16]), .B1(n17), .ZN(N130) );
  INR2D0 U78 ( .A1(e[17]), .B1(n17), .ZN(N131) );
  INR2D0 U79 ( .A1(e[18]), .B1(n17), .ZN(N132) );
  INR2D0 U80 ( .A1(e[19]), .B1(n17), .ZN(N133) );
  INR2D0 U81 ( .A1(e[20]), .B1(n17), .ZN(N134) );
  INR2D0 U82 ( .A1(e[21]), .B1(n17), .ZN(N135) );
  INR2D0 U83 ( .A1(e[22]), .B1(n17), .ZN(N136) );
  INR2D0 U84 ( .A1(e[23]), .B1(n17), .ZN(N137) );
  INR2D0 U85 ( .A1(e[24]), .B1(n17), .ZN(N138) );
  INR2D0 U86 ( .A1(e[25]), .B1(n16), .ZN(N139) );
  INR2D0 U87 ( .A1(e[26]), .B1(n16), .ZN(N140) );
  INR2D0 U88 ( .A1(e[27]), .B1(n16), .ZN(N141) );
  INR2D0 U89 ( .A1(e[28]), .B1(n16), .ZN(N142) );
  INR2D0 U90 ( .A1(e[29]), .B1(n16), .ZN(N143) );
  INR2D0 U91 ( .A1(e[30]), .B1(n16), .ZN(N144) );
  INR2D0 U92 ( .A1(e[31]), .B1(n16), .ZN(N145) );
  INR2D0 U93 ( .A1(e[34]), .B1(n19), .ZN(N148) );
  INR2D0 U94 ( .A1(e[32]), .B1(n16), .ZN(N146) );
  INR2D0 U95 ( .A1(e[33]), .B1(n16), .ZN(N147) );
  INR2D0 U96 ( .A1(e[35]), .B1(n19), .ZN(N149) );
  IND4D1 U97 ( .A1(o_v), .B1(n23), .B2(n24), .B3(n5), .ZN(n3) );
  NR3D0 U98 ( .A1(s_out_v), .A2(w_in_v), .A3(w[36]), .ZN(n5) );
  low_swing_rx U99 ( .i(n13), .o(n2) );
  low_swing_rx U100 ( .i(rst), .o(n13) );
  low_swing_rx U101 ( .i(rst), .o(n12) );
  low_swing_rx U102 ( .i(rst), .o(n11) );
  TIEL U103 ( .ZN(net2424) );
endmodule


module token_bucket_SIGMA3_RATE20_2 ( clk, rst, consume, token_available );
  input clk, rst, consume;
  output token_available;
  wire   N4, N5, N6, N7, N8, N9, N34, N35, N36, N37, N38, \r62/carry[4] ,
         \r62/carry[3] , \r62/carry[2] , n1, n2, n3, n11, n12, n13, n14, n15,
         n16, n17;
  wire   [4:0] rate_counter;
  wire   [1:0] number_tokens;

  OR2D1 U3 ( .A1(number_tokens[0]), .A2(number_tokens[1]), .Z(token_available)
         );
  CKXOR2D1 U6 ( .A1(n14), .A2(number_tokens[1]), .Z(n16) );
  XNR2D1 U11 ( .A1(number_tokens[0]), .A2(N9), .ZN(n13) );
  DFQD1 \number_tokens_reg[0]  ( .D(n11), .CP(clk), .Q(number_tokens[0]) );
  DFQD1 \number_tokens_reg[1]  ( .D(n12), .CP(clk), .Q(number_tokens[1]) );
  DFQD1 \rate_counter_reg[4]  ( .D(N38), .CP(clk), .Q(rate_counter[4]) );
  DFQD1 \rate_counter_reg[3]  ( .D(N37), .CP(clk), .Q(rate_counter[3]) );
  DFQD1 \rate_counter_reg[2]  ( .D(N36), .CP(clk), .Q(rate_counter[2]) );
  DFQD1 \rate_counter_reg[1]  ( .D(N35), .CP(clk), .Q(rate_counter[1]) );
  DFQD1 \rate_counter_reg[0]  ( .D(N34), .CP(clk), .Q(rate_counter[0]) );
  ND2D1 U4 ( .A1(consume), .A2(n13), .ZN(n14) );
  OAI211D1 U5 ( .A1(consume), .A2(n13), .B(n14), .C(n15), .ZN(n11) );
  INVD1 U7 ( .I(n17), .ZN(n3) );
  INR2D1 U8 ( .A1(N8), .B1(n1), .ZN(N38) );
  INR2D1 U9 ( .A1(N7), .B1(n1), .ZN(N37) );
  INR2D1 U10 ( .A1(N6), .B1(n1), .ZN(N36) );
  INR2D1 U12 ( .A1(N5), .B1(n1), .ZN(N35) );
  INR2D1 U13 ( .A1(N4), .B1(n1), .ZN(N34) );
  OAI221D0 U14 ( .A1(consume), .A2(n17), .B1(n3), .B2(n16), .C(n15), .ZN(n12)
         );
  HA1D0 U15 ( .A(rate_counter[2]), .B(\r62/carry[2] ), .CO(\r62/carry[3] ), 
        .S(N6) );
  HA1D0 U16 ( .A(rate_counter[1]), .B(rate_counter[0]), .CO(\r62/carry[2] ), 
        .S(N5) );
  HA1D0 U17 ( .A(rate_counter[3]), .B(\r62/carry[3] ), .CO(\r62/carry[4] ), 
        .S(N7) );
  AOI21D1 U18 ( .A1(n3), .A2(number_tokens[1]), .B(n1), .ZN(n15) );
  ND2D1 U19 ( .A1(number_tokens[0]), .A2(N9), .ZN(n17) );
  INVD1 U20 ( .I(rate_counter[0]), .ZN(N4) );
  low_swing_rx U21 ( .i(rst), .o(n1) );
  CKXOR2D0 U22 ( .A1(\r62/carry[4] ), .A2(rate_counter[4]), .Z(N8) );
  CKND2D0 U23 ( .A1(N8), .A2(N6), .ZN(n2) );
  NR4D0 U24 ( .A1(n2), .A2(N4), .A3(N7), .A4(N5), .ZN(N9) );
endmodule


module client_SIGMA3_RATE20_VC_W3_X_W2_Y_W2_X2_Y3_D_W32_N_PACKETS128 ( clk, 
        rst, i_ack, i_v, i_vc, i_x, i_y, i_data, i_b, done, o_v, o_x, o_y, 
        o_data );
  output [2:0] i_vc;
  output [1:0] i_x;
  output [1:0] i_y;
  output [31:0] i_data;
  output [2:0] i_b;
  input [1:0] o_x;
  input [1:0] o_y;
  input [31:0] o_data;
  input clk, rst, i_ack, o_v;
  output i_v, done;
  wire   \*Logic0* , i_v, token_avail, n9, n10, n11, n12, n13, n14, n15, n16,
         n17, n18, n19, n20, n21, n22, n23, n24, n25, n26, n27, n28, n29, n30,
         n31, n32, n33, n34, n35, n36, n37, n38, n39, n40, n41, n42, n43, n44,
         n45, n46, n47, n48, n49, n50, n51, n52, n53, n54, n55, n56, n57, n58,
         n59, n60, n61, n62, n1, n2, n3, n4, n5, n6, n7, n8;
  assign done = \*Logic0* ;
  assign i_b[1] = \*Logic0* ;
  assign i_b[2] = \*Logic0* ;
  assign i_b[0] = i_v;

  MOAI22D1 U3 ( .A1(n9), .A2(n8), .B1(i_y[0]), .B2(n10), .ZN(n23) );
  CKXOR2D1 U4 ( .A1(n11), .A2(o_y[0]), .Z(n9) );
  MOAI22D1 U5 ( .A1(n12), .A2(n8), .B1(i_y[1]), .B2(n10), .ZN(n24) );
  CKXOR2D1 U6 ( .A1(o_y[1]), .A2(n13), .Z(n12) );
  MOAI22D1 U10 ( .A1(n16), .A2(n8), .B1(i_x[1]), .B2(n10), .ZN(n26) );
  CKXOR2D1 U11 ( .A1(o_x[1]), .A2(n17), .Z(n16) );
  CKXOR2D1 U17 ( .A1(n7), .A2(o_data[0]), .Z(n18) );
  AN2XD1 U51 ( .A1(o_v), .A2(n14), .Z(n21) );
  AO21D1 U52 ( .A1(n7), .A2(n14), .B(n10), .Z(n62) );
  token_bucket_SIGMA3_RATE20_2 regulator ( .clk(clk), .rst(rst), .consume(n7), 
        .token_available(token_avail) );
  DFQD1 \i_vc_r_reg[2]  ( .D(n29), .CP(clk), .Q(i_vc[2]) );
  DFQD1 \i_vc_r_reg[1]  ( .D(n28), .CP(clk), .Q(i_vc[1]) );
  DFQD1 \i_vc_r_reg[0]  ( .D(n27), .CP(clk), .Q(i_vc[0]) );
  DFQD1 \i_d_r_reg[31]  ( .D(n30), .CP(clk), .Q(i_data[31]) );
  DFQD1 \i_d_r_reg[30]  ( .D(n31), .CP(clk), .Q(i_data[30]) );
  DFQD1 \i_d_r_reg[29]  ( .D(n32), .CP(clk), .Q(i_data[29]) );
  DFQD1 \i_d_r_reg[28]  ( .D(n33), .CP(clk), .Q(i_data[28]) );
  DFQD1 \i_d_r_reg[27]  ( .D(n34), .CP(clk), .Q(i_data[27]) );
  DFQD1 \i_d_r_reg[26]  ( .D(n35), .CP(clk), .Q(i_data[26]) );
  DFQD1 \i_d_r_reg[25]  ( .D(n36), .CP(clk), .Q(i_data[25]) );
  DFQD1 \i_d_r_reg[24]  ( .D(n37), .CP(clk), .Q(i_data[24]) );
  DFQD1 \i_d_r_reg[23]  ( .D(n38), .CP(clk), .Q(i_data[23]) );
  DFQD1 \i_d_r_reg[22]  ( .D(n39), .CP(clk), .Q(i_data[22]) );
  DFQD1 \i_d_r_reg[21]  ( .D(n40), .CP(clk), .Q(i_data[21]) );
  DFQD1 \i_d_r_reg[20]  ( .D(n41), .CP(clk), .Q(i_data[20]) );
  DFQD1 \i_d_r_reg[19]  ( .D(n42), .CP(clk), .Q(i_data[19]) );
  DFQD1 \i_d_r_reg[18]  ( .D(n43), .CP(clk), .Q(i_data[18]) );
  DFQD1 \i_d_r_reg[17]  ( .D(n44), .CP(clk), .Q(i_data[17]) );
  DFQD1 \i_d_r_reg[16]  ( .D(n45), .CP(clk), .Q(i_data[16]) );
  DFQD1 \i_d_r_reg[15]  ( .D(n46), .CP(clk), .Q(i_data[15]) );
  DFQD1 \i_d_r_reg[14]  ( .D(n47), .CP(clk), .Q(i_data[14]) );
  DFQD1 \i_d_r_reg[13]  ( .D(n48), .CP(clk), .Q(i_data[13]) );
  DFQD1 \i_d_r_reg[12]  ( .D(n49), .CP(clk), .Q(i_data[12]) );
  DFQD1 \i_d_r_reg[11]  ( .D(n50), .CP(clk), .Q(i_data[11]) );
  DFQD1 \i_d_r_reg[10]  ( .D(n51), .CP(clk), .Q(i_data[10]) );
  DFQD1 \i_d_r_reg[9]  ( .D(n52), .CP(clk), .Q(i_data[9]) );
  DFQD1 \i_d_r_reg[8]  ( .D(n53), .CP(clk), .Q(i_data[8]) );
  DFQD1 \i_d_r_reg[7]  ( .D(n54), .CP(clk), .Q(i_data[7]) );
  DFQD1 \i_d_r_reg[6]  ( .D(n55), .CP(clk), .Q(i_data[6]) );
  DFQD1 \i_d_r_reg[5]  ( .D(n56), .CP(clk), .Q(i_data[5]) );
  DFQD1 \i_d_r_reg[4]  ( .D(n57), .CP(clk), .Q(i_data[4]) );
  DFQD1 \i_d_r_reg[3]  ( .D(n58), .CP(clk), .Q(i_data[3]) );
  DFQD1 \i_d_r_reg[2]  ( .D(n59), .CP(clk), .Q(i_data[2]) );
  DFQD1 \i_d_r_reg[1]  ( .D(n60), .CP(clk), .Q(i_data[1]) );
  DFQD1 \i_d_r_reg[0]  ( .D(n61), .CP(clk), .Q(i_data[0]) );
  DFQD1 \i_y_r_reg[1]  ( .D(n24), .CP(clk), .Q(i_y[1]) );
  DFQD1 \i_y_r_reg[0]  ( .D(n23), .CP(clk), .Q(i_y[0]) );
  DFQD1 \i_x_r_reg[0]  ( .D(n25), .CP(clk), .Q(i_x[0]) );
  DFQD1 \i_x_r_reg[1]  ( .D(n26), .CP(clk), .Q(i_x[1]) );
  DFQD1 waiting_for_ack_reg ( .D(n62), .CP(clk), .Q(i_v) );
  low_swing_rx U7 ( .i(n21), .o(n1) );
  low_swing_rx U8 ( .i(n21), .o(n2) );
  low_swing_rx U9 ( .i(n21), .o(n3) );
  low_swing_rx U12 ( .i(n20), .o(n6) );
  low_swing_rx U13 ( .i(n20), .o(n5) );
  low_swing_rx U14 ( .i(n20), .o(n4) );
  INVD1 U15 ( .I(n11), .ZN(n7) );
  OAI21D1 U16 ( .A1(n7), .A2(n18), .B(n14), .ZN(n19) );
  INVD1 U18 ( .I(n14), .ZN(n8) );
  INR2D1 U19 ( .A1(n22), .B1(rst), .ZN(n14) );
  IND2D1 U20 ( .A1(i_ack), .B1(i_v), .ZN(n22) );
  AO22D0 U21 ( .A1(i_data[1]), .A2(n6), .B1(o_data[1]), .B2(n1), .Z(n60) );
  AO22D0 U22 ( .A1(i_data[2]), .A2(n6), .B1(o_data[2]), .B2(n1), .Z(n59) );
  AO22D0 U23 ( .A1(i_data[3]), .A2(n6), .B1(o_data[3]), .B2(n1), .Z(n58) );
  AO22D0 U24 ( .A1(i_data[4]), .A2(n6), .B1(o_data[4]), .B2(n1), .Z(n57) );
  AO22D0 U25 ( .A1(i_data[5]), .A2(n6), .B1(o_data[5]), .B2(n1), .Z(n56) );
  AO22D0 U26 ( .A1(i_data[6]), .A2(n6), .B1(o_data[6]), .B2(n1), .Z(n55) );
  AO22D0 U27 ( .A1(i_data[7]), .A2(n6), .B1(o_data[7]), .B2(n1), .Z(n54) );
  AO22D0 U28 ( .A1(i_data[8]), .A2(n5), .B1(o_data[8]), .B2(n1), .Z(n53) );
  AO22D0 U29 ( .A1(i_data[9]), .A2(n5), .B1(o_data[9]), .B2(n1), .Z(n52) );
  AO22D0 U30 ( .A1(i_data[10]), .A2(n5), .B1(o_data[10]), .B2(n1), .Z(n51) );
  AO22D0 U31 ( .A1(i_data[11]), .A2(n5), .B1(o_data[11]), .B2(n1), .Z(n50) );
  AO22D0 U32 ( .A1(i_data[12]), .A2(n5), .B1(o_data[12]), .B2(n1), .Z(n49) );
  AO22D0 U33 ( .A1(i_data[13]), .A2(n5), .B1(o_data[13]), .B2(n2), .Z(n48) );
  AO22D0 U34 ( .A1(i_data[14]), .A2(n5), .B1(o_data[14]), .B2(n2), .Z(n47) );
  AO22D0 U35 ( .A1(i_data[15]), .A2(n5), .B1(o_data[15]), .B2(n2), .Z(n46) );
  AO22D0 U36 ( .A1(i_data[16]), .A2(n5), .B1(o_data[16]), .B2(n2), .Z(n45) );
  AO22D0 U37 ( .A1(i_data[17]), .A2(n5), .B1(o_data[17]), .B2(n2), .Z(n44) );
  AO22D0 U38 ( .A1(i_data[18]), .A2(n5), .B1(o_data[18]), .B2(n2), .Z(n43) );
  AO22D0 U39 ( .A1(i_data[19]), .A2(n5), .B1(o_data[19]), .B2(n2), .Z(n42) );
  AO22D0 U40 ( .A1(i_data[20]), .A2(n4), .B1(o_data[20]), .B2(n2), .Z(n41) );
  AO22D0 U41 ( .A1(i_data[21]), .A2(n4), .B1(o_data[21]), .B2(n2), .Z(n40) );
  AO22D0 U42 ( .A1(i_data[22]), .A2(n4), .B1(o_data[22]), .B2(n2), .Z(n39) );
  AO22D0 U43 ( .A1(i_data[23]), .A2(n4), .B1(o_data[23]), .B2(n2), .Z(n38) );
  AO22D0 U44 ( .A1(i_data[24]), .A2(n4), .B1(o_data[24]), .B2(n2), .Z(n37) );
  AO22D0 U45 ( .A1(i_data[25]), .A2(n4), .B1(o_data[25]), .B2(n2), .Z(n36) );
  AO22D0 U46 ( .A1(i_data[26]), .A2(n4), .B1(o_data[26]), .B2(n3), .Z(n35) );
  AO22D0 U47 ( .A1(i_data[27]), .A2(n4), .B1(o_data[27]), .B2(n3), .Z(n34) );
  AO22D0 U48 ( .A1(i_data[28]), .A2(n4), .B1(o_data[28]), .B2(n3), .Z(n33) );
  AO22D0 U49 ( .A1(i_data[29]), .A2(n4), .B1(o_data[29]), .B2(n3), .Z(n32) );
  AO22D0 U50 ( .A1(i_data[30]), .A2(n4), .B1(o_data[30]), .B2(n3), .Z(n31) );
  AO22D0 U53 ( .A1(i_data[31]), .A2(n4), .B1(o_data[31]), .B2(n3), .Z(n30) );
  AO22D0 U54 ( .A1(o_data[0]), .A2(n1), .B1(i_data[0]), .B2(n6), .Z(n61) );
  NR2D1 U55 ( .A1(rst), .A2(n14), .ZN(n20) );
  ND2D1 U56 ( .A1(token_avail), .A2(n22), .ZN(n11) );
  ND2D1 U57 ( .A1(n7), .A2(o_y[0]), .ZN(n13) );
  IOA21D1 U58 ( .A1(i_vc[1]), .A2(n10), .B(n19), .ZN(n28) );
  IOA21D1 U59 ( .A1(i_vc[2]), .A2(n10), .B(n19), .ZN(n29) );
  AO22D0 U60 ( .A1(n18), .A2(n14), .B1(i_vc[0]), .B2(n10), .Z(n27) );
  AO22D0 U61 ( .A1(i_x[0]), .A2(n10), .B1(n14), .B2(n15), .Z(n25) );
  XOR3D1 U62 ( .A1(o_x[0]), .A2(o_v), .A3(i_ack), .Z(n15) );
  NR2D1 U63 ( .A1(n22), .A2(rst), .ZN(n10) );
  ND2D1 U64 ( .A1(i_ack), .A2(o_v), .ZN(n17) );
  TIEL U65 ( .ZN(\*Logic0* ) );
endmodule


module dor_X_W2_Y_W2_X3_Y3 ( n_x, n_y, n_v, w_x, w_y, w_v, i_x, i_y, i_v, e_v, 
        s_v, o_v, n2s, w2s, w2e, i_ack );
  input [1:0] n_x;
  input [1:0] n_y;
  input [1:0] w_x;
  input [1:0] w_y;
  input [1:0] i_x;
  input [1:0] i_y;
  input n_v, w_v, i_v;
  output e_v, s_v, o_v, n2s, w2s, w2e, i_ack;
  wire   i_v, n6, n7, n8, n9, n10, n11, n12, n13, n1, n2, n5, n14, n15;
  assign i_ack = i_v;

  AN2XD1 U6 ( .A1(w_y[0]), .A2(w_y[1]), .Z(n7) );
  AN2XD1 U15 ( .A1(i_x[1]), .A2(i_x[0]), .Z(n10) );
  ND4D0 U3 ( .A1(n_y[1]), .A2(n_y[0]), .A3(n_x[1]), .A4(n_x[0]), .ZN(n9) );
  INVD1 U4 ( .I(n1), .ZN(w2s) );
  ND2D1 U5 ( .A1(n10), .A2(n11), .ZN(n8) );
  OR2D1 U7 ( .A1(n14), .A2(n13), .Z(n1) );
  OAI211D1 U8 ( .A1(n10), .A2(n5), .B(n6), .C(n2), .ZN(e_v) );
  INVD1 U9 ( .I(n2s), .ZN(n2) );
  OAI21D1 U10 ( .A1(n14), .A2(n2), .B(n6), .ZN(w2e) );
  ND3D1 U11 ( .A1(i_y[0]), .A2(n10), .A3(i_y[1]), .ZN(n11) );
  OAI222D0 U12 ( .A1(n7), .A2(n1), .B1(n5), .B2(n8), .C1(n15), .C2(n2), .ZN(
        s_v) );
  INVD1 U13 ( .I(n9), .ZN(n15) );
  OAI222D0 U14 ( .A1(n1), .A2(n12), .B1(n5), .B2(n11), .C1(n2), .C2(n9), .ZN(
        o_v) );
  ND2D1 U16 ( .A1(w_y[1]), .A2(w_y[0]), .ZN(n12) );
  ND2D1 U17 ( .A1(w_x[1]), .A2(w_x[0]), .ZN(n13) );
  INVD1 U18 ( .I(w_v), .ZN(n14) );
  ND2D1 U19 ( .A1(w_v), .A2(n13), .ZN(n6) );
  low_swing_rx U20 ( .i(n_v), .o(n2s) );
  INVD1 U21 ( .I(i_v), .ZN(n5) );
endmodule


module torus_switch_X_W2_Y_W2_D_W32_X3_Y3 ( clk, rst, n_in_v, n_in_x, n_in_y, 
        n_in_data, w_in_v, w_in_x, w_in_y, w_in_data, i_v, i_x, i_y, i_data, 
        i_ack, o_v, s_out_v, s_out_x, s_out_y, s_out_data, e_out_v, e_out_x, 
        e_out_y, e_out_data, done );
  input [1:0] n_in_x;
  input [1:0] n_in_y;
  input [31:0] n_in_data;
  input [1:0] w_in_x;
  input [1:0] w_in_y;
  input [31:0] w_in_data;
  input [1:0] i_x;
  input [1:0] i_y;
  input [31:0] i_data;
  output [1:0] s_out_x;
  output [1:0] s_out_y;
  output [31:0] s_out_data;
  output [1:0] e_out_x;
  output [1:0] e_out_y;
  output [31:0] e_out_data;
  input clk, rst, n_in_v, w_in_v, i_v;
  output i_ack, o_v, s_out_v, e_out_v, done;
  wire   o_v_c, n2s, w2s, w2e, N77, N78, N79, N80, N81, N82, N83, N84, N85,
         N86, N87, N88, N89, N90, N91, N92, N93, N94, N95, N96, N97, N98, N99,
         N100, N101, N102, N103, N104, N105, N106, N107, N108, N109, N110,
         N111, N112, N113, N150, N151, net2352, n3, n4, n5, n1, n2, n6, n7, n8,
         n9, n10, n11, n12, n13, n14, n15, n16, n17, n18, n19, n20, n21, n22,
         n23;
  wire   [36:0] n;
  wire   [36:0] w;
  tri   [36:0] e;
  tri   [36:0] s;

  torus_xbar_1b \genblk1[0].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[0]), .p2e(
        net2352), .p2s(net2352), .pi(i_data[0]), .w2e(w2e), .w2s(w2s), .wi(
        w[0]), .eo(e[0]), .so(s[0]) );
  torus_xbar_1b \genblk1[1].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[1]), .p2e(
        net2352), .p2s(net2352), .pi(i_data[1]), .w2e(w2e), .w2s(w2s), .wi(
        w[1]), .eo(e[1]), .so(s[1]) );
  torus_xbar_1b \genblk1[2].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[2]), .p2e(
        net2352), .p2s(net2352), .pi(i_data[2]), .w2e(w2e), .w2s(w2s), .wi(
        w[2]), .eo(e[2]), .so(s[2]) );
  torus_xbar_1b \genblk1[3].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[3]), .p2e(
        net2352), .p2s(net2352), .pi(i_data[3]), .w2e(w2e), .w2s(w2s), .wi(
        w[3]), .eo(e[3]), .so(s[3]) );
  torus_xbar_1b \genblk1[4].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[4]), .p2e(
        net2352), .p2s(net2352), .pi(i_data[4]), .w2e(w2e), .w2s(w2s), .wi(
        w[4]), .eo(e[4]), .so(s[4]) );
  torus_xbar_1b \genblk1[5].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[5]), .p2e(
        net2352), .p2s(net2352), .pi(i_data[5]), .w2e(w2e), .w2s(w2s), .wi(
        w[5]), .eo(e[5]), .so(s[5]) );
  torus_xbar_1b \genblk1[6].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[6]), .p2e(
        net2352), .p2s(net2352), .pi(i_data[6]), .w2e(w2e), .w2s(w2s), .wi(
        w[6]), .eo(e[6]), .so(s[6]) );
  torus_xbar_1b \genblk1[7].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[7]), .p2e(
        net2352), .p2s(net2352), .pi(i_data[7]), .w2e(w2e), .w2s(w2s), .wi(
        w[7]), .eo(e[7]), .so(s[7]) );
  torus_xbar_1b \genblk1[8].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[8]), .p2e(
        net2352), .p2s(net2352), .pi(i_data[8]), .w2e(w2e), .w2s(w2s), .wi(
        w[8]), .eo(e[8]), .so(s[8]) );
  torus_xbar_1b \genblk1[9].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[9]), .p2e(
        net2352), .p2s(net2352), .pi(i_data[9]), .w2e(w2e), .w2s(w2s), .wi(
        w[9]), .eo(e[9]), .so(s[9]) );
  torus_xbar_1b \genblk1[10].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[10]), .p2e(
        net2352), .p2s(net2352), .pi(i_data[10]), .w2e(w2e), .w2s(w2s), .wi(
        w[10]), .eo(e[10]), .so(s[10]) );
  torus_xbar_1b \genblk1[11].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[11]), .p2e(
        net2352), .p2s(net2352), .pi(i_data[11]), .w2e(w2e), .w2s(w2s), .wi(
        w[11]), .eo(e[11]), .so(s[11]) );
  torus_xbar_1b \genblk1[12].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[12]), .p2e(
        net2352), .p2s(net2352), .pi(i_data[12]), .w2e(w2e), .w2s(w2s), .wi(
        w[12]), .eo(e[12]), .so(s[12]) );
  torus_xbar_1b \genblk1[13].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[13]), .p2e(
        net2352), .p2s(net2352), .pi(i_data[13]), .w2e(w2e), .w2s(w2s), .wi(
        w[13]), .eo(e[13]), .so(s[13]) );
  torus_xbar_1b \genblk1[14].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[14]), .p2e(
        net2352), .p2s(net2352), .pi(i_data[14]), .w2e(w2e), .w2s(w2s), .wi(
        w[14]), .eo(e[14]), .so(s[14]) );
  torus_xbar_1b \genblk1[15].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[15]), .p2e(
        net2352), .p2s(net2352), .pi(i_data[15]), .w2e(w2e), .w2s(w2s), .wi(
        w[15]), .eo(e[15]), .so(s[15]) );
  torus_xbar_1b \genblk1[16].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[16]), .p2e(
        net2352), .p2s(net2352), .pi(i_data[16]), .w2e(w2e), .w2s(w2s), .wi(
        w[16]), .eo(e[16]), .so(s[16]) );
  torus_xbar_1b \genblk1[17].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[17]), .p2e(
        net2352), .p2s(net2352), .pi(i_data[17]), .w2e(w2e), .w2s(w2s), .wi(
        w[17]), .eo(e[17]), .so(s[17]) );
  torus_xbar_1b \genblk1[18].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[18]), .p2e(
        net2352), .p2s(net2352), .pi(i_data[18]), .w2e(w2e), .w2s(w2s), .wi(
        w[18]), .eo(e[18]), .so(s[18]) );
  torus_xbar_1b \genblk1[19].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[19]), .p2e(
        net2352), .p2s(net2352), .pi(i_data[19]), .w2e(w2e), .w2s(w2s), .wi(
        w[19]), .eo(e[19]), .so(s[19]) );
  torus_xbar_1b \genblk1[20].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[20]), .p2e(
        net2352), .p2s(net2352), .pi(i_data[20]), .w2e(w2e), .w2s(w2s), .wi(
        w[20]), .eo(e[20]), .so(s[20]) );
  torus_xbar_1b \genblk1[21].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[21]), .p2e(
        net2352), .p2s(net2352), .pi(i_data[21]), .w2e(w2e), .w2s(w2s), .wi(
        w[21]), .eo(e[21]), .so(s[21]) );
  torus_xbar_1b \genblk1[22].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[22]), .p2e(
        net2352), .p2s(net2352), .pi(i_data[22]), .w2e(w2e), .w2s(w2s), .wi(
        w[22]), .eo(e[22]), .so(s[22]) );
  torus_xbar_1b \genblk1[23].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[23]), .p2e(
        net2352), .p2s(net2352), .pi(i_data[23]), .w2e(w2e), .w2s(w2s), .wi(
        w[23]), .eo(e[23]), .so(s[23]) );
  torus_xbar_1b \genblk1[24].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[24]), .p2e(
        net2352), .p2s(net2352), .pi(i_data[24]), .w2e(w2e), .w2s(w2s), .wi(
        w[24]), .eo(e[24]), .so(s[24]) );
  torus_xbar_1b \genblk1[25].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[25]), .p2e(
        net2352), .p2s(net2352), .pi(i_data[25]), .w2e(w2e), .w2s(w2s), .wi(
        w[25]), .eo(e[25]), .so(s[25]) );
  torus_xbar_1b \genblk1[26].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[26]), .p2e(
        net2352), .p2s(net2352), .pi(i_data[26]), .w2e(w2e), .w2s(w2s), .wi(
        w[26]), .eo(e[26]), .so(s[26]) );
  torus_xbar_1b \genblk1[27].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[27]), .p2e(
        net2352), .p2s(net2352), .pi(i_data[27]), .w2e(w2e), .w2s(w2s), .wi(
        w[27]), .eo(e[27]), .so(s[27]) );
  torus_xbar_1b \genblk1[28].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[28]), .p2e(
        net2352), .p2s(net2352), .pi(i_data[28]), .w2e(w2e), .w2s(w2s), .wi(
        w[28]), .eo(e[28]), .so(s[28]) );
  torus_xbar_1b \genblk1[29].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[29]), .p2e(
        net2352), .p2s(net2352), .pi(i_data[29]), .w2e(w2e), .w2s(w2s), .wi(
        w[29]), .eo(e[29]), .so(s[29]) );
  torus_xbar_1b \genblk1[30].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[30]), .p2e(
        net2352), .p2s(net2352), .pi(i_data[30]), .w2e(w2e), .w2s(w2s), .wi(
        w[30]), .eo(e[30]), .so(s[30]) );
  torus_xbar_1b \genblk1[31].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[31]), .p2e(
        net2352), .p2s(net2352), .pi(i_data[31]), .w2e(w2e), .w2s(w2s), .wi(
        w[31]), .eo(e[31]), .so(s[31]) );
  torus_xbar_1b \genblk1[32].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[32]), .p2e(
        net2352), .p2s(net2352), .pi(i_y[0]), .w2e(w2e), .w2s(w2s), .wi(w[32]), 
        .eo(e[32]), .so(s[32]) );
  torus_xbar_1b \genblk1[33].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[33]), .p2e(
        net2352), .p2s(net2352), .pi(i_y[1]), .w2e(w2e), .w2s(w2s), .wi(w[33]), 
        .eo(e[33]), .so(s[33]) );
  torus_xbar_1b \genblk1[34].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[34]), .p2e(
        net2352), .p2s(net2352), .pi(i_x[0]), .w2e(w2e), .w2s(w2s), .wi(w[34]), 
        .eo(e[34]), .so(s[34]) );
  torus_xbar_1b \genblk1[35].u_torus_xbar_1b  ( .n2s(n2s), .ni(n[35]), .p2e(
        net2352), .p2s(net2352), .pi(i_x[1]), .w2e(w2e), .w2s(w2s), .wi(w[35]), 
        .eo(e[35]), .so(s[35]) );
  OR3D1 U4 ( .A1(n_in_v), .A2(n[36]), .A3(i_v), .Z(n4) );
  dor_X_W2_Y_W2_X3_Y3 u_dor ( .n_x(n[35:34]), .n_y(n[33:32]), .n_v(n[36]), 
        .w_x(w[35:34]), .w_y(w[33:32]), .w_v(w[36]), .i_x(i_x), .i_y(i_y), 
        .i_v(i_v), .e_v(e[36]), .s_v(s[36]), .o_v(o_v_c), .n2s(n2s), .w2s(w2s), 
        .w2e(w2e), .i_ack(i_ack) );
  DFQD1 o_v_reg ( .D(N151), .CP(clk), .Q(o_v) );
  DFQD1 \s_out_data_reg[6]  ( .D(N83), .CP(clk), .Q(s_out_data[6]) );
  DFQD1 \s_out_data_reg[31]  ( .D(N108), .CP(clk), .Q(s_out_data[31]) );
  DFQD1 \s_out_data_reg[30]  ( .D(N107), .CP(clk), .Q(s_out_data[30]) );
  DFQD1 \s_out_data_reg[29]  ( .D(N106), .CP(clk), .Q(s_out_data[29]) );
  DFQD1 \s_out_data_reg[28]  ( .D(N105), .CP(clk), .Q(s_out_data[28]) );
  DFQD1 \s_out_data_reg[27]  ( .D(N104), .CP(clk), .Q(s_out_data[27]) );
  DFQD1 \s_out_data_reg[26]  ( .D(N103), .CP(clk), .Q(s_out_data[26]) );
  DFQD1 \s_out_data_reg[25]  ( .D(N102), .CP(clk), .Q(s_out_data[25]) );
  DFQD1 \s_out_data_reg[24]  ( .D(N101), .CP(clk), .Q(s_out_data[24]) );
  DFQD1 \s_out_data_reg[23]  ( .D(N100), .CP(clk), .Q(s_out_data[23]) );
  DFQD1 \s_out_data_reg[22]  ( .D(N99), .CP(clk), .Q(s_out_data[22]) );
  DFQD1 \s_out_data_reg[21]  ( .D(N98), .CP(clk), .Q(s_out_data[21]) );
  DFQD1 \s_out_data_reg[20]  ( .D(N97), .CP(clk), .Q(s_out_data[20]) );
  DFQD1 \s_out_data_reg[19]  ( .D(N96), .CP(clk), .Q(s_out_data[19]) );
  DFQD1 \s_out_data_reg[18]  ( .D(N95), .CP(clk), .Q(s_out_data[18]) );
  DFQD1 \s_out_data_reg[17]  ( .D(N94), .CP(clk), .Q(s_out_data[17]) );
  DFQD1 \s_out_data_reg[16]  ( .D(N93), .CP(clk), .Q(s_out_data[16]) );
  DFQD1 \s_out_data_reg[15]  ( .D(N92), .CP(clk), .Q(s_out_data[15]) );
  DFQD1 \s_out_data_reg[14]  ( .D(N91), .CP(clk), .Q(s_out_data[14]) );
  DFQD1 \s_out_data_reg[13]  ( .D(N90), .CP(clk), .Q(s_out_data[13]) );
  DFQD1 \s_out_data_reg[12]  ( .D(N89), .CP(clk), .Q(s_out_data[12]) );
  DFQD1 \s_out_data_reg[11]  ( .D(N88), .CP(clk), .Q(s_out_data[11]) );
  DFQD1 \s_out_data_reg[10]  ( .D(N87), .CP(clk), .Q(s_out_data[10]) );
  DFQD1 \s_out_data_reg[9]  ( .D(N86), .CP(clk), .Q(s_out_data[9]) );
  DFQD1 \s_out_data_reg[8]  ( .D(N85), .CP(clk), .Q(s_out_data[8]) );
  DFQD1 \s_out_data_reg[7]  ( .D(N84), .CP(clk), .Q(s_out_data[7]) );
  DFQD1 \s_out_data_reg[5]  ( .D(N82), .CP(clk), .Q(s_out_data[5]) );
  DFQD1 \s_out_data_reg[4]  ( .D(N81), .CP(clk), .Q(s_out_data[4]) );
  DFQD1 \s_out_data_reg[3]  ( .D(N80), .CP(clk), .Q(s_out_data[3]) );
  DFQD1 \s_out_data_reg[2]  ( .D(N79), .CP(clk), .Q(s_out_data[2]) );
  DFQD1 \s_out_data_reg[1]  ( .D(N78), .CP(clk), .Q(s_out_data[1]) );
  DFQD1 \s_out_x_reg[0]  ( .D(N111), .CP(clk), .Q(s_out_x[0]) );
  DFQD1 \s_out_y_reg[1]  ( .D(N110), .CP(clk), .Q(s_out_y[1]) );
  DFQD1 \s_out_x_reg[1]  ( .D(N112), .CP(clk), .Q(s_out_x[1]) );
  DFQD1 \s_out_data_reg[0]  ( .D(N77), .CP(clk), .Q(s_out_data[0]) );
  DFQD1 \s_out_y_reg[0]  ( .D(N109), .CP(clk), .Q(s_out_y[0]) );
  DFQD1 s_out_v_reg ( .D(N113), .CP(clk), .Q(s_out_v) );
  DFQD1 e_out_v_reg ( .D(N150), .CP(clk), .Q(e_out_v) );
  DFKCNQD1 \e_out_y_reg[1]  ( .CN(n1), .D(e[33]), .CP(clk), .Q(e_out_y[1]) );
  DFKCNQD1 \e_out_y_reg[0]  ( .CN(n1), .D(e[32]), .CP(clk), .Q(e_out_y[0]) );
  DFKCNQD1 \e_out_x_reg[0]  ( .CN(n1), .D(e[34]), .CP(clk), .Q(e_out_x[0]) );
  DFKCNQD1 \e_out_x_reg[1]  ( .CN(n1), .D(e[35]), .CP(clk), .Q(e_out_x[1]) );
  DFKCNQD1 \e_out_data_reg[31]  ( .CN(n1), .D(e[31]), .CP(clk), .Q(
        e_out_data[31]) );
  DFKCNQD1 \e_out_data_reg[30]  ( .CN(n1), .D(e[30]), .CP(clk), .Q(
        e_out_data[30]) );
  DFKCNQD1 \e_out_data_reg[29]  ( .CN(n1), .D(e[29]), .CP(clk), .Q(
        e_out_data[29]) );
  DFKCNQD1 \e_out_data_reg[28]  ( .CN(n1), .D(e[28]), .CP(clk), .Q(
        e_out_data[28]) );
  DFKCNQD1 \e_out_data_reg[27]  ( .CN(n1), .D(e[27]), .CP(clk), .Q(
        e_out_data[27]) );
  DFKCNQD1 \e_out_data_reg[26]  ( .CN(n1), .D(e[26]), .CP(clk), .Q(
        e_out_data[26]) );
  DFKCNQD1 \e_out_data_reg[25]  ( .CN(n1), .D(e[25]), .CP(clk), .Q(
        e_out_data[25]) );
  DFKCNQD1 \e_out_data_reg[24]  ( .CN(n1), .D(e[24]), .CP(clk), .Q(
        e_out_data[24]) );
  DFKCNQD1 \e_out_data_reg[23]  ( .CN(n1), .D(e[23]), .CP(clk), .Q(
        e_out_data[23]) );
  DFKCNQD1 \e_out_data_reg[22]  ( .CN(n1), .D(e[22]), .CP(clk), .Q(
        e_out_data[22]) );
  DFKCNQD1 \e_out_data_reg[21]  ( .CN(n1), .D(e[21]), .CP(clk), .Q(
        e_out_data[21]) );
  DFKCNQD1 \e_out_data_reg[20]  ( .CN(n1), .D(e[20]), .CP(clk), .Q(
        e_out_data[20]) );
  DFKCNQD1 \e_out_data_reg[19]  ( .CN(n1), .D(e[19]), .CP(clk), .Q(
        e_out_data[19]) );
  DFKCNQD1 \e_out_data_reg[18]  ( .CN(n1), .D(e[18]), .CP(clk), .Q(
        e_out_data[18]) );
  DFKCNQD1 \e_out_data_reg[17]  ( .CN(n1), .D(e[17]), .CP(clk), .Q(
        e_out_data[17]) );
  DFKCNQD1 \e_out_data_reg[16]  ( .CN(n1), .D(e[16]), .CP(clk), .Q(
        e_out_data[16]) );
  DFKCNQD1 \e_out_data_reg[15]  ( .CN(n1), .D(e[15]), .CP(clk), .Q(
        e_out_data[15]) );
  DFKCNQD1 \e_out_data_reg[14]  ( .CN(n1), .D(e[14]), .CP(clk), .Q(
        e_out_data[14]) );
  DFKCNQD1 \e_out_data_reg[13]  ( .CN(n1), .D(e[13]), .CP(clk), .Q(
        e_out_data[13]) );
  DFKCNQD1 \e_out_data_reg[12]  ( .CN(n1), .D(e[12]), .CP(clk), .Q(
        e_out_data[12]) );
  DFKCNQD1 \e_out_data_reg[11]  ( .CN(n1), .D(e[11]), .CP(clk), .Q(
        e_out_data[11]) );
  DFKCNQD1 \e_out_data_reg[10]  ( .CN(n1), .D(e[10]), .CP(clk), .Q(
        e_out_data[10]) );
  DFKCNQD1 \e_out_data_reg[9]  ( .CN(n1), .D(e[9]), .CP(clk), .Q(e_out_data[9]) );
  DFKCNQD1 \e_out_data_reg[8]  ( .CN(n1), .D(e[8]), .CP(clk), .Q(e_out_data[8]) );
  DFKCNQD1 \e_out_data_reg[7]  ( .CN(n1), .D(e[7]), .CP(clk), .Q(e_out_data[7]) );
  DFKCNQD1 \e_out_data_reg[6]  ( .CN(n1), .D(e[6]), .CP(clk), .Q(e_out_data[6]) );
  DFKCNQD1 \e_out_data_reg[5]  ( .CN(n1), .D(e[5]), .CP(clk), .Q(e_out_data[5]) );
  DFKCNQD1 \e_out_data_reg[4]  ( .CN(n1), .D(e[4]), .CP(clk), .Q(e_out_data[4]) );
  DFKCNQD1 \e_out_data_reg[3]  ( .CN(n1), .D(e[3]), .CP(clk), .Q(e_out_data[3]) );
  DFKCNQD1 \e_out_data_reg[2]  ( .CN(n1), .D(e[2]), .CP(clk), .Q(e_out_data[2]) );
  DFKCNQD1 \e_out_data_reg[1]  ( .CN(n1), .D(e[1]), .CP(clk), .Q(e_out_data[1]) );
  DFKCNQD1 \e_out_data_reg[0]  ( .CN(n1), .D(e[0]), .CP(clk), .Q(e_out_data[0]) );
  DFKCNQD1 \w_reg[19]  ( .CN(n1), .D(w_in_data[19]), .CP(clk), .Q(w[19]) );
  DFKCNQD1 \w_reg[18]  ( .CN(n1), .D(w_in_data[18]), .CP(clk), .Q(w[18]) );
  DFKCNQD1 \w_reg[17]  ( .CN(n1), .D(w_in_data[17]), .CP(clk), .Q(w[17]) );
  DFKCNQD1 \w_reg[16]  ( .CN(n1), .D(w_in_data[16]), .CP(clk), .Q(w[16]) );
  DFKCNQD1 \w_reg[15]  ( .CN(n1), .D(w_in_data[15]), .CP(clk), .Q(w[15]) );
  DFKCNQD1 \w_reg[14]  ( .CN(n1), .D(w_in_data[14]), .CP(clk), .Q(w[14]) );
  DFKCNQD1 \w_reg[13]  ( .CN(n1), .D(w_in_data[13]), .CP(clk), .Q(w[13]) );
  DFKCNQD1 \w_reg[12]  ( .CN(n1), .D(w_in_data[12]), .CP(clk), .Q(w[12]) );
  DFKCNQD1 \w_reg[11]  ( .CN(n1), .D(w_in_data[11]), .CP(clk), .Q(w[11]) );
  DFKCNQD1 \w_reg[10]  ( .CN(n1), .D(w_in_data[10]), .CP(clk), .Q(w[10]) );
  DFKCNQD1 \w_reg[9]  ( .CN(n1), .D(w_in_data[9]), .CP(clk), .Q(w[9]) );
  DFKCNQD1 \w_reg[35]  ( .CN(n1), .D(w_in_x[1]), .CP(clk), .Q(w[35]) );
  DFKCNQD1 \w_reg[34]  ( .CN(n1), .D(w_in_x[0]), .CP(clk), .Q(w[34]) );
  DFKCNQD1 \w_reg[33]  ( .CN(n1), .D(w_in_y[1]), .CP(clk), .Q(w[33]) );
  DFKCNQD1 \w_reg[32]  ( .CN(n1), .D(w_in_y[0]), .CP(clk), .Q(w[32]) );
  DFKCNQD1 \w_reg[31]  ( .CN(n1), .D(w_in_data[31]), .CP(clk), .Q(w[31]) );
  DFKCNQD1 \w_reg[30]  ( .CN(n1), .D(w_in_data[30]), .CP(clk), .Q(w[30]) );
  DFKCNQD1 \w_reg[29]  ( .CN(n1), .D(w_in_data[29]), .CP(clk), .Q(w[29]) );
  DFKCNQD1 \w_reg[28]  ( .CN(n1), .D(w_in_data[28]), .CP(clk), .Q(w[28]) );
  DFKCNQD1 \w_reg[27]  ( .CN(n1), .D(w_in_data[27]), .CP(clk), .Q(w[27]) );
  DFKCNQD1 \w_reg[26]  ( .CN(n1), .D(w_in_data[26]), .CP(clk), .Q(w[26]) );
  DFKCNQD1 \w_reg[25]  ( .CN(n1), .D(w_in_data[25]), .CP(clk), .Q(w[25]) );
  DFKCNQD1 \w_reg[24]  ( .CN(n1), .D(w_in_data[24]), .CP(clk), .Q(w[24]) );
  DFKCNQD1 \w_reg[23]  ( .CN(n1), .D(w_in_data[23]), .CP(clk), .Q(w[23]) );
  DFKCNQD1 \w_reg[22]  ( .CN(n1), .D(w_in_data[22]), .CP(clk), .Q(w[22]) );
  DFKCNQD1 \w_reg[21]  ( .CN(n1), .D(w_in_data[21]), .CP(clk), .Q(w[21]) );
  DFKCNQD1 \w_reg[20]  ( .CN(n1), .D(w_in_data[20]), .CP(clk), .Q(w[20]) );
  DFKCNQD1 \w_reg[8]  ( .CN(n1), .D(w_in_data[8]), .CP(clk), .Q(w[8]) );
  DFKCNQD1 \w_reg[7]  ( .CN(n1), .D(w_in_data[7]), .CP(clk), .Q(w[7]) );
  DFKCNQD1 \w_reg[6]  ( .CN(n1), .D(w_in_data[6]), .CP(clk), .Q(w[6]) );
  DFKCNQD1 \w_reg[5]  ( .CN(n1), .D(w_in_data[5]), .CP(clk), .Q(w[5]) );
  DFKCNQD1 \w_reg[4]  ( .CN(n1), .D(w_in_data[4]), .CP(clk), .Q(w[4]) );
  DFKCNQD1 \w_reg[3]  ( .CN(n1), .D(w_in_data[3]), .CP(clk), .Q(w[3]) );
  DFKCNQD1 \w_reg[2]  ( .CN(n1), .D(w_in_data[2]), .CP(clk), .Q(w[2]) );
  DFKCNQD1 \w_reg[1]  ( .CN(n1), .D(w_in_data[1]), .CP(clk), .Q(w[1]) );
  DFKCNQD1 \w_reg[0]  ( .CN(n1), .D(w_in_data[0]), .CP(clk), .Q(w[0]) );
  DFKCNQD1 \n_reg[6]  ( .CN(n1), .D(n_in_data[6]), .CP(clk), .Q(n[6]) );
  DFKCNQD1 \n_reg[10]  ( .CN(n1), .D(n_in_data[10]), .CP(clk), .Q(n[10]) );
  DFKCNQD1 \n_reg[9]  ( .CN(n1), .D(n_in_data[9]), .CP(clk), .Q(n[9]) );
  DFKCNQD1 \n_reg[7]  ( .CN(n1), .D(n_in_data[7]), .CP(clk), .Q(n[7]) );
  DFKCNQD1 \n_reg[12]  ( .CN(n1), .D(n_in_data[12]), .CP(clk), .Q(n[12]) );
  DFKCNQD1 \n_reg[11]  ( .CN(n1), .D(n_in_data[11]), .CP(clk), .Q(n[11]) );
  DFKCNQD1 \n_reg[8]  ( .CN(n1), .D(n_in_data[8]), .CP(clk), .Q(n[8]) );
  DFKCNQD1 \n_reg[30]  ( .CN(n1), .D(n_in_data[30]), .CP(clk), .Q(n[30]) );
  DFKCNQD1 \n_reg[29]  ( .CN(n1), .D(n_in_data[29]), .CP(clk), .Q(n[29]) );
  DFKCNQD1 \n_reg[28]  ( .CN(n1), .D(n_in_data[28]), .CP(clk), .Q(n[28]) );
  DFKCNQD1 \n_reg[27]  ( .CN(n1), .D(n_in_data[27]), .CP(clk), .Q(n[27]) );
  DFKCNQD1 \n_reg[26]  ( .CN(n1), .D(n_in_data[26]), .CP(clk), .Q(n[26]) );
  DFKCNQD1 \n_reg[25]  ( .CN(n1), .D(n_in_data[25]), .CP(clk), .Q(n[25]) );
  DFKCNQD1 \n_reg[24]  ( .CN(n1), .D(n_in_data[24]), .CP(clk), .Q(n[24]) );
  DFKCNQD1 \n_reg[1]  ( .CN(n1), .D(n_in_data[1]), .CP(clk), .Q(n[1]) );
  DFKCNQD1 \n_reg[3]  ( .CN(n1), .D(n_in_data[3]), .CP(clk), .Q(n[3]) );
  DFKCNQD1 \n_reg[31]  ( .CN(n1), .D(n_in_data[31]), .CP(clk), .Q(n[31]) );
  DFKCNQD1 \n_reg[23]  ( .CN(n1), .D(n_in_data[23]), .CP(clk), .Q(n[23]) );
  DFKCNQD1 \n_reg[22]  ( .CN(n1), .D(n_in_data[22]), .CP(clk), .Q(n[22]) );
  DFKCNQD1 \n_reg[21]  ( .CN(n1), .D(n_in_data[21]), .CP(clk), .Q(n[21]) );
  DFKCNQD1 \n_reg[20]  ( .CN(n1), .D(n_in_data[20]), .CP(clk), .Q(n[20]) );
  DFKCNQD1 \n_reg[19]  ( .CN(n1), .D(n_in_data[19]), .CP(clk), .Q(n[19]) );
  DFKCNQD1 \n_reg[18]  ( .CN(n1), .D(n_in_data[18]), .CP(clk), .Q(n[18]) );
  DFKCNQD1 \n_reg[17]  ( .CN(n1), .D(n_in_data[17]), .CP(clk), .Q(n[17]) );
  DFKCNQD1 \n_reg[16]  ( .CN(n1), .D(n_in_data[16]), .CP(clk), .Q(n[16]) );
  DFKCNQD1 \n_reg[15]  ( .CN(n1), .D(n_in_data[15]), .CP(clk), .Q(n[15]) );
  DFKCNQD1 \n_reg[14]  ( .CN(n1), .D(n_in_data[14]), .CP(clk), .Q(n[14]) );
  DFKCNQD1 \n_reg[13]  ( .CN(n1), .D(n_in_data[13]), .CP(clk), .Q(n[13]) );
  DFKCNQD1 \n_reg[5]  ( .CN(n1), .D(n_in_data[5]), .CP(clk), .Q(n[5]) );
  DFKCNQD1 \n_reg[4]  ( .CN(n1), .D(n_in_data[4]), .CP(clk), .Q(n[4]) );
  DFKCNQD1 \n_reg[2]  ( .CN(n1), .D(n_in_data[2]), .CP(clk), .Q(n[2]) );
  DFKCNQD1 \n_reg[36]  ( .CN(n1), .D(n_in_v), .CP(clk), .Q(n[36]) );
  DFKCNQD1 \w_reg[36]  ( .CN(n1), .D(w_in_v), .CP(clk), .Q(w[36]) );
  DFKCNQD1 \n_reg[0]  ( .CN(n1), .D(n_in_data[0]), .CP(clk), .Q(n[0]) );
  DFKCNQD2 \n_reg[34]  ( .CN(n1), .D(n_in_x[0]), .CP(clk), .Q(n[34]) );
  DFKCNQD2 \n_reg[35]  ( .CN(n1), .D(n_in_x[1]), .CP(clk), .Q(n[35]) );
  DFKCNQD2 \n_reg[32]  ( .CN(n1), .D(n_in_y[0]), .CP(clk), .Q(n[32]) );
  DFKCNQD2 \n_reg[33]  ( .CN(n1), .D(n_in_y[1]), .CP(clk), .Q(n[33]) );
  INVD2 U3 ( .I(rst), .ZN(n1) );
  INR2D1 U5 ( .A1(e[36]), .B1(n17), .ZN(N150) );
  low_swing_rx U6 ( .i(n6), .o(n16) );
  low_swing_rx U7 ( .i(n9), .o(n20) );
  low_swing_rx U8 ( .i(n7), .o(n17) );
  low_swing_rx U9 ( .i(n9), .o(n19) );
  low_swing_rx U10 ( .i(n8), .o(n18) );
  NR2D1 U11 ( .A1(n21), .A2(n22), .ZN(N113) );
  NR2D1 U12 ( .A1(n21), .A2(n23), .ZN(N151) );
  NR4D0 U13 ( .A1(n3), .A2(n4), .A3(e_out_v), .A4(e[36]), .ZN(done) );
  low_swing_rx U14 ( .i(n2), .o(n15) );
  low_swing_rx U15 ( .i(n2), .o(n14) );
  low_swing_rx U16 ( .i(n12), .o(n6) );
  low_swing_rx U17 ( .i(n12), .o(n7) );
  low_swing_rx U18 ( .i(n11), .o(n9) );
  low_swing_rx U19 ( .i(n11), .o(n8) );
  low_swing_rx U20 ( .i(n10), .o(n21) );
  low_swing_rx U21 ( .i(n11), .o(n10) );
  INVD1 U22 ( .I(s[36]), .ZN(n22) );
  INVD1 U23 ( .I(o_v_c), .ZN(n23) );
  INR2D0 U24 ( .A1(s[0]), .B1(n18), .ZN(N77) );
  INR2D0 U25 ( .A1(s[1]), .B1(n14), .ZN(N78) );
  INR2D0 U26 ( .A1(s[2]), .B1(n21), .ZN(N79) );
  INR2D0 U27 ( .A1(s[3]), .B1(n21), .ZN(N80) );
  INR2D0 U28 ( .A1(s[4]), .B1(n20), .ZN(N81) );
  INR2D0 U29 ( .A1(s[5]), .B1(n20), .ZN(N82) );
  INR2D0 U30 ( .A1(s[6]), .B1(n20), .ZN(N83) );
  INR2D0 U31 ( .A1(s[7]), .B1(n20), .ZN(N84) );
  INR2D0 U32 ( .A1(s[8]), .B1(n20), .ZN(N85) );
  INR2D0 U33 ( .A1(s[9]), .B1(n20), .ZN(N86) );
  INR2D0 U34 ( .A1(s[10]), .B1(n20), .ZN(N87) );
  INR2D0 U35 ( .A1(s[11]), .B1(n20), .ZN(N88) );
  INR2D0 U36 ( .A1(s[12]), .B1(n20), .ZN(N89) );
  INR2D0 U37 ( .A1(s[13]), .B1(n20), .ZN(N90) );
  INR2D0 U38 ( .A1(s[14]), .B1(n20), .ZN(N91) );
  INR2D0 U39 ( .A1(s[15]), .B1(n19), .ZN(N92) );
  INR2D0 U40 ( .A1(s[16]), .B1(n19), .ZN(N93) );
  INR2D0 U41 ( .A1(s[17]), .B1(n19), .ZN(N94) );
  INR2D0 U42 ( .A1(s[18]), .B1(n19), .ZN(N95) );
  INR2D0 U43 ( .A1(s[19]), .B1(n19), .ZN(N96) );
  INR2D0 U44 ( .A1(s[20]), .B1(n19), .ZN(N97) );
  INR2D0 U45 ( .A1(s[21]), .B1(n19), .ZN(N98) );
  INR2D0 U46 ( .A1(s[22]), .B1(n18), .ZN(N99) );
  INR2D0 U47 ( .A1(s[23]), .B1(n17), .ZN(N100) );
  INR2D0 U48 ( .A1(s[24]), .B1(n14), .ZN(N101) );
  INR2D0 U49 ( .A1(s[25]), .B1(n16), .ZN(N102) );
  INR2D0 U50 ( .A1(s[26]), .B1(n14), .ZN(N103) );
  INR2D0 U51 ( .A1(s[27]), .B1(n15), .ZN(N104) );
  INR2D0 U52 ( .A1(s[28]), .B1(n16), .ZN(N105) );
  INR2D0 U53 ( .A1(s[29]), .B1(n15), .ZN(N106) );
  INR2D0 U54 ( .A1(s[30]), .B1(n16), .ZN(N107) );
  INR2D0 U55 ( .A1(s[31]), .B1(n15), .ZN(N108) );
  INR2D0 U56 ( .A1(s[34]), .B1(n15), .ZN(N111) );
  INR2D0 U57 ( .A1(s[35]), .B1(n15), .ZN(N112) );
  INR2D0 U58 ( .A1(s[32]), .B1(n15), .ZN(N109) );
  INR2D0 U59 ( .A1(s[33]), .B1(n15), .ZN(N110) );
  IND4D1 U60 ( .A1(o_v), .B1(n22), .B2(n23), .B3(n5), .ZN(n3) );
  NR3D0 U61 ( .A1(s_out_v), .A2(w_in_v), .A3(w[36]), .ZN(n5) );
  low_swing_rx U62 ( .i(n13), .o(n2) );
  low_swing_rx U63 ( .i(rst), .o(n13) );
  low_swing_rx U64 ( .i(rst), .o(n12) );
  low_swing_rx U65 ( .i(rst), .o(n11) );
  TIEL U66 ( .ZN(net2352) );
endmodule


module token_bucket_SIGMA3_RATE20_1 ( clk, rst, consume, token_available );
  input clk, rst, consume;
  output token_available;
  wire   N4, N5, N6, N7, N8, N9, N34, N35, N36, N37, N38, \r62/carry[4] ,
         \r62/carry[3] , \r62/carry[2] , n1, n2, n3, n11, n12, n13, n14, n15,
         n16, n17;
  wire   [4:0] rate_counter;
  wire   [1:0] number_tokens;

  OR2D1 U3 ( .A1(number_tokens[0]), .A2(number_tokens[1]), .Z(token_available)
         );
  CKXOR2D1 U6 ( .A1(n14), .A2(number_tokens[1]), .Z(n16) );
  XNR2D1 U11 ( .A1(number_tokens[0]), .A2(N9), .ZN(n13) );
  DFQD1 \number_tokens_reg[0]  ( .D(n11), .CP(clk), .Q(number_tokens[0]) );
  DFQD1 \number_tokens_reg[1]  ( .D(n12), .CP(clk), .Q(number_tokens[1]) );
  DFQD1 \rate_counter_reg[4]  ( .D(N38), .CP(clk), .Q(rate_counter[4]) );
  DFQD1 \rate_counter_reg[3]  ( .D(N37), .CP(clk), .Q(rate_counter[3]) );
  DFQD1 \rate_counter_reg[2]  ( .D(N36), .CP(clk), .Q(rate_counter[2]) );
  DFQD1 \rate_counter_reg[1]  ( .D(N35), .CP(clk), .Q(rate_counter[1]) );
  DFD1 \rate_counter_reg[0]  ( .D(N34), .CP(clk), .Q(rate_counter[0]), .QN(N4)
         );
  ND2D1 U4 ( .A1(consume), .A2(n13), .ZN(n14) );
  OAI211D1 U5 ( .A1(consume), .A2(n13), .B(n14), .C(n15), .ZN(n11) );
  INVD1 U7 ( .I(n17), .ZN(n3) );
  INR2D1 U8 ( .A1(N8), .B1(n1), .ZN(N38) );
  INR2D1 U9 ( .A1(N7), .B1(n1), .ZN(N37) );
  INR2D1 U10 ( .A1(N6), .B1(n1), .ZN(N36) );
  INR2D1 U12 ( .A1(N5), .B1(n1), .ZN(N35) );
  INR2D1 U13 ( .A1(N4), .B1(n1), .ZN(N34) );
  OAI221D0 U14 ( .A1(consume), .A2(n17), .B1(n3), .B2(n16), .C(n15), .ZN(n12)
         );
  HA1D0 U15 ( .A(rate_counter[2]), .B(\r62/carry[2] ), .CO(\r62/carry[3] ), 
        .S(N6) );
  HA1D0 U16 ( .A(rate_counter[1]), .B(rate_counter[0]), .CO(\r62/carry[2] ), 
        .S(N5) );
  HA1D0 U17 ( .A(rate_counter[3]), .B(\r62/carry[3] ), .CO(\r62/carry[4] ), 
        .S(N7) );
  AOI21D1 U18 ( .A1(n3), .A2(number_tokens[1]), .B(n1), .ZN(n15) );
  ND2D1 U19 ( .A1(number_tokens[0]), .A2(N9), .ZN(n17) );
  low_swing_rx U20 ( .i(rst), .o(n1) );
  CKXOR2D0 U21 ( .A1(\r62/carry[4] ), .A2(rate_counter[4]), .Z(N8) );
  CKND2D0 U22 ( .A1(N8), .A2(N6), .ZN(n2) );
  NR4D0 U23 ( .A1(n2), .A2(N4), .A3(N7), .A4(N5), .ZN(N9) );
endmodule


module client_SIGMA3_RATE20_VC_W3_X_W2_Y_W2_X3_Y3_D_W32_N_PACKETS128 ( clk, 
        rst, i_ack, i_v, i_vc, i_x, i_y, i_data, i_b, done, o_v, o_x, o_y, 
        o_data );
  output [2:0] i_vc;
  output [1:0] i_x;
  output [1:0] i_y;
  output [31:0] i_data;
  output [2:0] i_b;
  input [1:0] o_x;
  input [1:0] o_y;
  input [31:0] o_data;
  input clk, rst, i_ack, o_v;
  output i_v, done;
  wire   \*Logic0* , i_v, token_avail, n9, n10, n11, n12, n13, n14, n15, n16,
         n17, n18, n19, n20, n21, n22, n23, n24, n25, n26, n27, n28, n29, n30,
         n31, n32, n33, n34, n35, n36, n37, n38, n39, n40, n41, n42, n43, n44,
         n45, n46, n47, n48, n49, n50, n51, n52, n53, n54, n55, n56, n57, n58,
         n59, n60, n61, n62, n1, n2, n3, n4, n5, n6, n7, n8;
  assign done = \*Logic0* ;
  assign i_b[1] = \*Logic0* ;
  assign i_b[2] = \*Logic0* ;
  assign i_b[0] = i_v;

  MOAI22D1 U3 ( .A1(n9), .A2(n8), .B1(i_y[0]), .B2(n10), .ZN(n23) );
  CKXOR2D1 U4 ( .A1(n11), .A2(o_y[0]), .Z(n9) );
  MOAI22D1 U5 ( .A1(n12), .A2(n8), .B1(i_y[1]), .B2(n10), .ZN(n24) );
  CKXOR2D1 U6 ( .A1(o_y[1]), .A2(n13), .Z(n12) );
  MOAI22D1 U10 ( .A1(n16), .A2(n8), .B1(i_x[1]), .B2(n10), .ZN(n26) );
  CKXOR2D1 U11 ( .A1(o_x[1]), .A2(n17), .Z(n16) );
  CKXOR2D1 U17 ( .A1(n7), .A2(o_data[0]), .Z(n18) );
  AN2XD1 U51 ( .A1(o_v), .A2(n14), .Z(n21) );
  AO21D1 U52 ( .A1(n7), .A2(n14), .B(n10), .Z(n62) );
  token_bucket_SIGMA3_RATE20_1 regulator ( .clk(clk), .rst(rst), .consume(n7), 
        .token_available(token_avail) );
  DFQD1 \i_vc_r_reg[2]  ( .D(n29), .CP(clk), .Q(i_vc[2]) );
  DFQD1 \i_vc_r_reg[1]  ( .D(n28), .CP(clk), .Q(i_vc[1]) );
  DFQD1 \i_vc_r_reg[0]  ( .D(n27), .CP(clk), .Q(i_vc[0]) );
  DFQD1 \i_d_r_reg[31]  ( .D(n30), .CP(clk), .Q(i_data[31]) );
  DFQD1 \i_d_r_reg[30]  ( .D(n31), .CP(clk), .Q(i_data[30]) );
  DFQD1 \i_d_r_reg[29]  ( .D(n32), .CP(clk), .Q(i_data[29]) );
  DFQD1 \i_d_r_reg[28]  ( .D(n33), .CP(clk), .Q(i_data[28]) );
  DFQD1 \i_d_r_reg[27]  ( .D(n34), .CP(clk), .Q(i_data[27]) );
  DFQD1 \i_d_r_reg[26]  ( .D(n35), .CP(clk), .Q(i_data[26]) );
  DFQD1 \i_d_r_reg[25]  ( .D(n36), .CP(clk), .Q(i_data[25]) );
  DFQD1 \i_d_r_reg[24]  ( .D(n37), .CP(clk), .Q(i_data[24]) );
  DFQD1 \i_d_r_reg[23]  ( .D(n38), .CP(clk), .Q(i_data[23]) );
  DFQD1 \i_d_r_reg[22]  ( .D(n39), .CP(clk), .Q(i_data[22]) );
  DFQD1 \i_d_r_reg[21]  ( .D(n40), .CP(clk), .Q(i_data[21]) );
  DFQD1 \i_d_r_reg[20]  ( .D(n41), .CP(clk), .Q(i_data[20]) );
  DFQD1 \i_d_r_reg[19]  ( .D(n42), .CP(clk), .Q(i_data[19]) );
  DFQD1 \i_d_r_reg[18]  ( .D(n43), .CP(clk), .Q(i_data[18]) );
  DFQD1 \i_d_r_reg[17]  ( .D(n44), .CP(clk), .Q(i_data[17]) );
  DFQD1 \i_d_r_reg[16]  ( .D(n45), .CP(clk), .Q(i_data[16]) );
  DFQD1 \i_d_r_reg[15]  ( .D(n46), .CP(clk), .Q(i_data[15]) );
  DFQD1 \i_d_r_reg[14]  ( .D(n47), .CP(clk), .Q(i_data[14]) );
  DFQD1 \i_d_r_reg[13]  ( .D(n48), .CP(clk), .Q(i_data[13]) );
  DFQD1 \i_d_r_reg[12]  ( .D(n49), .CP(clk), .Q(i_data[12]) );
  DFQD1 \i_d_r_reg[11]  ( .D(n50), .CP(clk), .Q(i_data[11]) );
  DFQD1 \i_d_r_reg[10]  ( .D(n51), .CP(clk), .Q(i_data[10]) );
  DFQD1 \i_d_r_reg[9]  ( .D(n52), .CP(clk), .Q(i_data[9]) );
  DFQD1 \i_d_r_reg[8]  ( .D(n53), .CP(clk), .Q(i_data[8]) );
  DFQD1 \i_d_r_reg[7]  ( .D(n54), .CP(clk), .Q(i_data[7]) );
  DFQD1 \i_d_r_reg[6]  ( .D(n55), .CP(clk), .Q(i_data[6]) );
  DFQD1 \i_d_r_reg[5]  ( .D(n56), .CP(clk), .Q(i_data[5]) );
  DFQD1 \i_d_r_reg[4]  ( .D(n57), .CP(clk), .Q(i_data[4]) );
  DFQD1 \i_d_r_reg[3]  ( .D(n58), .CP(clk), .Q(i_data[3]) );
  DFQD1 \i_d_r_reg[2]  ( .D(n59), .CP(clk), .Q(i_data[2]) );
  DFQD1 \i_d_r_reg[1]  ( .D(n60), .CP(clk), .Q(i_data[1]) );
  DFQD1 \i_d_r_reg[0]  ( .D(n61), .CP(clk), .Q(i_data[0]) );
  DFQD1 \i_y_r_reg[1]  ( .D(n24), .CP(clk), .Q(i_y[1]) );
  DFQD1 \i_y_r_reg[0]  ( .D(n23), .CP(clk), .Q(i_y[0]) );
  DFQD1 \i_x_r_reg[0]  ( .D(n25), .CP(clk), .Q(i_x[0]) );
  DFQD1 \i_x_r_reg[1]  ( .D(n26), .CP(clk), .Q(i_x[1]) );
  DFQD1 waiting_for_ack_reg ( .D(n62), .CP(clk), .Q(i_v) );
  low_swing_rx U7 ( .i(n21), .o(n1) );
  low_swing_rx U8 ( .i(n21), .o(n2) );
  low_swing_rx U9 ( .i(n21), .o(n3) );
  low_swing_rx U12 ( .i(n20), .o(n6) );
  low_swing_rx U13 ( .i(n20), .o(n5) );
  low_swing_rx U14 ( .i(n20), .o(n4) );
  INVD1 U15 ( .I(n11), .ZN(n7) );
  OAI21D1 U16 ( .A1(n7), .A2(n18), .B(n14), .ZN(n19) );
  INVD1 U18 ( .I(n14), .ZN(n8) );
  INR2D1 U19 ( .A1(n22), .B1(rst), .ZN(n14) );
  IND2D1 U20 ( .A1(i_ack), .B1(i_v), .ZN(n22) );
  AO22D0 U21 ( .A1(i_data[1]), .A2(n6), .B1(o_data[1]), .B2(n1), .Z(n60) );
  AO22D0 U22 ( .A1(i_data[2]), .A2(n6), .B1(o_data[2]), .B2(n1), .Z(n59) );
  AO22D0 U23 ( .A1(i_data[3]), .A2(n6), .B1(o_data[3]), .B2(n1), .Z(n58) );
  AO22D0 U24 ( .A1(i_data[4]), .A2(n6), .B1(o_data[4]), .B2(n1), .Z(n57) );
  AO22D0 U25 ( .A1(i_data[5]), .A2(n6), .B1(o_data[5]), .B2(n1), .Z(n56) );
  AO22D0 U26 ( .A1(i_data[6]), .A2(n6), .B1(o_data[6]), .B2(n1), .Z(n55) );
  AO22D0 U27 ( .A1(i_data[7]), .A2(n6), .B1(o_data[7]), .B2(n1), .Z(n54) );
  AO22D0 U28 ( .A1(i_data[8]), .A2(n5), .B1(o_data[8]), .B2(n1), .Z(n53) );
  AO22D0 U29 ( .A1(i_data[9]), .A2(n5), .B1(o_data[9]), .B2(n1), .Z(n52) );
  AO22D0 U30 ( .A1(i_data[10]), .A2(n5), .B1(o_data[10]), .B2(n1), .Z(n51) );
  AO22D0 U31 ( .A1(i_data[11]), .A2(n5), .B1(o_data[11]), .B2(n1), .Z(n50) );
  AO22D0 U32 ( .A1(i_data[12]), .A2(n5), .B1(o_data[12]), .B2(n1), .Z(n49) );
  AO22D0 U33 ( .A1(i_data[13]), .A2(n5), .B1(o_data[13]), .B2(n2), .Z(n48) );
  AO22D0 U34 ( .A1(i_data[14]), .A2(n5), .B1(o_data[14]), .B2(n2), .Z(n47) );
  AO22D0 U35 ( .A1(i_data[15]), .A2(n5), .B1(o_data[15]), .B2(n2), .Z(n46) );
  AO22D0 U36 ( .A1(i_data[16]), .A2(n5), .B1(o_data[16]), .B2(n2), .Z(n45) );
  AO22D0 U37 ( .A1(i_data[17]), .A2(n5), .B1(o_data[17]), .B2(n2), .Z(n44) );
  AO22D0 U38 ( .A1(i_data[18]), .A2(n5), .B1(o_data[18]), .B2(n2), .Z(n43) );
  AO22D0 U39 ( .A1(i_data[19]), .A2(n5), .B1(o_data[19]), .B2(n2), .Z(n42) );
  AO22D0 U40 ( .A1(i_data[20]), .A2(n4), .B1(o_data[20]), .B2(n2), .Z(n41) );
  AO22D0 U41 ( .A1(i_data[21]), .A2(n4), .B1(o_data[21]), .B2(n2), .Z(n40) );
  AO22D0 U42 ( .A1(i_data[22]), .A2(n4), .B1(o_data[22]), .B2(n2), .Z(n39) );
  AO22D0 U43 ( .A1(i_data[23]), .A2(n4), .B1(o_data[23]), .B2(n2), .Z(n38) );
  AO22D0 U44 ( .A1(i_data[24]), .A2(n4), .B1(o_data[24]), .B2(n2), .Z(n37) );
  AO22D0 U45 ( .A1(i_data[25]), .A2(n4), .B1(o_data[25]), .B2(n2), .Z(n36) );
  AO22D0 U46 ( .A1(i_data[26]), .A2(n4), .B1(o_data[26]), .B2(n3), .Z(n35) );
  AO22D0 U47 ( .A1(i_data[27]), .A2(n4), .B1(o_data[27]), .B2(n3), .Z(n34) );
  AO22D0 U48 ( .A1(i_data[28]), .A2(n4), .B1(o_data[28]), .B2(n3), .Z(n33) );
  AO22D0 U49 ( .A1(i_data[29]), .A2(n4), .B1(o_data[29]), .B2(n3), .Z(n32) );
  AO22D0 U50 ( .A1(i_data[30]), .A2(n4), .B1(o_data[30]), .B2(n3), .Z(n31) );
  AO22D0 U53 ( .A1(i_data[31]), .A2(n4), .B1(o_data[31]), .B2(n3), .Z(n30) );
  AO22D0 U54 ( .A1(o_data[0]), .A2(n1), .B1(i_data[0]), .B2(n6), .Z(n61) );
  NR2D1 U55 ( .A1(rst), .A2(n14), .ZN(n20) );
  ND2D1 U56 ( .A1(token_avail), .A2(n22), .ZN(n11) );
  ND2D1 U57 ( .A1(n7), .A2(o_y[0]), .ZN(n13) );
  IOA21D1 U58 ( .A1(i_vc[1]), .A2(n10), .B(n19), .ZN(n28) );
  IOA21D1 U59 ( .A1(i_vc[2]), .A2(n10), .B(n19), .ZN(n29) );
  AO22D0 U60 ( .A1(n18), .A2(n14), .B1(i_vc[0]), .B2(n10), .Z(n27) );
  AO22D0 U61 ( .A1(i_x[0]), .A2(n10), .B1(n14), .B2(n15), .Z(n25) );
  XOR3D1 U62 ( .A1(o_x[0]), .A2(o_v), .A3(i_ack), .Z(n15) );
  NR2D1 U63 ( .A1(n22), .A2(rst), .ZN(n10) );
  ND2D1 U64 ( .A1(i_ack), .A2(o_v), .ZN(n17) );
  TIEL U65 ( .ZN(\*Logic0* ) );
endmodule


module torus ( clk, rst, out_v, out, done );
  output [31:0] out;
  input clk, rst;
  output out_v, done;
  wire   \n[0][0][36] , \n[0][0][35] , \n[0][0][34] , \n[0][0][33] ,
         \n[0][0][32] , \n[0][0][31] , \n[0][0][30] , \n[0][0][29] ,
         \n[0][0][28] , \n[0][0][27] , \n[0][0][26] , \n[0][0][25] ,
         \n[0][0][24] , \n[0][0][23] , \n[0][0][22] , \n[0][0][21] ,
         \n[0][0][20] , \n[0][0][19] , \n[0][0][18] , \n[0][0][17] ,
         \n[0][0][16] , \n[0][0][15] , \n[0][0][14] , \n[0][0][13] ,
         \n[0][0][12] , \n[0][0][11] , \n[0][0][10] , \n[0][0][9] ,
         \n[0][0][8] , \n[0][0][7] , \n[0][0][6] , \n[0][0][5] , \n[0][0][4] ,
         \n[0][0][3] , \n[0][0][2] , \n[0][0][1] , \n[0][0][0] , \n[0][1][36] ,
         \n[0][1][35] , \n[0][1][34] , \n[0][1][33] , \n[0][1][32] ,
         \n[0][1][31] , \n[0][1][30] , \n[0][1][29] , \n[0][1][28] ,
         \n[0][1][27] , \n[0][1][26] , \n[0][1][25] , \n[0][1][24] ,
         \n[0][1][23] , \n[0][1][22] , \n[0][1][21] , \n[0][1][20] ,
         \n[0][1][19] , \n[0][1][18] , \n[0][1][17] , \n[0][1][16] ,
         \n[0][1][15] , \n[0][1][14] , \n[0][1][13] , \n[0][1][12] ,
         \n[0][1][11] , \n[0][1][10] , \n[0][1][9] , \n[0][1][8] ,
         \n[0][1][7] , \n[0][1][6] , \n[0][1][5] , \n[0][1][4] , \n[0][1][3] ,
         \n[0][1][2] , \n[0][1][1] , \n[0][1][0] , \n[0][2][36] ,
         \n[0][2][35] , \n[0][2][34] , \n[0][2][33] , \n[0][2][32] ,
         \n[0][2][31] , \n[0][2][30] , \n[0][2][29] , \n[0][2][28] ,
         \n[0][2][27] , \n[0][2][26] , \n[0][2][25] , \n[0][2][24] ,
         \n[0][2][23] , \n[0][2][22] , \n[0][2][21] , \n[0][2][20] ,
         \n[0][2][19] , \n[0][2][18] , \n[0][2][17] , \n[0][2][16] ,
         \n[0][2][15] , \n[0][2][14] , \n[0][2][13] , \n[0][2][12] ,
         \n[0][2][11] , \n[0][2][10] , \n[0][2][9] , \n[0][2][8] ,
         \n[0][2][7] , \n[0][2][6] , \n[0][2][5] , \n[0][2][4] , \n[0][2][3] ,
         \n[0][2][2] , \n[0][2][1] , \n[0][2][0] , \n[0][3][36] ,
         \n[0][3][35] , \n[0][3][34] , \n[0][3][33] , \n[0][3][32] ,
         \n[0][3][31] , \n[0][3][30] , \n[0][3][29] , \n[0][3][28] ,
         \n[0][3][27] , \n[0][3][26] , \n[0][3][25] , \n[0][3][24] ,
         \n[0][3][23] , \n[0][3][22] , \n[0][3][21] , \n[0][3][20] ,
         \n[0][3][19] , \n[0][3][18] , \n[0][3][17] , \n[0][3][16] ,
         \n[0][3][15] , \n[0][3][14] , \n[0][3][13] , \n[0][3][12] ,
         \n[0][3][11] , \n[0][3][10] , \n[0][3][9] , \n[0][3][8] ,
         \n[0][3][7] , \n[0][3][6] , \n[0][3][5] , \n[0][3][4] , \n[0][3][3] ,
         \n[0][3][2] , \n[0][3][1] , \n[0][3][0] , \n[1][0][36] ,
         \n[1][0][35] , \n[1][0][34] , \n[1][0][33] , \n[1][0][32] ,
         \n[1][0][31] , \n[1][0][30] , \n[1][0][29] , \n[1][0][28] ,
         \n[1][0][27] , \n[1][0][26] , \n[1][0][25] , \n[1][0][24] ,
         \n[1][0][23] , \n[1][0][22] , \n[1][0][21] , \n[1][0][20] ,
         \n[1][0][19] , \n[1][0][18] , \n[1][0][17] , \n[1][0][16] ,
         \n[1][0][15] , \n[1][0][14] , \n[1][0][13] , \n[1][0][12] ,
         \n[1][0][11] , \n[1][0][10] , \n[1][0][9] , \n[1][0][8] ,
         \n[1][0][7] , \n[1][0][6] , \n[1][0][5] , \n[1][0][4] , \n[1][0][3] ,
         \n[1][0][2] , \n[1][0][1] , \n[1][0][0] , \n[1][1][36] ,
         \n[1][1][35] , \n[1][1][34] , \n[1][1][33] , \n[1][1][32] ,
         \n[1][1][31] , \n[1][1][30] , \n[1][1][29] , \n[1][1][28] ,
         \n[1][1][27] , \n[1][1][26] , \n[1][1][25] , \n[1][1][24] ,
         \n[1][1][23] , \n[1][1][22] , \n[1][1][21] , \n[1][1][20] ,
         \n[1][1][19] , \n[1][1][18] , \n[1][1][17] , \n[1][1][16] ,
         \n[1][1][15] , \n[1][1][14] , \n[1][1][13] , \n[1][1][12] ,
         \n[1][1][11] , \n[1][1][10] , \n[1][1][9] , \n[1][1][8] ,
         \n[1][1][7] , \n[1][1][6] , \n[1][1][5] , \n[1][1][4] , \n[1][1][3] ,
         \n[1][1][2] , \n[1][1][1] , \n[1][1][0] , \n[1][2][36] ,
         \n[1][2][35] , \n[1][2][34] , \n[1][2][33] , \n[1][2][32] ,
         \n[1][2][31] , \n[1][2][30] , \n[1][2][29] , \n[1][2][28] ,
         \n[1][2][27] , \n[1][2][26] , \n[1][2][25] , \n[1][2][24] ,
         \n[1][2][23] , \n[1][2][22] , \n[1][2][21] , \n[1][2][20] ,
         \n[1][2][19] , \n[1][2][18] , \n[1][2][17] , \n[1][2][16] ,
         \n[1][2][15] , \n[1][2][14] , \n[1][2][13] , \n[1][2][12] ,
         \n[1][2][11] , \n[1][2][10] , \n[1][2][9] , \n[1][2][8] ,
         \n[1][2][7] , \n[1][2][6] , \n[1][2][5] , \n[1][2][4] , \n[1][2][3] ,
         \n[1][2][2] , \n[1][2][1] , \n[1][2][0] , \n[1][3][36] ,
         \n[1][3][35] , \n[1][3][34] , \n[1][3][33] , \n[1][3][32] ,
         \n[1][3][31] , \n[1][3][30] , \n[1][3][29] , \n[1][3][28] ,
         \n[1][3][27] , \n[1][3][26] , \n[1][3][25] , \n[1][3][24] ,
         \n[1][3][23] , \n[1][3][22] , \n[1][3][21] , \n[1][3][20] ,
         \n[1][3][19] , \n[1][3][18] , \n[1][3][17] , \n[1][3][16] ,
         \n[1][3][15] , \n[1][3][14] , \n[1][3][13] , \n[1][3][12] ,
         \n[1][3][11] , \n[1][3][10] , \n[1][3][9] , \n[1][3][8] ,
         \n[1][3][7] , \n[1][3][6] , \n[1][3][5] , \n[1][3][4] , \n[1][3][3] ,
         \n[1][3][2] , \n[1][3][1] , \n[1][3][0] , \n[2][0][36] ,
         \n[2][0][35] , \n[2][0][34] , \n[2][0][33] , \n[2][0][32] ,
         \n[2][0][31] , \n[2][0][30] , \n[2][0][29] , \n[2][0][28] ,
         \n[2][0][27] , \n[2][0][26] , \n[2][0][25] , \n[2][0][24] ,
         \n[2][0][23] , \n[2][0][22] , \n[2][0][21] , \n[2][0][20] ,
         \n[2][0][19] , \n[2][0][18] , \n[2][0][17] , \n[2][0][16] ,
         \n[2][0][15] , \n[2][0][14] , \n[2][0][13] , \n[2][0][12] ,
         \n[2][0][11] , \n[2][0][10] , \n[2][0][9] , \n[2][0][8] ,
         \n[2][0][7] , \n[2][0][6] , \n[2][0][5] , \n[2][0][4] , \n[2][0][3] ,
         \n[2][0][2] , \n[2][0][1] , \n[2][0][0] , \n[2][1][36] ,
         \n[2][1][35] , \n[2][1][34] , \n[2][1][33] , \n[2][1][32] ,
         \n[2][1][31] , \n[2][1][30] , \n[2][1][29] , \n[2][1][28] ,
         \n[2][1][27] , \n[2][1][26] , \n[2][1][25] , \n[2][1][24] ,
         \n[2][1][23] , \n[2][1][22] , \n[2][1][21] , \n[2][1][20] ,
         \n[2][1][19] , \n[2][1][18] , \n[2][1][17] , \n[2][1][16] ,
         \n[2][1][15] , \n[2][1][14] , \n[2][1][13] , \n[2][1][12] ,
         \n[2][1][11] , \n[2][1][10] , \n[2][1][9] , \n[2][1][8] ,
         \n[2][1][7] , \n[2][1][6] , \n[2][1][5] , \n[2][1][4] , \n[2][1][3] ,
         \n[2][1][2] , \n[2][1][1] , \n[2][1][0] , \n[2][2][36] ,
         \n[2][2][35] , \n[2][2][34] , \n[2][2][33] , \n[2][2][32] ,
         \n[2][2][31] , \n[2][2][30] , \n[2][2][29] , \n[2][2][28] ,
         \n[2][2][27] , \n[2][2][26] , \n[2][2][25] , \n[2][2][24] ,
         \n[2][2][23] , \n[2][2][22] , \n[2][2][21] , \n[2][2][20] ,
         \n[2][2][19] , \n[2][2][18] , \n[2][2][17] , \n[2][2][16] ,
         \n[2][2][15] , \n[2][2][14] , \n[2][2][13] , \n[2][2][12] ,
         \n[2][2][11] , \n[2][2][10] , \n[2][2][9] , \n[2][2][8] ,
         \n[2][2][7] , \n[2][2][6] , \n[2][2][5] , \n[2][2][4] , \n[2][2][3] ,
         \n[2][2][2] , \n[2][2][1] , \n[2][2][0] , \n[2][3][36] ,
         \n[2][3][35] , \n[2][3][34] , \n[2][3][33] , \n[2][3][32] ,
         \n[2][3][31] , \n[2][3][30] , \n[2][3][29] , \n[2][3][28] ,
         \n[2][3][27] , \n[2][3][26] , \n[2][3][25] , \n[2][3][24] ,
         \n[2][3][23] , \n[2][3][22] , \n[2][3][21] , \n[2][3][20] ,
         \n[2][3][19] , \n[2][3][18] , \n[2][3][17] , \n[2][3][16] ,
         \n[2][3][15] , \n[2][3][14] , \n[2][3][13] , \n[2][3][12] ,
         \n[2][3][11] , \n[2][3][10] , \n[2][3][9] , \n[2][3][8] ,
         \n[2][3][7] , \n[2][3][6] , \n[2][3][5] , \n[2][3][4] , \n[2][3][3] ,
         \n[2][3][2] , \n[2][3][1] , \n[2][3][0] , \n[3][0][36] ,
         \n[3][0][35] , \n[3][0][34] , \n[3][0][33] , \n[3][0][32] ,
         \n[3][0][31] , \n[3][0][30] , \n[3][0][29] , \n[3][0][28] ,
         \n[3][0][27] , \n[3][0][26] , \n[3][0][25] , \n[3][0][24] ,
         \n[3][0][23] , \n[3][0][22] , \n[3][0][21] , \n[3][0][20] ,
         \n[3][0][19] , \n[3][0][18] , \n[3][0][17] , \n[3][0][16] ,
         \n[3][0][15] , \n[3][0][14] , \n[3][0][13] , \n[3][0][12] ,
         \n[3][0][11] , \n[3][0][10] , \n[3][0][9] , \n[3][0][8] ,
         \n[3][0][7] , \n[3][0][6] , \n[3][0][5] , \n[3][0][4] , \n[3][0][3] ,
         \n[3][0][2] , \n[3][0][1] , \n[3][0][0] , \n[3][1][36] ,
         \n[3][1][35] , \n[3][1][34] , \n[3][1][33] , \n[3][1][32] ,
         \n[3][1][31] , \n[3][1][30] , \n[3][1][29] , \n[3][1][28] ,
         \n[3][1][27] , \n[3][1][26] , \n[3][1][25] , \n[3][1][24] ,
         \n[3][1][23] , \n[3][1][22] , \n[3][1][21] , \n[3][1][20] ,
         \n[3][1][19] , \n[3][1][18] , \n[3][1][17] , \n[3][1][16] ,
         \n[3][1][15] , \n[3][1][14] , \n[3][1][13] , \n[3][1][12] ,
         \n[3][1][11] , \n[3][1][10] , \n[3][1][9] , \n[3][1][8] ,
         \n[3][1][7] , \n[3][1][6] , \n[3][1][5] , \n[3][1][4] , \n[3][1][3] ,
         \n[3][1][2] , \n[3][1][1] , \n[3][1][0] , \n[3][2][36] ,
         \n[3][2][35] , \n[3][2][34] , \n[3][2][33] , \n[3][2][32] ,
         \n[3][2][31] , \n[3][2][30] , \n[3][2][29] , \n[3][2][28] ,
         \n[3][2][27] , \n[3][2][26] , \n[3][2][25] , \n[3][2][24] ,
         \n[3][2][23] , \n[3][2][22] , \n[3][2][21] , \n[3][2][20] ,
         \n[3][2][19] , \n[3][2][18] , \n[3][2][17] , \n[3][2][16] ,
         \n[3][2][15] , \n[3][2][14] , \n[3][2][13] , \n[3][2][12] ,
         \n[3][2][11] , \n[3][2][10] , \n[3][2][9] , \n[3][2][8] ,
         \n[3][2][7] , \n[3][2][6] , \n[3][2][5] , \n[3][2][4] , \n[3][2][3] ,
         \n[3][2][2] , \n[3][2][1] , \n[3][2][0] , \n[3][3][36] ,
         \n[3][3][35] , \n[3][3][34] , \n[3][3][33] , \n[3][3][32] ,
         \n[3][3][31] , \n[3][3][30] , \n[3][3][29] , \n[3][3][28] ,
         \n[3][3][27] , \n[3][3][26] , \n[3][3][25] , \n[3][3][24] ,
         \n[3][3][23] , \n[3][3][22] , \n[3][3][21] , \n[3][3][20] ,
         \n[3][3][19] , \n[3][3][18] , \n[3][3][17] , \n[3][3][16] ,
         \n[3][3][15] , \n[3][3][14] , \n[3][3][13] , \n[3][3][12] ,
         \n[3][3][11] , \n[3][3][10] , \n[3][3][9] , \n[3][3][8] ,
         \n[3][3][7] , \n[3][3][6] , \n[3][3][5] , \n[3][3][4] , \n[3][3][3] ,
         \n[3][3][2] , \n[3][3][1] , \n[3][3][0] , \w[0][0][36] ,
         \w[0][0][35] , \w[0][0][34] , \w[0][0][33] , \w[0][0][32] ,
         \w[0][0][31] , \w[0][0][30] , \w[0][0][29] , \w[0][0][28] ,
         \w[0][0][27] , \w[0][0][26] , \w[0][0][25] , \w[0][0][24] ,
         \w[0][0][23] , \w[0][0][22] , \w[0][0][21] , \w[0][0][20] ,
         \w[0][0][19] , \w[0][0][18] , \w[0][0][17] , \w[0][0][16] ,
         \w[0][0][15] , \w[0][0][14] , \w[0][0][13] , \w[0][0][12] ,
         \w[0][0][11] , \w[0][0][10] , \w[0][0][9] , \w[0][0][8] ,
         \w[0][0][7] , \w[0][0][6] , \w[0][0][5] , \w[0][0][4] , \w[0][0][3] ,
         \w[0][0][2] , \w[0][0][1] , \w[0][0][0] , \w[0][1][36] ,
         \w[0][1][35] , \w[0][1][34] , \w[0][1][33] , \w[0][1][32] ,
         \w[0][1][31] , \w[0][1][30] , \w[0][1][29] , \w[0][1][28] ,
         \w[0][1][27] , \w[0][1][26] , \w[0][1][25] , \w[0][1][24] ,
         \w[0][1][23] , \w[0][1][22] , \w[0][1][21] , \w[0][1][20] ,
         \w[0][1][19] , \w[0][1][18] , \w[0][1][17] , \w[0][1][16] ,
         \w[0][1][15] , \w[0][1][14] , \w[0][1][13] , \w[0][1][12] ,
         \w[0][1][11] , \w[0][1][10] , \w[0][1][9] , \w[0][1][8] ,
         \w[0][1][7] , \w[0][1][6] , \w[0][1][5] , \w[0][1][4] , \w[0][1][3] ,
         \w[0][1][2] , \w[0][1][1] , \w[0][1][0] , \w[0][2][36] ,
         \w[0][2][35] , \w[0][2][34] , \w[0][2][33] , \w[0][2][32] ,
         \w[0][2][31] , \w[0][2][30] , \w[0][2][29] , \w[0][2][28] ,
         \w[0][2][27] , \w[0][2][26] , \w[0][2][25] , \w[0][2][24] ,
         \w[0][2][23] , \w[0][2][22] , \w[0][2][21] , \w[0][2][20] ,
         \w[0][2][19] , \w[0][2][18] , \w[0][2][17] , \w[0][2][16] ,
         \w[0][2][15] , \w[0][2][14] , \w[0][2][13] , \w[0][2][12] ,
         \w[0][2][11] , \w[0][2][10] , \w[0][2][9] , \w[0][2][8] ,
         \w[0][2][7] , \w[0][2][6] , \w[0][2][5] , \w[0][2][4] , \w[0][2][3] ,
         \w[0][2][2] , \w[0][2][1] , \w[0][2][0] , \w[0][3][36] ,
         \w[0][3][35] , \w[0][3][34] , \w[0][3][33] , \w[0][3][32] ,
         \w[0][3][31] , \w[0][3][30] , \w[0][3][29] , \w[0][3][28] ,
         \w[0][3][27] , \w[0][3][26] , \w[0][3][25] , \w[0][3][24] ,
         \w[0][3][23] , \w[0][3][22] , \w[0][3][21] , \w[0][3][20] ,
         \w[0][3][19] , \w[0][3][18] , \w[0][3][17] , \w[0][3][16] ,
         \w[0][3][15] , \w[0][3][14] , \w[0][3][13] , \w[0][3][12] ,
         \w[0][3][11] , \w[0][3][10] , \w[0][3][9] , \w[0][3][8] ,
         \w[0][3][7] , \w[0][3][6] , \w[0][3][5] , \w[0][3][4] , \w[0][3][3] ,
         \w[0][3][2] , \w[0][3][1] , \w[0][3][0] , \w[1][0][36] ,
         \w[1][0][35] , \w[1][0][34] , \w[1][0][33] , \w[1][0][32] ,
         \w[1][0][31] , \w[1][0][30] , \w[1][0][29] , \w[1][0][28] ,
         \w[1][0][27] , \w[1][0][26] , \w[1][0][25] , \w[1][0][24] ,
         \w[1][0][23] , \w[1][0][22] , \w[1][0][21] , \w[1][0][20] ,
         \w[1][0][19] , \w[1][0][18] , \w[1][0][17] , \w[1][0][16] ,
         \w[1][0][15] , \w[1][0][14] , \w[1][0][13] , \w[1][0][12] ,
         \w[1][0][11] , \w[1][0][10] , \w[1][0][9] , \w[1][0][8] ,
         \w[1][0][7] , \w[1][0][6] , \w[1][0][5] , \w[1][0][4] , \w[1][0][3] ,
         \w[1][0][2] , \w[1][0][1] , \w[1][0][0] , \w[1][1][36] ,
         \w[1][1][35] , \w[1][1][34] , \w[1][1][33] , \w[1][1][32] ,
         \w[1][1][31] , \w[1][1][30] , \w[1][1][29] , \w[1][1][28] ,
         \w[1][1][27] , \w[1][1][26] , \w[1][1][25] , \w[1][1][24] ,
         \w[1][1][23] , \w[1][1][22] , \w[1][1][21] , \w[1][1][20] ,
         \w[1][1][19] , \w[1][1][18] , \w[1][1][17] , \w[1][1][16] ,
         \w[1][1][15] , \w[1][1][14] , \w[1][1][13] , \w[1][1][12] ,
         \w[1][1][11] , \w[1][1][10] , \w[1][1][9] , \w[1][1][8] ,
         \w[1][1][7] , \w[1][1][6] , \w[1][1][5] , \w[1][1][4] , \w[1][1][3] ,
         \w[1][1][2] , \w[1][1][1] , \w[1][1][0] , \w[1][2][36] ,
         \w[1][2][35] , \w[1][2][34] , \w[1][2][33] , \w[1][2][32] ,
         \w[1][2][31] , \w[1][2][30] , \w[1][2][29] , \w[1][2][28] ,
         \w[1][2][27] , \w[1][2][26] , \w[1][2][25] , \w[1][2][24] ,
         \w[1][2][23] , \w[1][2][22] , \w[1][2][21] , \w[1][2][20] ,
         \w[1][2][19] , \w[1][2][18] , \w[1][2][17] , \w[1][2][16] ,
         \w[1][2][15] , \w[1][2][14] , \w[1][2][13] , \w[1][2][12] ,
         \w[1][2][11] , \w[1][2][10] , \w[1][2][9] , \w[1][2][8] ,
         \w[1][2][7] , \w[1][2][6] , \w[1][2][5] , \w[1][2][4] , \w[1][2][3] ,
         \w[1][2][2] , \w[1][2][1] , \w[1][2][0] , \w[1][3][36] ,
         \w[1][3][35] , \w[1][3][34] , \w[1][3][33] , \w[1][3][32] ,
         \w[1][3][31] , \w[1][3][30] , \w[1][3][29] , \w[1][3][28] ,
         \w[1][3][27] , \w[1][3][26] , \w[1][3][25] , \w[1][3][24] ,
         \w[1][3][23] , \w[1][3][22] , \w[1][3][21] , \w[1][3][20] ,
         \w[1][3][19] , \w[1][3][18] , \w[1][3][17] , \w[1][3][16] ,
         \w[1][3][15] , \w[1][3][14] , \w[1][3][13] , \w[1][3][12] ,
         \w[1][3][11] , \w[1][3][10] , \w[1][3][9] , \w[1][3][8] ,
         \w[1][3][7] , \w[1][3][6] , \w[1][3][5] , \w[1][3][4] , \w[1][3][3] ,
         \w[1][3][2] , \w[1][3][1] , \w[1][3][0] , \w[2][0][36] ,
         \w[2][0][35] , \w[2][0][34] , \w[2][0][33] , \w[2][0][32] ,
         \w[2][0][31] , \w[2][0][30] , \w[2][0][29] , \w[2][0][28] ,
         \w[2][0][27] , \w[2][0][26] , \w[2][0][25] , \w[2][0][24] ,
         \w[2][0][23] , \w[2][0][22] , \w[2][0][21] , \w[2][0][20] ,
         \w[2][0][19] , \w[2][0][18] , \w[2][0][17] , \w[2][0][16] ,
         \w[2][0][15] , \w[2][0][14] , \w[2][0][13] , \w[2][0][12] ,
         \w[2][0][11] , \w[2][0][10] , \w[2][0][9] , \w[2][0][8] ,
         \w[2][0][7] , \w[2][0][6] , \w[2][0][5] , \w[2][0][4] , \w[2][0][3] ,
         \w[2][0][2] , \w[2][0][1] , \w[2][0][0] , \w[2][1][36] ,
         \w[2][1][35] , \w[2][1][34] , \w[2][1][33] , \w[2][1][32] ,
         \w[2][1][31] , \w[2][1][30] , \w[2][1][29] , \w[2][1][28] ,
         \w[2][1][27] , \w[2][1][26] , \w[2][1][25] , \w[2][1][24] ,
         \w[2][1][23] , \w[2][1][22] , \w[2][1][21] , \w[2][1][20] ,
         \w[2][1][19] , \w[2][1][18] , \w[2][1][17] , \w[2][1][16] ,
         \w[2][1][15] , \w[2][1][14] , \w[2][1][13] , \w[2][1][12] ,
         \w[2][1][11] , \w[2][1][10] , \w[2][1][9] , \w[2][1][8] ,
         \w[2][1][7] , \w[2][1][6] , \w[2][1][5] , \w[2][1][4] , \w[2][1][3] ,
         \w[2][1][2] , \w[2][1][1] , \w[2][1][0] , \w[2][2][36] ,
         \w[2][2][35] , \w[2][2][34] , \w[2][2][33] , \w[2][2][32] ,
         \w[2][2][31] , \w[2][2][30] , \w[2][2][29] , \w[2][2][28] ,
         \w[2][2][27] , \w[2][2][26] , \w[2][2][25] , \w[2][2][24] ,
         \w[2][2][23] , \w[2][2][22] , \w[2][2][21] , \w[2][2][20] ,
         \w[2][2][19] , \w[2][2][18] , \w[2][2][17] , \w[2][2][16] ,
         \w[2][2][15] , \w[2][2][14] , \w[2][2][13] , \w[2][2][12] ,
         \w[2][2][11] , \w[2][2][10] , \w[2][2][9] , \w[2][2][8] ,
         \w[2][2][7] , \w[2][2][6] , \w[2][2][5] , \w[2][2][4] , \w[2][2][3] ,
         \w[2][2][2] , \w[2][2][1] , \w[2][2][0] , \w[2][3][36] ,
         \w[2][3][35] , \w[2][3][34] , \w[2][3][33] , \w[2][3][32] ,
         \w[2][3][31] , \w[2][3][30] , \w[2][3][29] , \w[2][3][28] ,
         \w[2][3][27] , \w[2][3][26] , \w[2][3][25] , \w[2][3][24] ,
         \w[2][3][23] , \w[2][3][22] , \w[2][3][21] , \w[2][3][20] ,
         \w[2][3][19] , \w[2][3][18] , \w[2][3][17] , \w[2][3][16] ,
         \w[2][3][15] , \w[2][3][14] , \w[2][3][13] , \w[2][3][12] ,
         \w[2][3][11] , \w[2][3][10] , \w[2][3][9] , \w[2][3][8] ,
         \w[2][3][7] , \w[2][3][6] , \w[2][3][5] , \w[2][3][4] , \w[2][3][3] ,
         \w[2][3][2] , \w[2][3][1] , \w[2][3][0] , \w[3][0][36] ,
         \w[3][0][35] , \w[3][0][34] , \w[3][0][33] , \w[3][0][32] ,
         \w[3][0][31] , \w[3][0][30] , \w[3][0][29] , \w[3][0][28] ,
         \w[3][0][27] , \w[3][0][26] , \w[3][0][25] , \w[3][0][24] ,
         \w[3][0][23] , \w[3][0][22] , \w[3][0][21] , \w[3][0][20] ,
         \w[3][0][19] , \w[3][0][18] , \w[3][0][17] , \w[3][0][16] ,
         \w[3][0][15] , \w[3][0][14] , \w[3][0][13] , \w[3][0][12] ,
         \w[3][0][11] , \w[3][0][10] , \w[3][0][9] , \w[3][0][8] ,
         \w[3][0][7] , \w[3][0][6] , \w[3][0][5] , \w[3][0][4] , \w[3][0][3] ,
         \w[3][0][2] , \w[3][0][1] , \w[3][0][0] , \w[3][1][36] ,
         \w[3][1][35] , \w[3][1][34] , \w[3][1][33] , \w[3][1][32] ,
         \w[3][1][31] , \w[3][1][30] , \w[3][1][29] , \w[3][1][28] ,
         \w[3][1][27] , \w[3][1][26] , \w[3][1][25] , \w[3][1][24] ,
         \w[3][1][23] , \w[3][1][22] , \w[3][1][21] , \w[3][1][20] ,
         \w[3][1][19] , \w[3][1][18] , \w[3][1][17] , \w[3][1][16] ,
         \w[3][1][15] , \w[3][1][14] , \w[3][1][13] , \w[3][1][12] ,
         \w[3][1][11] , \w[3][1][10] , \w[3][1][9] , \w[3][1][8] ,
         \w[3][1][7] , \w[3][1][6] , \w[3][1][5] , \w[3][1][4] , \w[3][1][3] ,
         \w[3][1][2] , \w[3][1][1] , \w[3][1][0] , \w[3][2][36] ,
         \w[3][2][35] , \w[3][2][34] , \w[3][2][33] , \w[3][2][32] ,
         \w[3][2][31] , \w[3][2][30] , \w[3][2][29] , \w[3][2][28] ,
         \w[3][2][27] , \w[3][2][26] , \w[3][2][25] , \w[3][2][24] ,
         \w[3][2][23] , \w[3][2][22] , \w[3][2][21] , \w[3][2][20] ,
         \w[3][2][19] , \w[3][2][18] , \w[3][2][17] , \w[3][2][16] ,
         \w[3][2][15] , \w[3][2][14] , \w[3][2][13] , \w[3][2][12] ,
         \w[3][2][11] , \w[3][2][10] , \w[3][2][9] , \w[3][2][8] ,
         \w[3][2][7] , \w[3][2][6] , \w[3][2][5] , \w[3][2][4] , \w[3][2][3] ,
         \w[3][2][2] , \w[3][2][1] , \w[3][2][0] , \w[3][3][36] ,
         \w[3][3][35] , \w[3][3][34] , \w[3][3][33] , \w[3][3][32] ,
         \w[3][3][31] , \w[3][3][30] , \w[3][3][29] , \w[3][3][28] ,
         \w[3][3][27] , \w[3][3][26] , \w[3][3][25] , \w[3][3][24] ,
         \w[3][3][23] , \w[3][3][22] , \w[3][3][21] , \w[3][3][20] ,
         \w[3][3][19] , \w[3][3][18] , \w[3][3][17] , \w[3][3][16] ,
         \w[3][3][15] , \w[3][3][14] , \w[3][3][13] , \w[3][3][12] ,
         \w[3][3][11] , \w[3][3][10] , \w[3][3][9] , \w[3][3][8] ,
         \w[3][3][7] , \w[3][3][6] , \w[3][3][5] , \w[3][3][4] , \w[3][3][3] ,
         \w[3][3][2] , \w[3][3][1] , \w[3][3][0] , \s[0][0][36] ,
         \s[0][0][35] , \s[0][0][34] , \s[0][0][33] , \s[0][0][32] ,
         \s[0][1][36] , \s[0][1][35] , \s[0][1][34] , \s[0][1][33] ,
         \s[0][1][32] , \s[0][1][31] , \s[0][1][30] , \s[0][1][29] ,
         \s[0][1][28] , \s[0][1][27] , \s[0][1][26] , \s[0][1][25] ,
         \s[0][1][24] , \s[0][1][23] , \s[0][1][22] , \s[0][1][21] ,
         \s[0][1][20] , \s[0][1][19] , \s[0][1][18] , \s[0][1][17] ,
         \s[0][1][16] , \s[0][1][15] , \s[0][1][14] , \s[0][1][13] ,
         \s[0][1][12] , \s[0][1][11] , \s[0][1][10] , \s[0][1][9] ,
         \s[0][1][8] , \s[0][1][7] , \s[0][1][6] , \s[0][1][5] , \s[0][1][4] ,
         \s[0][1][3] , \s[0][1][2] , \s[0][1][1] , \s[0][1][0] , \s[0][2][36] ,
         \s[0][2][35] , \s[0][2][34] , \s[0][2][33] , \s[0][2][32] ,
         \s[0][2][31] , \s[0][2][30] , \s[0][2][29] , \s[0][2][28] ,
         \s[0][2][27] , \s[0][2][26] , \s[0][2][25] , \s[0][2][24] ,
         \s[0][2][23] , \s[0][2][22] , \s[0][2][21] , \s[0][2][20] ,
         \s[0][2][19] , \s[0][2][18] , \s[0][2][17] , \s[0][2][16] ,
         \s[0][2][15] , \s[0][2][14] , \s[0][2][13] , \s[0][2][12] ,
         \s[0][2][11] , \s[0][2][10] , \s[0][2][9] , \s[0][2][8] ,
         \s[0][2][7] , \s[0][2][6] , \s[0][2][5] , \s[0][2][4] , \s[0][2][3] ,
         \s[0][2][2] , \s[0][2][1] , \s[0][2][0] , \s[0][3][36] ,
         \s[0][3][35] , \s[0][3][34] , \s[0][3][33] , \s[0][3][32] ,
         \s[0][3][31] , \s[0][3][30] , \s[0][3][29] , \s[0][3][28] ,
         \s[0][3][27] , \s[0][3][26] , \s[0][3][25] , \s[0][3][24] ,
         \s[0][3][23] , \s[0][3][22] , \s[0][3][21] , \s[0][3][20] ,
         \s[0][3][19] , \s[0][3][18] , \s[0][3][17] , \s[0][3][16] ,
         \s[0][3][15] , \s[0][3][14] , \s[0][3][13] , \s[0][3][12] ,
         \s[0][3][11] , \s[0][3][10] , \s[0][3][9] , \s[0][3][8] ,
         \s[0][3][7] , \s[0][3][6] , \s[0][3][5] , \s[0][3][4] , \s[0][3][3] ,
         \s[0][3][2] , \s[0][3][1] , \s[0][3][0] , \s[1][0][36] ,
         \s[1][0][35] , \s[1][0][34] , \s[1][0][33] , \s[1][0][32] ,
         \s[1][0][31] , \s[1][0][30] , \s[1][0][29] , \s[1][0][28] ,
         \s[1][0][27] , \s[1][0][26] , \s[1][0][25] , \s[1][0][24] ,
         \s[1][0][23] , \s[1][0][22] , \s[1][0][21] , \s[1][0][20] ,
         \s[1][0][19] , \s[1][0][18] , \s[1][0][17] , \s[1][0][16] ,
         \s[1][0][15] , \s[1][0][14] , \s[1][0][13] , \s[1][0][12] ,
         \s[1][0][11] , \s[1][0][10] , \s[1][0][9] , \s[1][0][8] ,
         \s[1][0][7] , \s[1][0][6] , \s[1][0][5] , \s[1][0][4] , \s[1][0][3] ,
         \s[1][0][2] , \s[1][0][1] , \s[1][0][0] , \s[1][1][36] ,
         \s[1][1][35] , \s[1][1][34] , \s[1][1][33] , \s[1][1][32] ,
         \s[1][1][31] , \s[1][1][30] , \s[1][1][29] , \s[1][1][28] ,
         \s[1][1][27] , \s[1][1][26] , \s[1][1][25] , \s[1][1][24] ,
         \s[1][1][23] , \s[1][1][22] , \s[1][1][21] , \s[1][1][20] ,
         \s[1][1][19] , \s[1][1][18] , \s[1][1][17] , \s[1][1][16] ,
         \s[1][1][15] , \s[1][1][14] , \s[1][1][13] , \s[1][1][12] ,
         \s[1][1][11] , \s[1][1][10] , \s[1][1][9] , \s[1][1][8] ,
         \s[1][1][7] , \s[1][1][6] , \s[1][1][5] , \s[1][1][4] , \s[1][1][3] ,
         \s[1][1][2] , \s[1][1][1] , \s[1][1][0] , \s[1][2][36] ,
         \s[1][2][35] , \s[1][2][34] , \s[1][2][33] , \s[1][2][32] ,
         \s[1][2][31] , \s[1][2][30] , \s[1][2][29] , \s[1][2][28] ,
         \s[1][2][27] , \s[1][2][26] , \s[1][2][25] , \s[1][2][24] ,
         \s[1][2][23] , \s[1][2][22] , \s[1][2][21] , \s[1][2][20] ,
         \s[1][2][19] , \s[1][2][18] , \s[1][2][17] , \s[1][2][16] ,
         \s[1][2][15] , \s[1][2][14] , \s[1][2][13] , \s[1][2][12] ,
         \s[1][2][11] , \s[1][2][10] , \s[1][2][9] , \s[1][2][8] ,
         \s[1][2][7] , \s[1][2][6] , \s[1][2][5] , \s[1][2][4] , \s[1][2][3] ,
         \s[1][2][2] , \s[1][2][1] , \s[1][2][0] , \s[1][3][36] ,
         \s[1][3][35] , \s[1][3][34] , \s[1][3][33] , \s[1][3][32] ,
         \s[1][3][31] , \s[1][3][30] , \s[1][3][29] , \s[1][3][28] ,
         \s[1][3][27] , \s[1][3][26] , \s[1][3][25] , \s[1][3][24] ,
         \s[1][3][23] , \s[1][3][22] , \s[1][3][21] , \s[1][3][20] ,
         \s[1][3][19] , \s[1][3][18] , \s[1][3][17] , \s[1][3][16] ,
         \s[1][3][15] , \s[1][3][14] , \s[1][3][13] , \s[1][3][12] ,
         \s[1][3][11] , \s[1][3][10] , \s[1][3][9] , \s[1][3][8] ,
         \s[1][3][7] , \s[1][3][6] , \s[1][3][5] , \s[1][3][4] , \s[1][3][3] ,
         \s[1][3][2] , \s[1][3][1] , \s[1][3][0] , \s[2][0][36] ,
         \s[2][0][35] , \s[2][0][34] , \s[2][0][33] , \s[2][0][32] ,
         \s[2][0][31] , \s[2][0][30] , \s[2][0][29] , \s[2][0][28] ,
         \s[2][0][27] , \s[2][0][26] , \s[2][0][25] , \s[2][0][24] ,
         \s[2][0][23] , \s[2][0][22] , \s[2][0][21] , \s[2][0][20] ,
         \s[2][0][19] , \s[2][0][18] , \s[2][0][17] , \s[2][0][16] ,
         \s[2][0][15] , \s[2][0][14] , \s[2][0][13] , \s[2][0][12] ,
         \s[2][0][11] , \s[2][0][10] , \s[2][0][9] , \s[2][0][8] ,
         \s[2][0][7] , \s[2][0][6] , \s[2][0][5] , \s[2][0][4] , \s[2][0][3] ,
         \s[2][0][2] , \s[2][0][1] , \s[2][0][0] , \s[2][1][36] ,
         \s[2][1][35] , \s[2][1][34] , \s[2][1][33] , \s[2][1][32] ,
         \s[2][1][31] , \s[2][1][30] , \s[2][1][29] , \s[2][1][28] ,
         \s[2][1][27] , \s[2][1][26] , \s[2][1][25] , \s[2][1][24] ,
         \s[2][1][23] , \s[2][1][22] , \s[2][1][21] , \s[2][1][20] ,
         \s[2][1][19] , \s[2][1][18] , \s[2][1][17] , \s[2][1][16] ,
         \s[2][1][15] , \s[2][1][14] , \s[2][1][13] , \s[2][1][12] ,
         \s[2][1][11] , \s[2][1][10] , \s[2][1][9] , \s[2][1][8] ,
         \s[2][1][7] , \s[2][1][6] , \s[2][1][5] , \s[2][1][4] , \s[2][1][3] ,
         \s[2][1][2] , \s[2][1][1] , \s[2][1][0] , \s[2][2][36] ,
         \s[2][2][35] , \s[2][2][34] , \s[2][2][33] , \s[2][2][32] ,
         \s[2][2][31] , \s[2][2][30] , \s[2][2][29] , \s[2][2][28] ,
         \s[2][2][27] , \s[2][2][26] , \s[2][2][25] , \s[2][2][24] ,
         \s[2][2][23] , \s[2][2][22] , \s[2][2][21] , \s[2][2][20] ,
         \s[2][2][19] , \s[2][2][18] , \s[2][2][17] , \s[2][2][16] ,
         \s[2][2][15] , \s[2][2][14] , \s[2][2][13] , \s[2][2][12] ,
         \s[2][2][11] , \s[2][2][10] , \s[2][2][9] , \s[2][2][8] ,
         \s[2][2][7] , \s[2][2][6] , \s[2][2][5] , \s[2][2][4] , \s[2][2][3] ,
         \s[2][2][2] , \s[2][2][1] , \s[2][2][0] , \s[2][3][36] ,
         \s[2][3][35] , \s[2][3][34] , \s[2][3][33] , \s[2][3][32] ,
         \s[2][3][31] , \s[2][3][30] , \s[2][3][29] , \s[2][3][28] ,
         \s[2][3][27] , \s[2][3][26] , \s[2][3][25] , \s[2][3][24] ,
         \s[2][3][23] , \s[2][3][22] , \s[2][3][21] , \s[2][3][20] ,
         \s[2][3][19] , \s[2][3][18] , \s[2][3][17] , \s[2][3][16] ,
         \s[2][3][15] , \s[2][3][14] , \s[2][3][13] , \s[2][3][12] ,
         \s[2][3][11] , \s[2][3][10] , \s[2][3][9] , \s[2][3][8] ,
         \s[2][3][7] , \s[2][3][6] , \s[2][3][5] , \s[2][3][4] , \s[2][3][3] ,
         \s[2][3][2] , \s[2][3][1] , \s[2][3][0] , \s[3][0][36] ,
         \s[3][0][35] , \s[3][0][34] , \s[3][0][33] , \s[3][0][32] ,
         \s[3][0][31] , \s[3][0][30] , \s[3][0][29] , \s[3][0][28] ,
         \s[3][0][27] , \s[3][0][26] , \s[3][0][25] , \s[3][0][24] ,
         \s[3][0][23] , \s[3][0][22] , \s[3][0][21] , \s[3][0][20] ,
         \s[3][0][19] , \s[3][0][18] , \s[3][0][17] , \s[3][0][16] ,
         \s[3][0][15] , \s[3][0][14] , \s[3][0][13] , \s[3][0][12] ,
         \s[3][0][11] , \s[3][0][10] , \s[3][0][9] , \s[3][0][8] ,
         \s[3][0][7] , \s[3][0][6] , \s[3][0][5] , \s[3][0][4] , \s[3][0][3] ,
         \s[3][0][2] , \s[3][0][1] , \s[3][0][0] , \s[3][1][36] ,
         \s[3][1][35] , \s[3][1][34] , \s[3][1][33] , \s[3][1][32] ,
         \s[3][1][31] , \s[3][1][30] , \s[3][1][29] , \s[3][1][28] ,
         \s[3][1][27] , \s[3][1][26] , \s[3][1][25] , \s[3][1][24] ,
         \s[3][1][23] , \s[3][1][22] , \s[3][1][21] , \s[3][1][20] ,
         \s[3][1][19] , \s[3][1][18] , \s[3][1][17] , \s[3][1][16] ,
         \s[3][1][15] , \s[3][1][14] , \s[3][1][13] , \s[3][1][12] ,
         \s[3][1][11] , \s[3][1][10] , \s[3][1][9] , \s[3][1][8] ,
         \s[3][1][7] , \s[3][1][6] , \s[3][1][5] , \s[3][1][4] , \s[3][1][3] ,
         \s[3][1][2] , \s[3][1][1] , \s[3][1][0] , \s[3][2][36] ,
         \s[3][2][35] , \s[3][2][34] , \s[3][2][33] , \s[3][2][32] ,
         \s[3][2][31] , \s[3][2][30] , \s[3][2][29] , \s[3][2][28] ,
         \s[3][2][27] , \s[3][2][26] , \s[3][2][25] , \s[3][2][24] ,
         \s[3][2][23] , \s[3][2][22] , \s[3][2][21] , \s[3][2][20] ,
         \s[3][2][19] , \s[3][2][18] , \s[3][2][17] , \s[3][2][16] ,
         \s[3][2][15] , \s[3][2][14] , \s[3][2][13] , \s[3][2][12] ,
         \s[3][2][11] , \s[3][2][10] , \s[3][2][9] , \s[3][2][8] ,
         \s[3][2][7] , \s[3][2][6] , \s[3][2][5] , \s[3][2][4] , \s[3][2][3] ,
         \s[3][2][2] , \s[3][2][1] , \s[3][2][0] , \s[3][3][36] ,
         \s[3][3][35] , \s[3][3][34] , \s[3][3][33] , \s[3][3][32] ,
         \s[3][3][31] , \s[3][3][30] , \s[3][3][29] , \s[3][3][28] ,
         \s[3][3][27] , \s[3][3][26] , \s[3][3][25] , \s[3][3][24] ,
         \s[3][3][23] , \s[3][3][22] , \s[3][3][21] , \s[3][3][20] ,
         \s[3][3][19] , \s[3][3][18] , \s[3][3][17] , \s[3][3][16] ,
         \s[3][3][15] , \s[3][3][14] , \s[3][3][13] , \s[3][3][12] ,
         \s[3][3][11] , \s[3][3][10] , \s[3][3][9] , \s[3][3][8] ,
         \s[3][3][7] , \s[3][3][6] , \s[3][3][5] , \s[3][3][4] , \s[3][3][3] ,
         \s[3][3][2] , \s[3][3][1] , \s[3][3][0] , \e[0][0][36] ,
         \e[0][0][35] , \e[0][0][34] , \e[0][0][33] , \e[0][0][32] ,
         \e[0][0][31] , \e[0][0][30] , \e[0][0][29] , \e[0][0][28] ,
         \e[0][0][27] , \e[0][0][26] , \e[0][0][25] , \e[0][0][24] ,
         \e[0][0][23] , \e[0][0][22] , \e[0][0][21] , \e[0][0][20] ,
         \e[0][0][19] , \e[0][0][18] , \e[0][0][17] , \e[0][0][16] ,
         \e[0][0][15] , \e[0][0][14] , \e[0][0][13] , \e[0][0][12] ,
         \e[0][0][11] , \e[0][0][10] , \e[0][0][9] , \e[0][0][8] ,
         \e[0][0][7] , \e[0][0][6] , \e[0][0][5] , \e[0][0][4] , \e[0][0][3] ,
         \e[0][0][2] , \e[0][0][1] , \e[0][0][0] , \e[0][1][36] ,
         \e[0][1][35] , \e[0][1][34] , \e[0][1][33] , \e[0][1][32] ,
         \e[0][1][31] , \e[0][1][30] , \e[0][1][29] , \e[0][1][28] ,
         \e[0][1][27] , \e[0][1][26] , \e[0][1][25] , \e[0][1][24] ,
         \e[0][1][23] , \e[0][1][22] , \e[0][1][21] , \e[0][1][20] ,
         \e[0][1][19] , \e[0][1][18] , \e[0][1][17] , \e[0][1][16] ,
         \e[0][1][15] , \e[0][1][14] , \e[0][1][13] , \e[0][1][12] ,
         \e[0][1][11] , \e[0][1][10] , \e[0][1][9] , \e[0][1][8] ,
         \e[0][1][7] , \e[0][1][6] , \e[0][1][5] , \e[0][1][4] , \e[0][1][3] ,
         \e[0][1][2] , \e[0][1][1] , \e[0][1][0] , \e[0][2][36] ,
         \e[0][2][35] , \e[0][2][34] , \e[0][2][33] , \e[0][2][32] ,
         \e[0][2][31] , \e[0][2][30] , \e[0][2][29] , \e[0][2][28] ,
         \e[0][2][27] , \e[0][2][26] , \e[0][2][25] , \e[0][2][24] ,
         \e[0][2][23] , \e[0][2][22] , \e[0][2][21] , \e[0][2][20] ,
         \e[0][2][19] , \e[0][2][18] , \e[0][2][17] , \e[0][2][16] ,
         \e[0][2][15] , \e[0][2][14] , \e[0][2][13] , \e[0][2][12] ,
         \e[0][2][11] , \e[0][2][10] , \e[0][2][9] , \e[0][2][8] ,
         \e[0][2][7] , \e[0][2][6] , \e[0][2][5] , \e[0][2][4] , \e[0][2][3] ,
         \e[0][2][2] , \e[0][2][1] , \e[0][2][0] , \e[0][3][36] ,
         \e[0][3][35] , \e[0][3][34] , \e[0][3][33] , \e[0][3][32] ,
         \e[0][3][31] , \e[0][3][30] , \e[0][3][29] , \e[0][3][28] ,
         \e[0][3][27] , \e[0][3][26] , \e[0][3][25] , \e[0][3][24] ,
         \e[0][3][23] , \e[0][3][22] , \e[0][3][21] , \e[0][3][20] ,
         \e[0][3][19] , \e[0][3][18] , \e[0][3][17] , \e[0][3][16] ,
         \e[0][3][15] , \e[0][3][14] , \e[0][3][13] , \e[0][3][12] ,
         \e[0][3][11] , \e[0][3][10] , \e[0][3][9] , \e[0][3][8] ,
         \e[0][3][7] , \e[0][3][6] , \e[0][3][5] , \e[0][3][4] , \e[0][3][3] ,
         \e[0][3][2] , \e[0][3][1] , \e[0][3][0] , \e[1][0][36] ,
         \e[1][0][35] , \e[1][0][34] , \e[1][0][33] , \e[1][0][32] ,
         \e[1][0][31] , \e[1][0][30] , \e[1][0][29] , \e[1][0][28] ,
         \e[1][0][27] , \e[1][0][26] , \e[1][0][25] , \e[1][0][24] ,
         \e[1][0][23] , \e[1][0][22] , \e[1][0][21] , \e[1][0][20] ,
         \e[1][0][19] , \e[1][0][18] , \e[1][0][17] , \e[1][0][16] ,
         \e[1][0][15] , \e[1][0][14] , \e[1][0][13] , \e[1][0][12] ,
         \e[1][0][11] , \e[1][0][10] , \e[1][0][9] , \e[1][0][8] ,
         \e[1][0][7] , \e[1][0][6] , \e[1][0][5] , \e[1][0][4] , \e[1][0][3] ,
         \e[1][0][2] , \e[1][0][1] , \e[1][0][0] , \e[1][1][36] ,
         \e[1][1][35] , \e[1][1][34] , \e[1][1][33] , \e[1][1][32] ,
         \e[1][1][31] , \e[1][1][30] , \e[1][1][29] , \e[1][1][28] ,
         \e[1][1][27] , \e[1][1][26] , \e[1][1][25] , \e[1][1][24] ,
         \e[1][1][23] , \e[1][1][22] , \e[1][1][21] , \e[1][1][20] ,
         \e[1][1][19] , \e[1][1][18] , \e[1][1][17] , \e[1][1][16] ,
         \e[1][1][15] , \e[1][1][14] , \e[1][1][13] , \e[1][1][12] ,
         \e[1][1][11] , \e[1][1][10] , \e[1][1][9] , \e[1][1][8] ,
         \e[1][1][7] , \e[1][1][6] , \e[1][1][5] , \e[1][1][4] , \e[1][1][3] ,
         \e[1][1][2] , \e[1][1][1] , \e[1][1][0] , \e[1][2][36] ,
         \e[1][2][35] , \e[1][2][34] , \e[1][2][33] , \e[1][2][32] ,
         \e[1][2][31] , \e[1][2][30] , \e[1][2][29] , \e[1][2][28] ,
         \e[1][2][27] , \e[1][2][26] , \e[1][2][25] , \e[1][2][24] ,
         \e[1][2][23] , \e[1][2][22] , \e[1][2][21] , \e[1][2][20] ,
         \e[1][2][19] , \e[1][2][18] , \e[1][2][17] , \e[1][2][16] ,
         \e[1][2][15] , \e[1][2][14] , \e[1][2][13] , \e[1][2][12] ,
         \e[1][2][11] , \e[1][2][10] , \e[1][2][9] , \e[1][2][8] ,
         \e[1][2][7] , \e[1][2][6] , \e[1][2][5] , \e[1][2][4] , \e[1][2][3] ,
         \e[1][2][2] , \e[1][2][1] , \e[1][2][0] , \e[1][3][36] ,
         \e[1][3][35] , \e[1][3][34] , \e[1][3][33] , \e[1][3][32] ,
         \e[1][3][31] , \e[1][3][30] , \e[1][3][29] , \e[1][3][28] ,
         \e[1][3][27] , \e[1][3][26] , \e[1][3][25] , \e[1][3][24] ,
         \e[1][3][23] , \e[1][3][22] , \e[1][3][21] , \e[1][3][20] ,
         \e[1][3][19] , \e[1][3][18] , \e[1][3][17] , \e[1][3][16] ,
         \e[1][3][15] , \e[1][3][14] , \e[1][3][13] , \e[1][3][12] ,
         \e[1][3][11] , \e[1][3][10] , \e[1][3][9] , \e[1][3][8] ,
         \e[1][3][7] , \e[1][3][6] , \e[1][3][5] , \e[1][3][4] , \e[1][3][3] ,
         \e[1][3][2] , \e[1][3][1] , \e[1][3][0] , \e[2][0][36] ,
         \e[2][0][35] , \e[2][0][34] , \e[2][0][33] , \e[2][0][32] ,
         \e[2][0][31] , \e[2][0][30] , \e[2][0][29] , \e[2][0][28] ,
         \e[2][0][27] , \e[2][0][26] , \e[2][0][25] , \e[2][0][24] ,
         \e[2][0][23] , \e[2][0][22] , \e[2][0][21] , \e[2][0][20] ,
         \e[2][0][19] , \e[2][0][18] , \e[2][0][17] , \e[2][0][16] ,
         \e[2][0][15] , \e[2][0][14] , \e[2][0][13] , \e[2][0][12] ,
         \e[2][0][11] , \e[2][0][10] , \e[2][0][9] , \e[2][0][8] ,
         \e[2][0][7] , \e[2][0][6] , \e[2][0][5] , \e[2][0][4] , \e[2][0][3] ,
         \e[2][0][2] , \e[2][0][1] , \e[2][0][0] , \e[2][1][36] ,
         \e[2][1][35] , \e[2][1][34] , \e[2][1][33] , \e[2][1][32] ,
         \e[2][1][31] , \e[2][1][30] , \e[2][1][29] , \e[2][1][28] ,
         \e[2][1][27] , \e[2][1][26] , \e[2][1][25] , \e[2][1][24] ,
         \e[2][1][23] , \e[2][1][22] , \e[2][1][21] , \e[2][1][20] ,
         \e[2][1][19] , \e[2][1][18] , \e[2][1][17] , \e[2][1][16] ,
         \e[2][1][15] , \e[2][1][14] , \e[2][1][13] , \e[2][1][12] ,
         \e[2][1][11] , \e[2][1][10] , \e[2][1][9] , \e[2][1][8] ,
         \e[2][1][7] , \e[2][1][6] , \e[2][1][5] , \e[2][1][4] , \e[2][1][3] ,
         \e[2][1][2] , \e[2][1][1] , \e[2][1][0] , \e[2][2][36] ,
         \e[2][2][35] , \e[2][2][34] , \e[2][2][33] , \e[2][2][32] ,
         \e[2][2][31] , \e[2][2][30] , \e[2][2][29] , \e[2][2][28] ,
         \e[2][2][27] , \e[2][2][26] , \e[2][2][25] , \e[2][2][24] ,
         \e[2][2][23] , \e[2][2][22] , \e[2][2][21] , \e[2][2][20] ,
         \e[2][2][19] , \e[2][2][18] , \e[2][2][17] , \e[2][2][16] ,
         \e[2][2][15] , \e[2][2][14] , \e[2][2][13] , \e[2][2][12] ,
         \e[2][2][11] , \e[2][2][10] , \e[2][2][9] , \e[2][2][8] ,
         \e[2][2][7] , \e[2][2][6] , \e[2][2][5] , \e[2][2][4] , \e[2][2][3] ,
         \e[2][2][2] , \e[2][2][1] , \e[2][2][0] , \e[2][3][36] ,
         \e[2][3][35] , \e[2][3][34] , \e[2][3][33] , \e[2][3][32] ,
         \e[2][3][31] , \e[2][3][30] , \e[2][3][29] , \e[2][3][28] ,
         \e[2][3][27] , \e[2][3][26] , \e[2][3][25] , \e[2][3][24] ,
         \e[2][3][23] , \e[2][3][22] , \e[2][3][21] , \e[2][3][20] ,
         \e[2][3][19] , \e[2][3][18] , \e[2][3][17] , \e[2][3][16] ,
         \e[2][3][15] , \e[2][3][14] , \e[2][3][13] , \e[2][3][12] ,
         \e[2][3][11] , \e[2][3][10] , \e[2][3][9] , \e[2][3][8] ,
         \e[2][3][7] , \e[2][3][6] , \e[2][3][5] , \e[2][3][4] , \e[2][3][3] ,
         \e[2][3][2] , \e[2][3][1] , \e[2][3][0] , \e[3][0][36] ,
         \e[3][0][35] , \e[3][0][34] , \e[3][0][33] , \e[3][0][32] ,
         \e[3][0][31] , \e[3][0][30] , \e[3][0][29] , \e[3][0][28] ,
         \e[3][0][27] , \e[3][0][26] , \e[3][0][25] , \e[3][0][24] ,
         \e[3][0][23] , \e[3][0][22] , \e[3][0][21] , \e[3][0][20] ,
         \e[3][0][19] , \e[3][0][18] , \e[3][0][17] , \e[3][0][16] ,
         \e[3][0][15] , \e[3][0][14] , \e[3][0][13] , \e[3][0][12] ,
         \e[3][0][11] , \e[3][0][10] , \e[3][0][9] , \e[3][0][8] ,
         \e[3][0][7] , \e[3][0][6] , \e[3][0][5] , \e[3][0][4] , \e[3][0][3] ,
         \e[3][0][2] , \e[3][0][1] , \e[3][0][0] , \e[3][1][36] ,
         \e[3][1][35] , \e[3][1][34] , \e[3][1][33] , \e[3][1][32] ,
         \e[3][1][31] , \e[3][1][30] , \e[3][1][29] , \e[3][1][28] ,
         \e[3][1][27] , \e[3][1][26] , \e[3][1][25] , \e[3][1][24] ,
         \e[3][1][23] , \e[3][1][22] , \e[3][1][21] , \e[3][1][20] ,
         \e[3][1][19] , \e[3][1][18] , \e[3][1][17] , \e[3][1][16] ,
         \e[3][1][15] , \e[3][1][14] , \e[3][1][13] , \e[3][1][12] ,
         \e[3][1][11] , \e[3][1][10] , \e[3][1][9] , \e[3][1][8] ,
         \e[3][1][7] , \e[3][1][6] , \e[3][1][5] , \e[3][1][4] , \e[3][1][3] ,
         \e[3][1][2] , \e[3][1][1] , \e[3][1][0] , \e[3][2][36] ,
         \e[3][2][35] , \e[3][2][34] , \e[3][2][33] , \e[3][2][32] ,
         \e[3][2][31] , \e[3][2][30] , \e[3][2][29] , \e[3][2][28] ,
         \e[3][2][27] , \e[3][2][26] , \e[3][2][25] , \e[3][2][24] ,
         \e[3][2][23] , \e[3][2][22] , \e[3][2][21] , \e[3][2][20] ,
         \e[3][2][19] , \e[3][2][18] , \e[3][2][17] , \e[3][2][16] ,
         \e[3][2][15] , \e[3][2][14] , \e[3][2][13] , \e[3][2][12] ,
         \e[3][2][11] , \e[3][2][10] , \e[3][2][9] , \e[3][2][8] ,
         \e[3][2][7] , \e[3][2][6] , \e[3][2][5] , \e[3][2][4] , \e[3][2][3] ,
         \e[3][2][2] , \e[3][2][1] , \e[3][2][0] , \e[3][3][36] ,
         \e[3][3][35] , \e[3][3][34] , \e[3][3][33] , \e[3][3][32] ,
         \e[3][3][31] , \e[3][3][30] , \e[3][3][29] , \e[3][3][28] ,
         \e[3][3][27] , \e[3][3][26] , \e[3][3][25] , \e[3][3][24] ,
         \e[3][3][23] , \e[3][3][22] , \e[3][3][21] , \e[3][3][20] ,
         \e[3][3][19] , \e[3][3][18] , \e[3][3][17] , \e[3][3][16] ,
         \e[3][3][15] , \e[3][3][14] , \e[3][3][13] , \e[3][3][12] ,
         \e[3][3][11] , \e[3][3][10] , \e[3][3][9] , \e[3][3][8] ,
         \e[3][3][7] , \e[3][3][6] , \e[3][3][5] , \e[3][3][4] , \e[3][3][3] ,
         \e[3][3][2] , \e[3][3][1] , \e[3][3][0] , \i[0][0][36] ,
         \i[0][0][35] , \i[0][0][34] , \i[0][0][33] , \i[0][0][32] ,
         \i[0][0][31] , \i[0][0][30] , \i[0][0][29] , \i[0][0][28] ,
         \i[0][0][27] , \i[0][0][26] , \i[0][0][25] , \i[0][0][24] ,
         \i[0][0][23] , \i[0][0][22] , \i[0][0][21] , \i[0][0][20] ,
         \i[0][0][19] , \i[0][0][18] , \i[0][0][17] , \i[0][0][16] ,
         \i[0][0][15] , \i[0][0][14] , \i[0][0][13] , \i[0][0][12] ,
         \i[0][0][11] , \i[0][0][10] , \i[0][0][9] , \i[0][0][8] ,
         \i[0][0][7] , \i[0][0][6] , \i[0][0][5] , \i[0][0][4] , \i[0][0][3] ,
         \i[0][0][2] , \i[0][0][1] , \i[0][0][0] , \i[0][1][36] ,
         \i[0][1][35] , \i[0][1][34] , \i[0][1][33] , \i[0][1][32] ,
         \i[0][1][31] , \i[0][1][30] , \i[0][1][29] , \i[0][1][28] ,
         \i[0][1][27] , \i[0][1][26] , \i[0][1][25] , \i[0][1][24] ,
         \i[0][1][23] , \i[0][1][22] , \i[0][1][21] , \i[0][1][20] ,
         \i[0][1][19] , \i[0][1][18] , \i[0][1][17] , \i[0][1][16] ,
         \i[0][1][15] , \i[0][1][14] , \i[0][1][13] , \i[0][1][12] ,
         \i[0][1][11] , \i[0][1][10] , \i[0][1][9] , \i[0][1][8] ,
         \i[0][1][7] , \i[0][1][6] , \i[0][1][5] , \i[0][1][4] , \i[0][1][3] ,
         \i[0][1][2] , \i[0][1][1] , \i[0][1][0] , \i[0][2][36] ,
         \i[0][2][35] , \i[0][2][34] , \i[0][2][33] , \i[0][2][32] ,
         \i[0][2][31] , \i[0][2][30] , \i[0][2][29] , \i[0][2][28] ,
         \i[0][2][27] , \i[0][2][26] , \i[0][2][25] , \i[0][2][24] ,
         \i[0][2][23] , \i[0][2][22] , \i[0][2][21] , \i[0][2][20] ,
         \i[0][2][19] , \i[0][2][18] , \i[0][2][17] , \i[0][2][16] ,
         \i[0][2][15] , \i[0][2][14] , \i[0][2][13] , \i[0][2][12] ,
         \i[0][2][11] , \i[0][2][10] , \i[0][2][9] , \i[0][2][8] ,
         \i[0][2][7] , \i[0][2][6] , \i[0][2][5] , \i[0][2][4] , \i[0][2][3] ,
         \i[0][2][2] , \i[0][2][1] , \i[0][2][0] , \i[0][3][36] ,
         \i[0][3][35] , \i[0][3][34] , \i[0][3][33] , \i[0][3][32] ,
         \i[0][3][31] , \i[0][3][30] , \i[0][3][29] , \i[0][3][28] ,
         \i[0][3][27] , \i[0][3][26] , \i[0][3][25] , \i[0][3][24] ,
         \i[0][3][23] , \i[0][3][22] , \i[0][3][21] , \i[0][3][20] ,
         \i[0][3][19] , \i[0][3][18] , \i[0][3][17] , \i[0][3][16] ,
         \i[0][3][15] , \i[0][3][14] , \i[0][3][13] , \i[0][3][12] ,
         \i[0][3][11] , \i[0][3][10] , \i[0][3][9] , \i[0][3][8] ,
         \i[0][3][7] , \i[0][3][6] , \i[0][3][5] , \i[0][3][4] , \i[0][3][3] ,
         \i[0][3][2] , \i[0][3][1] , \i[0][3][0] , \i[1][0][36] ,
         \i[1][0][35] , \i[1][0][34] , \i[1][0][33] , \i[1][0][32] ,
         \i[1][0][31] , \i[1][0][30] , \i[1][0][29] , \i[1][0][28] ,
         \i[1][0][27] , \i[1][0][26] , \i[1][0][25] , \i[1][0][24] ,
         \i[1][0][23] , \i[1][0][22] , \i[1][0][21] , \i[1][0][20] ,
         \i[1][0][19] , \i[1][0][18] , \i[1][0][17] , \i[1][0][16] ,
         \i[1][0][15] , \i[1][0][14] , \i[1][0][13] , \i[1][0][12] ,
         \i[1][0][11] , \i[1][0][10] , \i[1][0][9] , \i[1][0][8] ,
         \i[1][0][7] , \i[1][0][6] , \i[1][0][5] , \i[1][0][4] , \i[1][0][3] ,
         \i[1][0][2] , \i[1][0][1] , \i[1][0][0] , \i[1][1][36] ,
         \i[1][1][35] , \i[1][1][34] , \i[1][1][33] , \i[1][1][32] ,
         \i[1][1][31] , \i[1][1][30] , \i[1][1][29] , \i[1][1][28] ,
         \i[1][1][27] , \i[1][1][26] , \i[1][1][25] , \i[1][1][24] ,
         \i[1][1][23] , \i[1][1][22] , \i[1][1][21] , \i[1][1][20] ,
         \i[1][1][19] , \i[1][1][18] , \i[1][1][17] , \i[1][1][16] ,
         \i[1][1][15] , \i[1][1][14] , \i[1][1][13] , \i[1][1][12] ,
         \i[1][1][11] , \i[1][1][10] , \i[1][1][9] , \i[1][1][8] ,
         \i[1][1][7] , \i[1][1][6] , \i[1][1][5] , \i[1][1][4] , \i[1][1][3] ,
         \i[1][1][2] , \i[1][1][1] , \i[1][1][0] , \i[1][2][36] ,
         \i[1][2][35] , \i[1][2][34] , \i[1][2][33] , \i[1][2][32] ,
         \i[1][2][31] , \i[1][2][30] , \i[1][2][29] , \i[1][2][28] ,
         \i[1][2][27] , \i[1][2][26] , \i[1][2][25] , \i[1][2][24] ,
         \i[1][2][23] , \i[1][2][22] , \i[1][2][21] , \i[1][2][20] ,
         \i[1][2][19] , \i[1][2][18] , \i[1][2][17] , \i[1][2][16] ,
         \i[1][2][15] , \i[1][2][14] , \i[1][2][13] , \i[1][2][12] ,
         \i[1][2][11] , \i[1][2][10] , \i[1][2][9] , \i[1][2][8] ,
         \i[1][2][7] , \i[1][2][6] , \i[1][2][5] , \i[1][2][4] , \i[1][2][3] ,
         \i[1][2][2] , \i[1][2][1] , \i[1][2][0] , \i[1][3][36] ,
         \i[1][3][35] , \i[1][3][34] , \i[1][3][33] , \i[1][3][32] ,
         \i[1][3][31] , \i[1][3][30] , \i[1][3][29] , \i[1][3][28] ,
         \i[1][3][27] , \i[1][3][26] , \i[1][3][25] , \i[1][3][24] ,
         \i[1][3][23] , \i[1][3][22] , \i[1][3][21] , \i[1][3][20] ,
         \i[1][3][19] , \i[1][3][18] , \i[1][3][17] , \i[1][3][16] ,
         \i[1][3][15] , \i[1][3][14] , \i[1][3][13] , \i[1][3][12] ,
         \i[1][3][11] , \i[1][3][10] , \i[1][3][9] , \i[1][3][8] ,
         \i[1][3][7] , \i[1][3][6] , \i[1][3][5] , \i[1][3][4] , \i[1][3][3] ,
         \i[1][3][2] , \i[1][3][1] , \i[1][3][0] , \i[2][0][36] ,
         \i[2][0][35] , \i[2][0][34] , \i[2][0][33] , \i[2][0][32] ,
         \i[2][0][31] , \i[2][0][30] , \i[2][0][29] , \i[2][0][28] ,
         \i[2][0][27] , \i[2][0][26] , \i[2][0][25] , \i[2][0][24] ,
         \i[2][0][23] , \i[2][0][22] , \i[2][0][21] , \i[2][0][20] ,
         \i[2][0][19] , \i[2][0][18] , \i[2][0][17] , \i[2][0][16] ,
         \i[2][0][15] , \i[2][0][14] , \i[2][0][13] , \i[2][0][12] ,
         \i[2][0][11] , \i[2][0][10] , \i[2][0][9] , \i[2][0][8] ,
         \i[2][0][7] , \i[2][0][6] , \i[2][0][5] , \i[2][0][4] , \i[2][0][3] ,
         \i[2][0][2] , \i[2][0][1] , \i[2][0][0] , \i[2][1][36] ,
         \i[2][1][35] , \i[2][1][34] , \i[2][1][33] , \i[2][1][32] ,
         \i[2][1][31] , \i[2][1][30] , \i[2][1][29] , \i[2][1][28] ,
         \i[2][1][27] , \i[2][1][26] , \i[2][1][25] , \i[2][1][24] ,
         \i[2][1][23] , \i[2][1][22] , \i[2][1][21] , \i[2][1][20] ,
         \i[2][1][19] , \i[2][1][18] , \i[2][1][17] , \i[2][1][16] ,
         \i[2][1][15] , \i[2][1][14] , \i[2][1][13] , \i[2][1][12] ,
         \i[2][1][11] , \i[2][1][10] , \i[2][1][9] , \i[2][1][8] ,
         \i[2][1][7] , \i[2][1][6] , \i[2][1][5] , \i[2][1][4] , \i[2][1][3] ,
         \i[2][1][2] , \i[2][1][1] , \i[2][1][0] , \i[2][2][36] ,
         \i[2][2][35] , \i[2][2][34] , \i[2][2][33] , \i[2][2][32] ,
         \i[2][2][31] , \i[2][2][30] , \i[2][2][29] , \i[2][2][28] ,
         \i[2][2][27] , \i[2][2][26] , \i[2][2][25] , \i[2][2][24] ,
         \i[2][2][23] , \i[2][2][22] , \i[2][2][21] , \i[2][2][20] ,
         \i[2][2][19] , \i[2][2][18] , \i[2][2][17] , \i[2][2][16] ,
         \i[2][2][15] , \i[2][2][14] , \i[2][2][13] , \i[2][2][12] ,
         \i[2][2][11] , \i[2][2][10] , \i[2][2][9] , \i[2][2][8] ,
         \i[2][2][7] , \i[2][2][6] , \i[2][2][5] , \i[2][2][4] , \i[2][2][3] ,
         \i[2][2][2] , \i[2][2][1] , \i[2][2][0] , \i[2][3][36] ,
         \i[2][3][35] , \i[2][3][34] , \i[2][3][33] , \i[2][3][32] ,
         \i[2][3][31] , \i[2][3][30] , \i[2][3][29] , \i[2][3][28] ,
         \i[2][3][27] , \i[2][3][26] , \i[2][3][25] , \i[2][3][24] ,
         \i[2][3][23] , \i[2][3][22] , \i[2][3][21] , \i[2][3][20] ,
         \i[2][3][19] , \i[2][3][18] , \i[2][3][17] , \i[2][3][16] ,
         \i[2][3][15] , \i[2][3][14] , \i[2][3][13] , \i[2][3][12] ,
         \i[2][3][11] , \i[2][3][10] , \i[2][3][9] , \i[2][3][8] ,
         \i[2][3][7] , \i[2][3][6] , \i[2][3][5] , \i[2][3][4] , \i[2][3][3] ,
         \i[2][3][2] , \i[2][3][1] , \i[2][3][0] , \i[3][0][36] ,
         \i[3][0][35] , \i[3][0][34] , \i[3][0][33] , \i[3][0][32] ,
         \i[3][0][31] , \i[3][0][30] , \i[3][0][29] , \i[3][0][28] ,
         \i[3][0][27] , \i[3][0][26] , \i[3][0][25] , \i[3][0][24] ,
         \i[3][0][23] , \i[3][0][22] , \i[3][0][21] , \i[3][0][20] ,
         \i[3][0][19] , \i[3][0][18] , \i[3][0][17] , \i[3][0][16] ,
         \i[3][0][15] , \i[3][0][14] , \i[3][0][13] , \i[3][0][12] ,
         \i[3][0][11] , \i[3][0][10] , \i[3][0][9] , \i[3][0][8] ,
         \i[3][0][7] , \i[3][0][6] , \i[3][0][5] , \i[3][0][4] , \i[3][0][3] ,
         \i[3][0][2] , \i[3][0][1] , \i[3][0][0] , \i[3][1][36] ,
         \i[3][1][35] , \i[3][1][34] , \i[3][1][33] , \i[3][1][32] ,
         \i[3][1][31] , \i[3][1][30] , \i[3][1][29] , \i[3][1][28] ,
         \i[3][1][27] , \i[3][1][26] , \i[3][1][25] , \i[3][1][24] ,
         \i[3][1][23] , \i[3][1][22] , \i[3][1][21] , \i[3][1][20] ,
         \i[3][1][19] , \i[3][1][18] , \i[3][1][17] , \i[3][1][16] ,
         \i[3][1][15] , \i[3][1][14] , \i[3][1][13] , \i[3][1][12] ,
         \i[3][1][11] , \i[3][1][10] , \i[3][1][9] , \i[3][1][8] ,
         \i[3][1][7] , \i[3][1][6] , \i[3][1][5] , \i[3][1][4] , \i[3][1][3] ,
         \i[3][1][2] , \i[3][1][1] , \i[3][1][0] , \i[3][2][36] ,
         \i[3][2][35] , \i[3][2][34] , \i[3][2][33] , \i[3][2][32] ,
         \i[3][2][31] , \i[3][2][30] , \i[3][2][29] , \i[3][2][28] ,
         \i[3][2][27] , \i[3][2][26] , \i[3][2][25] , \i[3][2][24] ,
         \i[3][2][23] , \i[3][2][22] , \i[3][2][21] , \i[3][2][20] ,
         \i[3][2][19] , \i[3][2][18] , \i[3][2][17] , \i[3][2][16] ,
         \i[3][2][15] , \i[3][2][14] , \i[3][2][13] , \i[3][2][12] ,
         \i[3][2][11] , \i[3][2][10] , \i[3][2][9] , \i[3][2][8] ,
         \i[3][2][7] , \i[3][2][6] , \i[3][2][5] , \i[3][2][4] , \i[3][2][3] ,
         \i[3][2][2] , \i[3][2][1] , \i[3][2][0] , \i[3][3][36] ,
         \i[3][3][35] , \i[3][3][34] , \i[3][3][33] , \i[3][3][32] ,
         \i[3][3][31] , \i[3][3][30] , \i[3][3][29] , \i[3][3][28] ,
         \i[3][3][27] , \i[3][3][26] , \i[3][3][25] , \i[3][3][24] ,
         \i[3][3][23] , \i[3][3][22] , \i[3][3][21] , \i[3][3][20] ,
         \i[3][3][19] , \i[3][3][18] , \i[3][3][17] , \i[3][3][16] ,
         \i[3][3][15] , \i[3][3][14] , \i[3][3][13] , \i[3][3][12] ,
         \i[3][3][11] , \i[3][3][10] , \i[3][3][9] , \i[3][3][8] ,
         \i[3][3][7] , \i[3][3][6] , \i[3][3][5] , \i[3][3][4] , \i[3][3][3] ,
         \i[3][3][2] , \i[3][3][1] , \i[3][3][0] , \o_v[0][1] , \o_v[0][2] ,
         \o_v[0][3] , \o_v[1][0] , \o_v[1][1] , \o_v[1][2] , \o_v[1][3] ,
         \o_v[2][0] , \o_v[2][1] , \o_v[2][2] , \o_v[2][3] , \o_v[3][0] ,
         \o_v[3][1] , \o_v[3][2] , \o_v[3][3] , \i_ack[0][0] , \i_ack[0][1] ,
         \i_ack[0][2] , \i_ack[0][3] , \i_ack[1][0] , \i_ack[1][1] ,
         \i_ack[1][2] , \i_ack[1][3] , \i_ack[2][0] , \i_ack[2][1] ,
         \i_ack[2][2] , \i_ack[2][3] , \i_ack[3][0] , \i_ack[3][1] ,
         \i_ack[3][2] , \i_ack[3][3] ;
  tri   \s_tx[0][0][36] ;
  tri   \s_tx[0][0][35] ;
  tri   \s_tx[0][0][34] ;
  tri   \s_tx[0][0][33] ;
  tri   \s_tx[0][0][32] ;
  tri   \s_tx[0][0][31] ;
  tri   \s_tx[0][0][30] ;
  tri   \s_tx[0][0][29] ;
  tri   \s_tx[0][0][28] ;
  tri   \s_tx[0][0][27] ;
  tri   \s_tx[0][0][26] ;
  tri   \s_tx[0][0][25] ;
  tri   \s_tx[0][0][24] ;
  tri   \s_tx[0][0][23] ;
  tri   \s_tx[0][0][22] ;
  tri   \s_tx[0][0][21] ;
  tri   \s_tx[0][0][20] ;
  tri   \s_tx[0][0][19] ;
  tri   \s_tx[0][0][18] ;
  tri   \s_tx[0][0][17] ;
  tri   \s_tx[0][0][16] ;
  tri   \s_tx[0][0][15] ;
  tri   \s_tx[0][0][14] ;
  tri   \s_tx[0][0][13] ;
  tri   \s_tx[0][0][12] ;
  tri   \s_tx[0][0][11] ;
  tri   \s_tx[0][0][10] ;
  tri   \s_tx[0][0][9] ;
  tri   \s_tx[0][0][8] ;
  tri   \s_tx[0][0][7] ;
  tri   \s_tx[0][0][6] ;
  tri   \s_tx[0][0][5] ;
  tri   \s_tx[0][0][4] ;
  tri   \s_tx[0][0][3] ;
  tri   \s_tx[0][0][2] ;
  tri   \s_tx[0][0][1] ;
  tri   \s_tx[0][0][0] ;
  tri   \s_tx[0][1][36] ;
  tri   \s_tx[0][1][35] ;
  tri   \s_tx[0][1][34] ;
  tri   \s_tx[0][1][33] ;
  tri   \s_tx[0][1][32] ;
  tri   \s_tx[0][1][31] ;
  tri   \s_tx[0][1][30] ;
  tri   \s_tx[0][1][29] ;
  tri   \s_tx[0][1][28] ;
  tri   \s_tx[0][1][27] ;
  tri   \s_tx[0][1][26] ;
  tri   \s_tx[0][1][25] ;
  tri   \s_tx[0][1][24] ;
  tri   \s_tx[0][1][23] ;
  tri   \s_tx[0][1][22] ;
  tri   \s_tx[0][1][21] ;
  tri   \s_tx[0][1][20] ;
  tri   \s_tx[0][1][19] ;
  tri   \s_tx[0][1][18] ;
  tri   \s_tx[0][1][17] ;
  tri   \s_tx[0][1][16] ;
  tri   \s_tx[0][1][15] ;
  tri   \s_tx[0][1][14] ;
  tri   \s_tx[0][1][13] ;
  tri   \s_tx[0][1][12] ;
  tri   \s_tx[0][1][11] ;
  tri   \s_tx[0][1][10] ;
  tri   \s_tx[0][1][9] ;
  tri   \s_tx[0][1][8] ;
  tri   \s_tx[0][1][7] ;
  tri   \s_tx[0][1][6] ;
  tri   \s_tx[0][1][5] ;
  tri   \s_tx[0][1][4] ;
  tri   \s_tx[0][1][3] ;
  tri   \s_tx[0][1][2] ;
  tri   \s_tx[0][1][1] ;
  tri   \s_tx[0][1][0] ;
  tri   \s_tx[0][2][36] ;
  tri   \s_tx[0][2][35] ;
  tri   \s_tx[0][2][34] ;
  tri   \s_tx[0][2][33] ;
  tri   \s_tx[0][2][32] ;
  tri   \s_tx[0][2][31] ;
  tri   \s_tx[0][2][30] ;
  tri   \s_tx[0][2][29] ;
  tri   \s_tx[0][2][28] ;
  tri   \s_tx[0][2][27] ;
  tri   \s_tx[0][2][26] ;
  tri   \s_tx[0][2][25] ;
  tri   \s_tx[0][2][24] ;
  tri   \s_tx[0][2][23] ;
  tri   \s_tx[0][2][22] ;
  tri   \s_tx[0][2][21] ;
  tri   \s_tx[0][2][20] ;
  tri   \s_tx[0][2][19] ;
  tri   \s_tx[0][2][18] ;
  tri   \s_tx[0][2][17] ;
  tri   \s_tx[0][2][16] ;
  tri   \s_tx[0][2][15] ;
  tri   \s_tx[0][2][14] ;
  tri   \s_tx[0][2][13] ;
  tri   \s_tx[0][2][12] ;
  tri   \s_tx[0][2][11] ;
  tri   \s_tx[0][2][10] ;
  tri   \s_tx[0][2][9] ;
  tri   \s_tx[0][2][8] ;
  tri   \s_tx[0][2][7] ;
  tri   \s_tx[0][2][6] ;
  tri   \s_tx[0][2][5] ;
  tri   \s_tx[0][2][4] ;
  tri   \s_tx[0][2][3] ;
  tri   \s_tx[0][2][2] ;
  tri   \s_tx[0][2][1] ;
  tri   \s_tx[0][2][0] ;
  tri   \s_tx[0][3][36] ;
  tri   \s_tx[0][3][35] ;
  tri   \s_tx[0][3][34] ;
  tri   \s_tx[0][3][33] ;
  tri   \s_tx[0][3][32] ;
  tri   \s_tx[0][3][31] ;
  tri   \s_tx[0][3][30] ;
  tri   \s_tx[0][3][29] ;
  tri   \s_tx[0][3][28] ;
  tri   \s_tx[0][3][27] ;
  tri   \s_tx[0][3][26] ;
  tri   \s_tx[0][3][25] ;
  tri   \s_tx[0][3][24] ;
  tri   \s_tx[0][3][23] ;
  tri   \s_tx[0][3][22] ;
  tri   \s_tx[0][3][21] ;
  tri   \s_tx[0][3][20] ;
  tri   \s_tx[0][3][19] ;
  tri   \s_tx[0][3][18] ;
  tri   \s_tx[0][3][17] ;
  tri   \s_tx[0][3][16] ;
  tri   \s_tx[0][3][15] ;
  tri   \s_tx[0][3][14] ;
  tri   \s_tx[0][3][13] ;
  tri   \s_tx[0][3][12] ;
  tri   \s_tx[0][3][11] ;
  tri   \s_tx[0][3][10] ;
  tri   \s_tx[0][3][9] ;
  tri   \s_tx[0][3][8] ;
  tri   \s_tx[0][3][7] ;
  tri   \s_tx[0][3][6] ;
  tri   \s_tx[0][3][5] ;
  tri   \s_tx[0][3][4] ;
  tri   \s_tx[0][3][3] ;
  tri   \s_tx[0][3][2] ;
  tri   \s_tx[0][3][1] ;
  tri   \s_tx[0][3][0] ;
  tri   \s_tx[1][0][36] ;
  tri   \s_tx[1][0][35] ;
  tri   \s_tx[1][0][34] ;
  tri   \s_tx[1][0][33] ;
  tri   \s_tx[1][0][32] ;
  tri   \s_tx[1][0][31] ;
  tri   \s_tx[1][0][30] ;
  tri   \s_tx[1][0][29] ;
  tri   \s_tx[1][0][28] ;
  tri   \s_tx[1][0][27] ;
  tri   \s_tx[1][0][26] ;
  tri   \s_tx[1][0][25] ;
  tri   \s_tx[1][0][24] ;
  tri   \s_tx[1][0][23] ;
  tri   \s_tx[1][0][22] ;
  tri   \s_tx[1][0][21] ;
  tri   \s_tx[1][0][20] ;
  tri   \s_tx[1][0][19] ;
  tri   \s_tx[1][0][18] ;
  tri   \s_tx[1][0][17] ;
  tri   \s_tx[1][0][16] ;
  tri   \s_tx[1][0][15] ;
  tri   \s_tx[1][0][14] ;
  tri   \s_tx[1][0][13] ;
  tri   \s_tx[1][0][12] ;
  tri   \s_tx[1][0][11] ;
  tri   \s_tx[1][0][10] ;
  tri   \s_tx[1][0][9] ;
  tri   \s_tx[1][0][8] ;
  tri   \s_tx[1][0][7] ;
  tri   \s_tx[1][0][6] ;
  tri   \s_tx[1][0][5] ;
  tri   \s_tx[1][0][4] ;
  tri   \s_tx[1][0][3] ;
  tri   \s_tx[1][0][2] ;
  tri   \s_tx[1][0][1] ;
  tri   \s_tx[1][0][0] ;
  tri   \s_tx[1][1][36] ;
  tri   \s_tx[1][1][35] ;
  tri   \s_tx[1][1][34] ;
  tri   \s_tx[1][1][33] ;
  tri   \s_tx[1][1][32] ;
  tri   \s_tx[1][1][31] ;
  tri   \s_tx[1][1][30] ;
  tri   \s_tx[1][1][29] ;
  tri   \s_tx[1][1][28] ;
  tri   \s_tx[1][1][27] ;
  tri   \s_tx[1][1][26] ;
  tri   \s_tx[1][1][25] ;
  tri   \s_tx[1][1][24] ;
  tri   \s_tx[1][1][23] ;
  tri   \s_tx[1][1][22] ;
  tri   \s_tx[1][1][21] ;
  tri   \s_tx[1][1][20] ;
  tri   \s_tx[1][1][19] ;
  tri   \s_tx[1][1][18] ;
  tri   \s_tx[1][1][17] ;
  tri   \s_tx[1][1][16] ;
  tri   \s_tx[1][1][15] ;
  tri   \s_tx[1][1][14] ;
  tri   \s_tx[1][1][13] ;
  tri   \s_tx[1][1][12] ;
  tri   \s_tx[1][1][11] ;
  tri   \s_tx[1][1][10] ;
  tri   \s_tx[1][1][9] ;
  tri   \s_tx[1][1][8] ;
  tri   \s_tx[1][1][7] ;
  tri   \s_tx[1][1][6] ;
  tri   \s_tx[1][1][5] ;
  tri   \s_tx[1][1][4] ;
  tri   \s_tx[1][1][3] ;
  tri   \s_tx[1][1][2] ;
  tri   \s_tx[1][1][1] ;
  tri   \s_tx[1][1][0] ;
  tri   \s_tx[1][2][36] ;
  tri   \s_tx[1][2][35] ;
  tri   \s_tx[1][2][34] ;
  tri   \s_tx[1][2][33] ;
  tri   \s_tx[1][2][32] ;
  tri   \s_tx[1][2][31] ;
  tri   \s_tx[1][2][30] ;
  tri   \s_tx[1][2][29] ;
  tri   \s_tx[1][2][28] ;
  tri   \s_tx[1][2][27] ;
  tri   \s_tx[1][2][26] ;
  tri   \s_tx[1][2][25] ;
  tri   \s_tx[1][2][24] ;
  tri   \s_tx[1][2][23] ;
  tri   \s_tx[1][2][22] ;
  tri   \s_tx[1][2][21] ;
  tri   \s_tx[1][2][20] ;
  tri   \s_tx[1][2][19] ;
  tri   \s_tx[1][2][18] ;
  tri   \s_tx[1][2][17] ;
  tri   \s_tx[1][2][16] ;
  tri   \s_tx[1][2][15] ;
  tri   \s_tx[1][2][14] ;
  tri   \s_tx[1][2][13] ;
  tri   \s_tx[1][2][12] ;
  tri   \s_tx[1][2][11] ;
  tri   \s_tx[1][2][10] ;
  tri   \s_tx[1][2][9] ;
  tri   \s_tx[1][2][8] ;
  tri   \s_tx[1][2][7] ;
  tri   \s_tx[1][2][6] ;
  tri   \s_tx[1][2][5] ;
  tri   \s_tx[1][2][4] ;
  tri   \s_tx[1][2][3] ;
  tri   \s_tx[1][2][2] ;
  tri   \s_tx[1][2][1] ;
  tri   \s_tx[1][2][0] ;
  tri   \s_tx[1][3][36] ;
  tri   \s_tx[1][3][35] ;
  tri   \s_tx[1][3][34] ;
  tri   \s_tx[1][3][33] ;
  tri   \s_tx[1][3][32] ;
  tri   \s_tx[1][3][31] ;
  tri   \s_tx[1][3][30] ;
  tri   \s_tx[1][3][29] ;
  tri   \s_tx[1][3][28] ;
  tri   \s_tx[1][3][27] ;
  tri   \s_tx[1][3][26] ;
  tri   \s_tx[1][3][25] ;
  tri   \s_tx[1][3][24] ;
  tri   \s_tx[1][3][23] ;
  tri   \s_tx[1][3][22] ;
  tri   \s_tx[1][3][21] ;
  tri   \s_tx[1][3][20] ;
  tri   \s_tx[1][3][19] ;
  tri   \s_tx[1][3][18] ;
  tri   \s_tx[1][3][17] ;
  tri   \s_tx[1][3][16] ;
  tri   \s_tx[1][3][15] ;
  tri   \s_tx[1][3][14] ;
  tri   \s_tx[1][3][13] ;
  tri   \s_tx[1][3][12] ;
  tri   \s_tx[1][3][11] ;
  tri   \s_tx[1][3][10] ;
  tri   \s_tx[1][3][9] ;
  tri   \s_tx[1][3][8] ;
  tri   \s_tx[1][3][7] ;
  tri   \s_tx[1][3][6] ;
  tri   \s_tx[1][3][5] ;
  tri   \s_tx[1][3][4] ;
  tri   \s_tx[1][3][3] ;
  tri   \s_tx[1][3][2] ;
  tri   \s_tx[1][3][1] ;
  tri   \s_tx[1][3][0] ;
  tri   \s_tx[2][0][36] ;
  tri   \s_tx[2][0][35] ;
  tri   \s_tx[2][0][34] ;
  tri   \s_tx[2][0][33] ;
  tri   \s_tx[2][0][32] ;
  tri   \s_tx[2][0][31] ;
  tri   \s_tx[2][0][30] ;
  tri   \s_tx[2][0][29] ;
  tri   \s_tx[2][0][28] ;
  tri   \s_tx[2][0][27] ;
  tri   \s_tx[2][0][26] ;
  tri   \s_tx[2][0][25] ;
  tri   \s_tx[2][0][24] ;
  tri   \s_tx[2][0][23] ;
  tri   \s_tx[2][0][22] ;
  tri   \s_tx[2][0][21] ;
  tri   \s_tx[2][0][20] ;
  tri   \s_tx[2][0][19] ;
  tri   \s_tx[2][0][18] ;
  tri   \s_tx[2][0][17] ;
  tri   \s_tx[2][0][16] ;
  tri   \s_tx[2][0][15] ;
  tri   \s_tx[2][0][14] ;
  tri   \s_tx[2][0][13] ;
  tri   \s_tx[2][0][12] ;
  tri   \s_tx[2][0][11] ;
  tri   \s_tx[2][0][10] ;
  tri   \s_tx[2][0][9] ;
  tri   \s_tx[2][0][8] ;
  tri   \s_tx[2][0][7] ;
  tri   \s_tx[2][0][6] ;
  tri   \s_tx[2][0][5] ;
  tri   \s_tx[2][0][4] ;
  tri   \s_tx[2][0][3] ;
  tri   \s_tx[2][0][2] ;
  tri   \s_tx[2][0][1] ;
  tri   \s_tx[2][0][0] ;
  tri   \s_tx[2][1][36] ;
  tri   \s_tx[2][1][35] ;
  tri   \s_tx[2][1][34] ;
  tri   \s_tx[2][1][33] ;
  tri   \s_tx[2][1][32] ;
  tri   \s_tx[2][1][31] ;
  tri   \s_tx[2][1][30] ;
  tri   \s_tx[2][1][29] ;
  tri   \s_tx[2][1][28] ;
  tri   \s_tx[2][1][27] ;
  tri   \s_tx[2][1][26] ;
  tri   \s_tx[2][1][25] ;
  tri   \s_tx[2][1][24] ;
  tri   \s_tx[2][1][23] ;
  tri   \s_tx[2][1][22] ;
  tri   \s_tx[2][1][21] ;
  tri   \s_tx[2][1][20] ;
  tri   \s_tx[2][1][19] ;
  tri   \s_tx[2][1][18] ;
  tri   \s_tx[2][1][17] ;
  tri   \s_tx[2][1][16] ;
  tri   \s_tx[2][1][15] ;
  tri   \s_tx[2][1][14] ;
  tri   \s_tx[2][1][13] ;
  tri   \s_tx[2][1][12] ;
  tri   \s_tx[2][1][11] ;
  tri   \s_tx[2][1][10] ;
  tri   \s_tx[2][1][9] ;
  tri   \s_tx[2][1][8] ;
  tri   \s_tx[2][1][7] ;
  tri   \s_tx[2][1][6] ;
  tri   \s_tx[2][1][5] ;
  tri   \s_tx[2][1][4] ;
  tri   \s_tx[2][1][3] ;
  tri   \s_tx[2][1][2] ;
  tri   \s_tx[2][1][1] ;
  tri   \s_tx[2][1][0] ;
  tri   \s_tx[2][2][36] ;
  tri   \s_tx[2][2][35] ;
  tri   \s_tx[2][2][34] ;
  tri   \s_tx[2][2][33] ;
  tri   \s_tx[2][2][32] ;
  tri   \s_tx[2][2][31] ;
  tri   \s_tx[2][2][30] ;
  tri   \s_tx[2][2][29] ;
  tri   \s_tx[2][2][28] ;
  tri   \s_tx[2][2][27] ;
  tri   \s_tx[2][2][26] ;
  tri   \s_tx[2][2][25] ;
  tri   \s_tx[2][2][24] ;
  tri   \s_tx[2][2][23] ;
  tri   \s_tx[2][2][22] ;
  tri   \s_tx[2][2][21] ;
  tri   \s_tx[2][2][20] ;
  tri   \s_tx[2][2][19] ;
  tri   \s_tx[2][2][18] ;
  tri   \s_tx[2][2][17] ;
  tri   \s_tx[2][2][16] ;
  tri   \s_tx[2][2][15] ;
  tri   \s_tx[2][2][14] ;
  tri   \s_tx[2][2][13] ;
  tri   \s_tx[2][2][12] ;
  tri   \s_tx[2][2][11] ;
  tri   \s_tx[2][2][10] ;
  tri   \s_tx[2][2][9] ;
  tri   \s_tx[2][2][8] ;
  tri   \s_tx[2][2][7] ;
  tri   \s_tx[2][2][6] ;
  tri   \s_tx[2][2][5] ;
  tri   \s_tx[2][2][4] ;
  tri   \s_tx[2][2][3] ;
  tri   \s_tx[2][2][2] ;
  tri   \s_tx[2][2][1] ;
  tri   \s_tx[2][2][0] ;
  tri   \s_tx[2][3][36] ;
  tri   \s_tx[2][3][35] ;
  tri   \s_tx[2][3][34] ;
  tri   \s_tx[2][3][33] ;
  tri   \s_tx[2][3][32] ;
  tri   \s_tx[2][3][31] ;
  tri   \s_tx[2][3][30] ;
  tri   \s_tx[2][3][29] ;
  tri   \s_tx[2][3][28] ;
  tri   \s_tx[2][3][27] ;
  tri   \s_tx[2][3][26] ;
  tri   \s_tx[2][3][25] ;
  tri   \s_tx[2][3][24] ;
  tri   \s_tx[2][3][23] ;
  tri   \s_tx[2][3][22] ;
  tri   \s_tx[2][3][21] ;
  tri   \s_tx[2][3][20] ;
  tri   \s_tx[2][3][19] ;
  tri   \s_tx[2][3][18] ;
  tri   \s_tx[2][3][17] ;
  tri   \s_tx[2][3][16] ;
  tri   \s_tx[2][3][15] ;
  tri   \s_tx[2][3][14] ;
  tri   \s_tx[2][3][13] ;
  tri   \s_tx[2][3][12] ;
  tri   \s_tx[2][3][11] ;
  tri   \s_tx[2][3][10] ;
  tri   \s_tx[2][3][9] ;
  tri   \s_tx[2][3][8] ;
  tri   \s_tx[2][3][7] ;
  tri   \s_tx[2][3][6] ;
  tri   \s_tx[2][3][5] ;
  tri   \s_tx[2][3][4] ;
  tri   \s_tx[2][3][3] ;
  tri   \s_tx[2][3][2] ;
  tri   \s_tx[2][3][1] ;
  tri   \s_tx[2][3][0] ;
  tri   \s_tx[3][0][36] ;
  tri   \s_tx[3][0][35] ;
  tri   \s_tx[3][0][34] ;
  tri   \s_tx[3][0][33] ;
  tri   \s_tx[3][0][32] ;
  tri   \s_tx[3][0][31] ;
  tri   \s_tx[3][0][30] ;
  tri   \s_tx[3][0][29] ;
  tri   \s_tx[3][0][28] ;
  tri   \s_tx[3][0][27] ;
  tri   \s_tx[3][0][26] ;
  tri   \s_tx[3][0][25] ;
  tri   \s_tx[3][0][24] ;
  tri   \s_tx[3][0][23] ;
  tri   \s_tx[3][0][22] ;
  tri   \s_tx[3][0][21] ;
  tri   \s_tx[3][0][20] ;
  tri   \s_tx[3][0][19] ;
  tri   \s_tx[3][0][18] ;
  tri   \s_tx[3][0][17] ;
  tri   \s_tx[3][0][16] ;
  tri   \s_tx[3][0][15] ;
  tri   \s_tx[3][0][14] ;
  tri   \s_tx[3][0][13] ;
  tri   \s_tx[3][0][12] ;
  tri   \s_tx[3][0][11] ;
  tri   \s_tx[3][0][10] ;
  tri   \s_tx[3][0][9] ;
  tri   \s_tx[3][0][8] ;
  tri   \s_tx[3][0][7] ;
  tri   \s_tx[3][0][6] ;
  tri   \s_tx[3][0][5] ;
  tri   \s_tx[3][0][4] ;
  tri   \s_tx[3][0][3] ;
  tri   \s_tx[3][0][2] ;
  tri   \s_tx[3][0][1] ;
  tri   \s_tx[3][0][0] ;
  tri   \s_tx[3][1][36] ;
  tri   \s_tx[3][1][35] ;
  tri   \s_tx[3][1][34] ;
  tri   \s_tx[3][1][33] ;
  tri   \s_tx[3][1][32] ;
  tri   \s_tx[3][1][31] ;
  tri   \s_tx[3][1][30] ;
  tri   \s_tx[3][1][29] ;
  tri   \s_tx[3][1][28] ;
  tri   \s_tx[3][1][27] ;
  tri   \s_tx[3][1][26] ;
  tri   \s_tx[3][1][25] ;
  tri   \s_tx[3][1][24] ;
  tri   \s_tx[3][1][23] ;
  tri   \s_tx[3][1][22] ;
  tri   \s_tx[3][1][21] ;
  tri   \s_tx[3][1][20] ;
  tri   \s_tx[3][1][19] ;
  tri   \s_tx[3][1][18] ;
  tri   \s_tx[3][1][17] ;
  tri   \s_tx[3][1][16] ;
  tri   \s_tx[3][1][15] ;
  tri   \s_tx[3][1][14] ;
  tri   \s_tx[3][1][13] ;
  tri   \s_tx[3][1][12] ;
  tri   \s_tx[3][1][11] ;
  tri   \s_tx[3][1][10] ;
  tri   \s_tx[3][1][9] ;
  tri   \s_tx[3][1][8] ;
  tri   \s_tx[3][1][7] ;
  tri   \s_tx[3][1][6] ;
  tri   \s_tx[3][1][5] ;
  tri   \s_tx[3][1][4] ;
  tri   \s_tx[3][1][3] ;
  tri   \s_tx[3][1][2] ;
  tri   \s_tx[3][1][1] ;
  tri   \s_tx[3][1][0] ;
  tri   \s_tx[3][2][36] ;
  tri   \s_tx[3][2][35] ;
  tri   \s_tx[3][2][34] ;
  tri   \s_tx[3][2][33] ;
  tri   \s_tx[3][2][32] ;
  tri   \s_tx[3][2][31] ;
  tri   \s_tx[3][2][30] ;
  tri   \s_tx[3][2][29] ;
  tri   \s_tx[3][2][28] ;
  tri   \s_tx[3][2][27] ;
  tri   \s_tx[3][2][26] ;
  tri   \s_tx[3][2][25] ;
  tri   \s_tx[3][2][24] ;
  tri   \s_tx[3][2][23] ;
  tri   \s_tx[3][2][22] ;
  tri   \s_tx[3][2][21] ;
  tri   \s_tx[3][2][20] ;
  tri   \s_tx[3][2][19] ;
  tri   \s_tx[3][2][18] ;
  tri   \s_tx[3][2][17] ;
  tri   \s_tx[3][2][16] ;
  tri   \s_tx[3][2][15] ;
  tri   \s_tx[3][2][14] ;
  tri   \s_tx[3][2][13] ;
  tri   \s_tx[3][2][12] ;
  tri   \s_tx[3][2][11] ;
  tri   \s_tx[3][2][10] ;
  tri   \s_tx[3][2][9] ;
  tri   \s_tx[3][2][8] ;
  tri   \s_tx[3][2][7] ;
  tri   \s_tx[3][2][6] ;
  tri   \s_tx[3][2][5] ;
  tri   \s_tx[3][2][4] ;
  tri   \s_tx[3][2][3] ;
  tri   \s_tx[3][2][2] ;
  tri   \s_tx[3][2][1] ;
  tri   \s_tx[3][2][0] ;
  tri   \s_tx[3][3][36] ;
  tri   \s_tx[3][3][35] ;
  tri   \s_tx[3][3][34] ;
  tri   \s_tx[3][3][33] ;
  tri   \s_tx[3][3][32] ;
  tri   \s_tx[3][3][31] ;
  tri   \s_tx[3][3][30] ;
  tri   \s_tx[3][3][29] ;
  tri   \s_tx[3][3][28] ;
  tri   \s_tx[3][3][27] ;
  tri   \s_tx[3][3][26] ;
  tri   \s_tx[3][3][25] ;
  tri   \s_tx[3][3][24] ;
  tri   \s_tx[3][3][23] ;
  tri   \s_tx[3][3][22] ;
  tri   \s_tx[3][3][21] ;
  tri   \s_tx[3][3][20] ;
  tri   \s_tx[3][3][19] ;
  tri   \s_tx[3][3][18] ;
  tri   \s_tx[3][3][17] ;
  tri   \s_tx[3][3][16] ;
  tri   \s_tx[3][3][15] ;
  tri   \s_tx[3][3][14] ;
  tri   \s_tx[3][3][13] ;
  tri   \s_tx[3][3][12] ;
  tri   \s_tx[3][3][11] ;
  tri   \s_tx[3][3][10] ;
  tri   \s_tx[3][3][9] ;
  tri   \s_tx[3][3][8] ;
  tri   \s_tx[3][3][7] ;
  tri   \s_tx[3][3][6] ;
  tri   \s_tx[3][3][5] ;
  tri   \s_tx[3][3][4] ;
  tri   \s_tx[3][3][3] ;
  tri   \s_tx[3][3][2] ;
  tri   \s_tx[3][3][1] ;
  tri   \s_tx[3][3][0] ;
  tri   \e_tx[0][0][36] ;
  tri   \e_tx[0][0][35] ;
  tri   \e_tx[0][0][34] ;
  tri   \e_tx[0][0][33] ;
  tri   \e_tx[0][0][32] ;
  tri   \e_tx[0][0][31] ;
  tri   \e_tx[0][0][30] ;
  tri   \e_tx[0][0][29] ;
  tri   \e_tx[0][0][28] ;
  tri   \e_tx[0][0][27] ;
  tri   \e_tx[0][0][26] ;
  tri   \e_tx[0][0][25] ;
  tri   \e_tx[0][0][24] ;
  tri   \e_tx[0][0][23] ;
  tri   \e_tx[0][0][22] ;
  tri   \e_tx[0][0][21] ;
  tri   \e_tx[0][0][20] ;
  tri   \e_tx[0][0][19] ;
  tri   \e_tx[0][0][18] ;
  tri   \e_tx[0][0][17] ;
  tri   \e_tx[0][0][16] ;
  tri   \e_tx[0][0][15] ;
  tri   \e_tx[0][0][14] ;
  tri   \e_tx[0][0][13] ;
  tri   \e_tx[0][0][12] ;
  tri   \e_tx[0][0][11] ;
  tri   \e_tx[0][0][10] ;
  tri   \e_tx[0][0][9] ;
  tri   \e_tx[0][0][8] ;
  tri   \e_tx[0][0][7] ;
  tri   \e_tx[0][0][6] ;
  tri   \e_tx[0][0][5] ;
  tri   \e_tx[0][0][4] ;
  tri   \e_tx[0][0][3] ;
  tri   \e_tx[0][0][2] ;
  tri   \e_tx[0][0][1] ;
  tri   \e_tx[0][0][0] ;
  tri   \e_tx[0][1][36] ;
  tri   \e_tx[0][1][35] ;
  tri   \e_tx[0][1][34] ;
  tri   \e_tx[0][1][33] ;
  tri   \e_tx[0][1][32] ;
  tri   \e_tx[0][1][31] ;
  tri   \e_tx[0][1][30] ;
  tri   \e_tx[0][1][29] ;
  tri   \e_tx[0][1][28] ;
  tri   \e_tx[0][1][27] ;
  tri   \e_tx[0][1][26] ;
  tri   \e_tx[0][1][25] ;
  tri   \e_tx[0][1][24] ;
  tri   \e_tx[0][1][23] ;
  tri   \e_tx[0][1][22] ;
  tri   \e_tx[0][1][21] ;
  tri   \e_tx[0][1][20] ;
  tri   \e_tx[0][1][19] ;
  tri   \e_tx[0][1][18] ;
  tri   \e_tx[0][1][17] ;
  tri   \e_tx[0][1][16] ;
  tri   \e_tx[0][1][15] ;
  tri   \e_tx[0][1][14] ;
  tri   \e_tx[0][1][13] ;
  tri   \e_tx[0][1][12] ;
  tri   \e_tx[0][1][11] ;
  tri   \e_tx[0][1][10] ;
  tri   \e_tx[0][1][9] ;
  tri   \e_tx[0][1][8] ;
  tri   \e_tx[0][1][7] ;
  tri   \e_tx[0][1][6] ;
  tri   \e_tx[0][1][5] ;
  tri   \e_tx[0][1][4] ;
  tri   \e_tx[0][1][3] ;
  tri   \e_tx[0][1][2] ;
  tri   \e_tx[0][1][1] ;
  tri   \e_tx[0][1][0] ;
  tri   \e_tx[0][2][36] ;
  tri   \e_tx[0][2][35] ;
  tri   \e_tx[0][2][34] ;
  tri   \e_tx[0][2][33] ;
  tri   \e_tx[0][2][32] ;
  tri   \e_tx[0][2][31] ;
  tri   \e_tx[0][2][30] ;
  tri   \e_tx[0][2][29] ;
  tri   \e_tx[0][2][28] ;
  tri   \e_tx[0][2][27] ;
  tri   \e_tx[0][2][26] ;
  tri   \e_tx[0][2][25] ;
  tri   \e_tx[0][2][24] ;
  tri   \e_tx[0][2][23] ;
  tri   \e_tx[0][2][22] ;
  tri   \e_tx[0][2][21] ;
  tri   \e_tx[0][2][20] ;
  tri   \e_tx[0][2][19] ;
  tri   \e_tx[0][2][18] ;
  tri   \e_tx[0][2][17] ;
  tri   \e_tx[0][2][16] ;
  tri   \e_tx[0][2][15] ;
  tri   \e_tx[0][2][14] ;
  tri   \e_tx[0][2][13] ;
  tri   \e_tx[0][2][12] ;
  tri   \e_tx[0][2][11] ;
  tri   \e_tx[0][2][10] ;
  tri   \e_tx[0][2][9] ;
  tri   \e_tx[0][2][8] ;
  tri   \e_tx[0][2][7] ;
  tri   \e_tx[0][2][6] ;
  tri   \e_tx[0][2][5] ;
  tri   \e_tx[0][2][4] ;
  tri   \e_tx[0][2][3] ;
  tri   \e_tx[0][2][2] ;
  tri   \e_tx[0][2][1] ;
  tri   \e_tx[0][2][0] ;
  tri   \e_tx[0][3][36] ;
  tri   \e_tx[0][3][35] ;
  tri   \e_tx[0][3][34] ;
  tri   \e_tx[0][3][33] ;
  tri   \e_tx[0][3][32] ;
  tri   \e_tx[0][3][31] ;
  tri   \e_tx[0][3][30] ;
  tri   \e_tx[0][3][29] ;
  tri   \e_tx[0][3][28] ;
  tri   \e_tx[0][3][27] ;
  tri   \e_tx[0][3][26] ;
  tri   \e_tx[0][3][25] ;
  tri   \e_tx[0][3][24] ;
  tri   \e_tx[0][3][23] ;
  tri   \e_tx[0][3][22] ;
  tri   \e_tx[0][3][21] ;
  tri   \e_tx[0][3][20] ;
  tri   \e_tx[0][3][19] ;
  tri   \e_tx[0][3][18] ;
  tri   \e_tx[0][3][17] ;
  tri   \e_tx[0][3][16] ;
  tri   \e_tx[0][3][15] ;
  tri   \e_tx[0][3][14] ;
  tri   \e_tx[0][3][13] ;
  tri   \e_tx[0][3][12] ;
  tri   \e_tx[0][3][11] ;
  tri   \e_tx[0][3][10] ;
  tri   \e_tx[0][3][9] ;
  tri   \e_tx[0][3][8] ;
  tri   \e_tx[0][3][7] ;
  tri   \e_tx[0][3][6] ;
  tri   \e_tx[0][3][5] ;
  tri   \e_tx[0][3][4] ;
  tri   \e_tx[0][3][3] ;
  tri   \e_tx[0][3][2] ;
  tri   \e_tx[0][3][1] ;
  tri   \e_tx[0][3][0] ;
  tri   \e_tx[1][0][36] ;
  tri   \e_tx[1][0][35] ;
  tri   \e_tx[1][0][34] ;
  tri   \e_tx[1][0][33] ;
  tri   \e_tx[1][0][32] ;
  tri   \e_tx[1][0][31] ;
  tri   \e_tx[1][0][30] ;
  tri   \e_tx[1][0][29] ;
  tri   \e_tx[1][0][28] ;
  tri   \e_tx[1][0][27] ;
  tri   \e_tx[1][0][26] ;
  tri   \e_tx[1][0][25] ;
  tri   \e_tx[1][0][24] ;
  tri   \e_tx[1][0][23] ;
  tri   \e_tx[1][0][22] ;
  tri   \e_tx[1][0][21] ;
  tri   \e_tx[1][0][20] ;
  tri   \e_tx[1][0][19] ;
  tri   \e_tx[1][0][18] ;
  tri   \e_tx[1][0][17] ;
  tri   \e_tx[1][0][16] ;
  tri   \e_tx[1][0][15] ;
  tri   \e_tx[1][0][14] ;
  tri   \e_tx[1][0][13] ;
  tri   \e_tx[1][0][12] ;
  tri   \e_tx[1][0][11] ;
  tri   \e_tx[1][0][10] ;
  tri   \e_tx[1][0][9] ;
  tri   \e_tx[1][0][8] ;
  tri   \e_tx[1][0][7] ;
  tri   \e_tx[1][0][6] ;
  tri   \e_tx[1][0][5] ;
  tri   \e_tx[1][0][4] ;
  tri   \e_tx[1][0][3] ;
  tri   \e_tx[1][0][2] ;
  tri   \e_tx[1][0][1] ;
  tri   \e_tx[1][0][0] ;
  tri   \e_tx[1][1][36] ;
  tri   \e_tx[1][1][35] ;
  tri   \e_tx[1][1][34] ;
  tri   \e_tx[1][1][33] ;
  tri   \e_tx[1][1][32] ;
  tri   \e_tx[1][1][31] ;
  tri   \e_tx[1][1][30] ;
  tri   \e_tx[1][1][29] ;
  tri   \e_tx[1][1][28] ;
  tri   \e_tx[1][1][27] ;
  tri   \e_tx[1][1][26] ;
  tri   \e_tx[1][1][25] ;
  tri   \e_tx[1][1][24] ;
  tri   \e_tx[1][1][23] ;
  tri   \e_tx[1][1][22] ;
  tri   \e_tx[1][1][21] ;
  tri   \e_tx[1][1][20] ;
  tri   \e_tx[1][1][19] ;
  tri   \e_tx[1][1][18] ;
  tri   \e_tx[1][1][17] ;
  tri   \e_tx[1][1][16] ;
  tri   \e_tx[1][1][15] ;
  tri   \e_tx[1][1][14] ;
  tri   \e_tx[1][1][13] ;
  tri   \e_tx[1][1][12] ;
  tri   \e_tx[1][1][11] ;
  tri   \e_tx[1][1][10] ;
  tri   \e_tx[1][1][9] ;
  tri   \e_tx[1][1][8] ;
  tri   \e_tx[1][1][7] ;
  tri   \e_tx[1][1][6] ;
  tri   \e_tx[1][1][5] ;
  tri   \e_tx[1][1][4] ;
  tri   \e_tx[1][1][3] ;
  tri   \e_tx[1][1][2] ;
  tri   \e_tx[1][1][1] ;
  tri   \e_tx[1][1][0] ;
  tri   \e_tx[1][2][36] ;
  tri   \e_tx[1][2][35] ;
  tri   \e_tx[1][2][34] ;
  tri   \e_tx[1][2][33] ;
  tri   \e_tx[1][2][32] ;
  tri   \e_tx[1][2][31] ;
  tri   \e_tx[1][2][30] ;
  tri   \e_tx[1][2][29] ;
  tri   \e_tx[1][2][28] ;
  tri   \e_tx[1][2][27] ;
  tri   \e_tx[1][2][26] ;
  tri   \e_tx[1][2][25] ;
  tri   \e_tx[1][2][24] ;
  tri   \e_tx[1][2][23] ;
  tri   \e_tx[1][2][22] ;
  tri   \e_tx[1][2][21] ;
  tri   \e_tx[1][2][20] ;
  tri   \e_tx[1][2][19] ;
  tri   \e_tx[1][2][18] ;
  tri   \e_tx[1][2][17] ;
  tri   \e_tx[1][2][16] ;
  tri   \e_tx[1][2][15] ;
  tri   \e_tx[1][2][14] ;
  tri   \e_tx[1][2][13] ;
  tri   \e_tx[1][2][12] ;
  tri   \e_tx[1][2][11] ;
  tri   \e_tx[1][2][10] ;
  tri   \e_tx[1][2][9] ;
  tri   \e_tx[1][2][8] ;
  tri   \e_tx[1][2][7] ;
  tri   \e_tx[1][2][6] ;
  tri   \e_tx[1][2][5] ;
  tri   \e_tx[1][2][4] ;
  tri   \e_tx[1][2][3] ;
  tri   \e_tx[1][2][2] ;
  tri   \e_tx[1][2][1] ;
  tri   \e_tx[1][2][0] ;
  tri   \e_tx[1][3][36] ;
  tri   \e_tx[1][3][35] ;
  tri   \e_tx[1][3][34] ;
  tri   \e_tx[1][3][33] ;
  tri   \e_tx[1][3][32] ;
  tri   \e_tx[1][3][31] ;
  tri   \e_tx[1][3][30] ;
  tri   \e_tx[1][3][29] ;
  tri   \e_tx[1][3][28] ;
  tri   \e_tx[1][3][27] ;
  tri   \e_tx[1][3][26] ;
  tri   \e_tx[1][3][25] ;
  tri   \e_tx[1][3][24] ;
  tri   \e_tx[1][3][23] ;
  tri   \e_tx[1][3][22] ;
  tri   \e_tx[1][3][21] ;
  tri   \e_tx[1][3][20] ;
  tri   \e_tx[1][3][19] ;
  tri   \e_tx[1][3][18] ;
  tri   \e_tx[1][3][17] ;
  tri   \e_tx[1][3][16] ;
  tri   \e_tx[1][3][15] ;
  tri   \e_tx[1][3][14] ;
  tri   \e_tx[1][3][13] ;
  tri   \e_tx[1][3][12] ;
  tri   \e_tx[1][3][11] ;
  tri   \e_tx[1][3][10] ;
  tri   \e_tx[1][3][9] ;
  tri   \e_tx[1][3][8] ;
  tri   \e_tx[1][3][7] ;
  tri   \e_tx[1][3][6] ;
  tri   \e_tx[1][3][5] ;
  tri   \e_tx[1][3][4] ;
  tri   \e_tx[1][3][3] ;
  tri   \e_tx[1][3][2] ;
  tri   \e_tx[1][3][1] ;
  tri   \e_tx[1][3][0] ;
  tri   \e_tx[2][0][36] ;
  tri   \e_tx[2][0][35] ;
  tri   \e_tx[2][0][34] ;
  tri   \e_tx[2][0][33] ;
  tri   \e_tx[2][0][32] ;
  tri   \e_tx[2][0][31] ;
  tri   \e_tx[2][0][30] ;
  tri   \e_tx[2][0][29] ;
  tri   \e_tx[2][0][28] ;
  tri   \e_tx[2][0][27] ;
  tri   \e_tx[2][0][26] ;
  tri   \e_tx[2][0][25] ;
  tri   \e_tx[2][0][24] ;
  tri   \e_tx[2][0][23] ;
  tri   \e_tx[2][0][22] ;
  tri   \e_tx[2][0][21] ;
  tri   \e_tx[2][0][20] ;
  tri   \e_tx[2][0][19] ;
  tri   \e_tx[2][0][18] ;
  tri   \e_tx[2][0][17] ;
  tri   \e_tx[2][0][16] ;
  tri   \e_tx[2][0][15] ;
  tri   \e_tx[2][0][14] ;
  tri   \e_tx[2][0][13] ;
  tri   \e_tx[2][0][12] ;
  tri   \e_tx[2][0][11] ;
  tri   \e_tx[2][0][10] ;
  tri   \e_tx[2][0][9] ;
  tri   \e_tx[2][0][8] ;
  tri   \e_tx[2][0][7] ;
  tri   \e_tx[2][0][6] ;
  tri   \e_tx[2][0][5] ;
  tri   \e_tx[2][0][4] ;
  tri   \e_tx[2][0][3] ;
  tri   \e_tx[2][0][2] ;
  tri   \e_tx[2][0][1] ;
  tri   \e_tx[2][0][0] ;
  tri   \e_tx[2][1][36] ;
  tri   \e_tx[2][1][35] ;
  tri   \e_tx[2][1][34] ;
  tri   \e_tx[2][1][33] ;
  tri   \e_tx[2][1][32] ;
  tri   \e_tx[2][1][31] ;
  tri   \e_tx[2][1][30] ;
  tri   \e_tx[2][1][29] ;
  tri   \e_tx[2][1][28] ;
  tri   \e_tx[2][1][27] ;
  tri   \e_tx[2][1][26] ;
  tri   \e_tx[2][1][25] ;
  tri   \e_tx[2][1][24] ;
  tri   \e_tx[2][1][23] ;
  tri   \e_tx[2][1][22] ;
  tri   \e_tx[2][1][21] ;
  tri   \e_tx[2][1][20] ;
  tri   \e_tx[2][1][19] ;
  tri   \e_tx[2][1][18] ;
  tri   \e_tx[2][1][17] ;
  tri   \e_tx[2][1][16] ;
  tri   \e_tx[2][1][15] ;
  tri   \e_tx[2][1][14] ;
  tri   \e_tx[2][1][13] ;
  tri   \e_tx[2][1][12] ;
  tri   \e_tx[2][1][11] ;
  tri   \e_tx[2][1][10] ;
  tri   \e_tx[2][1][9] ;
  tri   \e_tx[2][1][8] ;
  tri   \e_tx[2][1][7] ;
  tri   \e_tx[2][1][6] ;
  tri   \e_tx[2][1][5] ;
  tri   \e_tx[2][1][4] ;
  tri   \e_tx[2][1][3] ;
  tri   \e_tx[2][1][2] ;
  tri   \e_tx[2][1][1] ;
  tri   \e_tx[2][1][0] ;
  tri   \e_tx[2][2][36] ;
  tri   \e_tx[2][2][35] ;
  tri   \e_tx[2][2][34] ;
  tri   \e_tx[2][2][33] ;
  tri   \e_tx[2][2][32] ;
  tri   \e_tx[2][2][31] ;
  tri   \e_tx[2][2][30] ;
  tri   \e_tx[2][2][29] ;
  tri   \e_tx[2][2][28] ;
  tri   \e_tx[2][2][27] ;
  tri   \e_tx[2][2][26] ;
  tri   \e_tx[2][2][25] ;
  tri   \e_tx[2][2][24] ;
  tri   \e_tx[2][2][23] ;
  tri   \e_tx[2][2][22] ;
  tri   \e_tx[2][2][21] ;
  tri   \e_tx[2][2][20] ;
  tri   \e_tx[2][2][19] ;
  tri   \e_tx[2][2][18] ;
  tri   \e_tx[2][2][17] ;
  tri   \e_tx[2][2][16] ;
  tri   \e_tx[2][2][15] ;
  tri   \e_tx[2][2][14] ;
  tri   \e_tx[2][2][13] ;
  tri   \e_tx[2][2][12] ;
  tri   \e_tx[2][2][11] ;
  tri   \e_tx[2][2][10] ;
  tri   \e_tx[2][2][9] ;
  tri   \e_tx[2][2][8] ;
  tri   \e_tx[2][2][7] ;
  tri   \e_tx[2][2][6] ;
  tri   \e_tx[2][2][5] ;
  tri   \e_tx[2][2][4] ;
  tri   \e_tx[2][2][3] ;
  tri   \e_tx[2][2][2] ;
  tri   \e_tx[2][2][1] ;
  tri   \e_tx[2][2][0] ;
  tri   \e_tx[2][3][36] ;
  tri   \e_tx[2][3][35] ;
  tri   \e_tx[2][3][34] ;
  tri   \e_tx[2][3][33] ;
  tri   \e_tx[2][3][32] ;
  tri   \e_tx[2][3][31] ;
  tri   \e_tx[2][3][30] ;
  tri   \e_tx[2][3][29] ;
  tri   \e_tx[2][3][28] ;
  tri   \e_tx[2][3][27] ;
  tri   \e_tx[2][3][26] ;
  tri   \e_tx[2][3][25] ;
  tri   \e_tx[2][3][24] ;
  tri   \e_tx[2][3][23] ;
  tri   \e_tx[2][3][22] ;
  tri   \e_tx[2][3][21] ;
  tri   \e_tx[2][3][20] ;
  tri   \e_tx[2][3][19] ;
  tri   \e_tx[2][3][18] ;
  tri   \e_tx[2][3][17] ;
  tri   \e_tx[2][3][16] ;
  tri   \e_tx[2][3][15] ;
  tri   \e_tx[2][3][14] ;
  tri   \e_tx[2][3][13] ;
  tri   \e_tx[2][3][12] ;
  tri   \e_tx[2][3][11] ;
  tri   \e_tx[2][3][10] ;
  tri   \e_tx[2][3][9] ;
  tri   \e_tx[2][3][8] ;
  tri   \e_tx[2][3][7] ;
  tri   \e_tx[2][3][6] ;
  tri   \e_tx[2][3][5] ;
  tri   \e_tx[2][3][4] ;
  tri   \e_tx[2][3][3] ;
  tri   \e_tx[2][3][2] ;
  tri   \e_tx[2][3][1] ;
  tri   \e_tx[2][3][0] ;
  tri   \e_tx[3][0][36] ;
  tri   \e_tx[3][0][35] ;
  tri   \e_tx[3][0][34] ;
  tri   \e_tx[3][0][33] ;
  tri   \e_tx[3][0][32] ;
  tri   \e_tx[3][0][31] ;
  tri   \e_tx[3][0][30] ;
  tri   \e_tx[3][0][29] ;
  tri   \e_tx[3][0][28] ;
  tri   \e_tx[3][0][27] ;
  tri   \e_tx[3][0][26] ;
  tri   \e_tx[3][0][25] ;
  tri   \e_tx[3][0][24] ;
  tri   \e_tx[3][0][23] ;
  tri   \e_tx[3][0][22] ;
  tri   \e_tx[3][0][21] ;
  tri   \e_tx[3][0][20] ;
  tri   \e_tx[3][0][19] ;
  tri   \e_tx[3][0][18] ;
  tri   \e_tx[3][0][17] ;
  tri   \e_tx[3][0][16] ;
  tri   \e_tx[3][0][15] ;
  tri   \e_tx[3][0][14] ;
  tri   \e_tx[3][0][13] ;
  tri   \e_tx[3][0][12] ;
  tri   \e_tx[3][0][11] ;
  tri   \e_tx[3][0][10] ;
  tri   \e_tx[3][0][9] ;
  tri   \e_tx[3][0][8] ;
  tri   \e_tx[3][0][7] ;
  tri   \e_tx[3][0][6] ;
  tri   \e_tx[3][0][5] ;
  tri   \e_tx[3][0][4] ;
  tri   \e_tx[3][0][3] ;
  tri   \e_tx[3][0][2] ;
  tri   \e_tx[3][0][1] ;
  tri   \e_tx[3][0][0] ;
  tri   \e_tx[3][1][36] ;
  tri   \e_tx[3][1][35] ;
  tri   \e_tx[3][1][34] ;
  tri   \e_tx[3][1][33] ;
  tri   \e_tx[3][1][32] ;
  tri   \e_tx[3][1][31] ;
  tri   \e_tx[3][1][30] ;
  tri   \e_tx[3][1][29] ;
  tri   \e_tx[3][1][28] ;
  tri   \e_tx[3][1][27] ;
  tri   \e_tx[3][1][26] ;
  tri   \e_tx[3][1][25] ;
  tri   \e_tx[3][1][24] ;
  tri   \e_tx[3][1][23] ;
  tri   \e_tx[3][1][22] ;
  tri   \e_tx[3][1][21] ;
  tri   \e_tx[3][1][20] ;
  tri   \e_tx[3][1][19] ;
  tri   \e_tx[3][1][18] ;
  tri   \e_tx[3][1][17] ;
  tri   \e_tx[3][1][16] ;
  tri   \e_tx[3][1][15] ;
  tri   \e_tx[3][1][14] ;
  tri   \e_tx[3][1][13] ;
  tri   \e_tx[3][1][12] ;
  tri   \e_tx[3][1][11] ;
  tri   \e_tx[3][1][10] ;
  tri   \e_tx[3][1][9] ;
  tri   \e_tx[3][1][8] ;
  tri   \e_tx[3][1][7] ;
  tri   \e_tx[3][1][6] ;
  tri   \e_tx[3][1][5] ;
  tri   \e_tx[3][1][4] ;
  tri   \e_tx[3][1][3] ;
  tri   \e_tx[3][1][2] ;
  tri   \e_tx[3][1][1] ;
  tri   \e_tx[3][1][0] ;
  tri   \e_tx[3][2][36] ;
  tri   \e_tx[3][2][35] ;
  tri   \e_tx[3][2][34] ;
  tri   \e_tx[3][2][33] ;
  tri   \e_tx[3][2][32] ;
  tri   \e_tx[3][2][31] ;
  tri   \e_tx[3][2][30] ;
  tri   \e_tx[3][2][29] ;
  tri   \e_tx[3][2][28] ;
  tri   \e_tx[3][2][27] ;
  tri   \e_tx[3][2][26] ;
  tri   \e_tx[3][2][25] ;
  tri   \e_tx[3][2][24] ;
  tri   \e_tx[3][2][23] ;
  tri   \e_tx[3][2][22] ;
  tri   \e_tx[3][2][21] ;
  tri   \e_tx[3][2][20] ;
  tri   \e_tx[3][2][19] ;
  tri   \e_tx[3][2][18] ;
  tri   \e_tx[3][2][17] ;
  tri   \e_tx[3][2][16] ;
  tri   \e_tx[3][2][15] ;
  tri   \e_tx[3][2][14] ;
  tri   \e_tx[3][2][13] ;
  tri   \e_tx[3][2][12] ;
  tri   \e_tx[3][2][11] ;
  tri   \e_tx[3][2][10] ;
  tri   \e_tx[3][2][9] ;
  tri   \e_tx[3][2][8] ;
  tri   \e_tx[3][2][7] ;
  tri   \e_tx[3][2][6] ;
  tri   \e_tx[3][2][5] ;
  tri   \e_tx[3][2][4] ;
  tri   \e_tx[3][2][3] ;
  tri   \e_tx[3][2][2] ;
  tri   \e_tx[3][2][1] ;
  tri   \e_tx[3][2][0] ;
  tri   \e_tx[3][3][36] ;
  tri   \e_tx[3][3][35] ;
  tri   \e_tx[3][3][34] ;
  tri   \e_tx[3][3][33] ;
  tri   \e_tx[3][3][32] ;
  tri   \e_tx[3][3][31] ;
  tri   \e_tx[3][3][30] ;
  tri   \e_tx[3][3][29] ;
  tri   \e_tx[3][3][28] ;
  tri   \e_tx[3][3][27] ;
  tri   \e_tx[3][3][26] ;
  tri   \e_tx[3][3][25] ;
  tri   \e_tx[3][3][24] ;
  tri   \e_tx[3][3][23] ;
  tri   \e_tx[3][3][22] ;
  tri   \e_tx[3][3][21] ;
  tri   \e_tx[3][3][20] ;
  tri   \e_tx[3][3][19] ;
  tri   \e_tx[3][3][18] ;
  tri   \e_tx[3][3][17] ;
  tri   \e_tx[3][3][16] ;
  tri   \e_tx[3][3][15] ;
  tri   \e_tx[3][3][14] ;
  tri   \e_tx[3][3][13] ;
  tri   \e_tx[3][3][12] ;
  tri   \e_tx[3][3][11] ;
  tri   \e_tx[3][3][10] ;
  tri   \e_tx[3][3][9] ;
  tri   \e_tx[3][3][8] ;
  tri   \e_tx[3][3][7] ;
  tri   \e_tx[3][3][6] ;
  tri   \e_tx[3][3][5] ;
  tri   \e_tx[3][3][4] ;
  tri   \e_tx[3][3][3] ;
  tri   \e_tx[3][3][2] ;
  tri   \e_tx[3][3][1] ;
  tri   \e_tx[3][3][0] ;

  low_swing_rx \ys[0].xs[0].tx_rx[0].n_low_swing_rx  ( .i(\s_tx[0][3][0] ), 
        .o(\n[0][0][0] ) );
  low_swing_rx \ys[0].xs[0].tx_rx[0].w_low_swing_rx  ( .i(\e_tx[3][0][0] ), 
        .o(\w[0][0][0] ) );
  low_swing_tx \ys[0].xs[0].tx_rx[0].s_low_swing_tx  ( .i(out[0]), .c(
        \s_tx[0][0][0] ) );
  low_swing_tx \ys[0].xs[0].tx_rx[0].e_low_swing_tx  ( .i(\e[0][0][0] ), .c(
        \e_tx[0][0][0] ) );
  low_swing_rx \ys[0].xs[0].tx_rx[1].n_low_swing_rx  ( .i(\s_tx[0][3][1] ), 
        .o(\n[0][0][1] ) );
  low_swing_rx \ys[0].xs[0].tx_rx[1].w_low_swing_rx  ( .i(\e_tx[3][0][1] ), 
        .o(\w[0][0][1] ) );
  low_swing_tx \ys[0].xs[0].tx_rx[1].s_low_swing_tx  ( .i(out[1]), .c(
        \s_tx[0][0][1] ) );
  low_swing_tx \ys[0].xs[0].tx_rx[1].e_low_swing_tx  ( .i(\e[0][0][1] ), .c(
        \e_tx[0][0][1] ) );
  low_swing_rx \ys[0].xs[0].tx_rx[2].n_low_swing_rx  ( .i(\s_tx[0][3][2] ), 
        .o(\n[0][0][2] ) );
  low_swing_rx \ys[0].xs[0].tx_rx[2].w_low_swing_rx  ( .i(\e_tx[3][0][2] ), 
        .o(\w[0][0][2] ) );
  low_swing_tx \ys[0].xs[0].tx_rx[2].s_low_swing_tx  ( .i(out[2]), .c(
        \s_tx[0][0][2] ) );
  low_swing_tx \ys[0].xs[0].tx_rx[2].e_low_swing_tx  ( .i(\e[0][0][2] ), .c(
        \e_tx[0][0][2] ) );
  low_swing_rx \ys[0].xs[0].tx_rx[3].n_low_swing_rx  ( .i(\s_tx[0][3][3] ), 
        .o(\n[0][0][3] ) );
  low_swing_rx \ys[0].xs[0].tx_rx[3].w_low_swing_rx  ( .i(\e_tx[3][0][3] ), 
        .o(\w[0][0][3] ) );
  low_swing_tx \ys[0].xs[0].tx_rx[3].s_low_swing_tx  ( .i(out[3]), .c(
        \s_tx[0][0][3] ) );
  low_swing_tx \ys[0].xs[0].tx_rx[3].e_low_swing_tx  ( .i(\e[0][0][3] ), .c(
        \e_tx[0][0][3] ) );
  low_swing_rx \ys[0].xs[0].tx_rx[4].n_low_swing_rx  ( .i(\s_tx[0][3][4] ), 
        .o(\n[0][0][4] ) );
  low_swing_rx \ys[0].xs[0].tx_rx[4].w_low_swing_rx  ( .i(\e_tx[3][0][4] ), 
        .o(\w[0][0][4] ) );
  low_swing_tx \ys[0].xs[0].tx_rx[4].s_low_swing_tx  ( .i(out[4]), .c(
        \s_tx[0][0][4] ) );
  low_swing_tx \ys[0].xs[0].tx_rx[4].e_low_swing_tx  ( .i(\e[0][0][4] ), .c(
        \e_tx[0][0][4] ) );
  low_swing_rx \ys[0].xs[0].tx_rx[5].n_low_swing_rx  ( .i(\s_tx[0][3][5] ), 
        .o(\n[0][0][5] ) );
  low_swing_rx \ys[0].xs[0].tx_rx[5].w_low_swing_rx  ( .i(\e_tx[3][0][5] ), 
        .o(\w[0][0][5] ) );
  low_swing_tx \ys[0].xs[0].tx_rx[5].s_low_swing_tx  ( .i(out[5]), .c(
        \s_tx[0][0][5] ) );
  low_swing_tx \ys[0].xs[0].tx_rx[5].e_low_swing_tx  ( .i(\e[0][0][5] ), .c(
        \e_tx[0][0][5] ) );
  low_swing_rx \ys[0].xs[0].tx_rx[6].n_low_swing_rx  ( .i(\s_tx[0][3][6] ), 
        .o(\n[0][0][6] ) );
  low_swing_rx \ys[0].xs[0].tx_rx[6].w_low_swing_rx  ( .i(\e_tx[3][0][6] ), 
        .o(\w[0][0][6] ) );
  low_swing_tx \ys[0].xs[0].tx_rx[6].s_low_swing_tx  ( .i(out[6]), .c(
        \s_tx[0][0][6] ) );
  low_swing_tx \ys[0].xs[0].tx_rx[6].e_low_swing_tx  ( .i(\e[0][0][6] ), .c(
        \e_tx[0][0][6] ) );
  low_swing_rx \ys[0].xs[0].tx_rx[7].n_low_swing_rx  ( .i(\s_tx[0][3][7] ), 
        .o(\n[0][0][7] ) );
  low_swing_rx \ys[0].xs[0].tx_rx[7].w_low_swing_rx  ( .i(\e_tx[3][0][7] ), 
        .o(\w[0][0][7] ) );
  low_swing_tx \ys[0].xs[0].tx_rx[7].s_low_swing_tx  ( .i(out[7]), .c(
        \s_tx[0][0][7] ) );
  low_swing_tx \ys[0].xs[0].tx_rx[7].e_low_swing_tx  ( .i(\e[0][0][7] ), .c(
        \e_tx[0][0][7] ) );
  low_swing_rx \ys[0].xs[0].tx_rx[8].n_low_swing_rx  ( .i(\s_tx[0][3][8] ), 
        .o(\n[0][0][8] ) );
  low_swing_rx \ys[0].xs[0].tx_rx[8].w_low_swing_rx  ( .i(\e_tx[3][0][8] ), 
        .o(\w[0][0][8] ) );
  low_swing_tx \ys[0].xs[0].tx_rx[8].s_low_swing_tx  ( .i(out[8]), .c(
        \s_tx[0][0][8] ) );
  low_swing_tx \ys[0].xs[0].tx_rx[8].e_low_swing_tx  ( .i(\e[0][0][8] ), .c(
        \e_tx[0][0][8] ) );
  low_swing_rx \ys[0].xs[0].tx_rx[9].n_low_swing_rx  ( .i(\s_tx[0][3][9] ), 
        .o(\n[0][0][9] ) );
  low_swing_rx \ys[0].xs[0].tx_rx[9].w_low_swing_rx  ( .i(\e_tx[3][0][9] ), 
        .o(\w[0][0][9] ) );
  low_swing_tx \ys[0].xs[0].tx_rx[9].s_low_swing_tx  ( .i(out[9]), .c(
        \s_tx[0][0][9] ) );
  low_swing_tx \ys[0].xs[0].tx_rx[9].e_low_swing_tx  ( .i(\e[0][0][9] ), .c(
        \e_tx[0][0][9] ) );
  low_swing_rx \ys[0].xs[0].tx_rx[10].n_low_swing_rx  ( .i(\s_tx[0][3][10] ), 
        .o(\n[0][0][10] ) );
  low_swing_rx \ys[0].xs[0].tx_rx[10].w_low_swing_rx  ( .i(\e_tx[3][0][10] ), 
        .o(\w[0][0][10] ) );
  low_swing_tx \ys[0].xs[0].tx_rx[10].s_low_swing_tx  ( .i(out[10]), .c(
        \s_tx[0][0][10] ) );
  low_swing_tx \ys[0].xs[0].tx_rx[10].e_low_swing_tx  ( .i(\e[0][0][10] ), .c(
        \e_tx[0][0][10] ) );
  low_swing_rx \ys[0].xs[0].tx_rx[11].n_low_swing_rx  ( .i(\s_tx[0][3][11] ), 
        .o(\n[0][0][11] ) );
  low_swing_rx \ys[0].xs[0].tx_rx[11].w_low_swing_rx  ( .i(\e_tx[3][0][11] ), 
        .o(\w[0][0][11] ) );
  low_swing_tx \ys[0].xs[0].tx_rx[11].s_low_swing_tx  ( .i(out[11]), .c(
        \s_tx[0][0][11] ) );
  low_swing_tx \ys[0].xs[0].tx_rx[11].e_low_swing_tx  ( .i(\e[0][0][11] ), .c(
        \e_tx[0][0][11] ) );
  low_swing_rx \ys[0].xs[0].tx_rx[12].n_low_swing_rx  ( .i(\s_tx[0][3][12] ), 
        .o(\n[0][0][12] ) );
  low_swing_rx \ys[0].xs[0].tx_rx[12].w_low_swing_rx  ( .i(\e_tx[3][0][12] ), 
        .o(\w[0][0][12] ) );
  low_swing_tx \ys[0].xs[0].tx_rx[12].s_low_swing_tx  ( .i(out[12]), .c(
        \s_tx[0][0][12] ) );
  low_swing_tx \ys[0].xs[0].tx_rx[12].e_low_swing_tx  ( .i(\e[0][0][12] ), .c(
        \e_tx[0][0][12] ) );
  low_swing_rx \ys[0].xs[0].tx_rx[13].n_low_swing_rx  ( .i(\s_tx[0][3][13] ), 
        .o(\n[0][0][13] ) );
  low_swing_rx \ys[0].xs[0].tx_rx[13].w_low_swing_rx  ( .i(\e_tx[3][0][13] ), 
        .o(\w[0][0][13] ) );
  low_swing_tx \ys[0].xs[0].tx_rx[13].s_low_swing_tx  ( .i(out[13]), .c(
        \s_tx[0][0][13] ) );
  low_swing_tx \ys[0].xs[0].tx_rx[13].e_low_swing_tx  ( .i(\e[0][0][13] ), .c(
        \e_tx[0][0][13] ) );
  low_swing_rx \ys[0].xs[0].tx_rx[14].n_low_swing_rx  ( .i(\s_tx[0][3][14] ), 
        .o(\n[0][0][14] ) );
  low_swing_rx \ys[0].xs[0].tx_rx[14].w_low_swing_rx  ( .i(\e_tx[3][0][14] ), 
        .o(\w[0][0][14] ) );
  low_swing_tx \ys[0].xs[0].tx_rx[14].s_low_swing_tx  ( .i(out[14]), .c(
        \s_tx[0][0][14] ) );
  low_swing_tx \ys[0].xs[0].tx_rx[14].e_low_swing_tx  ( .i(\e[0][0][14] ), .c(
        \e_tx[0][0][14] ) );
  low_swing_rx \ys[0].xs[0].tx_rx[15].n_low_swing_rx  ( .i(\s_tx[0][3][15] ), 
        .o(\n[0][0][15] ) );
  low_swing_rx \ys[0].xs[0].tx_rx[15].w_low_swing_rx  ( .i(\e_tx[3][0][15] ), 
        .o(\w[0][0][15] ) );
  low_swing_tx \ys[0].xs[0].tx_rx[15].s_low_swing_tx  ( .i(out[15]), .c(
        \s_tx[0][0][15] ) );
  low_swing_tx \ys[0].xs[0].tx_rx[15].e_low_swing_tx  ( .i(\e[0][0][15] ), .c(
        \e_tx[0][0][15] ) );
  low_swing_rx \ys[0].xs[0].tx_rx[16].n_low_swing_rx  ( .i(\s_tx[0][3][16] ), 
        .o(\n[0][0][16] ) );
  low_swing_rx \ys[0].xs[0].tx_rx[16].w_low_swing_rx  ( .i(\e_tx[3][0][16] ), 
        .o(\w[0][0][16] ) );
  low_swing_tx \ys[0].xs[0].tx_rx[16].s_low_swing_tx  ( .i(out[16]), .c(
        \s_tx[0][0][16] ) );
  low_swing_tx \ys[0].xs[0].tx_rx[16].e_low_swing_tx  ( .i(\e[0][0][16] ), .c(
        \e_tx[0][0][16] ) );
  low_swing_rx \ys[0].xs[0].tx_rx[17].n_low_swing_rx  ( .i(\s_tx[0][3][17] ), 
        .o(\n[0][0][17] ) );
  low_swing_rx \ys[0].xs[0].tx_rx[17].w_low_swing_rx  ( .i(\e_tx[3][0][17] ), 
        .o(\w[0][0][17] ) );
  low_swing_tx \ys[0].xs[0].tx_rx[17].s_low_swing_tx  ( .i(out[17]), .c(
        \s_tx[0][0][17] ) );
  low_swing_tx \ys[0].xs[0].tx_rx[17].e_low_swing_tx  ( .i(\e[0][0][17] ), .c(
        \e_tx[0][0][17] ) );
  low_swing_rx \ys[0].xs[0].tx_rx[18].n_low_swing_rx  ( .i(\s_tx[0][3][18] ), 
        .o(\n[0][0][18] ) );
  low_swing_rx \ys[0].xs[0].tx_rx[18].w_low_swing_rx  ( .i(\e_tx[3][0][18] ), 
        .o(\w[0][0][18] ) );
  low_swing_tx \ys[0].xs[0].tx_rx[18].s_low_swing_tx  ( .i(out[18]), .c(
        \s_tx[0][0][18] ) );
  low_swing_tx \ys[0].xs[0].tx_rx[18].e_low_swing_tx  ( .i(\e[0][0][18] ), .c(
        \e_tx[0][0][18] ) );
  low_swing_rx \ys[0].xs[0].tx_rx[19].n_low_swing_rx  ( .i(\s_tx[0][3][19] ), 
        .o(\n[0][0][19] ) );
  low_swing_rx \ys[0].xs[0].tx_rx[19].w_low_swing_rx  ( .i(\e_tx[3][0][19] ), 
        .o(\w[0][0][19] ) );
  low_swing_tx \ys[0].xs[0].tx_rx[19].s_low_swing_tx  ( .i(out[19]), .c(
        \s_tx[0][0][19] ) );
  low_swing_tx \ys[0].xs[0].tx_rx[19].e_low_swing_tx  ( .i(\e[0][0][19] ), .c(
        \e_tx[0][0][19] ) );
  low_swing_rx \ys[0].xs[0].tx_rx[20].n_low_swing_rx  ( .i(\s_tx[0][3][20] ), 
        .o(\n[0][0][20] ) );
  low_swing_rx \ys[0].xs[0].tx_rx[20].w_low_swing_rx  ( .i(\e_tx[3][0][20] ), 
        .o(\w[0][0][20] ) );
  low_swing_tx \ys[0].xs[0].tx_rx[20].s_low_swing_tx  ( .i(out[20]), .c(
        \s_tx[0][0][20] ) );
  low_swing_tx \ys[0].xs[0].tx_rx[20].e_low_swing_tx  ( .i(\e[0][0][20] ), .c(
        \e_tx[0][0][20] ) );
  low_swing_rx \ys[0].xs[0].tx_rx[21].n_low_swing_rx  ( .i(\s_tx[0][3][21] ), 
        .o(\n[0][0][21] ) );
  low_swing_rx \ys[0].xs[0].tx_rx[21].w_low_swing_rx  ( .i(\e_tx[3][0][21] ), 
        .o(\w[0][0][21] ) );
  low_swing_tx \ys[0].xs[0].tx_rx[21].s_low_swing_tx  ( .i(out[21]), .c(
        \s_tx[0][0][21] ) );
  low_swing_tx \ys[0].xs[0].tx_rx[21].e_low_swing_tx  ( .i(\e[0][0][21] ), .c(
        \e_tx[0][0][21] ) );
  low_swing_rx \ys[0].xs[0].tx_rx[22].n_low_swing_rx  ( .i(\s_tx[0][3][22] ), 
        .o(\n[0][0][22] ) );
  low_swing_rx \ys[0].xs[0].tx_rx[22].w_low_swing_rx  ( .i(\e_tx[3][0][22] ), 
        .o(\w[0][0][22] ) );
  low_swing_tx \ys[0].xs[0].tx_rx[22].s_low_swing_tx  ( .i(out[22]), .c(
        \s_tx[0][0][22] ) );
  low_swing_tx \ys[0].xs[0].tx_rx[22].e_low_swing_tx  ( .i(\e[0][0][22] ), .c(
        \e_tx[0][0][22] ) );
  low_swing_rx \ys[0].xs[0].tx_rx[23].n_low_swing_rx  ( .i(\s_tx[0][3][23] ), 
        .o(\n[0][0][23] ) );
  low_swing_rx \ys[0].xs[0].tx_rx[23].w_low_swing_rx  ( .i(\e_tx[3][0][23] ), 
        .o(\w[0][0][23] ) );
  low_swing_tx \ys[0].xs[0].tx_rx[23].s_low_swing_tx  ( .i(out[23]), .c(
        \s_tx[0][0][23] ) );
  low_swing_tx \ys[0].xs[0].tx_rx[23].e_low_swing_tx  ( .i(\e[0][0][23] ), .c(
        \e_tx[0][0][23] ) );
  low_swing_rx \ys[0].xs[0].tx_rx[24].n_low_swing_rx  ( .i(\s_tx[0][3][24] ), 
        .o(\n[0][0][24] ) );
  low_swing_rx \ys[0].xs[0].tx_rx[24].w_low_swing_rx  ( .i(\e_tx[3][0][24] ), 
        .o(\w[0][0][24] ) );
  low_swing_tx \ys[0].xs[0].tx_rx[24].s_low_swing_tx  ( .i(out[24]), .c(
        \s_tx[0][0][24] ) );
  low_swing_tx \ys[0].xs[0].tx_rx[24].e_low_swing_tx  ( .i(\e[0][0][24] ), .c(
        \e_tx[0][0][24] ) );
  low_swing_rx \ys[0].xs[0].tx_rx[25].n_low_swing_rx  ( .i(\s_tx[0][3][25] ), 
        .o(\n[0][0][25] ) );
  low_swing_rx \ys[0].xs[0].tx_rx[25].w_low_swing_rx  ( .i(\e_tx[3][0][25] ), 
        .o(\w[0][0][25] ) );
  low_swing_tx \ys[0].xs[0].tx_rx[25].s_low_swing_tx  ( .i(out[25]), .c(
        \s_tx[0][0][25] ) );
  low_swing_tx \ys[0].xs[0].tx_rx[25].e_low_swing_tx  ( .i(\e[0][0][25] ), .c(
        \e_tx[0][0][25] ) );
  low_swing_rx \ys[0].xs[0].tx_rx[26].n_low_swing_rx  ( .i(\s_tx[0][3][26] ), 
        .o(\n[0][0][26] ) );
  low_swing_rx \ys[0].xs[0].tx_rx[26].w_low_swing_rx  ( .i(\e_tx[3][0][26] ), 
        .o(\w[0][0][26] ) );
  low_swing_tx \ys[0].xs[0].tx_rx[26].s_low_swing_tx  ( .i(out[26]), .c(
        \s_tx[0][0][26] ) );
  low_swing_tx \ys[0].xs[0].tx_rx[26].e_low_swing_tx  ( .i(\e[0][0][26] ), .c(
        \e_tx[0][0][26] ) );
  low_swing_rx \ys[0].xs[0].tx_rx[27].n_low_swing_rx  ( .i(\s_tx[0][3][27] ), 
        .o(\n[0][0][27] ) );
  low_swing_rx \ys[0].xs[0].tx_rx[27].w_low_swing_rx  ( .i(\e_tx[3][0][27] ), 
        .o(\w[0][0][27] ) );
  low_swing_tx \ys[0].xs[0].tx_rx[27].s_low_swing_tx  ( .i(out[27]), .c(
        \s_tx[0][0][27] ) );
  low_swing_tx \ys[0].xs[0].tx_rx[27].e_low_swing_tx  ( .i(\e[0][0][27] ), .c(
        \e_tx[0][0][27] ) );
  low_swing_rx \ys[0].xs[0].tx_rx[28].n_low_swing_rx  ( .i(\s_tx[0][3][28] ), 
        .o(\n[0][0][28] ) );
  low_swing_rx \ys[0].xs[0].tx_rx[28].w_low_swing_rx  ( .i(\e_tx[3][0][28] ), 
        .o(\w[0][0][28] ) );
  low_swing_tx \ys[0].xs[0].tx_rx[28].s_low_swing_tx  ( .i(out[28]), .c(
        \s_tx[0][0][28] ) );
  low_swing_tx \ys[0].xs[0].tx_rx[28].e_low_swing_tx  ( .i(\e[0][0][28] ), .c(
        \e_tx[0][0][28] ) );
  low_swing_rx \ys[0].xs[0].tx_rx[29].n_low_swing_rx  ( .i(\s_tx[0][3][29] ), 
        .o(\n[0][0][29] ) );
  low_swing_rx \ys[0].xs[0].tx_rx[29].w_low_swing_rx  ( .i(\e_tx[3][0][29] ), 
        .o(\w[0][0][29] ) );
  low_swing_tx \ys[0].xs[0].tx_rx[29].s_low_swing_tx  ( .i(out[29]), .c(
        \s_tx[0][0][29] ) );
  low_swing_tx \ys[0].xs[0].tx_rx[29].e_low_swing_tx  ( .i(\e[0][0][29] ), .c(
        \e_tx[0][0][29] ) );
  low_swing_rx \ys[0].xs[0].tx_rx[30].n_low_swing_rx  ( .i(\s_tx[0][3][30] ), 
        .o(\n[0][0][30] ) );
  low_swing_rx \ys[0].xs[0].tx_rx[30].w_low_swing_rx  ( .i(\e_tx[3][0][30] ), 
        .o(\w[0][0][30] ) );
  low_swing_tx \ys[0].xs[0].tx_rx[30].s_low_swing_tx  ( .i(out[30]), .c(
        \s_tx[0][0][30] ) );
  low_swing_tx \ys[0].xs[0].tx_rx[30].e_low_swing_tx  ( .i(\e[0][0][30] ), .c(
        \e_tx[0][0][30] ) );
  low_swing_rx \ys[0].xs[0].tx_rx[31].n_low_swing_rx  ( .i(\s_tx[0][3][31] ), 
        .o(\n[0][0][31] ) );
  low_swing_rx \ys[0].xs[0].tx_rx[31].w_low_swing_rx  ( .i(\e_tx[3][0][31] ), 
        .o(\w[0][0][31] ) );
  low_swing_tx \ys[0].xs[0].tx_rx[31].s_low_swing_tx  ( .i(out[31]), .c(
        \s_tx[0][0][31] ) );
  low_swing_tx \ys[0].xs[0].tx_rx[31].e_low_swing_tx  ( .i(\e[0][0][31] ), .c(
        \e_tx[0][0][31] ) );
  low_swing_rx \ys[0].xs[0].tx_rx[32].n_low_swing_rx  ( .i(\s_tx[0][3][32] ), 
        .o(\n[0][0][32] ) );
  low_swing_rx \ys[0].xs[0].tx_rx[32].w_low_swing_rx  ( .i(\e_tx[3][0][32] ), 
        .o(\w[0][0][32] ) );
  low_swing_tx \ys[0].xs[0].tx_rx[32].s_low_swing_tx  ( .i(\s[0][0][32] ), .c(
        \s_tx[0][0][32] ) );
  low_swing_tx \ys[0].xs[0].tx_rx[32].e_low_swing_tx  ( .i(\e[0][0][32] ), .c(
        \e_tx[0][0][32] ) );
  low_swing_rx \ys[0].xs[0].tx_rx[33].n_low_swing_rx  ( .i(\s_tx[0][3][33] ), 
        .o(\n[0][0][33] ) );
  low_swing_rx \ys[0].xs[0].tx_rx[33].w_low_swing_rx  ( .i(\e_tx[3][0][33] ), 
        .o(\w[0][0][33] ) );
  low_swing_tx \ys[0].xs[0].tx_rx[33].s_low_swing_tx  ( .i(\s[0][0][33] ), .c(
        \s_tx[0][0][33] ) );
  low_swing_tx \ys[0].xs[0].tx_rx[33].e_low_swing_tx  ( .i(\e[0][0][33] ), .c(
        \e_tx[0][0][33] ) );
  low_swing_rx \ys[0].xs[0].tx_rx[34].n_low_swing_rx  ( .i(\s_tx[0][3][34] ), 
        .o(\n[0][0][34] ) );
  low_swing_rx \ys[0].xs[0].tx_rx[34].w_low_swing_rx  ( .i(\e_tx[3][0][34] ), 
        .o(\w[0][0][34] ) );
  low_swing_tx \ys[0].xs[0].tx_rx[34].s_low_swing_tx  ( .i(\s[0][0][34] ), .c(
        \s_tx[0][0][34] ) );
  low_swing_tx \ys[0].xs[0].tx_rx[34].e_low_swing_tx  ( .i(\e[0][0][34] ), .c(
        \e_tx[0][0][34] ) );
  low_swing_rx \ys[0].xs[0].tx_rx[35].n_low_swing_rx  ( .i(\s_tx[0][3][35] ), 
        .o(\n[0][0][35] ) );
  low_swing_rx \ys[0].xs[0].tx_rx[35].w_low_swing_rx  ( .i(\e_tx[3][0][35] ), 
        .o(\w[0][0][35] ) );
  low_swing_tx \ys[0].xs[0].tx_rx[35].s_low_swing_tx  ( .i(\s[0][0][35] ), .c(
        \s_tx[0][0][35] ) );
  low_swing_tx \ys[0].xs[0].tx_rx[35].e_low_swing_tx  ( .i(\e[0][0][35] ), .c(
        \e_tx[0][0][35] ) );
  low_swing_rx \ys[0].xs[0].tx_rx[36].n_low_swing_rx  ( .i(\s_tx[0][3][36] ), 
        .o(\n[0][0][36] ) );
  low_swing_rx \ys[0].xs[0].tx_rx[36].w_low_swing_rx  ( .i(\e_tx[3][0][36] ), 
        .o(\w[0][0][36] ) );
  low_swing_tx \ys[0].xs[0].tx_rx[36].s_low_swing_tx  ( .i(\s[0][0][36] ), .c(
        \s_tx[0][0][36] ) );
  low_swing_tx \ys[0].xs[0].tx_rx[36].e_low_swing_tx  ( .i(\e[0][0][36] ), .c(
        \e_tx[0][0][36] ) );
  low_swing_rx \ys[0].xs[1].tx_rx[0].n_low_swing_rx  ( .i(\s_tx[1][3][0] ), 
        .o(\n[1][0][0] ) );
  low_swing_rx \ys[0].xs[1].tx_rx[0].w_low_swing_rx  ( .i(\e_tx[0][0][0] ), 
        .o(\w[1][0][0] ) );
  low_swing_tx \ys[0].xs[1].tx_rx[0].s_low_swing_tx  ( .i(\s[1][0][0] ), .c(
        \s_tx[1][0][0] ) );
  low_swing_tx \ys[0].xs[1].tx_rx[0].e_low_swing_tx  ( .i(\e[1][0][0] ), .c(
        \e_tx[1][0][0] ) );
  low_swing_rx \ys[0].xs[1].tx_rx[1].n_low_swing_rx  ( .i(\s_tx[1][3][1] ), 
        .o(\n[1][0][1] ) );
  low_swing_rx \ys[0].xs[1].tx_rx[1].w_low_swing_rx  ( .i(\e_tx[0][0][1] ), 
        .o(\w[1][0][1] ) );
  low_swing_tx \ys[0].xs[1].tx_rx[1].s_low_swing_tx  ( .i(\s[1][0][1] ), .c(
        \s_tx[1][0][1] ) );
  low_swing_tx \ys[0].xs[1].tx_rx[1].e_low_swing_tx  ( .i(\e[1][0][1] ), .c(
        \e_tx[1][0][1] ) );
  low_swing_rx \ys[0].xs[1].tx_rx[2].n_low_swing_rx  ( .i(\s_tx[1][3][2] ), 
        .o(\n[1][0][2] ) );
  low_swing_rx \ys[0].xs[1].tx_rx[2].w_low_swing_rx  ( .i(\e_tx[0][0][2] ), 
        .o(\w[1][0][2] ) );
  low_swing_tx \ys[0].xs[1].tx_rx[2].s_low_swing_tx  ( .i(\s[1][0][2] ), .c(
        \s_tx[1][0][2] ) );
  low_swing_tx \ys[0].xs[1].tx_rx[2].e_low_swing_tx  ( .i(\e[1][0][2] ), .c(
        \e_tx[1][0][2] ) );
  low_swing_rx \ys[0].xs[1].tx_rx[3].n_low_swing_rx  ( .i(\s_tx[1][3][3] ), 
        .o(\n[1][0][3] ) );
  low_swing_rx \ys[0].xs[1].tx_rx[3].w_low_swing_rx  ( .i(\e_tx[0][0][3] ), 
        .o(\w[1][0][3] ) );
  low_swing_tx \ys[0].xs[1].tx_rx[3].s_low_swing_tx  ( .i(\s[1][0][3] ), .c(
        \s_tx[1][0][3] ) );
  low_swing_tx \ys[0].xs[1].tx_rx[3].e_low_swing_tx  ( .i(\e[1][0][3] ), .c(
        \e_tx[1][0][3] ) );
  low_swing_rx \ys[0].xs[1].tx_rx[4].n_low_swing_rx  ( .i(\s_tx[1][3][4] ), 
        .o(\n[1][0][4] ) );
  low_swing_rx \ys[0].xs[1].tx_rx[4].w_low_swing_rx  ( .i(\e_tx[0][0][4] ), 
        .o(\w[1][0][4] ) );
  low_swing_tx \ys[0].xs[1].tx_rx[4].s_low_swing_tx  ( .i(\s[1][0][4] ), .c(
        \s_tx[1][0][4] ) );
  low_swing_tx \ys[0].xs[1].tx_rx[4].e_low_swing_tx  ( .i(\e[1][0][4] ), .c(
        \e_tx[1][0][4] ) );
  low_swing_rx \ys[0].xs[1].tx_rx[5].n_low_swing_rx  ( .i(\s_tx[1][3][5] ), 
        .o(\n[1][0][5] ) );
  low_swing_rx \ys[0].xs[1].tx_rx[5].w_low_swing_rx  ( .i(\e_tx[0][0][5] ), 
        .o(\w[1][0][5] ) );
  low_swing_tx \ys[0].xs[1].tx_rx[5].s_low_swing_tx  ( .i(\s[1][0][5] ), .c(
        \s_tx[1][0][5] ) );
  low_swing_tx \ys[0].xs[1].tx_rx[5].e_low_swing_tx  ( .i(\e[1][0][5] ), .c(
        \e_tx[1][0][5] ) );
  low_swing_rx \ys[0].xs[1].tx_rx[6].n_low_swing_rx  ( .i(\s_tx[1][3][6] ), 
        .o(\n[1][0][6] ) );
  low_swing_rx \ys[0].xs[1].tx_rx[6].w_low_swing_rx  ( .i(\e_tx[0][0][6] ), 
        .o(\w[1][0][6] ) );
  low_swing_tx \ys[0].xs[1].tx_rx[6].s_low_swing_tx  ( .i(\s[1][0][6] ), .c(
        \s_tx[1][0][6] ) );
  low_swing_tx \ys[0].xs[1].tx_rx[6].e_low_swing_tx  ( .i(\e[1][0][6] ), .c(
        \e_tx[1][0][6] ) );
  low_swing_rx \ys[0].xs[1].tx_rx[7].n_low_swing_rx  ( .i(\s_tx[1][3][7] ), 
        .o(\n[1][0][7] ) );
  low_swing_rx \ys[0].xs[1].tx_rx[7].w_low_swing_rx  ( .i(\e_tx[0][0][7] ), 
        .o(\w[1][0][7] ) );
  low_swing_tx \ys[0].xs[1].tx_rx[7].s_low_swing_tx  ( .i(\s[1][0][7] ), .c(
        \s_tx[1][0][7] ) );
  low_swing_tx \ys[0].xs[1].tx_rx[7].e_low_swing_tx  ( .i(\e[1][0][7] ), .c(
        \e_tx[1][0][7] ) );
  low_swing_rx \ys[0].xs[1].tx_rx[8].n_low_swing_rx  ( .i(\s_tx[1][3][8] ), 
        .o(\n[1][0][8] ) );
  low_swing_rx \ys[0].xs[1].tx_rx[8].w_low_swing_rx  ( .i(\e_tx[0][0][8] ), 
        .o(\w[1][0][8] ) );
  low_swing_tx \ys[0].xs[1].tx_rx[8].s_low_swing_tx  ( .i(\s[1][0][8] ), .c(
        \s_tx[1][0][8] ) );
  low_swing_tx \ys[0].xs[1].tx_rx[8].e_low_swing_tx  ( .i(\e[1][0][8] ), .c(
        \e_tx[1][0][8] ) );
  low_swing_rx \ys[0].xs[1].tx_rx[9].n_low_swing_rx  ( .i(\s_tx[1][3][9] ), 
        .o(\n[1][0][9] ) );
  low_swing_rx \ys[0].xs[1].tx_rx[9].w_low_swing_rx  ( .i(\e_tx[0][0][9] ), 
        .o(\w[1][0][9] ) );
  low_swing_tx \ys[0].xs[1].tx_rx[9].s_low_swing_tx  ( .i(\s[1][0][9] ), .c(
        \s_tx[1][0][9] ) );
  low_swing_tx \ys[0].xs[1].tx_rx[9].e_low_swing_tx  ( .i(\e[1][0][9] ), .c(
        \e_tx[1][0][9] ) );
  low_swing_rx \ys[0].xs[1].tx_rx[10].n_low_swing_rx  ( .i(\s_tx[1][3][10] ), 
        .o(\n[1][0][10] ) );
  low_swing_rx \ys[0].xs[1].tx_rx[10].w_low_swing_rx  ( .i(\e_tx[0][0][10] ), 
        .o(\w[1][0][10] ) );
  low_swing_tx \ys[0].xs[1].tx_rx[10].s_low_swing_tx  ( .i(\s[1][0][10] ), .c(
        \s_tx[1][0][10] ) );
  low_swing_tx \ys[0].xs[1].tx_rx[10].e_low_swing_tx  ( .i(\e[1][0][10] ), .c(
        \e_tx[1][0][10] ) );
  low_swing_rx \ys[0].xs[1].tx_rx[11].n_low_swing_rx  ( .i(\s_tx[1][3][11] ), 
        .o(\n[1][0][11] ) );
  low_swing_rx \ys[0].xs[1].tx_rx[11].w_low_swing_rx  ( .i(\e_tx[0][0][11] ), 
        .o(\w[1][0][11] ) );
  low_swing_tx \ys[0].xs[1].tx_rx[11].s_low_swing_tx  ( .i(\s[1][0][11] ), .c(
        \s_tx[1][0][11] ) );
  low_swing_tx \ys[0].xs[1].tx_rx[11].e_low_swing_tx  ( .i(\e[1][0][11] ), .c(
        \e_tx[1][0][11] ) );
  low_swing_rx \ys[0].xs[1].tx_rx[12].n_low_swing_rx  ( .i(\s_tx[1][3][12] ), 
        .o(\n[1][0][12] ) );
  low_swing_rx \ys[0].xs[1].tx_rx[12].w_low_swing_rx  ( .i(\e_tx[0][0][12] ), 
        .o(\w[1][0][12] ) );
  low_swing_tx \ys[0].xs[1].tx_rx[12].s_low_swing_tx  ( .i(\s[1][0][12] ), .c(
        \s_tx[1][0][12] ) );
  low_swing_tx \ys[0].xs[1].tx_rx[12].e_low_swing_tx  ( .i(\e[1][0][12] ), .c(
        \e_tx[1][0][12] ) );
  low_swing_rx \ys[0].xs[1].tx_rx[13].n_low_swing_rx  ( .i(\s_tx[1][3][13] ), 
        .o(\n[1][0][13] ) );
  low_swing_rx \ys[0].xs[1].tx_rx[13].w_low_swing_rx  ( .i(\e_tx[0][0][13] ), 
        .o(\w[1][0][13] ) );
  low_swing_tx \ys[0].xs[1].tx_rx[13].s_low_swing_tx  ( .i(\s[1][0][13] ), .c(
        \s_tx[1][0][13] ) );
  low_swing_tx \ys[0].xs[1].tx_rx[13].e_low_swing_tx  ( .i(\e[1][0][13] ), .c(
        \e_tx[1][0][13] ) );
  low_swing_rx \ys[0].xs[1].tx_rx[14].n_low_swing_rx  ( .i(\s_tx[1][3][14] ), 
        .o(\n[1][0][14] ) );
  low_swing_rx \ys[0].xs[1].tx_rx[14].w_low_swing_rx  ( .i(\e_tx[0][0][14] ), 
        .o(\w[1][0][14] ) );
  low_swing_tx \ys[0].xs[1].tx_rx[14].s_low_swing_tx  ( .i(\s[1][0][14] ), .c(
        \s_tx[1][0][14] ) );
  low_swing_tx \ys[0].xs[1].tx_rx[14].e_low_swing_tx  ( .i(\e[1][0][14] ), .c(
        \e_tx[1][0][14] ) );
  low_swing_rx \ys[0].xs[1].tx_rx[15].n_low_swing_rx  ( .i(\s_tx[1][3][15] ), 
        .o(\n[1][0][15] ) );
  low_swing_rx \ys[0].xs[1].tx_rx[15].w_low_swing_rx  ( .i(\e_tx[0][0][15] ), 
        .o(\w[1][0][15] ) );
  low_swing_tx \ys[0].xs[1].tx_rx[15].s_low_swing_tx  ( .i(\s[1][0][15] ), .c(
        \s_tx[1][0][15] ) );
  low_swing_tx \ys[0].xs[1].tx_rx[15].e_low_swing_tx  ( .i(\e[1][0][15] ), .c(
        \e_tx[1][0][15] ) );
  low_swing_rx \ys[0].xs[1].tx_rx[16].n_low_swing_rx  ( .i(\s_tx[1][3][16] ), 
        .o(\n[1][0][16] ) );
  low_swing_rx \ys[0].xs[1].tx_rx[16].w_low_swing_rx  ( .i(\e_tx[0][0][16] ), 
        .o(\w[1][0][16] ) );
  low_swing_tx \ys[0].xs[1].tx_rx[16].s_low_swing_tx  ( .i(\s[1][0][16] ), .c(
        \s_tx[1][0][16] ) );
  low_swing_tx \ys[0].xs[1].tx_rx[16].e_low_swing_tx  ( .i(\e[1][0][16] ), .c(
        \e_tx[1][0][16] ) );
  low_swing_rx \ys[0].xs[1].tx_rx[17].n_low_swing_rx  ( .i(\s_tx[1][3][17] ), 
        .o(\n[1][0][17] ) );
  low_swing_rx \ys[0].xs[1].tx_rx[17].w_low_swing_rx  ( .i(\e_tx[0][0][17] ), 
        .o(\w[1][0][17] ) );
  low_swing_tx \ys[0].xs[1].tx_rx[17].s_low_swing_tx  ( .i(\s[1][0][17] ), .c(
        \s_tx[1][0][17] ) );
  low_swing_tx \ys[0].xs[1].tx_rx[17].e_low_swing_tx  ( .i(\e[1][0][17] ), .c(
        \e_tx[1][0][17] ) );
  low_swing_rx \ys[0].xs[1].tx_rx[18].n_low_swing_rx  ( .i(\s_tx[1][3][18] ), 
        .o(\n[1][0][18] ) );
  low_swing_rx \ys[0].xs[1].tx_rx[18].w_low_swing_rx  ( .i(\e_tx[0][0][18] ), 
        .o(\w[1][0][18] ) );
  low_swing_tx \ys[0].xs[1].tx_rx[18].s_low_swing_tx  ( .i(\s[1][0][18] ), .c(
        \s_tx[1][0][18] ) );
  low_swing_tx \ys[0].xs[1].tx_rx[18].e_low_swing_tx  ( .i(\e[1][0][18] ), .c(
        \e_tx[1][0][18] ) );
  low_swing_rx \ys[0].xs[1].tx_rx[19].n_low_swing_rx  ( .i(\s_tx[1][3][19] ), 
        .o(\n[1][0][19] ) );
  low_swing_rx \ys[0].xs[1].tx_rx[19].w_low_swing_rx  ( .i(\e_tx[0][0][19] ), 
        .o(\w[1][0][19] ) );
  low_swing_tx \ys[0].xs[1].tx_rx[19].s_low_swing_tx  ( .i(\s[1][0][19] ), .c(
        \s_tx[1][0][19] ) );
  low_swing_tx \ys[0].xs[1].tx_rx[19].e_low_swing_tx  ( .i(\e[1][0][19] ), .c(
        \e_tx[1][0][19] ) );
  low_swing_rx \ys[0].xs[1].tx_rx[20].n_low_swing_rx  ( .i(\s_tx[1][3][20] ), 
        .o(\n[1][0][20] ) );
  low_swing_rx \ys[0].xs[1].tx_rx[20].w_low_swing_rx  ( .i(\e_tx[0][0][20] ), 
        .o(\w[1][0][20] ) );
  low_swing_tx \ys[0].xs[1].tx_rx[20].s_low_swing_tx  ( .i(\s[1][0][20] ), .c(
        \s_tx[1][0][20] ) );
  low_swing_tx \ys[0].xs[1].tx_rx[20].e_low_swing_tx  ( .i(\e[1][0][20] ), .c(
        \e_tx[1][0][20] ) );
  low_swing_rx \ys[0].xs[1].tx_rx[21].n_low_swing_rx  ( .i(\s_tx[1][3][21] ), 
        .o(\n[1][0][21] ) );
  low_swing_rx \ys[0].xs[1].tx_rx[21].w_low_swing_rx  ( .i(\e_tx[0][0][21] ), 
        .o(\w[1][0][21] ) );
  low_swing_tx \ys[0].xs[1].tx_rx[21].s_low_swing_tx  ( .i(\s[1][0][21] ), .c(
        \s_tx[1][0][21] ) );
  low_swing_tx \ys[0].xs[1].tx_rx[21].e_low_swing_tx  ( .i(\e[1][0][21] ), .c(
        \e_tx[1][0][21] ) );
  low_swing_rx \ys[0].xs[1].tx_rx[22].n_low_swing_rx  ( .i(\s_tx[1][3][22] ), 
        .o(\n[1][0][22] ) );
  low_swing_rx \ys[0].xs[1].tx_rx[22].w_low_swing_rx  ( .i(\e_tx[0][0][22] ), 
        .o(\w[1][0][22] ) );
  low_swing_tx \ys[0].xs[1].tx_rx[22].s_low_swing_tx  ( .i(\s[1][0][22] ), .c(
        \s_tx[1][0][22] ) );
  low_swing_tx \ys[0].xs[1].tx_rx[22].e_low_swing_tx  ( .i(\e[1][0][22] ), .c(
        \e_tx[1][0][22] ) );
  low_swing_rx \ys[0].xs[1].tx_rx[23].n_low_swing_rx  ( .i(\s_tx[1][3][23] ), 
        .o(\n[1][0][23] ) );
  low_swing_rx \ys[0].xs[1].tx_rx[23].w_low_swing_rx  ( .i(\e_tx[0][0][23] ), 
        .o(\w[1][0][23] ) );
  low_swing_tx \ys[0].xs[1].tx_rx[23].s_low_swing_tx  ( .i(\s[1][0][23] ), .c(
        \s_tx[1][0][23] ) );
  low_swing_tx \ys[0].xs[1].tx_rx[23].e_low_swing_tx  ( .i(\e[1][0][23] ), .c(
        \e_tx[1][0][23] ) );
  low_swing_rx \ys[0].xs[1].tx_rx[24].n_low_swing_rx  ( .i(\s_tx[1][3][24] ), 
        .o(\n[1][0][24] ) );
  low_swing_rx \ys[0].xs[1].tx_rx[24].w_low_swing_rx  ( .i(\e_tx[0][0][24] ), 
        .o(\w[1][0][24] ) );
  low_swing_tx \ys[0].xs[1].tx_rx[24].s_low_swing_tx  ( .i(\s[1][0][24] ), .c(
        \s_tx[1][0][24] ) );
  low_swing_tx \ys[0].xs[1].tx_rx[24].e_low_swing_tx  ( .i(\e[1][0][24] ), .c(
        \e_tx[1][0][24] ) );
  low_swing_rx \ys[0].xs[1].tx_rx[25].n_low_swing_rx  ( .i(\s_tx[1][3][25] ), 
        .o(\n[1][0][25] ) );
  low_swing_rx \ys[0].xs[1].tx_rx[25].w_low_swing_rx  ( .i(\e_tx[0][0][25] ), 
        .o(\w[1][0][25] ) );
  low_swing_tx \ys[0].xs[1].tx_rx[25].s_low_swing_tx  ( .i(\s[1][0][25] ), .c(
        \s_tx[1][0][25] ) );
  low_swing_tx \ys[0].xs[1].tx_rx[25].e_low_swing_tx  ( .i(\e[1][0][25] ), .c(
        \e_tx[1][0][25] ) );
  low_swing_rx \ys[0].xs[1].tx_rx[26].n_low_swing_rx  ( .i(\s_tx[1][3][26] ), 
        .o(\n[1][0][26] ) );
  low_swing_rx \ys[0].xs[1].tx_rx[26].w_low_swing_rx  ( .i(\e_tx[0][0][26] ), 
        .o(\w[1][0][26] ) );
  low_swing_tx \ys[0].xs[1].tx_rx[26].s_low_swing_tx  ( .i(\s[1][0][26] ), .c(
        \s_tx[1][0][26] ) );
  low_swing_tx \ys[0].xs[1].tx_rx[26].e_low_swing_tx  ( .i(\e[1][0][26] ), .c(
        \e_tx[1][0][26] ) );
  low_swing_rx \ys[0].xs[1].tx_rx[27].n_low_swing_rx  ( .i(\s_tx[1][3][27] ), 
        .o(\n[1][0][27] ) );
  low_swing_rx \ys[0].xs[1].tx_rx[27].w_low_swing_rx  ( .i(\e_tx[0][0][27] ), 
        .o(\w[1][0][27] ) );
  low_swing_tx \ys[0].xs[1].tx_rx[27].s_low_swing_tx  ( .i(\s[1][0][27] ), .c(
        \s_tx[1][0][27] ) );
  low_swing_tx \ys[0].xs[1].tx_rx[27].e_low_swing_tx  ( .i(\e[1][0][27] ), .c(
        \e_tx[1][0][27] ) );
  low_swing_rx \ys[0].xs[1].tx_rx[28].n_low_swing_rx  ( .i(\s_tx[1][3][28] ), 
        .o(\n[1][0][28] ) );
  low_swing_rx \ys[0].xs[1].tx_rx[28].w_low_swing_rx  ( .i(\e_tx[0][0][28] ), 
        .o(\w[1][0][28] ) );
  low_swing_tx \ys[0].xs[1].tx_rx[28].s_low_swing_tx  ( .i(\s[1][0][28] ), .c(
        \s_tx[1][0][28] ) );
  low_swing_tx \ys[0].xs[1].tx_rx[28].e_low_swing_tx  ( .i(\e[1][0][28] ), .c(
        \e_tx[1][0][28] ) );
  low_swing_rx \ys[0].xs[1].tx_rx[29].n_low_swing_rx  ( .i(\s_tx[1][3][29] ), 
        .o(\n[1][0][29] ) );
  low_swing_rx \ys[0].xs[1].tx_rx[29].w_low_swing_rx  ( .i(\e_tx[0][0][29] ), 
        .o(\w[1][0][29] ) );
  low_swing_tx \ys[0].xs[1].tx_rx[29].s_low_swing_tx  ( .i(\s[1][0][29] ), .c(
        \s_tx[1][0][29] ) );
  low_swing_tx \ys[0].xs[1].tx_rx[29].e_low_swing_tx  ( .i(\e[1][0][29] ), .c(
        \e_tx[1][0][29] ) );
  low_swing_rx \ys[0].xs[1].tx_rx[30].n_low_swing_rx  ( .i(\s_tx[1][3][30] ), 
        .o(\n[1][0][30] ) );
  low_swing_rx \ys[0].xs[1].tx_rx[30].w_low_swing_rx  ( .i(\e_tx[0][0][30] ), 
        .o(\w[1][0][30] ) );
  low_swing_tx \ys[0].xs[1].tx_rx[30].s_low_swing_tx  ( .i(\s[1][0][30] ), .c(
        \s_tx[1][0][30] ) );
  low_swing_tx \ys[0].xs[1].tx_rx[30].e_low_swing_tx  ( .i(\e[1][0][30] ), .c(
        \e_tx[1][0][30] ) );
  low_swing_rx \ys[0].xs[1].tx_rx[31].n_low_swing_rx  ( .i(\s_tx[1][3][31] ), 
        .o(\n[1][0][31] ) );
  low_swing_rx \ys[0].xs[1].tx_rx[31].w_low_swing_rx  ( .i(\e_tx[0][0][31] ), 
        .o(\w[1][0][31] ) );
  low_swing_tx \ys[0].xs[1].tx_rx[31].s_low_swing_tx  ( .i(\s[1][0][31] ), .c(
        \s_tx[1][0][31] ) );
  low_swing_tx \ys[0].xs[1].tx_rx[31].e_low_swing_tx  ( .i(\e[1][0][31] ), .c(
        \e_tx[1][0][31] ) );
  low_swing_rx \ys[0].xs[1].tx_rx[32].n_low_swing_rx  ( .i(\s_tx[1][3][32] ), 
        .o(\n[1][0][32] ) );
  low_swing_rx \ys[0].xs[1].tx_rx[32].w_low_swing_rx  ( .i(\e_tx[0][0][32] ), 
        .o(\w[1][0][32] ) );
  low_swing_tx \ys[0].xs[1].tx_rx[32].s_low_swing_tx  ( .i(\s[1][0][32] ), .c(
        \s_tx[1][0][32] ) );
  low_swing_tx \ys[0].xs[1].tx_rx[32].e_low_swing_tx  ( .i(\e[1][0][32] ), .c(
        \e_tx[1][0][32] ) );
  low_swing_rx \ys[0].xs[1].tx_rx[33].n_low_swing_rx  ( .i(\s_tx[1][3][33] ), 
        .o(\n[1][0][33] ) );
  low_swing_rx \ys[0].xs[1].tx_rx[33].w_low_swing_rx  ( .i(\e_tx[0][0][33] ), 
        .o(\w[1][0][33] ) );
  low_swing_tx \ys[0].xs[1].tx_rx[33].s_low_swing_tx  ( .i(\s[1][0][33] ), .c(
        \s_tx[1][0][33] ) );
  low_swing_tx \ys[0].xs[1].tx_rx[33].e_low_swing_tx  ( .i(\e[1][0][33] ), .c(
        \e_tx[1][0][33] ) );
  low_swing_rx \ys[0].xs[1].tx_rx[34].n_low_swing_rx  ( .i(\s_tx[1][3][34] ), 
        .o(\n[1][0][34] ) );
  low_swing_rx \ys[0].xs[1].tx_rx[34].w_low_swing_rx  ( .i(\e_tx[0][0][34] ), 
        .o(\w[1][0][34] ) );
  low_swing_tx \ys[0].xs[1].tx_rx[34].s_low_swing_tx  ( .i(\s[1][0][34] ), .c(
        \s_tx[1][0][34] ) );
  low_swing_tx \ys[0].xs[1].tx_rx[34].e_low_swing_tx  ( .i(\e[1][0][34] ), .c(
        \e_tx[1][0][34] ) );
  low_swing_rx \ys[0].xs[1].tx_rx[35].n_low_swing_rx  ( .i(\s_tx[1][3][35] ), 
        .o(\n[1][0][35] ) );
  low_swing_rx \ys[0].xs[1].tx_rx[35].w_low_swing_rx  ( .i(\e_tx[0][0][35] ), 
        .o(\w[1][0][35] ) );
  low_swing_tx \ys[0].xs[1].tx_rx[35].s_low_swing_tx  ( .i(\s[1][0][35] ), .c(
        \s_tx[1][0][35] ) );
  low_swing_tx \ys[0].xs[1].tx_rx[35].e_low_swing_tx  ( .i(\e[1][0][35] ), .c(
        \e_tx[1][0][35] ) );
  low_swing_rx \ys[0].xs[1].tx_rx[36].n_low_swing_rx  ( .i(\s_tx[1][3][36] ), 
        .o(\n[1][0][36] ) );
  low_swing_rx \ys[0].xs[1].tx_rx[36].w_low_swing_rx  ( .i(\e_tx[0][0][36] ), 
        .o(\w[1][0][36] ) );
  low_swing_tx \ys[0].xs[1].tx_rx[36].s_low_swing_tx  ( .i(\s[1][0][36] ), .c(
        \s_tx[1][0][36] ) );
  low_swing_tx \ys[0].xs[1].tx_rx[36].e_low_swing_tx  ( .i(\e[1][0][36] ), .c(
        \e_tx[1][0][36] ) );
  low_swing_rx \ys[0].xs[2].tx_rx[0].n_low_swing_rx  ( .i(\s_tx[2][3][0] ), 
        .o(\n[2][0][0] ) );
  low_swing_rx \ys[0].xs[2].tx_rx[0].w_low_swing_rx  ( .i(\e_tx[1][0][0] ), 
        .o(\w[2][0][0] ) );
  low_swing_tx \ys[0].xs[2].tx_rx[0].s_low_swing_tx  ( .i(\s[2][0][0] ), .c(
        \s_tx[2][0][0] ) );
  low_swing_tx \ys[0].xs[2].tx_rx[0].e_low_swing_tx  ( .i(\e[2][0][0] ), .c(
        \e_tx[2][0][0] ) );
  low_swing_rx \ys[0].xs[2].tx_rx[1].n_low_swing_rx  ( .i(\s_tx[2][3][1] ), 
        .o(\n[2][0][1] ) );
  low_swing_rx \ys[0].xs[2].tx_rx[1].w_low_swing_rx  ( .i(\e_tx[1][0][1] ), 
        .o(\w[2][0][1] ) );
  low_swing_tx \ys[0].xs[2].tx_rx[1].s_low_swing_tx  ( .i(\s[2][0][1] ), .c(
        \s_tx[2][0][1] ) );
  low_swing_tx \ys[0].xs[2].tx_rx[1].e_low_swing_tx  ( .i(\e[2][0][1] ), .c(
        \e_tx[2][0][1] ) );
  low_swing_rx \ys[0].xs[2].tx_rx[2].n_low_swing_rx  ( .i(\s_tx[2][3][2] ), 
        .o(\n[2][0][2] ) );
  low_swing_rx \ys[0].xs[2].tx_rx[2].w_low_swing_rx  ( .i(\e_tx[1][0][2] ), 
        .o(\w[2][0][2] ) );
  low_swing_tx \ys[0].xs[2].tx_rx[2].s_low_swing_tx  ( .i(\s[2][0][2] ), .c(
        \s_tx[2][0][2] ) );
  low_swing_tx \ys[0].xs[2].tx_rx[2].e_low_swing_tx  ( .i(\e[2][0][2] ), .c(
        \e_tx[2][0][2] ) );
  low_swing_rx \ys[0].xs[2].tx_rx[3].n_low_swing_rx  ( .i(\s_tx[2][3][3] ), 
        .o(\n[2][0][3] ) );
  low_swing_rx \ys[0].xs[2].tx_rx[3].w_low_swing_rx  ( .i(\e_tx[1][0][3] ), 
        .o(\w[2][0][3] ) );
  low_swing_tx \ys[0].xs[2].tx_rx[3].s_low_swing_tx  ( .i(\s[2][0][3] ), .c(
        \s_tx[2][0][3] ) );
  low_swing_tx \ys[0].xs[2].tx_rx[3].e_low_swing_tx  ( .i(\e[2][0][3] ), .c(
        \e_tx[2][0][3] ) );
  low_swing_rx \ys[0].xs[2].tx_rx[4].n_low_swing_rx  ( .i(\s_tx[2][3][4] ), 
        .o(\n[2][0][4] ) );
  low_swing_rx \ys[0].xs[2].tx_rx[4].w_low_swing_rx  ( .i(\e_tx[1][0][4] ), 
        .o(\w[2][0][4] ) );
  low_swing_tx \ys[0].xs[2].tx_rx[4].s_low_swing_tx  ( .i(\s[2][0][4] ), .c(
        \s_tx[2][0][4] ) );
  low_swing_tx \ys[0].xs[2].tx_rx[4].e_low_swing_tx  ( .i(\e[2][0][4] ), .c(
        \e_tx[2][0][4] ) );
  low_swing_rx \ys[0].xs[2].tx_rx[5].n_low_swing_rx  ( .i(\s_tx[2][3][5] ), 
        .o(\n[2][0][5] ) );
  low_swing_rx \ys[0].xs[2].tx_rx[5].w_low_swing_rx  ( .i(\e_tx[1][0][5] ), 
        .o(\w[2][0][5] ) );
  low_swing_tx \ys[0].xs[2].tx_rx[5].s_low_swing_tx  ( .i(\s[2][0][5] ), .c(
        \s_tx[2][0][5] ) );
  low_swing_tx \ys[0].xs[2].tx_rx[5].e_low_swing_tx  ( .i(\e[2][0][5] ), .c(
        \e_tx[2][0][5] ) );
  low_swing_rx \ys[0].xs[2].tx_rx[6].n_low_swing_rx  ( .i(\s_tx[2][3][6] ), 
        .o(\n[2][0][6] ) );
  low_swing_rx \ys[0].xs[2].tx_rx[6].w_low_swing_rx  ( .i(\e_tx[1][0][6] ), 
        .o(\w[2][0][6] ) );
  low_swing_tx \ys[0].xs[2].tx_rx[6].s_low_swing_tx  ( .i(\s[2][0][6] ), .c(
        \s_tx[2][0][6] ) );
  low_swing_tx \ys[0].xs[2].tx_rx[6].e_low_swing_tx  ( .i(\e[2][0][6] ), .c(
        \e_tx[2][0][6] ) );
  low_swing_rx \ys[0].xs[2].tx_rx[7].n_low_swing_rx  ( .i(\s_tx[2][3][7] ), 
        .o(\n[2][0][7] ) );
  low_swing_rx \ys[0].xs[2].tx_rx[7].w_low_swing_rx  ( .i(\e_tx[1][0][7] ), 
        .o(\w[2][0][7] ) );
  low_swing_tx \ys[0].xs[2].tx_rx[7].s_low_swing_tx  ( .i(\s[2][0][7] ), .c(
        \s_tx[2][0][7] ) );
  low_swing_tx \ys[0].xs[2].tx_rx[7].e_low_swing_tx  ( .i(\e[2][0][7] ), .c(
        \e_tx[2][0][7] ) );
  low_swing_rx \ys[0].xs[2].tx_rx[8].n_low_swing_rx  ( .i(\s_tx[2][3][8] ), 
        .o(\n[2][0][8] ) );
  low_swing_rx \ys[0].xs[2].tx_rx[8].w_low_swing_rx  ( .i(\e_tx[1][0][8] ), 
        .o(\w[2][0][8] ) );
  low_swing_tx \ys[0].xs[2].tx_rx[8].s_low_swing_tx  ( .i(\s[2][0][8] ), .c(
        \s_tx[2][0][8] ) );
  low_swing_tx \ys[0].xs[2].tx_rx[8].e_low_swing_tx  ( .i(\e[2][0][8] ), .c(
        \e_tx[2][0][8] ) );
  low_swing_rx \ys[0].xs[2].tx_rx[9].n_low_swing_rx  ( .i(\s_tx[2][3][9] ), 
        .o(\n[2][0][9] ) );
  low_swing_rx \ys[0].xs[2].tx_rx[9].w_low_swing_rx  ( .i(\e_tx[1][0][9] ), 
        .o(\w[2][0][9] ) );
  low_swing_tx \ys[0].xs[2].tx_rx[9].s_low_swing_tx  ( .i(\s[2][0][9] ), .c(
        \s_tx[2][0][9] ) );
  low_swing_tx \ys[0].xs[2].tx_rx[9].e_low_swing_tx  ( .i(\e[2][0][9] ), .c(
        \e_tx[2][0][9] ) );
  low_swing_rx \ys[0].xs[2].tx_rx[10].n_low_swing_rx  ( .i(\s_tx[2][3][10] ), 
        .o(\n[2][0][10] ) );
  low_swing_rx \ys[0].xs[2].tx_rx[10].w_low_swing_rx  ( .i(\e_tx[1][0][10] ), 
        .o(\w[2][0][10] ) );
  low_swing_tx \ys[0].xs[2].tx_rx[10].s_low_swing_tx  ( .i(\s[2][0][10] ), .c(
        \s_tx[2][0][10] ) );
  low_swing_tx \ys[0].xs[2].tx_rx[10].e_low_swing_tx  ( .i(\e[2][0][10] ), .c(
        \e_tx[2][0][10] ) );
  low_swing_rx \ys[0].xs[2].tx_rx[11].n_low_swing_rx  ( .i(\s_tx[2][3][11] ), 
        .o(\n[2][0][11] ) );
  low_swing_rx \ys[0].xs[2].tx_rx[11].w_low_swing_rx  ( .i(\e_tx[1][0][11] ), 
        .o(\w[2][0][11] ) );
  low_swing_tx \ys[0].xs[2].tx_rx[11].s_low_swing_tx  ( .i(\s[2][0][11] ), .c(
        \s_tx[2][0][11] ) );
  low_swing_tx \ys[0].xs[2].tx_rx[11].e_low_swing_tx  ( .i(\e[2][0][11] ), .c(
        \e_tx[2][0][11] ) );
  low_swing_rx \ys[0].xs[2].tx_rx[12].n_low_swing_rx  ( .i(\s_tx[2][3][12] ), 
        .o(\n[2][0][12] ) );
  low_swing_rx \ys[0].xs[2].tx_rx[12].w_low_swing_rx  ( .i(\e_tx[1][0][12] ), 
        .o(\w[2][0][12] ) );
  low_swing_tx \ys[0].xs[2].tx_rx[12].s_low_swing_tx  ( .i(\s[2][0][12] ), .c(
        \s_tx[2][0][12] ) );
  low_swing_tx \ys[0].xs[2].tx_rx[12].e_low_swing_tx  ( .i(\e[2][0][12] ), .c(
        \e_tx[2][0][12] ) );
  low_swing_rx \ys[0].xs[2].tx_rx[13].n_low_swing_rx  ( .i(\s_tx[2][3][13] ), 
        .o(\n[2][0][13] ) );
  low_swing_rx \ys[0].xs[2].tx_rx[13].w_low_swing_rx  ( .i(\e_tx[1][0][13] ), 
        .o(\w[2][0][13] ) );
  low_swing_tx \ys[0].xs[2].tx_rx[13].s_low_swing_tx  ( .i(\s[2][0][13] ), .c(
        \s_tx[2][0][13] ) );
  low_swing_tx \ys[0].xs[2].tx_rx[13].e_low_swing_tx  ( .i(\e[2][0][13] ), .c(
        \e_tx[2][0][13] ) );
  low_swing_rx \ys[0].xs[2].tx_rx[14].n_low_swing_rx  ( .i(\s_tx[2][3][14] ), 
        .o(\n[2][0][14] ) );
  low_swing_rx \ys[0].xs[2].tx_rx[14].w_low_swing_rx  ( .i(\e_tx[1][0][14] ), 
        .o(\w[2][0][14] ) );
  low_swing_tx \ys[0].xs[2].tx_rx[14].s_low_swing_tx  ( .i(\s[2][0][14] ), .c(
        \s_tx[2][0][14] ) );
  low_swing_tx \ys[0].xs[2].tx_rx[14].e_low_swing_tx  ( .i(\e[2][0][14] ), .c(
        \e_tx[2][0][14] ) );
  low_swing_rx \ys[0].xs[2].tx_rx[15].n_low_swing_rx  ( .i(\s_tx[2][3][15] ), 
        .o(\n[2][0][15] ) );
  low_swing_rx \ys[0].xs[2].tx_rx[15].w_low_swing_rx  ( .i(\e_tx[1][0][15] ), 
        .o(\w[2][0][15] ) );
  low_swing_tx \ys[0].xs[2].tx_rx[15].s_low_swing_tx  ( .i(\s[2][0][15] ), .c(
        \s_tx[2][0][15] ) );
  low_swing_tx \ys[0].xs[2].tx_rx[15].e_low_swing_tx  ( .i(\e[2][0][15] ), .c(
        \e_tx[2][0][15] ) );
  low_swing_rx \ys[0].xs[2].tx_rx[16].n_low_swing_rx  ( .i(\s_tx[2][3][16] ), 
        .o(\n[2][0][16] ) );
  low_swing_rx \ys[0].xs[2].tx_rx[16].w_low_swing_rx  ( .i(\e_tx[1][0][16] ), 
        .o(\w[2][0][16] ) );
  low_swing_tx \ys[0].xs[2].tx_rx[16].s_low_swing_tx  ( .i(\s[2][0][16] ), .c(
        \s_tx[2][0][16] ) );
  low_swing_tx \ys[0].xs[2].tx_rx[16].e_low_swing_tx  ( .i(\e[2][0][16] ), .c(
        \e_tx[2][0][16] ) );
  low_swing_rx \ys[0].xs[2].tx_rx[17].n_low_swing_rx  ( .i(\s_tx[2][3][17] ), 
        .o(\n[2][0][17] ) );
  low_swing_rx \ys[0].xs[2].tx_rx[17].w_low_swing_rx  ( .i(\e_tx[1][0][17] ), 
        .o(\w[2][0][17] ) );
  low_swing_tx \ys[0].xs[2].tx_rx[17].s_low_swing_tx  ( .i(\s[2][0][17] ), .c(
        \s_tx[2][0][17] ) );
  low_swing_tx \ys[0].xs[2].tx_rx[17].e_low_swing_tx  ( .i(\e[2][0][17] ), .c(
        \e_tx[2][0][17] ) );
  low_swing_rx \ys[0].xs[2].tx_rx[18].n_low_swing_rx  ( .i(\s_tx[2][3][18] ), 
        .o(\n[2][0][18] ) );
  low_swing_rx \ys[0].xs[2].tx_rx[18].w_low_swing_rx  ( .i(\e_tx[1][0][18] ), 
        .o(\w[2][0][18] ) );
  low_swing_tx \ys[0].xs[2].tx_rx[18].s_low_swing_tx  ( .i(\s[2][0][18] ), .c(
        \s_tx[2][0][18] ) );
  low_swing_tx \ys[0].xs[2].tx_rx[18].e_low_swing_tx  ( .i(\e[2][0][18] ), .c(
        \e_tx[2][0][18] ) );
  low_swing_rx \ys[0].xs[2].tx_rx[19].n_low_swing_rx  ( .i(\s_tx[2][3][19] ), 
        .o(\n[2][0][19] ) );
  low_swing_rx \ys[0].xs[2].tx_rx[19].w_low_swing_rx  ( .i(\e_tx[1][0][19] ), 
        .o(\w[2][0][19] ) );
  low_swing_tx \ys[0].xs[2].tx_rx[19].s_low_swing_tx  ( .i(\s[2][0][19] ), .c(
        \s_tx[2][0][19] ) );
  low_swing_tx \ys[0].xs[2].tx_rx[19].e_low_swing_tx  ( .i(\e[2][0][19] ), .c(
        \e_tx[2][0][19] ) );
  low_swing_rx \ys[0].xs[2].tx_rx[20].n_low_swing_rx  ( .i(\s_tx[2][3][20] ), 
        .o(\n[2][0][20] ) );
  low_swing_rx \ys[0].xs[2].tx_rx[20].w_low_swing_rx  ( .i(\e_tx[1][0][20] ), 
        .o(\w[2][0][20] ) );
  low_swing_tx \ys[0].xs[2].tx_rx[20].s_low_swing_tx  ( .i(\s[2][0][20] ), .c(
        \s_tx[2][0][20] ) );
  low_swing_tx \ys[0].xs[2].tx_rx[20].e_low_swing_tx  ( .i(\e[2][0][20] ), .c(
        \e_tx[2][0][20] ) );
  low_swing_rx \ys[0].xs[2].tx_rx[21].n_low_swing_rx  ( .i(\s_tx[2][3][21] ), 
        .o(\n[2][0][21] ) );
  low_swing_rx \ys[0].xs[2].tx_rx[21].w_low_swing_rx  ( .i(\e_tx[1][0][21] ), 
        .o(\w[2][0][21] ) );
  low_swing_tx \ys[0].xs[2].tx_rx[21].s_low_swing_tx  ( .i(\s[2][0][21] ), .c(
        \s_tx[2][0][21] ) );
  low_swing_tx \ys[0].xs[2].tx_rx[21].e_low_swing_tx  ( .i(\e[2][0][21] ), .c(
        \e_tx[2][0][21] ) );
  low_swing_rx \ys[0].xs[2].tx_rx[22].n_low_swing_rx  ( .i(\s_tx[2][3][22] ), 
        .o(\n[2][0][22] ) );
  low_swing_rx \ys[0].xs[2].tx_rx[22].w_low_swing_rx  ( .i(\e_tx[1][0][22] ), 
        .o(\w[2][0][22] ) );
  low_swing_tx \ys[0].xs[2].tx_rx[22].s_low_swing_tx  ( .i(\s[2][0][22] ), .c(
        \s_tx[2][0][22] ) );
  low_swing_tx \ys[0].xs[2].tx_rx[22].e_low_swing_tx  ( .i(\e[2][0][22] ), .c(
        \e_tx[2][0][22] ) );
  low_swing_rx \ys[0].xs[2].tx_rx[23].n_low_swing_rx  ( .i(\s_tx[2][3][23] ), 
        .o(\n[2][0][23] ) );
  low_swing_rx \ys[0].xs[2].tx_rx[23].w_low_swing_rx  ( .i(\e_tx[1][0][23] ), 
        .o(\w[2][0][23] ) );
  low_swing_tx \ys[0].xs[2].tx_rx[23].s_low_swing_tx  ( .i(\s[2][0][23] ), .c(
        \s_tx[2][0][23] ) );
  low_swing_tx \ys[0].xs[2].tx_rx[23].e_low_swing_tx  ( .i(\e[2][0][23] ), .c(
        \e_tx[2][0][23] ) );
  low_swing_rx \ys[0].xs[2].tx_rx[24].n_low_swing_rx  ( .i(\s_tx[2][3][24] ), 
        .o(\n[2][0][24] ) );
  low_swing_rx \ys[0].xs[2].tx_rx[24].w_low_swing_rx  ( .i(\e_tx[1][0][24] ), 
        .o(\w[2][0][24] ) );
  low_swing_tx \ys[0].xs[2].tx_rx[24].s_low_swing_tx  ( .i(\s[2][0][24] ), .c(
        \s_tx[2][0][24] ) );
  low_swing_tx \ys[0].xs[2].tx_rx[24].e_low_swing_tx  ( .i(\e[2][0][24] ), .c(
        \e_tx[2][0][24] ) );
  low_swing_rx \ys[0].xs[2].tx_rx[25].n_low_swing_rx  ( .i(\s_tx[2][3][25] ), 
        .o(\n[2][0][25] ) );
  low_swing_rx \ys[0].xs[2].tx_rx[25].w_low_swing_rx  ( .i(\e_tx[1][0][25] ), 
        .o(\w[2][0][25] ) );
  low_swing_tx \ys[0].xs[2].tx_rx[25].s_low_swing_tx  ( .i(\s[2][0][25] ), .c(
        \s_tx[2][0][25] ) );
  low_swing_tx \ys[0].xs[2].tx_rx[25].e_low_swing_tx  ( .i(\e[2][0][25] ), .c(
        \e_tx[2][0][25] ) );
  low_swing_rx \ys[0].xs[2].tx_rx[26].n_low_swing_rx  ( .i(\s_tx[2][3][26] ), 
        .o(\n[2][0][26] ) );
  low_swing_rx \ys[0].xs[2].tx_rx[26].w_low_swing_rx  ( .i(\e_tx[1][0][26] ), 
        .o(\w[2][0][26] ) );
  low_swing_tx \ys[0].xs[2].tx_rx[26].s_low_swing_tx  ( .i(\s[2][0][26] ), .c(
        \s_tx[2][0][26] ) );
  low_swing_tx \ys[0].xs[2].tx_rx[26].e_low_swing_tx  ( .i(\e[2][0][26] ), .c(
        \e_tx[2][0][26] ) );
  low_swing_rx \ys[0].xs[2].tx_rx[27].n_low_swing_rx  ( .i(\s_tx[2][3][27] ), 
        .o(\n[2][0][27] ) );
  low_swing_rx \ys[0].xs[2].tx_rx[27].w_low_swing_rx  ( .i(\e_tx[1][0][27] ), 
        .o(\w[2][0][27] ) );
  low_swing_tx \ys[0].xs[2].tx_rx[27].s_low_swing_tx  ( .i(\s[2][0][27] ), .c(
        \s_tx[2][0][27] ) );
  low_swing_tx \ys[0].xs[2].tx_rx[27].e_low_swing_tx  ( .i(\e[2][0][27] ), .c(
        \e_tx[2][0][27] ) );
  low_swing_rx \ys[0].xs[2].tx_rx[28].n_low_swing_rx  ( .i(\s_tx[2][3][28] ), 
        .o(\n[2][0][28] ) );
  low_swing_rx \ys[0].xs[2].tx_rx[28].w_low_swing_rx  ( .i(\e_tx[1][0][28] ), 
        .o(\w[2][0][28] ) );
  low_swing_tx \ys[0].xs[2].tx_rx[28].s_low_swing_tx  ( .i(\s[2][0][28] ), .c(
        \s_tx[2][0][28] ) );
  low_swing_tx \ys[0].xs[2].tx_rx[28].e_low_swing_tx  ( .i(\e[2][0][28] ), .c(
        \e_tx[2][0][28] ) );
  low_swing_rx \ys[0].xs[2].tx_rx[29].n_low_swing_rx  ( .i(\s_tx[2][3][29] ), 
        .o(\n[2][0][29] ) );
  low_swing_rx \ys[0].xs[2].tx_rx[29].w_low_swing_rx  ( .i(\e_tx[1][0][29] ), 
        .o(\w[2][0][29] ) );
  low_swing_tx \ys[0].xs[2].tx_rx[29].s_low_swing_tx  ( .i(\s[2][0][29] ), .c(
        \s_tx[2][0][29] ) );
  low_swing_tx \ys[0].xs[2].tx_rx[29].e_low_swing_tx  ( .i(\e[2][0][29] ), .c(
        \e_tx[2][0][29] ) );
  low_swing_rx \ys[0].xs[2].tx_rx[30].n_low_swing_rx  ( .i(\s_tx[2][3][30] ), 
        .o(\n[2][0][30] ) );
  low_swing_rx \ys[0].xs[2].tx_rx[30].w_low_swing_rx  ( .i(\e_tx[1][0][30] ), 
        .o(\w[2][0][30] ) );
  low_swing_tx \ys[0].xs[2].tx_rx[30].s_low_swing_tx  ( .i(\s[2][0][30] ), .c(
        \s_tx[2][0][30] ) );
  low_swing_tx \ys[0].xs[2].tx_rx[30].e_low_swing_tx  ( .i(\e[2][0][30] ), .c(
        \e_tx[2][0][30] ) );
  low_swing_rx \ys[0].xs[2].tx_rx[31].n_low_swing_rx  ( .i(\s_tx[2][3][31] ), 
        .o(\n[2][0][31] ) );
  low_swing_rx \ys[0].xs[2].tx_rx[31].w_low_swing_rx  ( .i(\e_tx[1][0][31] ), 
        .o(\w[2][0][31] ) );
  low_swing_tx \ys[0].xs[2].tx_rx[31].s_low_swing_tx  ( .i(\s[2][0][31] ), .c(
        \s_tx[2][0][31] ) );
  low_swing_tx \ys[0].xs[2].tx_rx[31].e_low_swing_tx  ( .i(\e[2][0][31] ), .c(
        \e_tx[2][0][31] ) );
  low_swing_rx \ys[0].xs[2].tx_rx[32].n_low_swing_rx  ( .i(\s_tx[2][3][32] ), 
        .o(\n[2][0][32] ) );
  low_swing_rx \ys[0].xs[2].tx_rx[32].w_low_swing_rx  ( .i(\e_tx[1][0][32] ), 
        .o(\w[2][0][32] ) );
  low_swing_tx \ys[0].xs[2].tx_rx[32].s_low_swing_tx  ( .i(\s[2][0][32] ), .c(
        \s_tx[2][0][32] ) );
  low_swing_tx \ys[0].xs[2].tx_rx[32].e_low_swing_tx  ( .i(\e[2][0][32] ), .c(
        \e_tx[2][0][32] ) );
  low_swing_rx \ys[0].xs[2].tx_rx[33].n_low_swing_rx  ( .i(\s_tx[2][3][33] ), 
        .o(\n[2][0][33] ) );
  low_swing_rx \ys[0].xs[2].tx_rx[33].w_low_swing_rx  ( .i(\e_tx[1][0][33] ), 
        .o(\w[2][0][33] ) );
  low_swing_tx \ys[0].xs[2].tx_rx[33].s_low_swing_tx  ( .i(\s[2][0][33] ), .c(
        \s_tx[2][0][33] ) );
  low_swing_tx \ys[0].xs[2].tx_rx[33].e_low_swing_tx  ( .i(\e[2][0][33] ), .c(
        \e_tx[2][0][33] ) );
  low_swing_rx \ys[0].xs[2].tx_rx[34].n_low_swing_rx  ( .i(\s_tx[2][3][34] ), 
        .o(\n[2][0][34] ) );
  low_swing_rx \ys[0].xs[2].tx_rx[34].w_low_swing_rx  ( .i(\e_tx[1][0][34] ), 
        .o(\w[2][0][34] ) );
  low_swing_tx \ys[0].xs[2].tx_rx[34].s_low_swing_tx  ( .i(\s[2][0][34] ), .c(
        \s_tx[2][0][34] ) );
  low_swing_tx \ys[0].xs[2].tx_rx[34].e_low_swing_tx  ( .i(\e[2][0][34] ), .c(
        \e_tx[2][0][34] ) );
  low_swing_rx \ys[0].xs[2].tx_rx[35].n_low_swing_rx  ( .i(\s_tx[2][3][35] ), 
        .o(\n[2][0][35] ) );
  low_swing_rx \ys[0].xs[2].tx_rx[35].w_low_swing_rx  ( .i(\e_tx[1][0][35] ), 
        .o(\w[2][0][35] ) );
  low_swing_tx \ys[0].xs[2].tx_rx[35].s_low_swing_tx  ( .i(\s[2][0][35] ), .c(
        \s_tx[2][0][35] ) );
  low_swing_tx \ys[0].xs[2].tx_rx[35].e_low_swing_tx  ( .i(\e[2][0][35] ), .c(
        \e_tx[2][0][35] ) );
  low_swing_rx \ys[0].xs[2].tx_rx[36].n_low_swing_rx  ( .i(\s_tx[2][3][36] ), 
        .o(\n[2][0][36] ) );
  low_swing_rx \ys[0].xs[2].tx_rx[36].w_low_swing_rx  ( .i(\e_tx[1][0][36] ), 
        .o(\w[2][0][36] ) );
  low_swing_tx \ys[0].xs[2].tx_rx[36].s_low_swing_tx  ( .i(\s[2][0][36] ), .c(
        \s_tx[2][0][36] ) );
  low_swing_tx \ys[0].xs[2].tx_rx[36].e_low_swing_tx  ( .i(\e[2][0][36] ), .c(
        \e_tx[2][0][36] ) );
  low_swing_rx \ys[0].xs[3].tx_rx[0].n_low_swing_rx  ( .i(\s_tx[3][3][0] ), 
        .o(\n[3][0][0] ) );
  low_swing_rx \ys[0].xs[3].tx_rx[0].w_low_swing_rx  ( .i(\e_tx[2][0][0] ), 
        .o(\w[3][0][0] ) );
  low_swing_tx \ys[0].xs[3].tx_rx[0].s_low_swing_tx  ( .i(\s[3][0][0] ), .c(
        \s_tx[3][0][0] ) );
  low_swing_tx \ys[0].xs[3].tx_rx[0].e_low_swing_tx  ( .i(\e[3][0][0] ), .c(
        \e_tx[3][0][0] ) );
  low_swing_rx \ys[0].xs[3].tx_rx[1].n_low_swing_rx  ( .i(\s_tx[3][3][1] ), 
        .o(\n[3][0][1] ) );
  low_swing_rx \ys[0].xs[3].tx_rx[1].w_low_swing_rx  ( .i(\e_tx[2][0][1] ), 
        .o(\w[3][0][1] ) );
  low_swing_tx \ys[0].xs[3].tx_rx[1].s_low_swing_tx  ( .i(\s[3][0][1] ), .c(
        \s_tx[3][0][1] ) );
  low_swing_tx \ys[0].xs[3].tx_rx[1].e_low_swing_tx  ( .i(\e[3][0][1] ), .c(
        \e_tx[3][0][1] ) );
  low_swing_rx \ys[0].xs[3].tx_rx[2].n_low_swing_rx  ( .i(\s_tx[3][3][2] ), 
        .o(\n[3][0][2] ) );
  low_swing_rx \ys[0].xs[3].tx_rx[2].w_low_swing_rx  ( .i(\e_tx[2][0][2] ), 
        .o(\w[3][0][2] ) );
  low_swing_tx \ys[0].xs[3].tx_rx[2].s_low_swing_tx  ( .i(\s[3][0][2] ), .c(
        \s_tx[3][0][2] ) );
  low_swing_tx \ys[0].xs[3].tx_rx[2].e_low_swing_tx  ( .i(\e[3][0][2] ), .c(
        \e_tx[3][0][2] ) );
  low_swing_rx \ys[0].xs[3].tx_rx[3].n_low_swing_rx  ( .i(\s_tx[3][3][3] ), 
        .o(\n[3][0][3] ) );
  low_swing_rx \ys[0].xs[3].tx_rx[3].w_low_swing_rx  ( .i(\e_tx[2][0][3] ), 
        .o(\w[3][0][3] ) );
  low_swing_tx \ys[0].xs[3].tx_rx[3].s_low_swing_tx  ( .i(\s[3][0][3] ), .c(
        \s_tx[3][0][3] ) );
  low_swing_tx \ys[0].xs[3].tx_rx[3].e_low_swing_tx  ( .i(\e[3][0][3] ), .c(
        \e_tx[3][0][3] ) );
  low_swing_rx \ys[0].xs[3].tx_rx[4].n_low_swing_rx  ( .i(\s_tx[3][3][4] ), 
        .o(\n[3][0][4] ) );
  low_swing_rx \ys[0].xs[3].tx_rx[4].w_low_swing_rx  ( .i(\e_tx[2][0][4] ), 
        .o(\w[3][0][4] ) );
  low_swing_tx \ys[0].xs[3].tx_rx[4].s_low_swing_tx  ( .i(\s[3][0][4] ), .c(
        \s_tx[3][0][4] ) );
  low_swing_tx \ys[0].xs[3].tx_rx[4].e_low_swing_tx  ( .i(\e[3][0][4] ), .c(
        \e_tx[3][0][4] ) );
  low_swing_rx \ys[0].xs[3].tx_rx[5].n_low_swing_rx  ( .i(\s_tx[3][3][5] ), 
        .o(\n[3][0][5] ) );
  low_swing_rx \ys[0].xs[3].tx_rx[5].w_low_swing_rx  ( .i(\e_tx[2][0][5] ), 
        .o(\w[3][0][5] ) );
  low_swing_tx \ys[0].xs[3].tx_rx[5].s_low_swing_tx  ( .i(\s[3][0][5] ), .c(
        \s_tx[3][0][5] ) );
  low_swing_tx \ys[0].xs[3].tx_rx[5].e_low_swing_tx  ( .i(\e[3][0][5] ), .c(
        \e_tx[3][0][5] ) );
  low_swing_rx \ys[0].xs[3].tx_rx[6].n_low_swing_rx  ( .i(\s_tx[3][3][6] ), 
        .o(\n[3][0][6] ) );
  low_swing_rx \ys[0].xs[3].tx_rx[6].w_low_swing_rx  ( .i(\e_tx[2][0][6] ), 
        .o(\w[3][0][6] ) );
  low_swing_tx \ys[0].xs[3].tx_rx[6].s_low_swing_tx  ( .i(\s[3][0][6] ), .c(
        \s_tx[3][0][6] ) );
  low_swing_tx \ys[0].xs[3].tx_rx[6].e_low_swing_tx  ( .i(\e[3][0][6] ), .c(
        \e_tx[3][0][6] ) );
  low_swing_rx \ys[0].xs[3].tx_rx[7].n_low_swing_rx  ( .i(\s_tx[3][3][7] ), 
        .o(\n[3][0][7] ) );
  low_swing_rx \ys[0].xs[3].tx_rx[7].w_low_swing_rx  ( .i(\e_tx[2][0][7] ), 
        .o(\w[3][0][7] ) );
  low_swing_tx \ys[0].xs[3].tx_rx[7].s_low_swing_tx  ( .i(\s[3][0][7] ), .c(
        \s_tx[3][0][7] ) );
  low_swing_tx \ys[0].xs[3].tx_rx[7].e_low_swing_tx  ( .i(\e[3][0][7] ), .c(
        \e_tx[3][0][7] ) );
  low_swing_rx \ys[0].xs[3].tx_rx[8].n_low_swing_rx  ( .i(\s_tx[3][3][8] ), 
        .o(\n[3][0][8] ) );
  low_swing_rx \ys[0].xs[3].tx_rx[8].w_low_swing_rx  ( .i(\e_tx[2][0][8] ), 
        .o(\w[3][0][8] ) );
  low_swing_tx \ys[0].xs[3].tx_rx[8].s_low_swing_tx  ( .i(\s[3][0][8] ), .c(
        \s_tx[3][0][8] ) );
  low_swing_tx \ys[0].xs[3].tx_rx[8].e_low_swing_tx  ( .i(\e[3][0][8] ), .c(
        \e_tx[3][0][8] ) );
  low_swing_rx \ys[0].xs[3].tx_rx[9].n_low_swing_rx  ( .i(\s_tx[3][3][9] ), 
        .o(\n[3][0][9] ) );
  low_swing_rx \ys[0].xs[3].tx_rx[9].w_low_swing_rx  ( .i(\e_tx[2][0][9] ), 
        .o(\w[3][0][9] ) );
  low_swing_tx \ys[0].xs[3].tx_rx[9].s_low_swing_tx  ( .i(\s[3][0][9] ), .c(
        \s_tx[3][0][9] ) );
  low_swing_tx \ys[0].xs[3].tx_rx[9].e_low_swing_tx  ( .i(\e[3][0][9] ), .c(
        \e_tx[3][0][9] ) );
  low_swing_rx \ys[0].xs[3].tx_rx[10].n_low_swing_rx  ( .i(\s_tx[3][3][10] ), 
        .o(\n[3][0][10] ) );
  low_swing_rx \ys[0].xs[3].tx_rx[10].w_low_swing_rx  ( .i(\e_tx[2][0][10] ), 
        .o(\w[3][0][10] ) );
  low_swing_tx \ys[0].xs[3].tx_rx[10].s_low_swing_tx  ( .i(\s[3][0][10] ), .c(
        \s_tx[3][0][10] ) );
  low_swing_tx \ys[0].xs[3].tx_rx[10].e_low_swing_tx  ( .i(\e[3][0][10] ), .c(
        \e_tx[3][0][10] ) );
  low_swing_rx \ys[0].xs[3].tx_rx[11].n_low_swing_rx  ( .i(\s_tx[3][3][11] ), 
        .o(\n[3][0][11] ) );
  low_swing_rx \ys[0].xs[3].tx_rx[11].w_low_swing_rx  ( .i(\e_tx[2][0][11] ), 
        .o(\w[3][0][11] ) );
  low_swing_tx \ys[0].xs[3].tx_rx[11].s_low_swing_tx  ( .i(\s[3][0][11] ), .c(
        \s_tx[3][0][11] ) );
  low_swing_tx \ys[0].xs[3].tx_rx[11].e_low_swing_tx  ( .i(\e[3][0][11] ), .c(
        \e_tx[3][0][11] ) );
  low_swing_rx \ys[0].xs[3].tx_rx[12].n_low_swing_rx  ( .i(\s_tx[3][3][12] ), 
        .o(\n[3][0][12] ) );
  low_swing_rx \ys[0].xs[3].tx_rx[12].w_low_swing_rx  ( .i(\e_tx[2][0][12] ), 
        .o(\w[3][0][12] ) );
  low_swing_tx \ys[0].xs[3].tx_rx[12].s_low_swing_tx  ( .i(\s[3][0][12] ), .c(
        \s_tx[3][0][12] ) );
  low_swing_tx \ys[0].xs[3].tx_rx[12].e_low_swing_tx  ( .i(\e[3][0][12] ), .c(
        \e_tx[3][0][12] ) );
  low_swing_rx \ys[0].xs[3].tx_rx[13].n_low_swing_rx  ( .i(\s_tx[3][3][13] ), 
        .o(\n[3][0][13] ) );
  low_swing_rx \ys[0].xs[3].tx_rx[13].w_low_swing_rx  ( .i(\e_tx[2][0][13] ), 
        .o(\w[3][0][13] ) );
  low_swing_tx \ys[0].xs[3].tx_rx[13].s_low_swing_tx  ( .i(\s[3][0][13] ), .c(
        \s_tx[3][0][13] ) );
  low_swing_tx \ys[0].xs[3].tx_rx[13].e_low_swing_tx  ( .i(\e[3][0][13] ), .c(
        \e_tx[3][0][13] ) );
  low_swing_rx \ys[0].xs[3].tx_rx[14].n_low_swing_rx  ( .i(\s_tx[3][3][14] ), 
        .o(\n[3][0][14] ) );
  low_swing_rx \ys[0].xs[3].tx_rx[14].w_low_swing_rx  ( .i(\e_tx[2][0][14] ), 
        .o(\w[3][0][14] ) );
  low_swing_tx \ys[0].xs[3].tx_rx[14].s_low_swing_tx  ( .i(\s[3][0][14] ), .c(
        \s_tx[3][0][14] ) );
  low_swing_tx \ys[0].xs[3].tx_rx[14].e_low_swing_tx  ( .i(\e[3][0][14] ), .c(
        \e_tx[3][0][14] ) );
  low_swing_rx \ys[0].xs[3].tx_rx[15].n_low_swing_rx  ( .i(\s_tx[3][3][15] ), 
        .o(\n[3][0][15] ) );
  low_swing_rx \ys[0].xs[3].tx_rx[15].w_low_swing_rx  ( .i(\e_tx[2][0][15] ), 
        .o(\w[3][0][15] ) );
  low_swing_tx \ys[0].xs[3].tx_rx[15].s_low_swing_tx  ( .i(\s[3][0][15] ), .c(
        \s_tx[3][0][15] ) );
  low_swing_tx \ys[0].xs[3].tx_rx[15].e_low_swing_tx  ( .i(\e[3][0][15] ), .c(
        \e_tx[3][0][15] ) );
  low_swing_rx \ys[0].xs[3].tx_rx[16].n_low_swing_rx  ( .i(\s_tx[3][3][16] ), 
        .o(\n[3][0][16] ) );
  low_swing_rx \ys[0].xs[3].tx_rx[16].w_low_swing_rx  ( .i(\e_tx[2][0][16] ), 
        .o(\w[3][0][16] ) );
  low_swing_tx \ys[0].xs[3].tx_rx[16].s_low_swing_tx  ( .i(\s[3][0][16] ), .c(
        \s_tx[3][0][16] ) );
  low_swing_tx \ys[0].xs[3].tx_rx[16].e_low_swing_tx  ( .i(\e[3][0][16] ), .c(
        \e_tx[3][0][16] ) );
  low_swing_rx \ys[0].xs[3].tx_rx[17].n_low_swing_rx  ( .i(\s_tx[3][3][17] ), 
        .o(\n[3][0][17] ) );
  low_swing_rx \ys[0].xs[3].tx_rx[17].w_low_swing_rx  ( .i(\e_tx[2][0][17] ), 
        .o(\w[3][0][17] ) );
  low_swing_tx \ys[0].xs[3].tx_rx[17].s_low_swing_tx  ( .i(\s[3][0][17] ), .c(
        \s_tx[3][0][17] ) );
  low_swing_tx \ys[0].xs[3].tx_rx[17].e_low_swing_tx  ( .i(\e[3][0][17] ), .c(
        \e_tx[3][0][17] ) );
  low_swing_rx \ys[0].xs[3].tx_rx[18].n_low_swing_rx  ( .i(\s_tx[3][3][18] ), 
        .o(\n[3][0][18] ) );
  low_swing_rx \ys[0].xs[3].tx_rx[18].w_low_swing_rx  ( .i(\e_tx[2][0][18] ), 
        .o(\w[3][0][18] ) );
  low_swing_tx \ys[0].xs[3].tx_rx[18].s_low_swing_tx  ( .i(\s[3][0][18] ), .c(
        \s_tx[3][0][18] ) );
  low_swing_tx \ys[0].xs[3].tx_rx[18].e_low_swing_tx  ( .i(\e[3][0][18] ), .c(
        \e_tx[3][0][18] ) );
  low_swing_rx \ys[0].xs[3].tx_rx[19].n_low_swing_rx  ( .i(\s_tx[3][3][19] ), 
        .o(\n[3][0][19] ) );
  low_swing_rx \ys[0].xs[3].tx_rx[19].w_low_swing_rx  ( .i(\e_tx[2][0][19] ), 
        .o(\w[3][0][19] ) );
  low_swing_tx \ys[0].xs[3].tx_rx[19].s_low_swing_tx  ( .i(\s[3][0][19] ), .c(
        \s_tx[3][0][19] ) );
  low_swing_tx \ys[0].xs[3].tx_rx[19].e_low_swing_tx  ( .i(\e[3][0][19] ), .c(
        \e_tx[3][0][19] ) );
  low_swing_rx \ys[0].xs[3].tx_rx[20].n_low_swing_rx  ( .i(\s_tx[3][3][20] ), 
        .o(\n[3][0][20] ) );
  low_swing_rx \ys[0].xs[3].tx_rx[20].w_low_swing_rx  ( .i(\e_tx[2][0][20] ), 
        .o(\w[3][0][20] ) );
  low_swing_tx \ys[0].xs[3].tx_rx[20].s_low_swing_tx  ( .i(\s[3][0][20] ), .c(
        \s_tx[3][0][20] ) );
  low_swing_tx \ys[0].xs[3].tx_rx[20].e_low_swing_tx  ( .i(\e[3][0][20] ), .c(
        \e_tx[3][0][20] ) );
  low_swing_rx \ys[0].xs[3].tx_rx[21].n_low_swing_rx  ( .i(\s_tx[3][3][21] ), 
        .o(\n[3][0][21] ) );
  low_swing_rx \ys[0].xs[3].tx_rx[21].w_low_swing_rx  ( .i(\e_tx[2][0][21] ), 
        .o(\w[3][0][21] ) );
  low_swing_tx \ys[0].xs[3].tx_rx[21].s_low_swing_tx  ( .i(\s[3][0][21] ), .c(
        \s_tx[3][0][21] ) );
  low_swing_tx \ys[0].xs[3].tx_rx[21].e_low_swing_tx  ( .i(\e[3][0][21] ), .c(
        \e_tx[3][0][21] ) );
  low_swing_rx \ys[0].xs[3].tx_rx[22].n_low_swing_rx  ( .i(\s_tx[3][3][22] ), 
        .o(\n[3][0][22] ) );
  low_swing_rx \ys[0].xs[3].tx_rx[22].w_low_swing_rx  ( .i(\e_tx[2][0][22] ), 
        .o(\w[3][0][22] ) );
  low_swing_tx \ys[0].xs[3].tx_rx[22].s_low_swing_tx  ( .i(\s[3][0][22] ), .c(
        \s_tx[3][0][22] ) );
  low_swing_tx \ys[0].xs[3].tx_rx[22].e_low_swing_tx  ( .i(\e[3][0][22] ), .c(
        \e_tx[3][0][22] ) );
  low_swing_rx \ys[0].xs[3].tx_rx[23].n_low_swing_rx  ( .i(\s_tx[3][3][23] ), 
        .o(\n[3][0][23] ) );
  low_swing_rx \ys[0].xs[3].tx_rx[23].w_low_swing_rx  ( .i(\e_tx[2][0][23] ), 
        .o(\w[3][0][23] ) );
  low_swing_tx \ys[0].xs[3].tx_rx[23].s_low_swing_tx  ( .i(\s[3][0][23] ), .c(
        \s_tx[3][0][23] ) );
  low_swing_tx \ys[0].xs[3].tx_rx[23].e_low_swing_tx  ( .i(\e[3][0][23] ), .c(
        \e_tx[3][0][23] ) );
  low_swing_rx \ys[0].xs[3].tx_rx[24].n_low_swing_rx  ( .i(\s_tx[3][3][24] ), 
        .o(\n[3][0][24] ) );
  low_swing_rx \ys[0].xs[3].tx_rx[24].w_low_swing_rx  ( .i(\e_tx[2][0][24] ), 
        .o(\w[3][0][24] ) );
  low_swing_tx \ys[0].xs[3].tx_rx[24].s_low_swing_tx  ( .i(\s[3][0][24] ), .c(
        \s_tx[3][0][24] ) );
  low_swing_tx \ys[0].xs[3].tx_rx[24].e_low_swing_tx  ( .i(\e[3][0][24] ), .c(
        \e_tx[3][0][24] ) );
  low_swing_rx \ys[0].xs[3].tx_rx[25].n_low_swing_rx  ( .i(\s_tx[3][3][25] ), 
        .o(\n[3][0][25] ) );
  low_swing_rx \ys[0].xs[3].tx_rx[25].w_low_swing_rx  ( .i(\e_tx[2][0][25] ), 
        .o(\w[3][0][25] ) );
  low_swing_tx \ys[0].xs[3].tx_rx[25].s_low_swing_tx  ( .i(\s[3][0][25] ), .c(
        \s_tx[3][0][25] ) );
  low_swing_tx \ys[0].xs[3].tx_rx[25].e_low_swing_tx  ( .i(\e[3][0][25] ), .c(
        \e_tx[3][0][25] ) );
  low_swing_rx \ys[0].xs[3].tx_rx[26].n_low_swing_rx  ( .i(\s_tx[3][3][26] ), 
        .o(\n[3][0][26] ) );
  low_swing_rx \ys[0].xs[3].tx_rx[26].w_low_swing_rx  ( .i(\e_tx[2][0][26] ), 
        .o(\w[3][0][26] ) );
  low_swing_tx \ys[0].xs[3].tx_rx[26].s_low_swing_tx  ( .i(\s[3][0][26] ), .c(
        \s_tx[3][0][26] ) );
  low_swing_tx \ys[0].xs[3].tx_rx[26].e_low_swing_tx  ( .i(\e[3][0][26] ), .c(
        \e_tx[3][0][26] ) );
  low_swing_rx \ys[0].xs[3].tx_rx[27].n_low_swing_rx  ( .i(\s_tx[3][3][27] ), 
        .o(\n[3][0][27] ) );
  low_swing_rx \ys[0].xs[3].tx_rx[27].w_low_swing_rx  ( .i(\e_tx[2][0][27] ), 
        .o(\w[3][0][27] ) );
  low_swing_tx \ys[0].xs[3].tx_rx[27].s_low_swing_tx  ( .i(\s[3][0][27] ), .c(
        \s_tx[3][0][27] ) );
  low_swing_tx \ys[0].xs[3].tx_rx[27].e_low_swing_tx  ( .i(\e[3][0][27] ), .c(
        \e_tx[3][0][27] ) );
  low_swing_rx \ys[0].xs[3].tx_rx[28].n_low_swing_rx  ( .i(\s_tx[3][3][28] ), 
        .o(\n[3][0][28] ) );
  low_swing_rx \ys[0].xs[3].tx_rx[28].w_low_swing_rx  ( .i(\e_tx[2][0][28] ), 
        .o(\w[3][0][28] ) );
  low_swing_tx \ys[0].xs[3].tx_rx[28].s_low_swing_tx  ( .i(\s[3][0][28] ), .c(
        \s_tx[3][0][28] ) );
  low_swing_tx \ys[0].xs[3].tx_rx[28].e_low_swing_tx  ( .i(\e[3][0][28] ), .c(
        \e_tx[3][0][28] ) );
  low_swing_rx \ys[0].xs[3].tx_rx[29].n_low_swing_rx  ( .i(\s_tx[3][3][29] ), 
        .o(\n[3][0][29] ) );
  low_swing_rx \ys[0].xs[3].tx_rx[29].w_low_swing_rx  ( .i(\e_tx[2][0][29] ), 
        .o(\w[3][0][29] ) );
  low_swing_tx \ys[0].xs[3].tx_rx[29].s_low_swing_tx  ( .i(\s[3][0][29] ), .c(
        \s_tx[3][0][29] ) );
  low_swing_tx \ys[0].xs[3].tx_rx[29].e_low_swing_tx  ( .i(\e[3][0][29] ), .c(
        \e_tx[3][0][29] ) );
  low_swing_rx \ys[0].xs[3].tx_rx[30].n_low_swing_rx  ( .i(\s_tx[3][3][30] ), 
        .o(\n[3][0][30] ) );
  low_swing_rx \ys[0].xs[3].tx_rx[30].w_low_swing_rx  ( .i(\e_tx[2][0][30] ), 
        .o(\w[3][0][30] ) );
  low_swing_tx \ys[0].xs[3].tx_rx[30].s_low_swing_tx  ( .i(\s[3][0][30] ), .c(
        \s_tx[3][0][30] ) );
  low_swing_tx \ys[0].xs[3].tx_rx[30].e_low_swing_tx  ( .i(\e[3][0][30] ), .c(
        \e_tx[3][0][30] ) );
  low_swing_rx \ys[0].xs[3].tx_rx[31].n_low_swing_rx  ( .i(\s_tx[3][3][31] ), 
        .o(\n[3][0][31] ) );
  low_swing_rx \ys[0].xs[3].tx_rx[31].w_low_swing_rx  ( .i(\e_tx[2][0][31] ), 
        .o(\w[3][0][31] ) );
  low_swing_tx \ys[0].xs[3].tx_rx[31].s_low_swing_tx  ( .i(\s[3][0][31] ), .c(
        \s_tx[3][0][31] ) );
  low_swing_tx \ys[0].xs[3].tx_rx[31].e_low_swing_tx  ( .i(\e[3][0][31] ), .c(
        \e_tx[3][0][31] ) );
  low_swing_rx \ys[0].xs[3].tx_rx[32].n_low_swing_rx  ( .i(\s_tx[3][3][32] ), 
        .o(\n[3][0][32] ) );
  low_swing_rx \ys[0].xs[3].tx_rx[32].w_low_swing_rx  ( .i(\e_tx[2][0][32] ), 
        .o(\w[3][0][32] ) );
  low_swing_tx \ys[0].xs[3].tx_rx[32].s_low_swing_tx  ( .i(\s[3][0][32] ), .c(
        \s_tx[3][0][32] ) );
  low_swing_tx \ys[0].xs[3].tx_rx[32].e_low_swing_tx  ( .i(\e[3][0][32] ), .c(
        \e_tx[3][0][32] ) );
  low_swing_rx \ys[0].xs[3].tx_rx[33].n_low_swing_rx  ( .i(\s_tx[3][3][33] ), 
        .o(\n[3][0][33] ) );
  low_swing_rx \ys[0].xs[3].tx_rx[33].w_low_swing_rx  ( .i(\e_tx[2][0][33] ), 
        .o(\w[3][0][33] ) );
  low_swing_tx \ys[0].xs[3].tx_rx[33].s_low_swing_tx  ( .i(\s[3][0][33] ), .c(
        \s_tx[3][0][33] ) );
  low_swing_tx \ys[0].xs[3].tx_rx[33].e_low_swing_tx  ( .i(\e[3][0][33] ), .c(
        \e_tx[3][0][33] ) );
  low_swing_rx \ys[0].xs[3].tx_rx[34].n_low_swing_rx  ( .i(\s_tx[3][3][34] ), 
        .o(\n[3][0][34] ) );
  low_swing_rx \ys[0].xs[3].tx_rx[34].w_low_swing_rx  ( .i(\e_tx[2][0][34] ), 
        .o(\w[3][0][34] ) );
  low_swing_tx \ys[0].xs[3].tx_rx[34].s_low_swing_tx  ( .i(\s[3][0][34] ), .c(
        \s_tx[3][0][34] ) );
  low_swing_tx \ys[0].xs[3].tx_rx[34].e_low_swing_tx  ( .i(\e[3][0][34] ), .c(
        \e_tx[3][0][34] ) );
  low_swing_rx \ys[0].xs[3].tx_rx[35].n_low_swing_rx  ( .i(\s_tx[3][3][35] ), 
        .o(\n[3][0][35] ) );
  low_swing_rx \ys[0].xs[3].tx_rx[35].w_low_swing_rx  ( .i(\e_tx[2][0][35] ), 
        .o(\w[3][0][35] ) );
  low_swing_tx \ys[0].xs[3].tx_rx[35].s_low_swing_tx  ( .i(\s[3][0][35] ), .c(
        \s_tx[3][0][35] ) );
  low_swing_tx \ys[0].xs[3].tx_rx[35].e_low_swing_tx  ( .i(\e[3][0][35] ), .c(
        \e_tx[3][0][35] ) );
  low_swing_rx \ys[0].xs[3].tx_rx[36].n_low_swing_rx  ( .i(\s_tx[3][3][36] ), 
        .o(\n[3][0][36] ) );
  low_swing_rx \ys[0].xs[3].tx_rx[36].w_low_swing_rx  ( .i(\e_tx[2][0][36] ), 
        .o(\w[3][0][36] ) );
  low_swing_tx \ys[0].xs[3].tx_rx[36].s_low_swing_tx  ( .i(\s[3][0][36] ), .c(
        \s_tx[3][0][36] ) );
  low_swing_tx \ys[0].xs[3].tx_rx[36].e_low_swing_tx  ( .i(\e[3][0][36] ), .c(
        \e_tx[3][0][36] ) );
  low_swing_rx \ys[1].xs[0].tx_rx[0].n_low_swing_rx  ( .i(\s_tx[0][0][0] ), 
        .o(\n[0][1][0] ) );
  low_swing_rx \ys[1].xs[0].tx_rx[0].w_low_swing_rx  ( .i(\e_tx[3][1][0] ), 
        .o(\w[0][1][0] ) );
  low_swing_tx \ys[1].xs[0].tx_rx[0].s_low_swing_tx  ( .i(\s[0][1][0] ), .c(
        \s_tx[0][1][0] ) );
  low_swing_tx \ys[1].xs[0].tx_rx[0].e_low_swing_tx  ( .i(\e[0][1][0] ), .c(
        \e_tx[0][1][0] ) );
  low_swing_rx \ys[1].xs[0].tx_rx[1].n_low_swing_rx  ( .i(\s_tx[0][0][1] ), 
        .o(\n[0][1][1] ) );
  low_swing_rx \ys[1].xs[0].tx_rx[1].w_low_swing_rx  ( .i(\e_tx[3][1][1] ), 
        .o(\w[0][1][1] ) );
  low_swing_tx \ys[1].xs[0].tx_rx[1].s_low_swing_tx  ( .i(\s[0][1][1] ), .c(
        \s_tx[0][1][1] ) );
  low_swing_tx \ys[1].xs[0].tx_rx[1].e_low_swing_tx  ( .i(\e[0][1][1] ), .c(
        \e_tx[0][1][1] ) );
  low_swing_rx \ys[1].xs[0].tx_rx[2].n_low_swing_rx  ( .i(\s_tx[0][0][2] ), 
        .o(\n[0][1][2] ) );
  low_swing_rx \ys[1].xs[0].tx_rx[2].w_low_swing_rx  ( .i(\e_tx[3][1][2] ), 
        .o(\w[0][1][2] ) );
  low_swing_tx \ys[1].xs[0].tx_rx[2].s_low_swing_tx  ( .i(\s[0][1][2] ), .c(
        \s_tx[0][1][2] ) );
  low_swing_tx \ys[1].xs[0].tx_rx[2].e_low_swing_tx  ( .i(\e[0][1][2] ), .c(
        \e_tx[0][1][2] ) );
  low_swing_rx \ys[1].xs[0].tx_rx[3].n_low_swing_rx  ( .i(\s_tx[0][0][3] ), 
        .o(\n[0][1][3] ) );
  low_swing_rx \ys[1].xs[0].tx_rx[3].w_low_swing_rx  ( .i(\e_tx[3][1][3] ), 
        .o(\w[0][1][3] ) );
  low_swing_tx \ys[1].xs[0].tx_rx[3].s_low_swing_tx  ( .i(\s[0][1][3] ), .c(
        \s_tx[0][1][3] ) );
  low_swing_tx \ys[1].xs[0].tx_rx[3].e_low_swing_tx  ( .i(\e[0][1][3] ), .c(
        \e_tx[0][1][3] ) );
  low_swing_rx \ys[1].xs[0].tx_rx[4].n_low_swing_rx  ( .i(\s_tx[0][0][4] ), 
        .o(\n[0][1][4] ) );
  low_swing_rx \ys[1].xs[0].tx_rx[4].w_low_swing_rx  ( .i(\e_tx[3][1][4] ), 
        .o(\w[0][1][4] ) );
  low_swing_tx \ys[1].xs[0].tx_rx[4].s_low_swing_tx  ( .i(\s[0][1][4] ), .c(
        \s_tx[0][1][4] ) );
  low_swing_tx \ys[1].xs[0].tx_rx[4].e_low_swing_tx  ( .i(\e[0][1][4] ), .c(
        \e_tx[0][1][4] ) );
  low_swing_rx \ys[1].xs[0].tx_rx[5].n_low_swing_rx  ( .i(\s_tx[0][0][5] ), 
        .o(\n[0][1][5] ) );
  low_swing_rx \ys[1].xs[0].tx_rx[5].w_low_swing_rx  ( .i(\e_tx[3][1][5] ), 
        .o(\w[0][1][5] ) );
  low_swing_tx \ys[1].xs[0].tx_rx[5].s_low_swing_tx  ( .i(\s[0][1][5] ), .c(
        \s_tx[0][1][5] ) );
  low_swing_tx \ys[1].xs[0].tx_rx[5].e_low_swing_tx  ( .i(\e[0][1][5] ), .c(
        \e_tx[0][1][5] ) );
  low_swing_rx \ys[1].xs[0].tx_rx[6].n_low_swing_rx  ( .i(\s_tx[0][0][6] ), 
        .o(\n[0][1][6] ) );
  low_swing_rx \ys[1].xs[0].tx_rx[6].w_low_swing_rx  ( .i(\e_tx[3][1][6] ), 
        .o(\w[0][1][6] ) );
  low_swing_tx \ys[1].xs[0].tx_rx[6].s_low_swing_tx  ( .i(\s[0][1][6] ), .c(
        \s_tx[0][1][6] ) );
  low_swing_tx \ys[1].xs[0].tx_rx[6].e_low_swing_tx  ( .i(\e[0][1][6] ), .c(
        \e_tx[0][1][6] ) );
  low_swing_rx \ys[1].xs[0].tx_rx[7].n_low_swing_rx  ( .i(\s_tx[0][0][7] ), 
        .o(\n[0][1][7] ) );
  low_swing_rx \ys[1].xs[0].tx_rx[7].w_low_swing_rx  ( .i(\e_tx[3][1][7] ), 
        .o(\w[0][1][7] ) );
  low_swing_tx \ys[1].xs[0].tx_rx[7].s_low_swing_tx  ( .i(\s[0][1][7] ), .c(
        \s_tx[0][1][7] ) );
  low_swing_tx \ys[1].xs[0].tx_rx[7].e_low_swing_tx  ( .i(\e[0][1][7] ), .c(
        \e_tx[0][1][7] ) );
  low_swing_rx \ys[1].xs[0].tx_rx[8].n_low_swing_rx  ( .i(\s_tx[0][0][8] ), 
        .o(\n[0][1][8] ) );
  low_swing_rx \ys[1].xs[0].tx_rx[8].w_low_swing_rx  ( .i(\e_tx[3][1][8] ), 
        .o(\w[0][1][8] ) );
  low_swing_tx \ys[1].xs[0].tx_rx[8].s_low_swing_tx  ( .i(\s[0][1][8] ), .c(
        \s_tx[0][1][8] ) );
  low_swing_tx \ys[1].xs[0].tx_rx[8].e_low_swing_tx  ( .i(\e[0][1][8] ), .c(
        \e_tx[0][1][8] ) );
  low_swing_rx \ys[1].xs[0].tx_rx[9].n_low_swing_rx  ( .i(\s_tx[0][0][9] ), 
        .o(\n[0][1][9] ) );
  low_swing_rx \ys[1].xs[0].tx_rx[9].w_low_swing_rx  ( .i(\e_tx[3][1][9] ), 
        .o(\w[0][1][9] ) );
  low_swing_tx \ys[1].xs[0].tx_rx[9].s_low_swing_tx  ( .i(\s[0][1][9] ), .c(
        \s_tx[0][1][9] ) );
  low_swing_tx \ys[1].xs[0].tx_rx[9].e_low_swing_tx  ( .i(\e[0][1][9] ), .c(
        \e_tx[0][1][9] ) );
  low_swing_rx \ys[1].xs[0].tx_rx[10].n_low_swing_rx  ( .i(\s_tx[0][0][10] ), 
        .o(\n[0][1][10] ) );
  low_swing_rx \ys[1].xs[0].tx_rx[10].w_low_swing_rx  ( .i(\e_tx[3][1][10] ), 
        .o(\w[0][1][10] ) );
  low_swing_tx \ys[1].xs[0].tx_rx[10].s_low_swing_tx  ( .i(\s[0][1][10] ), .c(
        \s_tx[0][1][10] ) );
  low_swing_tx \ys[1].xs[0].tx_rx[10].e_low_swing_tx  ( .i(\e[0][1][10] ), .c(
        \e_tx[0][1][10] ) );
  low_swing_rx \ys[1].xs[0].tx_rx[11].n_low_swing_rx  ( .i(\s_tx[0][0][11] ), 
        .o(\n[0][1][11] ) );
  low_swing_rx \ys[1].xs[0].tx_rx[11].w_low_swing_rx  ( .i(\e_tx[3][1][11] ), 
        .o(\w[0][1][11] ) );
  low_swing_tx \ys[1].xs[0].tx_rx[11].s_low_swing_tx  ( .i(\s[0][1][11] ), .c(
        \s_tx[0][1][11] ) );
  low_swing_tx \ys[1].xs[0].tx_rx[11].e_low_swing_tx  ( .i(\e[0][1][11] ), .c(
        \e_tx[0][1][11] ) );
  low_swing_rx \ys[1].xs[0].tx_rx[12].n_low_swing_rx  ( .i(\s_tx[0][0][12] ), 
        .o(\n[0][1][12] ) );
  low_swing_rx \ys[1].xs[0].tx_rx[12].w_low_swing_rx  ( .i(\e_tx[3][1][12] ), 
        .o(\w[0][1][12] ) );
  low_swing_tx \ys[1].xs[0].tx_rx[12].s_low_swing_tx  ( .i(\s[0][1][12] ), .c(
        \s_tx[0][1][12] ) );
  low_swing_tx \ys[1].xs[0].tx_rx[12].e_low_swing_tx  ( .i(\e[0][1][12] ), .c(
        \e_tx[0][1][12] ) );
  low_swing_rx \ys[1].xs[0].tx_rx[13].n_low_swing_rx  ( .i(\s_tx[0][0][13] ), 
        .o(\n[0][1][13] ) );
  low_swing_rx \ys[1].xs[0].tx_rx[13].w_low_swing_rx  ( .i(\e_tx[3][1][13] ), 
        .o(\w[0][1][13] ) );
  low_swing_tx \ys[1].xs[0].tx_rx[13].s_low_swing_tx  ( .i(\s[0][1][13] ), .c(
        \s_tx[0][1][13] ) );
  low_swing_tx \ys[1].xs[0].tx_rx[13].e_low_swing_tx  ( .i(\e[0][1][13] ), .c(
        \e_tx[0][1][13] ) );
  low_swing_rx \ys[1].xs[0].tx_rx[14].n_low_swing_rx  ( .i(\s_tx[0][0][14] ), 
        .o(\n[0][1][14] ) );
  low_swing_rx \ys[1].xs[0].tx_rx[14].w_low_swing_rx  ( .i(\e_tx[3][1][14] ), 
        .o(\w[0][1][14] ) );
  low_swing_tx \ys[1].xs[0].tx_rx[14].s_low_swing_tx  ( .i(\s[0][1][14] ), .c(
        \s_tx[0][1][14] ) );
  low_swing_tx \ys[1].xs[0].tx_rx[14].e_low_swing_tx  ( .i(\e[0][1][14] ), .c(
        \e_tx[0][1][14] ) );
  low_swing_rx \ys[1].xs[0].tx_rx[15].n_low_swing_rx  ( .i(\s_tx[0][0][15] ), 
        .o(\n[0][1][15] ) );
  low_swing_rx \ys[1].xs[0].tx_rx[15].w_low_swing_rx  ( .i(\e_tx[3][1][15] ), 
        .o(\w[0][1][15] ) );
  low_swing_tx \ys[1].xs[0].tx_rx[15].s_low_swing_tx  ( .i(\s[0][1][15] ), .c(
        \s_tx[0][1][15] ) );
  low_swing_tx \ys[1].xs[0].tx_rx[15].e_low_swing_tx  ( .i(\e[0][1][15] ), .c(
        \e_tx[0][1][15] ) );
  low_swing_rx \ys[1].xs[0].tx_rx[16].n_low_swing_rx  ( .i(\s_tx[0][0][16] ), 
        .o(\n[0][1][16] ) );
  low_swing_rx \ys[1].xs[0].tx_rx[16].w_low_swing_rx  ( .i(\e_tx[3][1][16] ), 
        .o(\w[0][1][16] ) );
  low_swing_tx \ys[1].xs[0].tx_rx[16].s_low_swing_tx  ( .i(\s[0][1][16] ), .c(
        \s_tx[0][1][16] ) );
  low_swing_tx \ys[1].xs[0].tx_rx[16].e_low_swing_tx  ( .i(\e[0][1][16] ), .c(
        \e_tx[0][1][16] ) );
  low_swing_rx \ys[1].xs[0].tx_rx[17].n_low_swing_rx  ( .i(\s_tx[0][0][17] ), 
        .o(\n[0][1][17] ) );
  low_swing_rx \ys[1].xs[0].tx_rx[17].w_low_swing_rx  ( .i(\e_tx[3][1][17] ), 
        .o(\w[0][1][17] ) );
  low_swing_tx \ys[1].xs[0].tx_rx[17].s_low_swing_tx  ( .i(\s[0][1][17] ), .c(
        \s_tx[0][1][17] ) );
  low_swing_tx \ys[1].xs[0].tx_rx[17].e_low_swing_tx  ( .i(\e[0][1][17] ), .c(
        \e_tx[0][1][17] ) );
  low_swing_rx \ys[1].xs[0].tx_rx[18].n_low_swing_rx  ( .i(\s_tx[0][0][18] ), 
        .o(\n[0][1][18] ) );
  low_swing_rx \ys[1].xs[0].tx_rx[18].w_low_swing_rx  ( .i(\e_tx[3][1][18] ), 
        .o(\w[0][1][18] ) );
  low_swing_tx \ys[1].xs[0].tx_rx[18].s_low_swing_tx  ( .i(\s[0][1][18] ), .c(
        \s_tx[0][1][18] ) );
  low_swing_tx \ys[1].xs[0].tx_rx[18].e_low_swing_tx  ( .i(\e[0][1][18] ), .c(
        \e_tx[0][1][18] ) );
  low_swing_rx \ys[1].xs[0].tx_rx[19].n_low_swing_rx  ( .i(\s_tx[0][0][19] ), 
        .o(\n[0][1][19] ) );
  low_swing_rx \ys[1].xs[0].tx_rx[19].w_low_swing_rx  ( .i(\e_tx[3][1][19] ), 
        .o(\w[0][1][19] ) );
  low_swing_tx \ys[1].xs[0].tx_rx[19].s_low_swing_tx  ( .i(\s[0][1][19] ), .c(
        \s_tx[0][1][19] ) );
  low_swing_tx \ys[1].xs[0].tx_rx[19].e_low_swing_tx  ( .i(\e[0][1][19] ), .c(
        \e_tx[0][1][19] ) );
  low_swing_rx \ys[1].xs[0].tx_rx[20].n_low_swing_rx  ( .i(\s_tx[0][0][20] ), 
        .o(\n[0][1][20] ) );
  low_swing_rx \ys[1].xs[0].tx_rx[20].w_low_swing_rx  ( .i(\e_tx[3][1][20] ), 
        .o(\w[0][1][20] ) );
  low_swing_tx \ys[1].xs[0].tx_rx[20].s_low_swing_tx  ( .i(\s[0][1][20] ), .c(
        \s_tx[0][1][20] ) );
  low_swing_tx \ys[1].xs[0].tx_rx[20].e_low_swing_tx  ( .i(\e[0][1][20] ), .c(
        \e_tx[0][1][20] ) );
  low_swing_rx \ys[1].xs[0].tx_rx[21].n_low_swing_rx  ( .i(\s_tx[0][0][21] ), 
        .o(\n[0][1][21] ) );
  low_swing_rx \ys[1].xs[0].tx_rx[21].w_low_swing_rx  ( .i(\e_tx[3][1][21] ), 
        .o(\w[0][1][21] ) );
  low_swing_tx \ys[1].xs[0].tx_rx[21].s_low_swing_tx  ( .i(\s[0][1][21] ), .c(
        \s_tx[0][1][21] ) );
  low_swing_tx \ys[1].xs[0].tx_rx[21].e_low_swing_tx  ( .i(\e[0][1][21] ), .c(
        \e_tx[0][1][21] ) );
  low_swing_rx \ys[1].xs[0].tx_rx[22].n_low_swing_rx  ( .i(\s_tx[0][0][22] ), 
        .o(\n[0][1][22] ) );
  low_swing_rx \ys[1].xs[0].tx_rx[22].w_low_swing_rx  ( .i(\e_tx[3][1][22] ), 
        .o(\w[0][1][22] ) );
  low_swing_tx \ys[1].xs[0].tx_rx[22].s_low_swing_tx  ( .i(\s[0][1][22] ), .c(
        \s_tx[0][1][22] ) );
  low_swing_tx \ys[1].xs[0].tx_rx[22].e_low_swing_tx  ( .i(\e[0][1][22] ), .c(
        \e_tx[0][1][22] ) );
  low_swing_rx \ys[1].xs[0].tx_rx[23].n_low_swing_rx  ( .i(\s_tx[0][0][23] ), 
        .o(\n[0][1][23] ) );
  low_swing_rx \ys[1].xs[0].tx_rx[23].w_low_swing_rx  ( .i(\e_tx[3][1][23] ), 
        .o(\w[0][1][23] ) );
  low_swing_tx \ys[1].xs[0].tx_rx[23].s_low_swing_tx  ( .i(\s[0][1][23] ), .c(
        \s_tx[0][1][23] ) );
  low_swing_tx \ys[1].xs[0].tx_rx[23].e_low_swing_tx  ( .i(\e[0][1][23] ), .c(
        \e_tx[0][1][23] ) );
  low_swing_rx \ys[1].xs[0].tx_rx[24].n_low_swing_rx  ( .i(\s_tx[0][0][24] ), 
        .o(\n[0][1][24] ) );
  low_swing_rx \ys[1].xs[0].tx_rx[24].w_low_swing_rx  ( .i(\e_tx[3][1][24] ), 
        .o(\w[0][1][24] ) );
  low_swing_tx \ys[1].xs[0].tx_rx[24].s_low_swing_tx  ( .i(\s[0][1][24] ), .c(
        \s_tx[0][1][24] ) );
  low_swing_tx \ys[1].xs[0].tx_rx[24].e_low_swing_tx  ( .i(\e[0][1][24] ), .c(
        \e_tx[0][1][24] ) );
  low_swing_rx \ys[1].xs[0].tx_rx[25].n_low_swing_rx  ( .i(\s_tx[0][0][25] ), 
        .o(\n[0][1][25] ) );
  low_swing_rx \ys[1].xs[0].tx_rx[25].w_low_swing_rx  ( .i(\e_tx[3][1][25] ), 
        .o(\w[0][1][25] ) );
  low_swing_tx \ys[1].xs[0].tx_rx[25].s_low_swing_tx  ( .i(\s[0][1][25] ), .c(
        \s_tx[0][1][25] ) );
  low_swing_tx \ys[1].xs[0].tx_rx[25].e_low_swing_tx  ( .i(\e[0][1][25] ), .c(
        \e_tx[0][1][25] ) );
  low_swing_rx \ys[1].xs[0].tx_rx[26].n_low_swing_rx  ( .i(\s_tx[0][0][26] ), 
        .o(\n[0][1][26] ) );
  low_swing_rx \ys[1].xs[0].tx_rx[26].w_low_swing_rx  ( .i(\e_tx[3][1][26] ), 
        .o(\w[0][1][26] ) );
  low_swing_tx \ys[1].xs[0].tx_rx[26].s_low_swing_tx  ( .i(\s[0][1][26] ), .c(
        \s_tx[0][1][26] ) );
  low_swing_tx \ys[1].xs[0].tx_rx[26].e_low_swing_tx  ( .i(\e[0][1][26] ), .c(
        \e_tx[0][1][26] ) );
  low_swing_rx \ys[1].xs[0].tx_rx[27].n_low_swing_rx  ( .i(\s_tx[0][0][27] ), 
        .o(\n[0][1][27] ) );
  low_swing_rx \ys[1].xs[0].tx_rx[27].w_low_swing_rx  ( .i(\e_tx[3][1][27] ), 
        .o(\w[0][1][27] ) );
  low_swing_tx \ys[1].xs[0].tx_rx[27].s_low_swing_tx  ( .i(\s[0][1][27] ), .c(
        \s_tx[0][1][27] ) );
  low_swing_tx \ys[1].xs[0].tx_rx[27].e_low_swing_tx  ( .i(\e[0][1][27] ), .c(
        \e_tx[0][1][27] ) );
  low_swing_rx \ys[1].xs[0].tx_rx[28].n_low_swing_rx  ( .i(\s_tx[0][0][28] ), 
        .o(\n[0][1][28] ) );
  low_swing_rx \ys[1].xs[0].tx_rx[28].w_low_swing_rx  ( .i(\e_tx[3][1][28] ), 
        .o(\w[0][1][28] ) );
  low_swing_tx \ys[1].xs[0].tx_rx[28].s_low_swing_tx  ( .i(\s[0][1][28] ), .c(
        \s_tx[0][1][28] ) );
  low_swing_tx \ys[1].xs[0].tx_rx[28].e_low_swing_tx  ( .i(\e[0][1][28] ), .c(
        \e_tx[0][1][28] ) );
  low_swing_rx \ys[1].xs[0].tx_rx[29].n_low_swing_rx  ( .i(\s_tx[0][0][29] ), 
        .o(\n[0][1][29] ) );
  low_swing_rx \ys[1].xs[0].tx_rx[29].w_low_swing_rx  ( .i(\e_tx[3][1][29] ), 
        .o(\w[0][1][29] ) );
  low_swing_tx \ys[1].xs[0].tx_rx[29].s_low_swing_tx  ( .i(\s[0][1][29] ), .c(
        \s_tx[0][1][29] ) );
  low_swing_tx \ys[1].xs[0].tx_rx[29].e_low_swing_tx  ( .i(\e[0][1][29] ), .c(
        \e_tx[0][1][29] ) );
  low_swing_rx \ys[1].xs[0].tx_rx[30].n_low_swing_rx  ( .i(\s_tx[0][0][30] ), 
        .o(\n[0][1][30] ) );
  low_swing_rx \ys[1].xs[0].tx_rx[30].w_low_swing_rx  ( .i(\e_tx[3][1][30] ), 
        .o(\w[0][1][30] ) );
  low_swing_tx \ys[1].xs[0].tx_rx[30].s_low_swing_tx  ( .i(\s[0][1][30] ), .c(
        \s_tx[0][1][30] ) );
  low_swing_tx \ys[1].xs[0].tx_rx[30].e_low_swing_tx  ( .i(\e[0][1][30] ), .c(
        \e_tx[0][1][30] ) );
  low_swing_rx \ys[1].xs[0].tx_rx[31].n_low_swing_rx  ( .i(\s_tx[0][0][31] ), 
        .o(\n[0][1][31] ) );
  low_swing_rx \ys[1].xs[0].tx_rx[31].w_low_swing_rx  ( .i(\e_tx[3][1][31] ), 
        .o(\w[0][1][31] ) );
  low_swing_tx \ys[1].xs[0].tx_rx[31].s_low_swing_tx  ( .i(\s[0][1][31] ), .c(
        \s_tx[0][1][31] ) );
  low_swing_tx \ys[1].xs[0].tx_rx[31].e_low_swing_tx  ( .i(\e[0][1][31] ), .c(
        \e_tx[0][1][31] ) );
  low_swing_rx \ys[1].xs[0].tx_rx[32].n_low_swing_rx  ( .i(\s_tx[0][0][32] ), 
        .o(\n[0][1][32] ) );
  low_swing_rx \ys[1].xs[0].tx_rx[32].w_low_swing_rx  ( .i(\e_tx[3][1][32] ), 
        .o(\w[0][1][32] ) );
  low_swing_tx \ys[1].xs[0].tx_rx[32].s_low_swing_tx  ( .i(\s[0][1][32] ), .c(
        \s_tx[0][1][32] ) );
  low_swing_tx \ys[1].xs[0].tx_rx[32].e_low_swing_tx  ( .i(\e[0][1][32] ), .c(
        \e_tx[0][1][32] ) );
  low_swing_rx \ys[1].xs[0].tx_rx[33].n_low_swing_rx  ( .i(\s_tx[0][0][33] ), 
        .o(\n[0][1][33] ) );
  low_swing_rx \ys[1].xs[0].tx_rx[33].w_low_swing_rx  ( .i(\e_tx[3][1][33] ), 
        .o(\w[0][1][33] ) );
  low_swing_tx \ys[1].xs[0].tx_rx[33].s_low_swing_tx  ( .i(\s[0][1][33] ), .c(
        \s_tx[0][1][33] ) );
  low_swing_tx \ys[1].xs[0].tx_rx[33].e_low_swing_tx  ( .i(\e[0][1][33] ), .c(
        \e_tx[0][1][33] ) );
  low_swing_rx \ys[1].xs[0].tx_rx[34].n_low_swing_rx  ( .i(\s_tx[0][0][34] ), 
        .o(\n[0][1][34] ) );
  low_swing_rx \ys[1].xs[0].tx_rx[34].w_low_swing_rx  ( .i(\e_tx[3][1][34] ), 
        .o(\w[0][1][34] ) );
  low_swing_tx \ys[1].xs[0].tx_rx[34].s_low_swing_tx  ( .i(\s[0][1][34] ), .c(
        \s_tx[0][1][34] ) );
  low_swing_tx \ys[1].xs[0].tx_rx[34].e_low_swing_tx  ( .i(\e[0][1][34] ), .c(
        \e_tx[0][1][34] ) );
  low_swing_rx \ys[1].xs[0].tx_rx[35].n_low_swing_rx  ( .i(\s_tx[0][0][35] ), 
        .o(\n[0][1][35] ) );
  low_swing_rx \ys[1].xs[0].tx_rx[35].w_low_swing_rx  ( .i(\e_tx[3][1][35] ), 
        .o(\w[0][1][35] ) );
  low_swing_tx \ys[1].xs[0].tx_rx[35].s_low_swing_tx  ( .i(\s[0][1][35] ), .c(
        \s_tx[0][1][35] ) );
  low_swing_tx \ys[1].xs[0].tx_rx[35].e_low_swing_tx  ( .i(\e[0][1][35] ), .c(
        \e_tx[0][1][35] ) );
  low_swing_rx \ys[1].xs[0].tx_rx[36].n_low_swing_rx  ( .i(\s_tx[0][0][36] ), 
        .o(\n[0][1][36] ) );
  low_swing_rx \ys[1].xs[0].tx_rx[36].w_low_swing_rx  ( .i(\e_tx[3][1][36] ), 
        .o(\w[0][1][36] ) );
  low_swing_tx \ys[1].xs[0].tx_rx[36].s_low_swing_tx  ( .i(\s[0][1][36] ), .c(
        \s_tx[0][1][36] ) );
  low_swing_tx \ys[1].xs[0].tx_rx[36].e_low_swing_tx  ( .i(\e[0][1][36] ), .c(
        \e_tx[0][1][36] ) );
  low_swing_rx \ys[1].xs[1].tx_rx[0].n_low_swing_rx  ( .i(\s_tx[1][0][0] ), 
        .o(\n[1][1][0] ) );
  low_swing_rx \ys[1].xs[1].tx_rx[0].w_low_swing_rx  ( .i(\e_tx[0][1][0] ), 
        .o(\w[1][1][0] ) );
  low_swing_tx \ys[1].xs[1].tx_rx[0].s_low_swing_tx  ( .i(\s[1][1][0] ), .c(
        \s_tx[1][1][0] ) );
  low_swing_tx \ys[1].xs[1].tx_rx[0].e_low_swing_tx  ( .i(\e[1][1][0] ), .c(
        \e_tx[1][1][0] ) );
  low_swing_rx \ys[1].xs[1].tx_rx[1].n_low_swing_rx  ( .i(\s_tx[1][0][1] ), 
        .o(\n[1][1][1] ) );
  low_swing_rx \ys[1].xs[1].tx_rx[1].w_low_swing_rx  ( .i(\e_tx[0][1][1] ), 
        .o(\w[1][1][1] ) );
  low_swing_tx \ys[1].xs[1].tx_rx[1].s_low_swing_tx  ( .i(\s[1][1][1] ), .c(
        \s_tx[1][1][1] ) );
  low_swing_tx \ys[1].xs[1].tx_rx[1].e_low_swing_tx  ( .i(\e[1][1][1] ), .c(
        \e_tx[1][1][1] ) );
  low_swing_rx \ys[1].xs[1].tx_rx[2].n_low_swing_rx  ( .i(\s_tx[1][0][2] ), 
        .o(\n[1][1][2] ) );
  low_swing_rx \ys[1].xs[1].tx_rx[2].w_low_swing_rx  ( .i(\e_tx[0][1][2] ), 
        .o(\w[1][1][2] ) );
  low_swing_tx \ys[1].xs[1].tx_rx[2].s_low_swing_tx  ( .i(\s[1][1][2] ), .c(
        \s_tx[1][1][2] ) );
  low_swing_tx \ys[1].xs[1].tx_rx[2].e_low_swing_tx  ( .i(\e[1][1][2] ), .c(
        \e_tx[1][1][2] ) );
  low_swing_rx \ys[1].xs[1].tx_rx[3].n_low_swing_rx  ( .i(\s_tx[1][0][3] ), 
        .o(\n[1][1][3] ) );
  low_swing_rx \ys[1].xs[1].tx_rx[3].w_low_swing_rx  ( .i(\e_tx[0][1][3] ), 
        .o(\w[1][1][3] ) );
  low_swing_tx \ys[1].xs[1].tx_rx[3].s_low_swing_tx  ( .i(\s[1][1][3] ), .c(
        \s_tx[1][1][3] ) );
  low_swing_tx \ys[1].xs[1].tx_rx[3].e_low_swing_tx  ( .i(\e[1][1][3] ), .c(
        \e_tx[1][1][3] ) );
  low_swing_rx \ys[1].xs[1].tx_rx[4].n_low_swing_rx  ( .i(\s_tx[1][0][4] ), 
        .o(\n[1][1][4] ) );
  low_swing_rx \ys[1].xs[1].tx_rx[4].w_low_swing_rx  ( .i(\e_tx[0][1][4] ), 
        .o(\w[1][1][4] ) );
  low_swing_tx \ys[1].xs[1].tx_rx[4].s_low_swing_tx  ( .i(\s[1][1][4] ), .c(
        \s_tx[1][1][4] ) );
  low_swing_tx \ys[1].xs[1].tx_rx[4].e_low_swing_tx  ( .i(\e[1][1][4] ), .c(
        \e_tx[1][1][4] ) );
  low_swing_rx \ys[1].xs[1].tx_rx[5].n_low_swing_rx  ( .i(\s_tx[1][0][5] ), 
        .o(\n[1][1][5] ) );
  low_swing_rx \ys[1].xs[1].tx_rx[5].w_low_swing_rx  ( .i(\e_tx[0][1][5] ), 
        .o(\w[1][1][5] ) );
  low_swing_tx \ys[1].xs[1].tx_rx[5].s_low_swing_tx  ( .i(\s[1][1][5] ), .c(
        \s_tx[1][1][5] ) );
  low_swing_tx \ys[1].xs[1].tx_rx[5].e_low_swing_tx  ( .i(\e[1][1][5] ), .c(
        \e_tx[1][1][5] ) );
  low_swing_rx \ys[1].xs[1].tx_rx[6].n_low_swing_rx  ( .i(\s_tx[1][0][6] ), 
        .o(\n[1][1][6] ) );
  low_swing_rx \ys[1].xs[1].tx_rx[6].w_low_swing_rx  ( .i(\e_tx[0][1][6] ), 
        .o(\w[1][1][6] ) );
  low_swing_tx \ys[1].xs[1].tx_rx[6].s_low_swing_tx  ( .i(\s[1][1][6] ), .c(
        \s_tx[1][1][6] ) );
  low_swing_tx \ys[1].xs[1].tx_rx[6].e_low_swing_tx  ( .i(\e[1][1][6] ), .c(
        \e_tx[1][1][6] ) );
  low_swing_rx \ys[1].xs[1].tx_rx[7].n_low_swing_rx  ( .i(\s_tx[1][0][7] ), 
        .o(\n[1][1][7] ) );
  low_swing_rx \ys[1].xs[1].tx_rx[7].w_low_swing_rx  ( .i(\e_tx[0][1][7] ), 
        .o(\w[1][1][7] ) );
  low_swing_tx \ys[1].xs[1].tx_rx[7].s_low_swing_tx  ( .i(\s[1][1][7] ), .c(
        \s_tx[1][1][7] ) );
  low_swing_tx \ys[1].xs[1].tx_rx[7].e_low_swing_tx  ( .i(\e[1][1][7] ), .c(
        \e_tx[1][1][7] ) );
  low_swing_rx \ys[1].xs[1].tx_rx[8].n_low_swing_rx  ( .i(\s_tx[1][0][8] ), 
        .o(\n[1][1][8] ) );
  low_swing_rx \ys[1].xs[1].tx_rx[8].w_low_swing_rx  ( .i(\e_tx[0][1][8] ), 
        .o(\w[1][1][8] ) );
  low_swing_tx \ys[1].xs[1].tx_rx[8].s_low_swing_tx  ( .i(\s[1][1][8] ), .c(
        \s_tx[1][1][8] ) );
  low_swing_tx \ys[1].xs[1].tx_rx[8].e_low_swing_tx  ( .i(\e[1][1][8] ), .c(
        \e_tx[1][1][8] ) );
  low_swing_rx \ys[1].xs[1].tx_rx[9].n_low_swing_rx  ( .i(\s_tx[1][0][9] ), 
        .o(\n[1][1][9] ) );
  low_swing_rx \ys[1].xs[1].tx_rx[9].w_low_swing_rx  ( .i(\e_tx[0][1][9] ), 
        .o(\w[1][1][9] ) );
  low_swing_tx \ys[1].xs[1].tx_rx[9].s_low_swing_tx  ( .i(\s[1][1][9] ), .c(
        \s_tx[1][1][9] ) );
  low_swing_tx \ys[1].xs[1].tx_rx[9].e_low_swing_tx  ( .i(\e[1][1][9] ), .c(
        \e_tx[1][1][9] ) );
  low_swing_rx \ys[1].xs[1].tx_rx[10].n_low_swing_rx  ( .i(\s_tx[1][0][10] ), 
        .o(\n[1][1][10] ) );
  low_swing_rx \ys[1].xs[1].tx_rx[10].w_low_swing_rx  ( .i(\e_tx[0][1][10] ), 
        .o(\w[1][1][10] ) );
  low_swing_tx \ys[1].xs[1].tx_rx[10].s_low_swing_tx  ( .i(\s[1][1][10] ), .c(
        \s_tx[1][1][10] ) );
  low_swing_tx \ys[1].xs[1].tx_rx[10].e_low_swing_tx  ( .i(\e[1][1][10] ), .c(
        \e_tx[1][1][10] ) );
  low_swing_rx \ys[1].xs[1].tx_rx[11].n_low_swing_rx  ( .i(\s_tx[1][0][11] ), 
        .o(\n[1][1][11] ) );
  low_swing_rx \ys[1].xs[1].tx_rx[11].w_low_swing_rx  ( .i(\e_tx[0][1][11] ), 
        .o(\w[1][1][11] ) );
  low_swing_tx \ys[1].xs[1].tx_rx[11].s_low_swing_tx  ( .i(\s[1][1][11] ), .c(
        \s_tx[1][1][11] ) );
  low_swing_tx \ys[1].xs[1].tx_rx[11].e_low_swing_tx  ( .i(\e[1][1][11] ), .c(
        \e_tx[1][1][11] ) );
  low_swing_rx \ys[1].xs[1].tx_rx[12].n_low_swing_rx  ( .i(\s_tx[1][0][12] ), 
        .o(\n[1][1][12] ) );
  low_swing_rx \ys[1].xs[1].tx_rx[12].w_low_swing_rx  ( .i(\e_tx[0][1][12] ), 
        .o(\w[1][1][12] ) );
  low_swing_tx \ys[1].xs[1].tx_rx[12].s_low_swing_tx  ( .i(\s[1][1][12] ), .c(
        \s_tx[1][1][12] ) );
  low_swing_tx \ys[1].xs[1].tx_rx[12].e_low_swing_tx  ( .i(\e[1][1][12] ), .c(
        \e_tx[1][1][12] ) );
  low_swing_rx \ys[1].xs[1].tx_rx[13].n_low_swing_rx  ( .i(\s_tx[1][0][13] ), 
        .o(\n[1][1][13] ) );
  low_swing_rx \ys[1].xs[1].tx_rx[13].w_low_swing_rx  ( .i(\e_tx[0][1][13] ), 
        .o(\w[1][1][13] ) );
  low_swing_tx \ys[1].xs[1].tx_rx[13].s_low_swing_tx  ( .i(\s[1][1][13] ), .c(
        \s_tx[1][1][13] ) );
  low_swing_tx \ys[1].xs[1].tx_rx[13].e_low_swing_tx  ( .i(\e[1][1][13] ), .c(
        \e_tx[1][1][13] ) );
  low_swing_rx \ys[1].xs[1].tx_rx[14].n_low_swing_rx  ( .i(\s_tx[1][0][14] ), 
        .o(\n[1][1][14] ) );
  low_swing_rx \ys[1].xs[1].tx_rx[14].w_low_swing_rx  ( .i(\e_tx[0][1][14] ), 
        .o(\w[1][1][14] ) );
  low_swing_tx \ys[1].xs[1].tx_rx[14].s_low_swing_tx  ( .i(\s[1][1][14] ), .c(
        \s_tx[1][1][14] ) );
  low_swing_tx \ys[1].xs[1].tx_rx[14].e_low_swing_tx  ( .i(\e[1][1][14] ), .c(
        \e_tx[1][1][14] ) );
  low_swing_rx \ys[1].xs[1].tx_rx[15].n_low_swing_rx  ( .i(\s_tx[1][0][15] ), 
        .o(\n[1][1][15] ) );
  low_swing_rx \ys[1].xs[1].tx_rx[15].w_low_swing_rx  ( .i(\e_tx[0][1][15] ), 
        .o(\w[1][1][15] ) );
  low_swing_tx \ys[1].xs[1].tx_rx[15].s_low_swing_tx  ( .i(\s[1][1][15] ), .c(
        \s_tx[1][1][15] ) );
  low_swing_tx \ys[1].xs[1].tx_rx[15].e_low_swing_tx  ( .i(\e[1][1][15] ), .c(
        \e_tx[1][1][15] ) );
  low_swing_rx \ys[1].xs[1].tx_rx[16].n_low_swing_rx  ( .i(\s_tx[1][0][16] ), 
        .o(\n[1][1][16] ) );
  low_swing_rx \ys[1].xs[1].tx_rx[16].w_low_swing_rx  ( .i(\e_tx[0][1][16] ), 
        .o(\w[1][1][16] ) );
  low_swing_tx \ys[1].xs[1].tx_rx[16].s_low_swing_tx  ( .i(\s[1][1][16] ), .c(
        \s_tx[1][1][16] ) );
  low_swing_tx \ys[1].xs[1].tx_rx[16].e_low_swing_tx  ( .i(\e[1][1][16] ), .c(
        \e_tx[1][1][16] ) );
  low_swing_rx \ys[1].xs[1].tx_rx[17].n_low_swing_rx  ( .i(\s_tx[1][0][17] ), 
        .o(\n[1][1][17] ) );
  low_swing_rx \ys[1].xs[1].tx_rx[17].w_low_swing_rx  ( .i(\e_tx[0][1][17] ), 
        .o(\w[1][1][17] ) );
  low_swing_tx \ys[1].xs[1].tx_rx[17].s_low_swing_tx  ( .i(\s[1][1][17] ), .c(
        \s_tx[1][1][17] ) );
  low_swing_tx \ys[1].xs[1].tx_rx[17].e_low_swing_tx  ( .i(\e[1][1][17] ), .c(
        \e_tx[1][1][17] ) );
  low_swing_rx \ys[1].xs[1].tx_rx[18].n_low_swing_rx  ( .i(\s_tx[1][0][18] ), 
        .o(\n[1][1][18] ) );
  low_swing_rx \ys[1].xs[1].tx_rx[18].w_low_swing_rx  ( .i(\e_tx[0][1][18] ), 
        .o(\w[1][1][18] ) );
  low_swing_tx \ys[1].xs[1].tx_rx[18].s_low_swing_tx  ( .i(\s[1][1][18] ), .c(
        \s_tx[1][1][18] ) );
  low_swing_tx \ys[1].xs[1].tx_rx[18].e_low_swing_tx  ( .i(\e[1][1][18] ), .c(
        \e_tx[1][1][18] ) );
  low_swing_rx \ys[1].xs[1].tx_rx[19].n_low_swing_rx  ( .i(\s_tx[1][0][19] ), 
        .o(\n[1][1][19] ) );
  low_swing_rx \ys[1].xs[1].tx_rx[19].w_low_swing_rx  ( .i(\e_tx[0][1][19] ), 
        .o(\w[1][1][19] ) );
  low_swing_tx \ys[1].xs[1].tx_rx[19].s_low_swing_tx  ( .i(\s[1][1][19] ), .c(
        \s_tx[1][1][19] ) );
  low_swing_tx \ys[1].xs[1].tx_rx[19].e_low_swing_tx  ( .i(\e[1][1][19] ), .c(
        \e_tx[1][1][19] ) );
  low_swing_rx \ys[1].xs[1].tx_rx[20].n_low_swing_rx  ( .i(\s_tx[1][0][20] ), 
        .o(\n[1][1][20] ) );
  low_swing_rx \ys[1].xs[1].tx_rx[20].w_low_swing_rx  ( .i(\e_tx[0][1][20] ), 
        .o(\w[1][1][20] ) );
  low_swing_tx \ys[1].xs[1].tx_rx[20].s_low_swing_tx  ( .i(\s[1][1][20] ), .c(
        \s_tx[1][1][20] ) );
  low_swing_tx \ys[1].xs[1].tx_rx[20].e_low_swing_tx  ( .i(\e[1][1][20] ), .c(
        \e_tx[1][1][20] ) );
  low_swing_rx \ys[1].xs[1].tx_rx[21].n_low_swing_rx  ( .i(\s_tx[1][0][21] ), 
        .o(\n[1][1][21] ) );
  low_swing_rx \ys[1].xs[1].tx_rx[21].w_low_swing_rx  ( .i(\e_tx[0][1][21] ), 
        .o(\w[1][1][21] ) );
  low_swing_tx \ys[1].xs[1].tx_rx[21].s_low_swing_tx  ( .i(\s[1][1][21] ), .c(
        \s_tx[1][1][21] ) );
  low_swing_tx \ys[1].xs[1].tx_rx[21].e_low_swing_tx  ( .i(\e[1][1][21] ), .c(
        \e_tx[1][1][21] ) );
  low_swing_rx \ys[1].xs[1].tx_rx[22].n_low_swing_rx  ( .i(\s_tx[1][0][22] ), 
        .o(\n[1][1][22] ) );
  low_swing_rx \ys[1].xs[1].tx_rx[22].w_low_swing_rx  ( .i(\e_tx[0][1][22] ), 
        .o(\w[1][1][22] ) );
  low_swing_tx \ys[1].xs[1].tx_rx[22].s_low_swing_tx  ( .i(\s[1][1][22] ), .c(
        \s_tx[1][1][22] ) );
  low_swing_tx \ys[1].xs[1].tx_rx[22].e_low_swing_tx  ( .i(\e[1][1][22] ), .c(
        \e_tx[1][1][22] ) );
  low_swing_rx \ys[1].xs[1].tx_rx[23].n_low_swing_rx  ( .i(\s_tx[1][0][23] ), 
        .o(\n[1][1][23] ) );
  low_swing_rx \ys[1].xs[1].tx_rx[23].w_low_swing_rx  ( .i(\e_tx[0][1][23] ), 
        .o(\w[1][1][23] ) );
  low_swing_tx \ys[1].xs[1].tx_rx[23].s_low_swing_tx  ( .i(\s[1][1][23] ), .c(
        \s_tx[1][1][23] ) );
  low_swing_tx \ys[1].xs[1].tx_rx[23].e_low_swing_tx  ( .i(\e[1][1][23] ), .c(
        \e_tx[1][1][23] ) );
  low_swing_rx \ys[1].xs[1].tx_rx[24].n_low_swing_rx  ( .i(\s_tx[1][0][24] ), 
        .o(\n[1][1][24] ) );
  low_swing_rx \ys[1].xs[1].tx_rx[24].w_low_swing_rx  ( .i(\e_tx[0][1][24] ), 
        .o(\w[1][1][24] ) );
  low_swing_tx \ys[1].xs[1].tx_rx[24].s_low_swing_tx  ( .i(\s[1][1][24] ), .c(
        \s_tx[1][1][24] ) );
  low_swing_tx \ys[1].xs[1].tx_rx[24].e_low_swing_tx  ( .i(\e[1][1][24] ), .c(
        \e_tx[1][1][24] ) );
  low_swing_rx \ys[1].xs[1].tx_rx[25].n_low_swing_rx  ( .i(\s_tx[1][0][25] ), 
        .o(\n[1][1][25] ) );
  low_swing_rx \ys[1].xs[1].tx_rx[25].w_low_swing_rx  ( .i(\e_tx[0][1][25] ), 
        .o(\w[1][1][25] ) );
  low_swing_tx \ys[1].xs[1].tx_rx[25].s_low_swing_tx  ( .i(\s[1][1][25] ), .c(
        \s_tx[1][1][25] ) );
  low_swing_tx \ys[1].xs[1].tx_rx[25].e_low_swing_tx  ( .i(\e[1][1][25] ), .c(
        \e_tx[1][1][25] ) );
  low_swing_rx \ys[1].xs[1].tx_rx[26].n_low_swing_rx  ( .i(\s_tx[1][0][26] ), 
        .o(\n[1][1][26] ) );
  low_swing_rx \ys[1].xs[1].tx_rx[26].w_low_swing_rx  ( .i(\e_tx[0][1][26] ), 
        .o(\w[1][1][26] ) );
  low_swing_tx \ys[1].xs[1].tx_rx[26].s_low_swing_tx  ( .i(\s[1][1][26] ), .c(
        \s_tx[1][1][26] ) );
  low_swing_tx \ys[1].xs[1].tx_rx[26].e_low_swing_tx  ( .i(\e[1][1][26] ), .c(
        \e_tx[1][1][26] ) );
  low_swing_rx \ys[1].xs[1].tx_rx[27].n_low_swing_rx  ( .i(\s_tx[1][0][27] ), 
        .o(\n[1][1][27] ) );
  low_swing_rx \ys[1].xs[1].tx_rx[27].w_low_swing_rx  ( .i(\e_tx[0][1][27] ), 
        .o(\w[1][1][27] ) );
  low_swing_tx \ys[1].xs[1].tx_rx[27].s_low_swing_tx  ( .i(\s[1][1][27] ), .c(
        \s_tx[1][1][27] ) );
  low_swing_tx \ys[1].xs[1].tx_rx[27].e_low_swing_tx  ( .i(\e[1][1][27] ), .c(
        \e_tx[1][1][27] ) );
  low_swing_rx \ys[1].xs[1].tx_rx[28].n_low_swing_rx  ( .i(\s_tx[1][0][28] ), 
        .o(\n[1][1][28] ) );
  low_swing_rx \ys[1].xs[1].tx_rx[28].w_low_swing_rx  ( .i(\e_tx[0][1][28] ), 
        .o(\w[1][1][28] ) );
  low_swing_tx \ys[1].xs[1].tx_rx[28].s_low_swing_tx  ( .i(\s[1][1][28] ), .c(
        \s_tx[1][1][28] ) );
  low_swing_tx \ys[1].xs[1].tx_rx[28].e_low_swing_tx  ( .i(\e[1][1][28] ), .c(
        \e_tx[1][1][28] ) );
  low_swing_rx \ys[1].xs[1].tx_rx[29].n_low_swing_rx  ( .i(\s_tx[1][0][29] ), 
        .o(\n[1][1][29] ) );
  low_swing_rx \ys[1].xs[1].tx_rx[29].w_low_swing_rx  ( .i(\e_tx[0][1][29] ), 
        .o(\w[1][1][29] ) );
  low_swing_tx \ys[1].xs[1].tx_rx[29].s_low_swing_tx  ( .i(\s[1][1][29] ), .c(
        \s_tx[1][1][29] ) );
  low_swing_tx \ys[1].xs[1].tx_rx[29].e_low_swing_tx  ( .i(\e[1][1][29] ), .c(
        \e_tx[1][1][29] ) );
  low_swing_rx \ys[1].xs[1].tx_rx[30].n_low_swing_rx  ( .i(\s_tx[1][0][30] ), 
        .o(\n[1][1][30] ) );
  low_swing_rx \ys[1].xs[1].tx_rx[30].w_low_swing_rx  ( .i(\e_tx[0][1][30] ), 
        .o(\w[1][1][30] ) );
  low_swing_tx \ys[1].xs[1].tx_rx[30].s_low_swing_tx  ( .i(\s[1][1][30] ), .c(
        \s_tx[1][1][30] ) );
  low_swing_tx \ys[1].xs[1].tx_rx[30].e_low_swing_tx  ( .i(\e[1][1][30] ), .c(
        \e_tx[1][1][30] ) );
  low_swing_rx \ys[1].xs[1].tx_rx[31].n_low_swing_rx  ( .i(\s_tx[1][0][31] ), 
        .o(\n[1][1][31] ) );
  low_swing_rx \ys[1].xs[1].tx_rx[31].w_low_swing_rx  ( .i(\e_tx[0][1][31] ), 
        .o(\w[1][1][31] ) );
  low_swing_tx \ys[1].xs[1].tx_rx[31].s_low_swing_tx  ( .i(\s[1][1][31] ), .c(
        \s_tx[1][1][31] ) );
  low_swing_tx \ys[1].xs[1].tx_rx[31].e_low_swing_tx  ( .i(\e[1][1][31] ), .c(
        \e_tx[1][1][31] ) );
  low_swing_rx \ys[1].xs[1].tx_rx[32].n_low_swing_rx  ( .i(\s_tx[1][0][32] ), 
        .o(\n[1][1][32] ) );
  low_swing_rx \ys[1].xs[1].tx_rx[32].w_low_swing_rx  ( .i(\e_tx[0][1][32] ), 
        .o(\w[1][1][32] ) );
  low_swing_tx \ys[1].xs[1].tx_rx[32].s_low_swing_tx  ( .i(\s[1][1][32] ), .c(
        \s_tx[1][1][32] ) );
  low_swing_tx \ys[1].xs[1].tx_rx[32].e_low_swing_tx  ( .i(\e[1][1][32] ), .c(
        \e_tx[1][1][32] ) );
  low_swing_rx \ys[1].xs[1].tx_rx[33].n_low_swing_rx  ( .i(\s_tx[1][0][33] ), 
        .o(\n[1][1][33] ) );
  low_swing_rx \ys[1].xs[1].tx_rx[33].w_low_swing_rx  ( .i(\e_tx[0][1][33] ), 
        .o(\w[1][1][33] ) );
  low_swing_tx \ys[1].xs[1].tx_rx[33].s_low_swing_tx  ( .i(\s[1][1][33] ), .c(
        \s_tx[1][1][33] ) );
  low_swing_tx \ys[1].xs[1].tx_rx[33].e_low_swing_tx  ( .i(\e[1][1][33] ), .c(
        \e_tx[1][1][33] ) );
  low_swing_rx \ys[1].xs[1].tx_rx[34].n_low_swing_rx  ( .i(\s_tx[1][0][34] ), 
        .o(\n[1][1][34] ) );
  low_swing_rx \ys[1].xs[1].tx_rx[34].w_low_swing_rx  ( .i(\e_tx[0][1][34] ), 
        .o(\w[1][1][34] ) );
  low_swing_tx \ys[1].xs[1].tx_rx[34].s_low_swing_tx  ( .i(\s[1][1][34] ), .c(
        \s_tx[1][1][34] ) );
  low_swing_tx \ys[1].xs[1].tx_rx[34].e_low_swing_tx  ( .i(\e[1][1][34] ), .c(
        \e_tx[1][1][34] ) );
  low_swing_rx \ys[1].xs[1].tx_rx[35].n_low_swing_rx  ( .i(\s_tx[1][0][35] ), 
        .o(\n[1][1][35] ) );
  low_swing_rx \ys[1].xs[1].tx_rx[35].w_low_swing_rx  ( .i(\e_tx[0][1][35] ), 
        .o(\w[1][1][35] ) );
  low_swing_tx \ys[1].xs[1].tx_rx[35].s_low_swing_tx  ( .i(\s[1][1][35] ), .c(
        \s_tx[1][1][35] ) );
  low_swing_tx \ys[1].xs[1].tx_rx[35].e_low_swing_tx  ( .i(\e[1][1][35] ), .c(
        \e_tx[1][1][35] ) );
  low_swing_rx \ys[1].xs[1].tx_rx[36].n_low_swing_rx  ( .i(\s_tx[1][0][36] ), 
        .o(\n[1][1][36] ) );
  low_swing_rx \ys[1].xs[1].tx_rx[36].w_low_swing_rx  ( .i(\e_tx[0][1][36] ), 
        .o(\w[1][1][36] ) );
  low_swing_tx \ys[1].xs[1].tx_rx[36].s_low_swing_tx  ( .i(\s[1][1][36] ), .c(
        \s_tx[1][1][36] ) );
  low_swing_tx \ys[1].xs[1].tx_rx[36].e_low_swing_tx  ( .i(\e[1][1][36] ), .c(
        \e_tx[1][1][36] ) );
  low_swing_rx \ys[1].xs[2].tx_rx[0].n_low_swing_rx  ( .i(\s_tx[2][0][0] ), 
        .o(\n[2][1][0] ) );
  low_swing_rx \ys[1].xs[2].tx_rx[0].w_low_swing_rx  ( .i(\e_tx[1][1][0] ), 
        .o(\w[2][1][0] ) );
  low_swing_tx \ys[1].xs[2].tx_rx[0].s_low_swing_tx  ( .i(\s[2][1][0] ), .c(
        \s_tx[2][1][0] ) );
  low_swing_tx \ys[1].xs[2].tx_rx[0].e_low_swing_tx  ( .i(\e[2][1][0] ), .c(
        \e_tx[2][1][0] ) );
  low_swing_rx \ys[1].xs[2].tx_rx[1].n_low_swing_rx  ( .i(\s_tx[2][0][1] ), 
        .o(\n[2][1][1] ) );
  low_swing_rx \ys[1].xs[2].tx_rx[1].w_low_swing_rx  ( .i(\e_tx[1][1][1] ), 
        .o(\w[2][1][1] ) );
  low_swing_tx \ys[1].xs[2].tx_rx[1].s_low_swing_tx  ( .i(\s[2][1][1] ), .c(
        \s_tx[2][1][1] ) );
  low_swing_tx \ys[1].xs[2].tx_rx[1].e_low_swing_tx  ( .i(\e[2][1][1] ), .c(
        \e_tx[2][1][1] ) );
  low_swing_rx \ys[1].xs[2].tx_rx[2].n_low_swing_rx  ( .i(\s_tx[2][0][2] ), 
        .o(\n[2][1][2] ) );
  low_swing_rx \ys[1].xs[2].tx_rx[2].w_low_swing_rx  ( .i(\e_tx[1][1][2] ), 
        .o(\w[2][1][2] ) );
  low_swing_tx \ys[1].xs[2].tx_rx[2].s_low_swing_tx  ( .i(\s[2][1][2] ), .c(
        \s_tx[2][1][2] ) );
  low_swing_tx \ys[1].xs[2].tx_rx[2].e_low_swing_tx  ( .i(\e[2][1][2] ), .c(
        \e_tx[2][1][2] ) );
  low_swing_rx \ys[1].xs[2].tx_rx[3].n_low_swing_rx  ( .i(\s_tx[2][0][3] ), 
        .o(\n[2][1][3] ) );
  low_swing_rx \ys[1].xs[2].tx_rx[3].w_low_swing_rx  ( .i(\e_tx[1][1][3] ), 
        .o(\w[2][1][3] ) );
  low_swing_tx \ys[1].xs[2].tx_rx[3].s_low_swing_tx  ( .i(\s[2][1][3] ), .c(
        \s_tx[2][1][3] ) );
  low_swing_tx \ys[1].xs[2].tx_rx[3].e_low_swing_tx  ( .i(\e[2][1][3] ), .c(
        \e_tx[2][1][3] ) );
  low_swing_rx \ys[1].xs[2].tx_rx[4].n_low_swing_rx  ( .i(\s_tx[2][0][4] ), 
        .o(\n[2][1][4] ) );
  low_swing_rx \ys[1].xs[2].tx_rx[4].w_low_swing_rx  ( .i(\e_tx[1][1][4] ), 
        .o(\w[2][1][4] ) );
  low_swing_tx \ys[1].xs[2].tx_rx[4].s_low_swing_tx  ( .i(\s[2][1][4] ), .c(
        \s_tx[2][1][4] ) );
  low_swing_tx \ys[1].xs[2].tx_rx[4].e_low_swing_tx  ( .i(\e[2][1][4] ), .c(
        \e_tx[2][1][4] ) );
  low_swing_rx \ys[1].xs[2].tx_rx[5].n_low_swing_rx  ( .i(\s_tx[2][0][5] ), 
        .o(\n[2][1][5] ) );
  low_swing_rx \ys[1].xs[2].tx_rx[5].w_low_swing_rx  ( .i(\e_tx[1][1][5] ), 
        .o(\w[2][1][5] ) );
  low_swing_tx \ys[1].xs[2].tx_rx[5].s_low_swing_tx  ( .i(\s[2][1][5] ), .c(
        \s_tx[2][1][5] ) );
  low_swing_tx \ys[1].xs[2].tx_rx[5].e_low_swing_tx  ( .i(\e[2][1][5] ), .c(
        \e_tx[2][1][5] ) );
  low_swing_rx \ys[1].xs[2].tx_rx[6].n_low_swing_rx  ( .i(\s_tx[2][0][6] ), 
        .o(\n[2][1][6] ) );
  low_swing_rx \ys[1].xs[2].tx_rx[6].w_low_swing_rx  ( .i(\e_tx[1][1][6] ), 
        .o(\w[2][1][6] ) );
  low_swing_tx \ys[1].xs[2].tx_rx[6].s_low_swing_tx  ( .i(\s[2][1][6] ), .c(
        \s_tx[2][1][6] ) );
  low_swing_tx \ys[1].xs[2].tx_rx[6].e_low_swing_tx  ( .i(\e[2][1][6] ), .c(
        \e_tx[2][1][6] ) );
  low_swing_rx \ys[1].xs[2].tx_rx[7].n_low_swing_rx  ( .i(\s_tx[2][0][7] ), 
        .o(\n[2][1][7] ) );
  low_swing_rx \ys[1].xs[2].tx_rx[7].w_low_swing_rx  ( .i(\e_tx[1][1][7] ), 
        .o(\w[2][1][7] ) );
  low_swing_tx \ys[1].xs[2].tx_rx[7].s_low_swing_tx  ( .i(\s[2][1][7] ), .c(
        \s_tx[2][1][7] ) );
  low_swing_tx \ys[1].xs[2].tx_rx[7].e_low_swing_tx  ( .i(\e[2][1][7] ), .c(
        \e_tx[2][1][7] ) );
  low_swing_rx \ys[1].xs[2].tx_rx[8].n_low_swing_rx  ( .i(\s_tx[2][0][8] ), 
        .o(\n[2][1][8] ) );
  low_swing_rx \ys[1].xs[2].tx_rx[8].w_low_swing_rx  ( .i(\e_tx[1][1][8] ), 
        .o(\w[2][1][8] ) );
  low_swing_tx \ys[1].xs[2].tx_rx[8].s_low_swing_tx  ( .i(\s[2][1][8] ), .c(
        \s_tx[2][1][8] ) );
  low_swing_tx \ys[1].xs[2].tx_rx[8].e_low_swing_tx  ( .i(\e[2][1][8] ), .c(
        \e_tx[2][1][8] ) );
  low_swing_rx \ys[1].xs[2].tx_rx[9].n_low_swing_rx  ( .i(\s_tx[2][0][9] ), 
        .o(\n[2][1][9] ) );
  low_swing_rx \ys[1].xs[2].tx_rx[9].w_low_swing_rx  ( .i(\e_tx[1][1][9] ), 
        .o(\w[2][1][9] ) );
  low_swing_tx \ys[1].xs[2].tx_rx[9].s_low_swing_tx  ( .i(\s[2][1][9] ), .c(
        \s_tx[2][1][9] ) );
  low_swing_tx \ys[1].xs[2].tx_rx[9].e_low_swing_tx  ( .i(\e[2][1][9] ), .c(
        \e_tx[2][1][9] ) );
  low_swing_rx \ys[1].xs[2].tx_rx[10].n_low_swing_rx  ( .i(\s_tx[2][0][10] ), 
        .o(\n[2][1][10] ) );
  low_swing_rx \ys[1].xs[2].tx_rx[10].w_low_swing_rx  ( .i(\e_tx[1][1][10] ), 
        .o(\w[2][1][10] ) );
  low_swing_tx \ys[1].xs[2].tx_rx[10].s_low_swing_tx  ( .i(\s[2][1][10] ), .c(
        \s_tx[2][1][10] ) );
  low_swing_tx \ys[1].xs[2].tx_rx[10].e_low_swing_tx  ( .i(\e[2][1][10] ), .c(
        \e_tx[2][1][10] ) );
  low_swing_rx \ys[1].xs[2].tx_rx[11].n_low_swing_rx  ( .i(\s_tx[2][0][11] ), 
        .o(\n[2][1][11] ) );
  low_swing_rx \ys[1].xs[2].tx_rx[11].w_low_swing_rx  ( .i(\e_tx[1][1][11] ), 
        .o(\w[2][1][11] ) );
  low_swing_tx \ys[1].xs[2].tx_rx[11].s_low_swing_tx  ( .i(\s[2][1][11] ), .c(
        \s_tx[2][1][11] ) );
  low_swing_tx \ys[1].xs[2].tx_rx[11].e_low_swing_tx  ( .i(\e[2][1][11] ), .c(
        \e_tx[2][1][11] ) );
  low_swing_rx \ys[1].xs[2].tx_rx[12].n_low_swing_rx  ( .i(\s_tx[2][0][12] ), 
        .o(\n[2][1][12] ) );
  low_swing_rx \ys[1].xs[2].tx_rx[12].w_low_swing_rx  ( .i(\e_tx[1][1][12] ), 
        .o(\w[2][1][12] ) );
  low_swing_tx \ys[1].xs[2].tx_rx[12].s_low_swing_tx  ( .i(\s[2][1][12] ), .c(
        \s_tx[2][1][12] ) );
  low_swing_tx \ys[1].xs[2].tx_rx[12].e_low_swing_tx  ( .i(\e[2][1][12] ), .c(
        \e_tx[2][1][12] ) );
  low_swing_rx \ys[1].xs[2].tx_rx[13].n_low_swing_rx  ( .i(\s_tx[2][0][13] ), 
        .o(\n[2][1][13] ) );
  low_swing_rx \ys[1].xs[2].tx_rx[13].w_low_swing_rx  ( .i(\e_tx[1][1][13] ), 
        .o(\w[2][1][13] ) );
  low_swing_tx \ys[1].xs[2].tx_rx[13].s_low_swing_tx  ( .i(\s[2][1][13] ), .c(
        \s_tx[2][1][13] ) );
  low_swing_tx \ys[1].xs[2].tx_rx[13].e_low_swing_tx  ( .i(\e[2][1][13] ), .c(
        \e_tx[2][1][13] ) );
  low_swing_rx \ys[1].xs[2].tx_rx[14].n_low_swing_rx  ( .i(\s_tx[2][0][14] ), 
        .o(\n[2][1][14] ) );
  low_swing_rx \ys[1].xs[2].tx_rx[14].w_low_swing_rx  ( .i(\e_tx[1][1][14] ), 
        .o(\w[2][1][14] ) );
  low_swing_tx \ys[1].xs[2].tx_rx[14].s_low_swing_tx  ( .i(\s[2][1][14] ), .c(
        \s_tx[2][1][14] ) );
  low_swing_tx \ys[1].xs[2].tx_rx[14].e_low_swing_tx  ( .i(\e[2][1][14] ), .c(
        \e_tx[2][1][14] ) );
  low_swing_rx \ys[1].xs[2].tx_rx[15].n_low_swing_rx  ( .i(\s_tx[2][0][15] ), 
        .o(\n[2][1][15] ) );
  low_swing_rx \ys[1].xs[2].tx_rx[15].w_low_swing_rx  ( .i(\e_tx[1][1][15] ), 
        .o(\w[2][1][15] ) );
  low_swing_tx \ys[1].xs[2].tx_rx[15].s_low_swing_tx  ( .i(\s[2][1][15] ), .c(
        \s_tx[2][1][15] ) );
  low_swing_tx \ys[1].xs[2].tx_rx[15].e_low_swing_tx  ( .i(\e[2][1][15] ), .c(
        \e_tx[2][1][15] ) );
  low_swing_rx \ys[1].xs[2].tx_rx[16].n_low_swing_rx  ( .i(\s_tx[2][0][16] ), 
        .o(\n[2][1][16] ) );
  low_swing_rx \ys[1].xs[2].tx_rx[16].w_low_swing_rx  ( .i(\e_tx[1][1][16] ), 
        .o(\w[2][1][16] ) );
  low_swing_tx \ys[1].xs[2].tx_rx[16].s_low_swing_tx  ( .i(\s[2][1][16] ), .c(
        \s_tx[2][1][16] ) );
  low_swing_tx \ys[1].xs[2].tx_rx[16].e_low_swing_tx  ( .i(\e[2][1][16] ), .c(
        \e_tx[2][1][16] ) );
  low_swing_rx \ys[1].xs[2].tx_rx[17].n_low_swing_rx  ( .i(\s_tx[2][0][17] ), 
        .o(\n[2][1][17] ) );
  low_swing_rx \ys[1].xs[2].tx_rx[17].w_low_swing_rx  ( .i(\e_tx[1][1][17] ), 
        .o(\w[2][1][17] ) );
  low_swing_tx \ys[1].xs[2].tx_rx[17].s_low_swing_tx  ( .i(\s[2][1][17] ), .c(
        \s_tx[2][1][17] ) );
  low_swing_tx \ys[1].xs[2].tx_rx[17].e_low_swing_tx  ( .i(\e[2][1][17] ), .c(
        \e_tx[2][1][17] ) );
  low_swing_rx \ys[1].xs[2].tx_rx[18].n_low_swing_rx  ( .i(\s_tx[2][0][18] ), 
        .o(\n[2][1][18] ) );
  low_swing_rx \ys[1].xs[2].tx_rx[18].w_low_swing_rx  ( .i(\e_tx[1][1][18] ), 
        .o(\w[2][1][18] ) );
  low_swing_tx \ys[1].xs[2].tx_rx[18].s_low_swing_tx  ( .i(\s[2][1][18] ), .c(
        \s_tx[2][1][18] ) );
  low_swing_tx \ys[1].xs[2].tx_rx[18].e_low_swing_tx  ( .i(\e[2][1][18] ), .c(
        \e_tx[2][1][18] ) );
  low_swing_rx \ys[1].xs[2].tx_rx[19].n_low_swing_rx  ( .i(\s_tx[2][0][19] ), 
        .o(\n[2][1][19] ) );
  low_swing_rx \ys[1].xs[2].tx_rx[19].w_low_swing_rx  ( .i(\e_tx[1][1][19] ), 
        .o(\w[2][1][19] ) );
  low_swing_tx \ys[1].xs[2].tx_rx[19].s_low_swing_tx  ( .i(\s[2][1][19] ), .c(
        \s_tx[2][1][19] ) );
  low_swing_tx \ys[1].xs[2].tx_rx[19].e_low_swing_tx  ( .i(\e[2][1][19] ), .c(
        \e_tx[2][1][19] ) );
  low_swing_rx \ys[1].xs[2].tx_rx[20].n_low_swing_rx  ( .i(\s_tx[2][0][20] ), 
        .o(\n[2][1][20] ) );
  low_swing_rx \ys[1].xs[2].tx_rx[20].w_low_swing_rx  ( .i(\e_tx[1][1][20] ), 
        .o(\w[2][1][20] ) );
  low_swing_tx \ys[1].xs[2].tx_rx[20].s_low_swing_tx  ( .i(\s[2][1][20] ), .c(
        \s_tx[2][1][20] ) );
  low_swing_tx \ys[1].xs[2].tx_rx[20].e_low_swing_tx  ( .i(\e[2][1][20] ), .c(
        \e_tx[2][1][20] ) );
  low_swing_rx \ys[1].xs[2].tx_rx[21].n_low_swing_rx  ( .i(\s_tx[2][0][21] ), 
        .o(\n[2][1][21] ) );
  low_swing_rx \ys[1].xs[2].tx_rx[21].w_low_swing_rx  ( .i(\e_tx[1][1][21] ), 
        .o(\w[2][1][21] ) );
  low_swing_tx \ys[1].xs[2].tx_rx[21].s_low_swing_tx  ( .i(\s[2][1][21] ), .c(
        \s_tx[2][1][21] ) );
  low_swing_tx \ys[1].xs[2].tx_rx[21].e_low_swing_tx  ( .i(\e[2][1][21] ), .c(
        \e_tx[2][1][21] ) );
  low_swing_rx \ys[1].xs[2].tx_rx[22].n_low_swing_rx  ( .i(\s_tx[2][0][22] ), 
        .o(\n[2][1][22] ) );
  low_swing_rx \ys[1].xs[2].tx_rx[22].w_low_swing_rx  ( .i(\e_tx[1][1][22] ), 
        .o(\w[2][1][22] ) );
  low_swing_tx \ys[1].xs[2].tx_rx[22].s_low_swing_tx  ( .i(\s[2][1][22] ), .c(
        \s_tx[2][1][22] ) );
  low_swing_tx \ys[1].xs[2].tx_rx[22].e_low_swing_tx  ( .i(\e[2][1][22] ), .c(
        \e_tx[2][1][22] ) );
  low_swing_rx \ys[1].xs[2].tx_rx[23].n_low_swing_rx  ( .i(\s_tx[2][0][23] ), 
        .o(\n[2][1][23] ) );
  low_swing_rx \ys[1].xs[2].tx_rx[23].w_low_swing_rx  ( .i(\e_tx[1][1][23] ), 
        .o(\w[2][1][23] ) );
  low_swing_tx \ys[1].xs[2].tx_rx[23].s_low_swing_tx  ( .i(\s[2][1][23] ), .c(
        \s_tx[2][1][23] ) );
  low_swing_tx \ys[1].xs[2].tx_rx[23].e_low_swing_tx  ( .i(\e[2][1][23] ), .c(
        \e_tx[2][1][23] ) );
  low_swing_rx \ys[1].xs[2].tx_rx[24].n_low_swing_rx  ( .i(\s_tx[2][0][24] ), 
        .o(\n[2][1][24] ) );
  low_swing_rx \ys[1].xs[2].tx_rx[24].w_low_swing_rx  ( .i(\e_tx[1][1][24] ), 
        .o(\w[2][1][24] ) );
  low_swing_tx \ys[1].xs[2].tx_rx[24].s_low_swing_tx  ( .i(\s[2][1][24] ), .c(
        \s_tx[2][1][24] ) );
  low_swing_tx \ys[1].xs[2].tx_rx[24].e_low_swing_tx  ( .i(\e[2][1][24] ), .c(
        \e_tx[2][1][24] ) );
  low_swing_rx \ys[1].xs[2].tx_rx[25].n_low_swing_rx  ( .i(\s_tx[2][0][25] ), 
        .o(\n[2][1][25] ) );
  low_swing_rx \ys[1].xs[2].tx_rx[25].w_low_swing_rx  ( .i(\e_tx[1][1][25] ), 
        .o(\w[2][1][25] ) );
  low_swing_tx \ys[1].xs[2].tx_rx[25].s_low_swing_tx  ( .i(\s[2][1][25] ), .c(
        \s_tx[2][1][25] ) );
  low_swing_tx \ys[1].xs[2].tx_rx[25].e_low_swing_tx  ( .i(\e[2][1][25] ), .c(
        \e_tx[2][1][25] ) );
  low_swing_rx \ys[1].xs[2].tx_rx[26].n_low_swing_rx  ( .i(\s_tx[2][0][26] ), 
        .o(\n[2][1][26] ) );
  low_swing_rx \ys[1].xs[2].tx_rx[26].w_low_swing_rx  ( .i(\e_tx[1][1][26] ), 
        .o(\w[2][1][26] ) );
  low_swing_tx \ys[1].xs[2].tx_rx[26].s_low_swing_tx  ( .i(\s[2][1][26] ), .c(
        \s_tx[2][1][26] ) );
  low_swing_tx \ys[1].xs[2].tx_rx[26].e_low_swing_tx  ( .i(\e[2][1][26] ), .c(
        \e_tx[2][1][26] ) );
  low_swing_rx \ys[1].xs[2].tx_rx[27].n_low_swing_rx  ( .i(\s_tx[2][0][27] ), 
        .o(\n[2][1][27] ) );
  low_swing_rx \ys[1].xs[2].tx_rx[27].w_low_swing_rx  ( .i(\e_tx[1][1][27] ), 
        .o(\w[2][1][27] ) );
  low_swing_tx \ys[1].xs[2].tx_rx[27].s_low_swing_tx  ( .i(\s[2][1][27] ), .c(
        \s_tx[2][1][27] ) );
  low_swing_tx \ys[1].xs[2].tx_rx[27].e_low_swing_tx  ( .i(\e[2][1][27] ), .c(
        \e_tx[2][1][27] ) );
  low_swing_rx \ys[1].xs[2].tx_rx[28].n_low_swing_rx  ( .i(\s_tx[2][0][28] ), 
        .o(\n[2][1][28] ) );
  low_swing_rx \ys[1].xs[2].tx_rx[28].w_low_swing_rx  ( .i(\e_tx[1][1][28] ), 
        .o(\w[2][1][28] ) );
  low_swing_tx \ys[1].xs[2].tx_rx[28].s_low_swing_tx  ( .i(\s[2][1][28] ), .c(
        \s_tx[2][1][28] ) );
  low_swing_tx \ys[1].xs[2].tx_rx[28].e_low_swing_tx  ( .i(\e[2][1][28] ), .c(
        \e_tx[2][1][28] ) );
  low_swing_rx \ys[1].xs[2].tx_rx[29].n_low_swing_rx  ( .i(\s_tx[2][0][29] ), 
        .o(\n[2][1][29] ) );
  low_swing_rx \ys[1].xs[2].tx_rx[29].w_low_swing_rx  ( .i(\e_tx[1][1][29] ), 
        .o(\w[2][1][29] ) );
  low_swing_tx \ys[1].xs[2].tx_rx[29].s_low_swing_tx  ( .i(\s[2][1][29] ), .c(
        \s_tx[2][1][29] ) );
  low_swing_tx \ys[1].xs[2].tx_rx[29].e_low_swing_tx  ( .i(\e[2][1][29] ), .c(
        \e_tx[2][1][29] ) );
  low_swing_rx \ys[1].xs[2].tx_rx[30].n_low_swing_rx  ( .i(\s_tx[2][0][30] ), 
        .o(\n[2][1][30] ) );
  low_swing_rx \ys[1].xs[2].tx_rx[30].w_low_swing_rx  ( .i(\e_tx[1][1][30] ), 
        .o(\w[2][1][30] ) );
  low_swing_tx \ys[1].xs[2].tx_rx[30].s_low_swing_tx  ( .i(\s[2][1][30] ), .c(
        \s_tx[2][1][30] ) );
  low_swing_tx \ys[1].xs[2].tx_rx[30].e_low_swing_tx  ( .i(\e[2][1][30] ), .c(
        \e_tx[2][1][30] ) );
  low_swing_rx \ys[1].xs[2].tx_rx[31].n_low_swing_rx  ( .i(\s_tx[2][0][31] ), 
        .o(\n[2][1][31] ) );
  low_swing_rx \ys[1].xs[2].tx_rx[31].w_low_swing_rx  ( .i(\e_tx[1][1][31] ), 
        .o(\w[2][1][31] ) );
  low_swing_tx \ys[1].xs[2].tx_rx[31].s_low_swing_tx  ( .i(\s[2][1][31] ), .c(
        \s_tx[2][1][31] ) );
  low_swing_tx \ys[1].xs[2].tx_rx[31].e_low_swing_tx  ( .i(\e[2][1][31] ), .c(
        \e_tx[2][1][31] ) );
  low_swing_rx \ys[1].xs[2].tx_rx[32].n_low_swing_rx  ( .i(\s_tx[2][0][32] ), 
        .o(\n[2][1][32] ) );
  low_swing_rx \ys[1].xs[2].tx_rx[32].w_low_swing_rx  ( .i(\e_tx[1][1][32] ), 
        .o(\w[2][1][32] ) );
  low_swing_tx \ys[1].xs[2].tx_rx[32].s_low_swing_tx  ( .i(\s[2][1][32] ), .c(
        \s_tx[2][1][32] ) );
  low_swing_tx \ys[1].xs[2].tx_rx[32].e_low_swing_tx  ( .i(\e[2][1][32] ), .c(
        \e_tx[2][1][32] ) );
  low_swing_rx \ys[1].xs[2].tx_rx[33].n_low_swing_rx  ( .i(\s_tx[2][0][33] ), 
        .o(\n[2][1][33] ) );
  low_swing_rx \ys[1].xs[2].tx_rx[33].w_low_swing_rx  ( .i(\e_tx[1][1][33] ), 
        .o(\w[2][1][33] ) );
  low_swing_tx \ys[1].xs[2].tx_rx[33].s_low_swing_tx  ( .i(\s[2][1][33] ), .c(
        \s_tx[2][1][33] ) );
  low_swing_tx \ys[1].xs[2].tx_rx[33].e_low_swing_tx  ( .i(\e[2][1][33] ), .c(
        \e_tx[2][1][33] ) );
  low_swing_rx \ys[1].xs[2].tx_rx[34].n_low_swing_rx  ( .i(\s_tx[2][0][34] ), 
        .o(\n[2][1][34] ) );
  low_swing_rx \ys[1].xs[2].tx_rx[34].w_low_swing_rx  ( .i(\e_tx[1][1][34] ), 
        .o(\w[2][1][34] ) );
  low_swing_tx \ys[1].xs[2].tx_rx[34].s_low_swing_tx  ( .i(\s[2][1][34] ), .c(
        \s_tx[2][1][34] ) );
  low_swing_tx \ys[1].xs[2].tx_rx[34].e_low_swing_tx  ( .i(\e[2][1][34] ), .c(
        \e_tx[2][1][34] ) );
  low_swing_rx \ys[1].xs[2].tx_rx[35].n_low_swing_rx  ( .i(\s_tx[2][0][35] ), 
        .o(\n[2][1][35] ) );
  low_swing_rx \ys[1].xs[2].tx_rx[35].w_low_swing_rx  ( .i(\e_tx[1][1][35] ), 
        .o(\w[2][1][35] ) );
  low_swing_tx \ys[1].xs[2].tx_rx[35].s_low_swing_tx  ( .i(\s[2][1][35] ), .c(
        \s_tx[2][1][35] ) );
  low_swing_tx \ys[1].xs[2].tx_rx[35].e_low_swing_tx  ( .i(\e[2][1][35] ), .c(
        \e_tx[2][1][35] ) );
  low_swing_rx \ys[1].xs[2].tx_rx[36].n_low_swing_rx  ( .i(\s_tx[2][0][36] ), 
        .o(\n[2][1][36] ) );
  low_swing_rx \ys[1].xs[2].tx_rx[36].w_low_swing_rx  ( .i(\e_tx[1][1][36] ), 
        .o(\w[2][1][36] ) );
  low_swing_tx \ys[1].xs[2].tx_rx[36].s_low_swing_tx  ( .i(\s[2][1][36] ), .c(
        \s_tx[2][1][36] ) );
  low_swing_tx \ys[1].xs[2].tx_rx[36].e_low_swing_tx  ( .i(\e[2][1][36] ), .c(
        \e_tx[2][1][36] ) );
  low_swing_rx \ys[1].xs[3].tx_rx[0].n_low_swing_rx  ( .i(\s_tx[3][0][0] ), 
        .o(\n[3][1][0] ) );
  low_swing_rx \ys[1].xs[3].tx_rx[0].w_low_swing_rx  ( .i(\e_tx[2][1][0] ), 
        .o(\w[3][1][0] ) );
  low_swing_tx \ys[1].xs[3].tx_rx[0].s_low_swing_tx  ( .i(\s[3][1][0] ), .c(
        \s_tx[3][1][0] ) );
  low_swing_tx \ys[1].xs[3].tx_rx[0].e_low_swing_tx  ( .i(\e[3][1][0] ), .c(
        \e_tx[3][1][0] ) );
  low_swing_rx \ys[1].xs[3].tx_rx[1].n_low_swing_rx  ( .i(\s_tx[3][0][1] ), 
        .o(\n[3][1][1] ) );
  low_swing_rx \ys[1].xs[3].tx_rx[1].w_low_swing_rx  ( .i(\e_tx[2][1][1] ), 
        .o(\w[3][1][1] ) );
  low_swing_tx \ys[1].xs[3].tx_rx[1].s_low_swing_tx  ( .i(\s[3][1][1] ), .c(
        \s_tx[3][1][1] ) );
  low_swing_tx \ys[1].xs[3].tx_rx[1].e_low_swing_tx  ( .i(\e[3][1][1] ), .c(
        \e_tx[3][1][1] ) );
  low_swing_rx \ys[1].xs[3].tx_rx[2].n_low_swing_rx  ( .i(\s_tx[3][0][2] ), 
        .o(\n[3][1][2] ) );
  low_swing_rx \ys[1].xs[3].tx_rx[2].w_low_swing_rx  ( .i(\e_tx[2][1][2] ), 
        .o(\w[3][1][2] ) );
  low_swing_tx \ys[1].xs[3].tx_rx[2].s_low_swing_tx  ( .i(\s[3][1][2] ), .c(
        \s_tx[3][1][2] ) );
  low_swing_tx \ys[1].xs[3].tx_rx[2].e_low_swing_tx  ( .i(\e[3][1][2] ), .c(
        \e_tx[3][1][2] ) );
  low_swing_rx \ys[1].xs[3].tx_rx[3].n_low_swing_rx  ( .i(\s_tx[3][0][3] ), 
        .o(\n[3][1][3] ) );
  low_swing_rx \ys[1].xs[3].tx_rx[3].w_low_swing_rx  ( .i(\e_tx[2][1][3] ), 
        .o(\w[3][1][3] ) );
  low_swing_tx \ys[1].xs[3].tx_rx[3].s_low_swing_tx  ( .i(\s[3][1][3] ), .c(
        \s_tx[3][1][3] ) );
  low_swing_tx \ys[1].xs[3].tx_rx[3].e_low_swing_tx  ( .i(\e[3][1][3] ), .c(
        \e_tx[3][1][3] ) );
  low_swing_rx \ys[1].xs[3].tx_rx[4].n_low_swing_rx  ( .i(\s_tx[3][0][4] ), 
        .o(\n[3][1][4] ) );
  low_swing_rx \ys[1].xs[3].tx_rx[4].w_low_swing_rx  ( .i(\e_tx[2][1][4] ), 
        .o(\w[3][1][4] ) );
  low_swing_tx \ys[1].xs[3].tx_rx[4].s_low_swing_tx  ( .i(\s[3][1][4] ), .c(
        \s_tx[3][1][4] ) );
  low_swing_tx \ys[1].xs[3].tx_rx[4].e_low_swing_tx  ( .i(\e[3][1][4] ), .c(
        \e_tx[3][1][4] ) );
  low_swing_rx \ys[1].xs[3].tx_rx[5].n_low_swing_rx  ( .i(\s_tx[3][0][5] ), 
        .o(\n[3][1][5] ) );
  low_swing_rx \ys[1].xs[3].tx_rx[5].w_low_swing_rx  ( .i(\e_tx[2][1][5] ), 
        .o(\w[3][1][5] ) );
  low_swing_tx \ys[1].xs[3].tx_rx[5].s_low_swing_tx  ( .i(\s[3][1][5] ), .c(
        \s_tx[3][1][5] ) );
  low_swing_tx \ys[1].xs[3].tx_rx[5].e_low_swing_tx  ( .i(\e[3][1][5] ), .c(
        \e_tx[3][1][5] ) );
  low_swing_rx \ys[1].xs[3].tx_rx[6].n_low_swing_rx  ( .i(\s_tx[3][0][6] ), 
        .o(\n[3][1][6] ) );
  low_swing_rx \ys[1].xs[3].tx_rx[6].w_low_swing_rx  ( .i(\e_tx[2][1][6] ), 
        .o(\w[3][1][6] ) );
  low_swing_tx \ys[1].xs[3].tx_rx[6].s_low_swing_tx  ( .i(\s[3][1][6] ), .c(
        \s_tx[3][1][6] ) );
  low_swing_tx \ys[1].xs[3].tx_rx[6].e_low_swing_tx  ( .i(\e[3][1][6] ), .c(
        \e_tx[3][1][6] ) );
  low_swing_rx \ys[1].xs[3].tx_rx[7].n_low_swing_rx  ( .i(\s_tx[3][0][7] ), 
        .o(\n[3][1][7] ) );
  low_swing_rx \ys[1].xs[3].tx_rx[7].w_low_swing_rx  ( .i(\e_tx[2][1][7] ), 
        .o(\w[3][1][7] ) );
  low_swing_tx \ys[1].xs[3].tx_rx[7].s_low_swing_tx  ( .i(\s[3][1][7] ), .c(
        \s_tx[3][1][7] ) );
  low_swing_tx \ys[1].xs[3].tx_rx[7].e_low_swing_tx  ( .i(\e[3][1][7] ), .c(
        \e_tx[3][1][7] ) );
  low_swing_rx \ys[1].xs[3].tx_rx[8].n_low_swing_rx  ( .i(\s_tx[3][0][8] ), 
        .o(\n[3][1][8] ) );
  low_swing_rx \ys[1].xs[3].tx_rx[8].w_low_swing_rx  ( .i(\e_tx[2][1][8] ), 
        .o(\w[3][1][8] ) );
  low_swing_tx \ys[1].xs[3].tx_rx[8].s_low_swing_tx  ( .i(\s[3][1][8] ), .c(
        \s_tx[3][1][8] ) );
  low_swing_tx \ys[1].xs[3].tx_rx[8].e_low_swing_tx  ( .i(\e[3][1][8] ), .c(
        \e_tx[3][1][8] ) );
  low_swing_rx \ys[1].xs[3].tx_rx[9].n_low_swing_rx  ( .i(\s_tx[3][0][9] ), 
        .o(\n[3][1][9] ) );
  low_swing_rx \ys[1].xs[3].tx_rx[9].w_low_swing_rx  ( .i(\e_tx[2][1][9] ), 
        .o(\w[3][1][9] ) );
  low_swing_tx \ys[1].xs[3].tx_rx[9].s_low_swing_tx  ( .i(\s[3][1][9] ), .c(
        \s_tx[3][1][9] ) );
  low_swing_tx \ys[1].xs[3].tx_rx[9].e_low_swing_tx  ( .i(\e[3][1][9] ), .c(
        \e_tx[3][1][9] ) );
  low_swing_rx \ys[1].xs[3].tx_rx[10].n_low_swing_rx  ( .i(\s_tx[3][0][10] ), 
        .o(\n[3][1][10] ) );
  low_swing_rx \ys[1].xs[3].tx_rx[10].w_low_swing_rx  ( .i(\e_tx[2][1][10] ), 
        .o(\w[3][1][10] ) );
  low_swing_tx \ys[1].xs[3].tx_rx[10].s_low_swing_tx  ( .i(\s[3][1][10] ), .c(
        \s_tx[3][1][10] ) );
  low_swing_tx \ys[1].xs[3].tx_rx[10].e_low_swing_tx  ( .i(\e[3][1][10] ), .c(
        \e_tx[3][1][10] ) );
  low_swing_rx \ys[1].xs[3].tx_rx[11].n_low_swing_rx  ( .i(\s_tx[3][0][11] ), 
        .o(\n[3][1][11] ) );
  low_swing_rx \ys[1].xs[3].tx_rx[11].w_low_swing_rx  ( .i(\e_tx[2][1][11] ), 
        .o(\w[3][1][11] ) );
  low_swing_tx \ys[1].xs[3].tx_rx[11].s_low_swing_tx  ( .i(\s[3][1][11] ), .c(
        \s_tx[3][1][11] ) );
  low_swing_tx \ys[1].xs[3].tx_rx[11].e_low_swing_tx  ( .i(\e[3][1][11] ), .c(
        \e_tx[3][1][11] ) );
  low_swing_rx \ys[1].xs[3].tx_rx[12].n_low_swing_rx  ( .i(\s_tx[3][0][12] ), 
        .o(\n[3][1][12] ) );
  low_swing_rx \ys[1].xs[3].tx_rx[12].w_low_swing_rx  ( .i(\e_tx[2][1][12] ), 
        .o(\w[3][1][12] ) );
  low_swing_tx \ys[1].xs[3].tx_rx[12].s_low_swing_tx  ( .i(\s[3][1][12] ), .c(
        \s_tx[3][1][12] ) );
  low_swing_tx \ys[1].xs[3].tx_rx[12].e_low_swing_tx  ( .i(\e[3][1][12] ), .c(
        \e_tx[3][1][12] ) );
  low_swing_rx \ys[1].xs[3].tx_rx[13].n_low_swing_rx  ( .i(\s_tx[3][0][13] ), 
        .o(\n[3][1][13] ) );
  low_swing_rx \ys[1].xs[3].tx_rx[13].w_low_swing_rx  ( .i(\e_tx[2][1][13] ), 
        .o(\w[3][1][13] ) );
  low_swing_tx \ys[1].xs[3].tx_rx[13].s_low_swing_tx  ( .i(\s[3][1][13] ), .c(
        \s_tx[3][1][13] ) );
  low_swing_tx \ys[1].xs[3].tx_rx[13].e_low_swing_tx  ( .i(\e[3][1][13] ), .c(
        \e_tx[3][1][13] ) );
  low_swing_rx \ys[1].xs[3].tx_rx[14].n_low_swing_rx  ( .i(\s_tx[3][0][14] ), 
        .o(\n[3][1][14] ) );
  low_swing_rx \ys[1].xs[3].tx_rx[14].w_low_swing_rx  ( .i(\e_tx[2][1][14] ), 
        .o(\w[3][1][14] ) );
  low_swing_tx \ys[1].xs[3].tx_rx[14].s_low_swing_tx  ( .i(\s[3][1][14] ), .c(
        \s_tx[3][1][14] ) );
  low_swing_tx \ys[1].xs[3].tx_rx[14].e_low_swing_tx  ( .i(\e[3][1][14] ), .c(
        \e_tx[3][1][14] ) );
  low_swing_rx \ys[1].xs[3].tx_rx[15].n_low_swing_rx  ( .i(\s_tx[3][0][15] ), 
        .o(\n[3][1][15] ) );
  low_swing_rx \ys[1].xs[3].tx_rx[15].w_low_swing_rx  ( .i(\e_tx[2][1][15] ), 
        .o(\w[3][1][15] ) );
  low_swing_tx \ys[1].xs[3].tx_rx[15].s_low_swing_tx  ( .i(\s[3][1][15] ), .c(
        \s_tx[3][1][15] ) );
  low_swing_tx \ys[1].xs[3].tx_rx[15].e_low_swing_tx  ( .i(\e[3][1][15] ), .c(
        \e_tx[3][1][15] ) );
  low_swing_rx \ys[1].xs[3].tx_rx[16].n_low_swing_rx  ( .i(\s_tx[3][0][16] ), 
        .o(\n[3][1][16] ) );
  low_swing_rx \ys[1].xs[3].tx_rx[16].w_low_swing_rx  ( .i(\e_tx[2][1][16] ), 
        .o(\w[3][1][16] ) );
  low_swing_tx \ys[1].xs[3].tx_rx[16].s_low_swing_tx  ( .i(\s[3][1][16] ), .c(
        \s_tx[3][1][16] ) );
  low_swing_tx \ys[1].xs[3].tx_rx[16].e_low_swing_tx  ( .i(\e[3][1][16] ), .c(
        \e_tx[3][1][16] ) );
  low_swing_rx \ys[1].xs[3].tx_rx[17].n_low_swing_rx  ( .i(\s_tx[3][0][17] ), 
        .o(\n[3][1][17] ) );
  low_swing_rx \ys[1].xs[3].tx_rx[17].w_low_swing_rx  ( .i(\e_tx[2][1][17] ), 
        .o(\w[3][1][17] ) );
  low_swing_tx \ys[1].xs[3].tx_rx[17].s_low_swing_tx  ( .i(\s[3][1][17] ), .c(
        \s_tx[3][1][17] ) );
  low_swing_tx \ys[1].xs[3].tx_rx[17].e_low_swing_tx  ( .i(\e[3][1][17] ), .c(
        \e_tx[3][1][17] ) );
  low_swing_rx \ys[1].xs[3].tx_rx[18].n_low_swing_rx  ( .i(\s_tx[3][0][18] ), 
        .o(\n[3][1][18] ) );
  low_swing_rx \ys[1].xs[3].tx_rx[18].w_low_swing_rx  ( .i(\e_tx[2][1][18] ), 
        .o(\w[3][1][18] ) );
  low_swing_tx \ys[1].xs[3].tx_rx[18].s_low_swing_tx  ( .i(\s[3][1][18] ), .c(
        \s_tx[3][1][18] ) );
  low_swing_tx \ys[1].xs[3].tx_rx[18].e_low_swing_tx  ( .i(\e[3][1][18] ), .c(
        \e_tx[3][1][18] ) );
  low_swing_rx \ys[1].xs[3].tx_rx[19].n_low_swing_rx  ( .i(\s_tx[3][0][19] ), 
        .o(\n[3][1][19] ) );
  low_swing_rx \ys[1].xs[3].tx_rx[19].w_low_swing_rx  ( .i(\e_tx[2][1][19] ), 
        .o(\w[3][1][19] ) );
  low_swing_tx \ys[1].xs[3].tx_rx[19].s_low_swing_tx  ( .i(\s[3][1][19] ), .c(
        \s_tx[3][1][19] ) );
  low_swing_tx \ys[1].xs[3].tx_rx[19].e_low_swing_tx  ( .i(\e[3][1][19] ), .c(
        \e_tx[3][1][19] ) );
  low_swing_rx \ys[1].xs[3].tx_rx[20].n_low_swing_rx  ( .i(\s_tx[3][0][20] ), 
        .o(\n[3][1][20] ) );
  low_swing_rx \ys[1].xs[3].tx_rx[20].w_low_swing_rx  ( .i(\e_tx[2][1][20] ), 
        .o(\w[3][1][20] ) );
  low_swing_tx \ys[1].xs[3].tx_rx[20].s_low_swing_tx  ( .i(\s[3][1][20] ), .c(
        \s_tx[3][1][20] ) );
  low_swing_tx \ys[1].xs[3].tx_rx[20].e_low_swing_tx  ( .i(\e[3][1][20] ), .c(
        \e_tx[3][1][20] ) );
  low_swing_rx \ys[1].xs[3].tx_rx[21].n_low_swing_rx  ( .i(\s_tx[3][0][21] ), 
        .o(\n[3][1][21] ) );
  low_swing_rx \ys[1].xs[3].tx_rx[21].w_low_swing_rx  ( .i(\e_tx[2][1][21] ), 
        .o(\w[3][1][21] ) );
  low_swing_tx \ys[1].xs[3].tx_rx[21].s_low_swing_tx  ( .i(\s[3][1][21] ), .c(
        \s_tx[3][1][21] ) );
  low_swing_tx \ys[1].xs[3].tx_rx[21].e_low_swing_tx  ( .i(\e[3][1][21] ), .c(
        \e_tx[3][1][21] ) );
  low_swing_rx \ys[1].xs[3].tx_rx[22].n_low_swing_rx  ( .i(\s_tx[3][0][22] ), 
        .o(\n[3][1][22] ) );
  low_swing_rx \ys[1].xs[3].tx_rx[22].w_low_swing_rx  ( .i(\e_tx[2][1][22] ), 
        .o(\w[3][1][22] ) );
  low_swing_tx \ys[1].xs[3].tx_rx[22].s_low_swing_tx  ( .i(\s[3][1][22] ), .c(
        \s_tx[3][1][22] ) );
  low_swing_tx \ys[1].xs[3].tx_rx[22].e_low_swing_tx  ( .i(\e[3][1][22] ), .c(
        \e_tx[3][1][22] ) );
  low_swing_rx \ys[1].xs[3].tx_rx[23].n_low_swing_rx  ( .i(\s_tx[3][0][23] ), 
        .o(\n[3][1][23] ) );
  low_swing_rx \ys[1].xs[3].tx_rx[23].w_low_swing_rx  ( .i(\e_tx[2][1][23] ), 
        .o(\w[3][1][23] ) );
  low_swing_tx \ys[1].xs[3].tx_rx[23].s_low_swing_tx  ( .i(\s[3][1][23] ), .c(
        \s_tx[3][1][23] ) );
  low_swing_tx \ys[1].xs[3].tx_rx[23].e_low_swing_tx  ( .i(\e[3][1][23] ), .c(
        \e_tx[3][1][23] ) );
  low_swing_rx \ys[1].xs[3].tx_rx[24].n_low_swing_rx  ( .i(\s_tx[3][0][24] ), 
        .o(\n[3][1][24] ) );
  low_swing_rx \ys[1].xs[3].tx_rx[24].w_low_swing_rx  ( .i(\e_tx[2][1][24] ), 
        .o(\w[3][1][24] ) );
  low_swing_tx \ys[1].xs[3].tx_rx[24].s_low_swing_tx  ( .i(\s[3][1][24] ), .c(
        \s_tx[3][1][24] ) );
  low_swing_tx \ys[1].xs[3].tx_rx[24].e_low_swing_tx  ( .i(\e[3][1][24] ), .c(
        \e_tx[3][1][24] ) );
  low_swing_rx \ys[1].xs[3].tx_rx[25].n_low_swing_rx  ( .i(\s_tx[3][0][25] ), 
        .o(\n[3][1][25] ) );
  low_swing_rx \ys[1].xs[3].tx_rx[25].w_low_swing_rx  ( .i(\e_tx[2][1][25] ), 
        .o(\w[3][1][25] ) );
  low_swing_tx \ys[1].xs[3].tx_rx[25].s_low_swing_tx  ( .i(\s[3][1][25] ), .c(
        \s_tx[3][1][25] ) );
  low_swing_tx \ys[1].xs[3].tx_rx[25].e_low_swing_tx  ( .i(\e[3][1][25] ), .c(
        \e_tx[3][1][25] ) );
  low_swing_rx \ys[1].xs[3].tx_rx[26].n_low_swing_rx  ( .i(\s_tx[3][0][26] ), 
        .o(\n[3][1][26] ) );
  low_swing_rx \ys[1].xs[3].tx_rx[26].w_low_swing_rx  ( .i(\e_tx[2][1][26] ), 
        .o(\w[3][1][26] ) );
  low_swing_tx \ys[1].xs[3].tx_rx[26].s_low_swing_tx  ( .i(\s[3][1][26] ), .c(
        \s_tx[3][1][26] ) );
  low_swing_tx \ys[1].xs[3].tx_rx[26].e_low_swing_tx  ( .i(\e[3][1][26] ), .c(
        \e_tx[3][1][26] ) );
  low_swing_rx \ys[1].xs[3].tx_rx[27].n_low_swing_rx  ( .i(\s_tx[3][0][27] ), 
        .o(\n[3][1][27] ) );
  low_swing_rx \ys[1].xs[3].tx_rx[27].w_low_swing_rx  ( .i(\e_tx[2][1][27] ), 
        .o(\w[3][1][27] ) );
  low_swing_tx \ys[1].xs[3].tx_rx[27].s_low_swing_tx  ( .i(\s[3][1][27] ), .c(
        \s_tx[3][1][27] ) );
  low_swing_tx \ys[1].xs[3].tx_rx[27].e_low_swing_tx  ( .i(\e[3][1][27] ), .c(
        \e_tx[3][1][27] ) );
  low_swing_rx \ys[1].xs[3].tx_rx[28].n_low_swing_rx  ( .i(\s_tx[3][0][28] ), 
        .o(\n[3][1][28] ) );
  low_swing_rx \ys[1].xs[3].tx_rx[28].w_low_swing_rx  ( .i(\e_tx[2][1][28] ), 
        .o(\w[3][1][28] ) );
  low_swing_tx \ys[1].xs[3].tx_rx[28].s_low_swing_tx  ( .i(\s[3][1][28] ), .c(
        \s_tx[3][1][28] ) );
  low_swing_tx \ys[1].xs[3].tx_rx[28].e_low_swing_tx  ( .i(\e[3][1][28] ), .c(
        \e_tx[3][1][28] ) );
  low_swing_rx \ys[1].xs[3].tx_rx[29].n_low_swing_rx  ( .i(\s_tx[3][0][29] ), 
        .o(\n[3][1][29] ) );
  low_swing_rx \ys[1].xs[3].tx_rx[29].w_low_swing_rx  ( .i(\e_tx[2][1][29] ), 
        .o(\w[3][1][29] ) );
  low_swing_tx \ys[1].xs[3].tx_rx[29].s_low_swing_tx  ( .i(\s[3][1][29] ), .c(
        \s_tx[3][1][29] ) );
  low_swing_tx \ys[1].xs[3].tx_rx[29].e_low_swing_tx  ( .i(\e[3][1][29] ), .c(
        \e_tx[3][1][29] ) );
  low_swing_rx \ys[1].xs[3].tx_rx[30].n_low_swing_rx  ( .i(\s_tx[3][0][30] ), 
        .o(\n[3][1][30] ) );
  low_swing_rx \ys[1].xs[3].tx_rx[30].w_low_swing_rx  ( .i(\e_tx[2][1][30] ), 
        .o(\w[3][1][30] ) );
  low_swing_tx \ys[1].xs[3].tx_rx[30].s_low_swing_tx  ( .i(\s[3][1][30] ), .c(
        \s_tx[3][1][30] ) );
  low_swing_tx \ys[1].xs[3].tx_rx[30].e_low_swing_tx  ( .i(\e[3][1][30] ), .c(
        \e_tx[3][1][30] ) );
  low_swing_rx \ys[1].xs[3].tx_rx[31].n_low_swing_rx  ( .i(\s_tx[3][0][31] ), 
        .o(\n[3][1][31] ) );
  low_swing_rx \ys[1].xs[3].tx_rx[31].w_low_swing_rx  ( .i(\e_tx[2][1][31] ), 
        .o(\w[3][1][31] ) );
  low_swing_tx \ys[1].xs[3].tx_rx[31].s_low_swing_tx  ( .i(\s[3][1][31] ), .c(
        \s_tx[3][1][31] ) );
  low_swing_tx \ys[1].xs[3].tx_rx[31].e_low_swing_tx  ( .i(\e[3][1][31] ), .c(
        \e_tx[3][1][31] ) );
  low_swing_rx \ys[1].xs[3].tx_rx[32].n_low_swing_rx  ( .i(\s_tx[3][0][32] ), 
        .o(\n[3][1][32] ) );
  low_swing_rx \ys[1].xs[3].tx_rx[32].w_low_swing_rx  ( .i(\e_tx[2][1][32] ), 
        .o(\w[3][1][32] ) );
  low_swing_tx \ys[1].xs[3].tx_rx[32].s_low_swing_tx  ( .i(\s[3][1][32] ), .c(
        \s_tx[3][1][32] ) );
  low_swing_tx \ys[1].xs[3].tx_rx[32].e_low_swing_tx  ( .i(\e[3][1][32] ), .c(
        \e_tx[3][1][32] ) );
  low_swing_rx \ys[1].xs[3].tx_rx[33].n_low_swing_rx  ( .i(\s_tx[3][0][33] ), 
        .o(\n[3][1][33] ) );
  low_swing_rx \ys[1].xs[3].tx_rx[33].w_low_swing_rx  ( .i(\e_tx[2][1][33] ), 
        .o(\w[3][1][33] ) );
  low_swing_tx \ys[1].xs[3].tx_rx[33].s_low_swing_tx  ( .i(\s[3][1][33] ), .c(
        \s_tx[3][1][33] ) );
  low_swing_tx \ys[1].xs[3].tx_rx[33].e_low_swing_tx  ( .i(\e[3][1][33] ), .c(
        \e_tx[3][1][33] ) );
  low_swing_rx \ys[1].xs[3].tx_rx[34].n_low_swing_rx  ( .i(\s_tx[3][0][34] ), 
        .o(\n[3][1][34] ) );
  low_swing_rx \ys[1].xs[3].tx_rx[34].w_low_swing_rx  ( .i(\e_tx[2][1][34] ), 
        .o(\w[3][1][34] ) );
  low_swing_tx \ys[1].xs[3].tx_rx[34].s_low_swing_tx  ( .i(\s[3][1][34] ), .c(
        \s_tx[3][1][34] ) );
  low_swing_tx \ys[1].xs[3].tx_rx[34].e_low_swing_tx  ( .i(\e[3][1][34] ), .c(
        \e_tx[3][1][34] ) );
  low_swing_rx \ys[1].xs[3].tx_rx[35].n_low_swing_rx  ( .i(\s_tx[3][0][35] ), 
        .o(\n[3][1][35] ) );
  low_swing_rx \ys[1].xs[3].tx_rx[35].w_low_swing_rx  ( .i(\e_tx[2][1][35] ), 
        .o(\w[3][1][35] ) );
  low_swing_tx \ys[1].xs[3].tx_rx[35].s_low_swing_tx  ( .i(\s[3][1][35] ), .c(
        \s_tx[3][1][35] ) );
  low_swing_tx \ys[1].xs[3].tx_rx[35].e_low_swing_tx  ( .i(\e[3][1][35] ), .c(
        \e_tx[3][1][35] ) );
  low_swing_rx \ys[1].xs[3].tx_rx[36].n_low_swing_rx  ( .i(\s_tx[3][0][36] ), 
        .o(\n[3][1][36] ) );
  low_swing_rx \ys[1].xs[3].tx_rx[36].w_low_swing_rx  ( .i(\e_tx[2][1][36] ), 
        .o(\w[3][1][36] ) );
  low_swing_tx \ys[1].xs[3].tx_rx[36].s_low_swing_tx  ( .i(\s[3][1][36] ), .c(
        \s_tx[3][1][36] ) );
  low_swing_tx \ys[1].xs[3].tx_rx[36].e_low_swing_tx  ( .i(\e[3][1][36] ), .c(
        \e_tx[3][1][36] ) );
  low_swing_rx \ys[2].xs[0].tx_rx[0].n_low_swing_rx  ( .i(\s_tx[0][1][0] ), 
        .o(\n[0][2][0] ) );
  low_swing_rx \ys[2].xs[0].tx_rx[0].w_low_swing_rx  ( .i(\e_tx[3][2][0] ), 
        .o(\w[0][2][0] ) );
  low_swing_tx \ys[2].xs[0].tx_rx[0].s_low_swing_tx  ( .i(\s[0][2][0] ), .c(
        \s_tx[0][2][0] ) );
  low_swing_tx \ys[2].xs[0].tx_rx[0].e_low_swing_tx  ( .i(\e[0][2][0] ), .c(
        \e_tx[0][2][0] ) );
  low_swing_rx \ys[2].xs[0].tx_rx[1].n_low_swing_rx  ( .i(\s_tx[0][1][1] ), 
        .o(\n[0][2][1] ) );
  low_swing_rx \ys[2].xs[0].tx_rx[1].w_low_swing_rx  ( .i(\e_tx[3][2][1] ), 
        .o(\w[0][2][1] ) );
  low_swing_tx \ys[2].xs[0].tx_rx[1].s_low_swing_tx  ( .i(\s[0][2][1] ), .c(
        \s_tx[0][2][1] ) );
  low_swing_tx \ys[2].xs[0].tx_rx[1].e_low_swing_tx  ( .i(\e[0][2][1] ), .c(
        \e_tx[0][2][1] ) );
  low_swing_rx \ys[2].xs[0].tx_rx[2].n_low_swing_rx  ( .i(\s_tx[0][1][2] ), 
        .o(\n[0][2][2] ) );
  low_swing_rx \ys[2].xs[0].tx_rx[2].w_low_swing_rx  ( .i(\e_tx[3][2][2] ), 
        .o(\w[0][2][2] ) );
  low_swing_tx \ys[2].xs[0].tx_rx[2].s_low_swing_tx  ( .i(\s[0][2][2] ), .c(
        \s_tx[0][2][2] ) );
  low_swing_tx \ys[2].xs[0].tx_rx[2].e_low_swing_tx  ( .i(\e[0][2][2] ), .c(
        \e_tx[0][2][2] ) );
  low_swing_rx \ys[2].xs[0].tx_rx[3].n_low_swing_rx  ( .i(\s_tx[0][1][3] ), 
        .o(\n[0][2][3] ) );
  low_swing_rx \ys[2].xs[0].tx_rx[3].w_low_swing_rx  ( .i(\e_tx[3][2][3] ), 
        .o(\w[0][2][3] ) );
  low_swing_tx \ys[2].xs[0].tx_rx[3].s_low_swing_tx  ( .i(\s[0][2][3] ), .c(
        \s_tx[0][2][3] ) );
  low_swing_tx \ys[2].xs[0].tx_rx[3].e_low_swing_tx  ( .i(\e[0][2][3] ), .c(
        \e_tx[0][2][3] ) );
  low_swing_rx \ys[2].xs[0].tx_rx[4].n_low_swing_rx  ( .i(\s_tx[0][1][4] ), 
        .o(\n[0][2][4] ) );
  low_swing_rx \ys[2].xs[0].tx_rx[4].w_low_swing_rx  ( .i(\e_tx[3][2][4] ), 
        .o(\w[0][2][4] ) );
  low_swing_tx \ys[2].xs[0].tx_rx[4].s_low_swing_tx  ( .i(\s[0][2][4] ), .c(
        \s_tx[0][2][4] ) );
  low_swing_tx \ys[2].xs[0].tx_rx[4].e_low_swing_tx  ( .i(\e[0][2][4] ), .c(
        \e_tx[0][2][4] ) );
  low_swing_rx \ys[2].xs[0].tx_rx[5].n_low_swing_rx  ( .i(\s_tx[0][1][5] ), 
        .o(\n[0][2][5] ) );
  low_swing_rx \ys[2].xs[0].tx_rx[5].w_low_swing_rx  ( .i(\e_tx[3][2][5] ), 
        .o(\w[0][2][5] ) );
  low_swing_tx \ys[2].xs[0].tx_rx[5].s_low_swing_tx  ( .i(\s[0][2][5] ), .c(
        \s_tx[0][2][5] ) );
  low_swing_tx \ys[2].xs[0].tx_rx[5].e_low_swing_tx  ( .i(\e[0][2][5] ), .c(
        \e_tx[0][2][5] ) );
  low_swing_rx \ys[2].xs[0].tx_rx[6].n_low_swing_rx  ( .i(\s_tx[0][1][6] ), 
        .o(\n[0][2][6] ) );
  low_swing_rx \ys[2].xs[0].tx_rx[6].w_low_swing_rx  ( .i(\e_tx[3][2][6] ), 
        .o(\w[0][2][6] ) );
  low_swing_tx \ys[2].xs[0].tx_rx[6].s_low_swing_tx  ( .i(\s[0][2][6] ), .c(
        \s_tx[0][2][6] ) );
  low_swing_tx \ys[2].xs[0].tx_rx[6].e_low_swing_tx  ( .i(\e[0][2][6] ), .c(
        \e_tx[0][2][6] ) );
  low_swing_rx \ys[2].xs[0].tx_rx[7].n_low_swing_rx  ( .i(\s_tx[0][1][7] ), 
        .o(\n[0][2][7] ) );
  low_swing_rx \ys[2].xs[0].tx_rx[7].w_low_swing_rx  ( .i(\e_tx[3][2][7] ), 
        .o(\w[0][2][7] ) );
  low_swing_tx \ys[2].xs[0].tx_rx[7].s_low_swing_tx  ( .i(\s[0][2][7] ), .c(
        \s_tx[0][2][7] ) );
  low_swing_tx \ys[2].xs[0].tx_rx[7].e_low_swing_tx  ( .i(\e[0][2][7] ), .c(
        \e_tx[0][2][7] ) );
  low_swing_rx \ys[2].xs[0].tx_rx[8].n_low_swing_rx  ( .i(\s_tx[0][1][8] ), 
        .o(\n[0][2][8] ) );
  low_swing_rx \ys[2].xs[0].tx_rx[8].w_low_swing_rx  ( .i(\e_tx[3][2][8] ), 
        .o(\w[0][2][8] ) );
  low_swing_tx \ys[2].xs[0].tx_rx[8].s_low_swing_tx  ( .i(\s[0][2][8] ), .c(
        \s_tx[0][2][8] ) );
  low_swing_tx \ys[2].xs[0].tx_rx[8].e_low_swing_tx  ( .i(\e[0][2][8] ), .c(
        \e_tx[0][2][8] ) );
  low_swing_rx \ys[2].xs[0].tx_rx[9].n_low_swing_rx  ( .i(\s_tx[0][1][9] ), 
        .o(\n[0][2][9] ) );
  low_swing_rx \ys[2].xs[0].tx_rx[9].w_low_swing_rx  ( .i(\e_tx[3][2][9] ), 
        .o(\w[0][2][9] ) );
  low_swing_tx \ys[2].xs[0].tx_rx[9].s_low_swing_tx  ( .i(\s[0][2][9] ), .c(
        \s_tx[0][2][9] ) );
  low_swing_tx \ys[2].xs[0].tx_rx[9].e_low_swing_tx  ( .i(\e[0][2][9] ), .c(
        \e_tx[0][2][9] ) );
  low_swing_rx \ys[2].xs[0].tx_rx[10].n_low_swing_rx  ( .i(\s_tx[0][1][10] ), 
        .o(\n[0][2][10] ) );
  low_swing_rx \ys[2].xs[0].tx_rx[10].w_low_swing_rx  ( .i(\e_tx[3][2][10] ), 
        .o(\w[0][2][10] ) );
  low_swing_tx \ys[2].xs[0].tx_rx[10].s_low_swing_tx  ( .i(\s[0][2][10] ), .c(
        \s_tx[0][2][10] ) );
  low_swing_tx \ys[2].xs[0].tx_rx[10].e_low_swing_tx  ( .i(\e[0][2][10] ), .c(
        \e_tx[0][2][10] ) );
  low_swing_rx \ys[2].xs[0].tx_rx[11].n_low_swing_rx  ( .i(\s_tx[0][1][11] ), 
        .o(\n[0][2][11] ) );
  low_swing_rx \ys[2].xs[0].tx_rx[11].w_low_swing_rx  ( .i(\e_tx[3][2][11] ), 
        .o(\w[0][2][11] ) );
  low_swing_tx \ys[2].xs[0].tx_rx[11].s_low_swing_tx  ( .i(\s[0][2][11] ), .c(
        \s_tx[0][2][11] ) );
  low_swing_tx \ys[2].xs[0].tx_rx[11].e_low_swing_tx  ( .i(\e[0][2][11] ), .c(
        \e_tx[0][2][11] ) );
  low_swing_rx \ys[2].xs[0].tx_rx[12].n_low_swing_rx  ( .i(\s_tx[0][1][12] ), 
        .o(\n[0][2][12] ) );
  low_swing_rx \ys[2].xs[0].tx_rx[12].w_low_swing_rx  ( .i(\e_tx[3][2][12] ), 
        .o(\w[0][2][12] ) );
  low_swing_tx \ys[2].xs[0].tx_rx[12].s_low_swing_tx  ( .i(\s[0][2][12] ), .c(
        \s_tx[0][2][12] ) );
  low_swing_tx \ys[2].xs[0].tx_rx[12].e_low_swing_tx  ( .i(\e[0][2][12] ), .c(
        \e_tx[0][2][12] ) );
  low_swing_rx \ys[2].xs[0].tx_rx[13].n_low_swing_rx  ( .i(\s_tx[0][1][13] ), 
        .o(\n[0][2][13] ) );
  low_swing_rx \ys[2].xs[0].tx_rx[13].w_low_swing_rx  ( .i(\e_tx[3][2][13] ), 
        .o(\w[0][2][13] ) );
  low_swing_tx \ys[2].xs[0].tx_rx[13].s_low_swing_tx  ( .i(\s[0][2][13] ), .c(
        \s_tx[0][2][13] ) );
  low_swing_tx \ys[2].xs[0].tx_rx[13].e_low_swing_tx  ( .i(\e[0][2][13] ), .c(
        \e_tx[0][2][13] ) );
  low_swing_rx \ys[2].xs[0].tx_rx[14].n_low_swing_rx  ( .i(\s_tx[0][1][14] ), 
        .o(\n[0][2][14] ) );
  low_swing_rx \ys[2].xs[0].tx_rx[14].w_low_swing_rx  ( .i(\e_tx[3][2][14] ), 
        .o(\w[0][2][14] ) );
  low_swing_tx \ys[2].xs[0].tx_rx[14].s_low_swing_tx  ( .i(\s[0][2][14] ), .c(
        \s_tx[0][2][14] ) );
  low_swing_tx \ys[2].xs[0].tx_rx[14].e_low_swing_tx  ( .i(\e[0][2][14] ), .c(
        \e_tx[0][2][14] ) );
  low_swing_rx \ys[2].xs[0].tx_rx[15].n_low_swing_rx  ( .i(\s_tx[0][1][15] ), 
        .o(\n[0][2][15] ) );
  low_swing_rx \ys[2].xs[0].tx_rx[15].w_low_swing_rx  ( .i(\e_tx[3][2][15] ), 
        .o(\w[0][2][15] ) );
  low_swing_tx \ys[2].xs[0].tx_rx[15].s_low_swing_tx  ( .i(\s[0][2][15] ), .c(
        \s_tx[0][2][15] ) );
  low_swing_tx \ys[2].xs[0].tx_rx[15].e_low_swing_tx  ( .i(\e[0][2][15] ), .c(
        \e_tx[0][2][15] ) );
  low_swing_rx \ys[2].xs[0].tx_rx[16].n_low_swing_rx  ( .i(\s_tx[0][1][16] ), 
        .o(\n[0][2][16] ) );
  low_swing_rx \ys[2].xs[0].tx_rx[16].w_low_swing_rx  ( .i(\e_tx[3][2][16] ), 
        .o(\w[0][2][16] ) );
  low_swing_tx \ys[2].xs[0].tx_rx[16].s_low_swing_tx  ( .i(\s[0][2][16] ), .c(
        \s_tx[0][2][16] ) );
  low_swing_tx \ys[2].xs[0].tx_rx[16].e_low_swing_tx  ( .i(\e[0][2][16] ), .c(
        \e_tx[0][2][16] ) );
  low_swing_rx \ys[2].xs[0].tx_rx[17].n_low_swing_rx  ( .i(\s_tx[0][1][17] ), 
        .o(\n[0][2][17] ) );
  low_swing_rx \ys[2].xs[0].tx_rx[17].w_low_swing_rx  ( .i(\e_tx[3][2][17] ), 
        .o(\w[0][2][17] ) );
  low_swing_tx \ys[2].xs[0].tx_rx[17].s_low_swing_tx  ( .i(\s[0][2][17] ), .c(
        \s_tx[0][2][17] ) );
  low_swing_tx \ys[2].xs[0].tx_rx[17].e_low_swing_tx  ( .i(\e[0][2][17] ), .c(
        \e_tx[0][2][17] ) );
  low_swing_rx \ys[2].xs[0].tx_rx[18].n_low_swing_rx  ( .i(\s_tx[0][1][18] ), 
        .o(\n[0][2][18] ) );
  low_swing_rx \ys[2].xs[0].tx_rx[18].w_low_swing_rx  ( .i(\e_tx[3][2][18] ), 
        .o(\w[0][2][18] ) );
  low_swing_tx \ys[2].xs[0].tx_rx[18].s_low_swing_tx  ( .i(\s[0][2][18] ), .c(
        \s_tx[0][2][18] ) );
  low_swing_tx \ys[2].xs[0].tx_rx[18].e_low_swing_tx  ( .i(\e[0][2][18] ), .c(
        \e_tx[0][2][18] ) );
  low_swing_rx \ys[2].xs[0].tx_rx[19].n_low_swing_rx  ( .i(\s_tx[0][1][19] ), 
        .o(\n[0][2][19] ) );
  low_swing_rx \ys[2].xs[0].tx_rx[19].w_low_swing_rx  ( .i(\e_tx[3][2][19] ), 
        .o(\w[0][2][19] ) );
  low_swing_tx \ys[2].xs[0].tx_rx[19].s_low_swing_tx  ( .i(\s[0][2][19] ), .c(
        \s_tx[0][2][19] ) );
  low_swing_tx \ys[2].xs[0].tx_rx[19].e_low_swing_tx  ( .i(\e[0][2][19] ), .c(
        \e_tx[0][2][19] ) );
  low_swing_rx \ys[2].xs[0].tx_rx[20].n_low_swing_rx  ( .i(\s_tx[0][1][20] ), 
        .o(\n[0][2][20] ) );
  low_swing_rx \ys[2].xs[0].tx_rx[20].w_low_swing_rx  ( .i(\e_tx[3][2][20] ), 
        .o(\w[0][2][20] ) );
  low_swing_tx \ys[2].xs[0].tx_rx[20].s_low_swing_tx  ( .i(\s[0][2][20] ), .c(
        \s_tx[0][2][20] ) );
  low_swing_tx \ys[2].xs[0].tx_rx[20].e_low_swing_tx  ( .i(\e[0][2][20] ), .c(
        \e_tx[0][2][20] ) );
  low_swing_rx \ys[2].xs[0].tx_rx[21].n_low_swing_rx  ( .i(\s_tx[0][1][21] ), 
        .o(\n[0][2][21] ) );
  low_swing_rx \ys[2].xs[0].tx_rx[21].w_low_swing_rx  ( .i(\e_tx[3][2][21] ), 
        .o(\w[0][2][21] ) );
  low_swing_tx \ys[2].xs[0].tx_rx[21].s_low_swing_tx  ( .i(\s[0][2][21] ), .c(
        \s_tx[0][2][21] ) );
  low_swing_tx \ys[2].xs[0].tx_rx[21].e_low_swing_tx  ( .i(\e[0][2][21] ), .c(
        \e_tx[0][2][21] ) );
  low_swing_rx \ys[2].xs[0].tx_rx[22].n_low_swing_rx  ( .i(\s_tx[0][1][22] ), 
        .o(\n[0][2][22] ) );
  low_swing_rx \ys[2].xs[0].tx_rx[22].w_low_swing_rx  ( .i(\e_tx[3][2][22] ), 
        .o(\w[0][2][22] ) );
  low_swing_tx \ys[2].xs[0].tx_rx[22].s_low_swing_tx  ( .i(\s[0][2][22] ), .c(
        \s_tx[0][2][22] ) );
  low_swing_tx \ys[2].xs[0].tx_rx[22].e_low_swing_tx  ( .i(\e[0][2][22] ), .c(
        \e_tx[0][2][22] ) );
  low_swing_rx \ys[2].xs[0].tx_rx[23].n_low_swing_rx  ( .i(\s_tx[0][1][23] ), 
        .o(\n[0][2][23] ) );
  low_swing_rx \ys[2].xs[0].tx_rx[23].w_low_swing_rx  ( .i(\e_tx[3][2][23] ), 
        .o(\w[0][2][23] ) );
  low_swing_tx \ys[2].xs[0].tx_rx[23].s_low_swing_tx  ( .i(\s[0][2][23] ), .c(
        \s_tx[0][2][23] ) );
  low_swing_tx \ys[2].xs[0].tx_rx[23].e_low_swing_tx  ( .i(\e[0][2][23] ), .c(
        \e_tx[0][2][23] ) );
  low_swing_rx \ys[2].xs[0].tx_rx[24].n_low_swing_rx  ( .i(\s_tx[0][1][24] ), 
        .o(\n[0][2][24] ) );
  low_swing_rx \ys[2].xs[0].tx_rx[24].w_low_swing_rx  ( .i(\e_tx[3][2][24] ), 
        .o(\w[0][2][24] ) );
  low_swing_tx \ys[2].xs[0].tx_rx[24].s_low_swing_tx  ( .i(\s[0][2][24] ), .c(
        \s_tx[0][2][24] ) );
  low_swing_tx \ys[2].xs[0].tx_rx[24].e_low_swing_tx  ( .i(\e[0][2][24] ), .c(
        \e_tx[0][2][24] ) );
  low_swing_rx \ys[2].xs[0].tx_rx[25].n_low_swing_rx  ( .i(\s_tx[0][1][25] ), 
        .o(\n[0][2][25] ) );
  low_swing_rx \ys[2].xs[0].tx_rx[25].w_low_swing_rx  ( .i(\e_tx[3][2][25] ), 
        .o(\w[0][2][25] ) );
  low_swing_tx \ys[2].xs[0].tx_rx[25].s_low_swing_tx  ( .i(\s[0][2][25] ), .c(
        \s_tx[0][2][25] ) );
  low_swing_tx \ys[2].xs[0].tx_rx[25].e_low_swing_tx  ( .i(\e[0][2][25] ), .c(
        \e_tx[0][2][25] ) );
  low_swing_rx \ys[2].xs[0].tx_rx[26].n_low_swing_rx  ( .i(\s_tx[0][1][26] ), 
        .o(\n[0][2][26] ) );
  low_swing_rx \ys[2].xs[0].tx_rx[26].w_low_swing_rx  ( .i(\e_tx[3][2][26] ), 
        .o(\w[0][2][26] ) );
  low_swing_tx \ys[2].xs[0].tx_rx[26].s_low_swing_tx  ( .i(\s[0][2][26] ), .c(
        \s_tx[0][2][26] ) );
  low_swing_tx \ys[2].xs[0].tx_rx[26].e_low_swing_tx  ( .i(\e[0][2][26] ), .c(
        \e_tx[0][2][26] ) );
  low_swing_rx \ys[2].xs[0].tx_rx[27].n_low_swing_rx  ( .i(\s_tx[0][1][27] ), 
        .o(\n[0][2][27] ) );
  low_swing_rx \ys[2].xs[0].tx_rx[27].w_low_swing_rx  ( .i(\e_tx[3][2][27] ), 
        .o(\w[0][2][27] ) );
  low_swing_tx \ys[2].xs[0].tx_rx[27].s_low_swing_tx  ( .i(\s[0][2][27] ), .c(
        \s_tx[0][2][27] ) );
  low_swing_tx \ys[2].xs[0].tx_rx[27].e_low_swing_tx  ( .i(\e[0][2][27] ), .c(
        \e_tx[0][2][27] ) );
  low_swing_rx \ys[2].xs[0].tx_rx[28].n_low_swing_rx  ( .i(\s_tx[0][1][28] ), 
        .o(\n[0][2][28] ) );
  low_swing_rx \ys[2].xs[0].tx_rx[28].w_low_swing_rx  ( .i(\e_tx[3][2][28] ), 
        .o(\w[0][2][28] ) );
  low_swing_tx \ys[2].xs[0].tx_rx[28].s_low_swing_tx  ( .i(\s[0][2][28] ), .c(
        \s_tx[0][2][28] ) );
  low_swing_tx \ys[2].xs[0].tx_rx[28].e_low_swing_tx  ( .i(\e[0][2][28] ), .c(
        \e_tx[0][2][28] ) );
  low_swing_rx \ys[2].xs[0].tx_rx[29].n_low_swing_rx  ( .i(\s_tx[0][1][29] ), 
        .o(\n[0][2][29] ) );
  low_swing_rx \ys[2].xs[0].tx_rx[29].w_low_swing_rx  ( .i(\e_tx[3][2][29] ), 
        .o(\w[0][2][29] ) );
  low_swing_tx \ys[2].xs[0].tx_rx[29].s_low_swing_tx  ( .i(\s[0][2][29] ), .c(
        \s_tx[0][2][29] ) );
  low_swing_tx \ys[2].xs[0].tx_rx[29].e_low_swing_tx  ( .i(\e[0][2][29] ), .c(
        \e_tx[0][2][29] ) );
  low_swing_rx \ys[2].xs[0].tx_rx[30].n_low_swing_rx  ( .i(\s_tx[0][1][30] ), 
        .o(\n[0][2][30] ) );
  low_swing_rx \ys[2].xs[0].tx_rx[30].w_low_swing_rx  ( .i(\e_tx[3][2][30] ), 
        .o(\w[0][2][30] ) );
  low_swing_tx \ys[2].xs[0].tx_rx[30].s_low_swing_tx  ( .i(\s[0][2][30] ), .c(
        \s_tx[0][2][30] ) );
  low_swing_tx \ys[2].xs[0].tx_rx[30].e_low_swing_tx  ( .i(\e[0][2][30] ), .c(
        \e_tx[0][2][30] ) );
  low_swing_rx \ys[2].xs[0].tx_rx[31].n_low_swing_rx  ( .i(\s_tx[0][1][31] ), 
        .o(\n[0][2][31] ) );
  low_swing_rx \ys[2].xs[0].tx_rx[31].w_low_swing_rx  ( .i(\e_tx[3][2][31] ), 
        .o(\w[0][2][31] ) );
  low_swing_tx \ys[2].xs[0].tx_rx[31].s_low_swing_tx  ( .i(\s[0][2][31] ), .c(
        \s_tx[0][2][31] ) );
  low_swing_tx \ys[2].xs[0].tx_rx[31].e_low_swing_tx  ( .i(\e[0][2][31] ), .c(
        \e_tx[0][2][31] ) );
  low_swing_rx \ys[2].xs[0].tx_rx[32].n_low_swing_rx  ( .i(\s_tx[0][1][32] ), 
        .o(\n[0][2][32] ) );
  low_swing_rx \ys[2].xs[0].tx_rx[32].w_low_swing_rx  ( .i(\e_tx[3][2][32] ), 
        .o(\w[0][2][32] ) );
  low_swing_tx \ys[2].xs[0].tx_rx[32].s_low_swing_tx  ( .i(\s[0][2][32] ), .c(
        \s_tx[0][2][32] ) );
  low_swing_tx \ys[2].xs[0].tx_rx[32].e_low_swing_tx  ( .i(\e[0][2][32] ), .c(
        \e_tx[0][2][32] ) );
  low_swing_rx \ys[2].xs[0].tx_rx[33].n_low_swing_rx  ( .i(\s_tx[0][1][33] ), 
        .o(\n[0][2][33] ) );
  low_swing_rx \ys[2].xs[0].tx_rx[33].w_low_swing_rx  ( .i(\e_tx[3][2][33] ), 
        .o(\w[0][2][33] ) );
  low_swing_tx \ys[2].xs[0].tx_rx[33].s_low_swing_tx  ( .i(\s[0][2][33] ), .c(
        \s_tx[0][2][33] ) );
  low_swing_tx \ys[2].xs[0].tx_rx[33].e_low_swing_tx  ( .i(\e[0][2][33] ), .c(
        \e_tx[0][2][33] ) );
  low_swing_rx \ys[2].xs[0].tx_rx[34].n_low_swing_rx  ( .i(\s_tx[0][1][34] ), 
        .o(\n[0][2][34] ) );
  low_swing_rx \ys[2].xs[0].tx_rx[34].w_low_swing_rx  ( .i(\e_tx[3][2][34] ), 
        .o(\w[0][2][34] ) );
  low_swing_tx \ys[2].xs[0].tx_rx[34].s_low_swing_tx  ( .i(\s[0][2][34] ), .c(
        \s_tx[0][2][34] ) );
  low_swing_tx \ys[2].xs[0].tx_rx[34].e_low_swing_tx  ( .i(\e[0][2][34] ), .c(
        \e_tx[0][2][34] ) );
  low_swing_rx \ys[2].xs[0].tx_rx[35].n_low_swing_rx  ( .i(\s_tx[0][1][35] ), 
        .o(\n[0][2][35] ) );
  low_swing_rx \ys[2].xs[0].tx_rx[35].w_low_swing_rx  ( .i(\e_tx[3][2][35] ), 
        .o(\w[0][2][35] ) );
  low_swing_tx \ys[2].xs[0].tx_rx[35].s_low_swing_tx  ( .i(\s[0][2][35] ), .c(
        \s_tx[0][2][35] ) );
  low_swing_tx \ys[2].xs[0].tx_rx[35].e_low_swing_tx  ( .i(\e[0][2][35] ), .c(
        \e_tx[0][2][35] ) );
  low_swing_rx \ys[2].xs[0].tx_rx[36].n_low_swing_rx  ( .i(\s_tx[0][1][36] ), 
        .o(\n[0][2][36] ) );
  low_swing_rx \ys[2].xs[0].tx_rx[36].w_low_swing_rx  ( .i(\e_tx[3][2][36] ), 
        .o(\w[0][2][36] ) );
  low_swing_tx \ys[2].xs[0].tx_rx[36].s_low_swing_tx  ( .i(\s[0][2][36] ), .c(
        \s_tx[0][2][36] ) );
  low_swing_tx \ys[2].xs[0].tx_rx[36].e_low_swing_tx  ( .i(\e[0][2][36] ), .c(
        \e_tx[0][2][36] ) );
  low_swing_rx \ys[2].xs[1].tx_rx[0].n_low_swing_rx  ( .i(\s_tx[1][1][0] ), 
        .o(\n[1][2][0] ) );
  low_swing_rx \ys[2].xs[1].tx_rx[0].w_low_swing_rx  ( .i(\e_tx[0][2][0] ), 
        .o(\w[1][2][0] ) );
  low_swing_tx \ys[2].xs[1].tx_rx[0].s_low_swing_tx  ( .i(\s[1][2][0] ), .c(
        \s_tx[1][2][0] ) );
  low_swing_tx \ys[2].xs[1].tx_rx[0].e_low_swing_tx  ( .i(\e[1][2][0] ), .c(
        \e_tx[1][2][0] ) );
  low_swing_rx \ys[2].xs[1].tx_rx[1].n_low_swing_rx  ( .i(\s_tx[1][1][1] ), 
        .o(\n[1][2][1] ) );
  low_swing_rx \ys[2].xs[1].tx_rx[1].w_low_swing_rx  ( .i(\e_tx[0][2][1] ), 
        .o(\w[1][2][1] ) );
  low_swing_tx \ys[2].xs[1].tx_rx[1].s_low_swing_tx  ( .i(\s[1][2][1] ), .c(
        \s_tx[1][2][1] ) );
  low_swing_tx \ys[2].xs[1].tx_rx[1].e_low_swing_tx  ( .i(\e[1][2][1] ), .c(
        \e_tx[1][2][1] ) );
  low_swing_rx \ys[2].xs[1].tx_rx[2].n_low_swing_rx  ( .i(\s_tx[1][1][2] ), 
        .o(\n[1][2][2] ) );
  low_swing_rx \ys[2].xs[1].tx_rx[2].w_low_swing_rx  ( .i(\e_tx[0][2][2] ), 
        .o(\w[1][2][2] ) );
  low_swing_tx \ys[2].xs[1].tx_rx[2].s_low_swing_tx  ( .i(\s[1][2][2] ), .c(
        \s_tx[1][2][2] ) );
  low_swing_tx \ys[2].xs[1].tx_rx[2].e_low_swing_tx  ( .i(\e[1][2][2] ), .c(
        \e_tx[1][2][2] ) );
  low_swing_rx \ys[2].xs[1].tx_rx[3].n_low_swing_rx  ( .i(\s_tx[1][1][3] ), 
        .o(\n[1][2][3] ) );
  low_swing_rx \ys[2].xs[1].tx_rx[3].w_low_swing_rx  ( .i(\e_tx[0][2][3] ), 
        .o(\w[1][2][3] ) );
  low_swing_tx \ys[2].xs[1].tx_rx[3].s_low_swing_tx  ( .i(\s[1][2][3] ), .c(
        \s_tx[1][2][3] ) );
  low_swing_tx \ys[2].xs[1].tx_rx[3].e_low_swing_tx  ( .i(\e[1][2][3] ), .c(
        \e_tx[1][2][3] ) );
  low_swing_rx \ys[2].xs[1].tx_rx[4].n_low_swing_rx  ( .i(\s_tx[1][1][4] ), 
        .o(\n[1][2][4] ) );
  low_swing_rx \ys[2].xs[1].tx_rx[4].w_low_swing_rx  ( .i(\e_tx[0][2][4] ), 
        .o(\w[1][2][4] ) );
  low_swing_tx \ys[2].xs[1].tx_rx[4].s_low_swing_tx  ( .i(\s[1][2][4] ), .c(
        \s_tx[1][2][4] ) );
  low_swing_tx \ys[2].xs[1].tx_rx[4].e_low_swing_tx  ( .i(\e[1][2][4] ), .c(
        \e_tx[1][2][4] ) );
  low_swing_rx \ys[2].xs[1].tx_rx[5].n_low_swing_rx  ( .i(\s_tx[1][1][5] ), 
        .o(\n[1][2][5] ) );
  low_swing_rx \ys[2].xs[1].tx_rx[5].w_low_swing_rx  ( .i(\e_tx[0][2][5] ), 
        .o(\w[1][2][5] ) );
  low_swing_tx \ys[2].xs[1].tx_rx[5].s_low_swing_tx  ( .i(\s[1][2][5] ), .c(
        \s_tx[1][2][5] ) );
  low_swing_tx \ys[2].xs[1].tx_rx[5].e_low_swing_tx  ( .i(\e[1][2][5] ), .c(
        \e_tx[1][2][5] ) );
  low_swing_rx \ys[2].xs[1].tx_rx[6].n_low_swing_rx  ( .i(\s_tx[1][1][6] ), 
        .o(\n[1][2][6] ) );
  low_swing_rx \ys[2].xs[1].tx_rx[6].w_low_swing_rx  ( .i(\e_tx[0][2][6] ), 
        .o(\w[1][2][6] ) );
  low_swing_tx \ys[2].xs[1].tx_rx[6].s_low_swing_tx  ( .i(\s[1][2][6] ), .c(
        \s_tx[1][2][6] ) );
  low_swing_tx \ys[2].xs[1].tx_rx[6].e_low_swing_tx  ( .i(\e[1][2][6] ), .c(
        \e_tx[1][2][6] ) );
  low_swing_rx \ys[2].xs[1].tx_rx[7].n_low_swing_rx  ( .i(\s_tx[1][1][7] ), 
        .o(\n[1][2][7] ) );
  low_swing_rx \ys[2].xs[1].tx_rx[7].w_low_swing_rx  ( .i(\e_tx[0][2][7] ), 
        .o(\w[1][2][7] ) );
  low_swing_tx \ys[2].xs[1].tx_rx[7].s_low_swing_tx  ( .i(\s[1][2][7] ), .c(
        \s_tx[1][2][7] ) );
  low_swing_tx \ys[2].xs[1].tx_rx[7].e_low_swing_tx  ( .i(\e[1][2][7] ), .c(
        \e_tx[1][2][7] ) );
  low_swing_rx \ys[2].xs[1].tx_rx[8].n_low_swing_rx  ( .i(\s_tx[1][1][8] ), 
        .o(\n[1][2][8] ) );
  low_swing_rx \ys[2].xs[1].tx_rx[8].w_low_swing_rx  ( .i(\e_tx[0][2][8] ), 
        .o(\w[1][2][8] ) );
  low_swing_tx \ys[2].xs[1].tx_rx[8].s_low_swing_tx  ( .i(\s[1][2][8] ), .c(
        \s_tx[1][2][8] ) );
  low_swing_tx \ys[2].xs[1].tx_rx[8].e_low_swing_tx  ( .i(\e[1][2][8] ), .c(
        \e_tx[1][2][8] ) );
  low_swing_rx \ys[2].xs[1].tx_rx[9].n_low_swing_rx  ( .i(\s_tx[1][1][9] ), 
        .o(\n[1][2][9] ) );
  low_swing_rx \ys[2].xs[1].tx_rx[9].w_low_swing_rx  ( .i(\e_tx[0][2][9] ), 
        .o(\w[1][2][9] ) );
  low_swing_tx \ys[2].xs[1].tx_rx[9].s_low_swing_tx  ( .i(\s[1][2][9] ), .c(
        \s_tx[1][2][9] ) );
  low_swing_tx \ys[2].xs[1].tx_rx[9].e_low_swing_tx  ( .i(\e[1][2][9] ), .c(
        \e_tx[1][2][9] ) );
  low_swing_rx \ys[2].xs[1].tx_rx[10].n_low_swing_rx  ( .i(\s_tx[1][1][10] ), 
        .o(\n[1][2][10] ) );
  low_swing_rx \ys[2].xs[1].tx_rx[10].w_low_swing_rx  ( .i(\e_tx[0][2][10] ), 
        .o(\w[1][2][10] ) );
  low_swing_tx \ys[2].xs[1].tx_rx[10].s_low_swing_tx  ( .i(\s[1][2][10] ), .c(
        \s_tx[1][2][10] ) );
  low_swing_tx \ys[2].xs[1].tx_rx[10].e_low_swing_tx  ( .i(\e[1][2][10] ), .c(
        \e_tx[1][2][10] ) );
  low_swing_rx \ys[2].xs[1].tx_rx[11].n_low_swing_rx  ( .i(\s_tx[1][1][11] ), 
        .o(\n[1][2][11] ) );
  low_swing_rx \ys[2].xs[1].tx_rx[11].w_low_swing_rx  ( .i(\e_tx[0][2][11] ), 
        .o(\w[1][2][11] ) );
  low_swing_tx \ys[2].xs[1].tx_rx[11].s_low_swing_tx  ( .i(\s[1][2][11] ), .c(
        \s_tx[1][2][11] ) );
  low_swing_tx \ys[2].xs[1].tx_rx[11].e_low_swing_tx  ( .i(\e[1][2][11] ), .c(
        \e_tx[1][2][11] ) );
  low_swing_rx \ys[2].xs[1].tx_rx[12].n_low_swing_rx  ( .i(\s_tx[1][1][12] ), 
        .o(\n[1][2][12] ) );
  low_swing_rx \ys[2].xs[1].tx_rx[12].w_low_swing_rx  ( .i(\e_tx[0][2][12] ), 
        .o(\w[1][2][12] ) );
  low_swing_tx \ys[2].xs[1].tx_rx[12].s_low_swing_tx  ( .i(\s[1][2][12] ), .c(
        \s_tx[1][2][12] ) );
  low_swing_tx \ys[2].xs[1].tx_rx[12].e_low_swing_tx  ( .i(\e[1][2][12] ), .c(
        \e_tx[1][2][12] ) );
  low_swing_rx \ys[2].xs[1].tx_rx[13].n_low_swing_rx  ( .i(\s_tx[1][1][13] ), 
        .o(\n[1][2][13] ) );
  low_swing_rx \ys[2].xs[1].tx_rx[13].w_low_swing_rx  ( .i(\e_tx[0][2][13] ), 
        .o(\w[1][2][13] ) );
  low_swing_tx \ys[2].xs[1].tx_rx[13].s_low_swing_tx  ( .i(\s[1][2][13] ), .c(
        \s_tx[1][2][13] ) );
  low_swing_tx \ys[2].xs[1].tx_rx[13].e_low_swing_tx  ( .i(\e[1][2][13] ), .c(
        \e_tx[1][2][13] ) );
  low_swing_rx \ys[2].xs[1].tx_rx[14].n_low_swing_rx  ( .i(\s_tx[1][1][14] ), 
        .o(\n[1][2][14] ) );
  low_swing_rx \ys[2].xs[1].tx_rx[14].w_low_swing_rx  ( .i(\e_tx[0][2][14] ), 
        .o(\w[1][2][14] ) );
  low_swing_tx \ys[2].xs[1].tx_rx[14].s_low_swing_tx  ( .i(\s[1][2][14] ), .c(
        \s_tx[1][2][14] ) );
  low_swing_tx \ys[2].xs[1].tx_rx[14].e_low_swing_tx  ( .i(\e[1][2][14] ), .c(
        \e_tx[1][2][14] ) );
  low_swing_rx \ys[2].xs[1].tx_rx[15].n_low_swing_rx  ( .i(\s_tx[1][1][15] ), 
        .o(\n[1][2][15] ) );
  low_swing_rx \ys[2].xs[1].tx_rx[15].w_low_swing_rx  ( .i(\e_tx[0][2][15] ), 
        .o(\w[1][2][15] ) );
  low_swing_tx \ys[2].xs[1].tx_rx[15].s_low_swing_tx  ( .i(\s[1][2][15] ), .c(
        \s_tx[1][2][15] ) );
  low_swing_tx \ys[2].xs[1].tx_rx[15].e_low_swing_tx  ( .i(\e[1][2][15] ), .c(
        \e_tx[1][2][15] ) );
  low_swing_rx \ys[2].xs[1].tx_rx[16].n_low_swing_rx  ( .i(\s_tx[1][1][16] ), 
        .o(\n[1][2][16] ) );
  low_swing_rx \ys[2].xs[1].tx_rx[16].w_low_swing_rx  ( .i(\e_tx[0][2][16] ), 
        .o(\w[1][2][16] ) );
  low_swing_tx \ys[2].xs[1].tx_rx[16].s_low_swing_tx  ( .i(\s[1][2][16] ), .c(
        \s_tx[1][2][16] ) );
  low_swing_tx \ys[2].xs[1].tx_rx[16].e_low_swing_tx  ( .i(\e[1][2][16] ), .c(
        \e_tx[1][2][16] ) );
  low_swing_rx \ys[2].xs[1].tx_rx[17].n_low_swing_rx  ( .i(\s_tx[1][1][17] ), 
        .o(\n[1][2][17] ) );
  low_swing_rx \ys[2].xs[1].tx_rx[17].w_low_swing_rx  ( .i(\e_tx[0][2][17] ), 
        .o(\w[1][2][17] ) );
  low_swing_tx \ys[2].xs[1].tx_rx[17].s_low_swing_tx  ( .i(\s[1][2][17] ), .c(
        \s_tx[1][2][17] ) );
  low_swing_tx \ys[2].xs[1].tx_rx[17].e_low_swing_tx  ( .i(\e[1][2][17] ), .c(
        \e_tx[1][2][17] ) );
  low_swing_rx \ys[2].xs[1].tx_rx[18].n_low_swing_rx  ( .i(\s_tx[1][1][18] ), 
        .o(\n[1][2][18] ) );
  low_swing_rx \ys[2].xs[1].tx_rx[18].w_low_swing_rx  ( .i(\e_tx[0][2][18] ), 
        .o(\w[1][2][18] ) );
  low_swing_tx \ys[2].xs[1].tx_rx[18].s_low_swing_tx  ( .i(\s[1][2][18] ), .c(
        \s_tx[1][2][18] ) );
  low_swing_tx \ys[2].xs[1].tx_rx[18].e_low_swing_tx  ( .i(\e[1][2][18] ), .c(
        \e_tx[1][2][18] ) );
  low_swing_rx \ys[2].xs[1].tx_rx[19].n_low_swing_rx  ( .i(\s_tx[1][1][19] ), 
        .o(\n[1][2][19] ) );
  low_swing_rx \ys[2].xs[1].tx_rx[19].w_low_swing_rx  ( .i(\e_tx[0][2][19] ), 
        .o(\w[1][2][19] ) );
  low_swing_tx \ys[2].xs[1].tx_rx[19].s_low_swing_tx  ( .i(\s[1][2][19] ), .c(
        \s_tx[1][2][19] ) );
  low_swing_tx \ys[2].xs[1].tx_rx[19].e_low_swing_tx  ( .i(\e[1][2][19] ), .c(
        \e_tx[1][2][19] ) );
  low_swing_rx \ys[2].xs[1].tx_rx[20].n_low_swing_rx  ( .i(\s_tx[1][1][20] ), 
        .o(\n[1][2][20] ) );
  low_swing_rx \ys[2].xs[1].tx_rx[20].w_low_swing_rx  ( .i(\e_tx[0][2][20] ), 
        .o(\w[1][2][20] ) );
  low_swing_tx \ys[2].xs[1].tx_rx[20].s_low_swing_tx  ( .i(\s[1][2][20] ), .c(
        \s_tx[1][2][20] ) );
  low_swing_tx \ys[2].xs[1].tx_rx[20].e_low_swing_tx  ( .i(\e[1][2][20] ), .c(
        \e_tx[1][2][20] ) );
  low_swing_rx \ys[2].xs[1].tx_rx[21].n_low_swing_rx  ( .i(\s_tx[1][1][21] ), 
        .o(\n[1][2][21] ) );
  low_swing_rx \ys[2].xs[1].tx_rx[21].w_low_swing_rx  ( .i(\e_tx[0][2][21] ), 
        .o(\w[1][2][21] ) );
  low_swing_tx \ys[2].xs[1].tx_rx[21].s_low_swing_tx  ( .i(\s[1][2][21] ), .c(
        \s_tx[1][2][21] ) );
  low_swing_tx \ys[2].xs[1].tx_rx[21].e_low_swing_tx  ( .i(\e[1][2][21] ), .c(
        \e_tx[1][2][21] ) );
  low_swing_rx \ys[2].xs[1].tx_rx[22].n_low_swing_rx  ( .i(\s_tx[1][1][22] ), 
        .o(\n[1][2][22] ) );
  low_swing_rx \ys[2].xs[1].tx_rx[22].w_low_swing_rx  ( .i(\e_tx[0][2][22] ), 
        .o(\w[1][2][22] ) );
  low_swing_tx \ys[2].xs[1].tx_rx[22].s_low_swing_tx  ( .i(\s[1][2][22] ), .c(
        \s_tx[1][2][22] ) );
  low_swing_tx \ys[2].xs[1].tx_rx[22].e_low_swing_tx  ( .i(\e[1][2][22] ), .c(
        \e_tx[1][2][22] ) );
  low_swing_rx \ys[2].xs[1].tx_rx[23].n_low_swing_rx  ( .i(\s_tx[1][1][23] ), 
        .o(\n[1][2][23] ) );
  low_swing_rx \ys[2].xs[1].tx_rx[23].w_low_swing_rx  ( .i(\e_tx[0][2][23] ), 
        .o(\w[1][2][23] ) );
  low_swing_tx \ys[2].xs[1].tx_rx[23].s_low_swing_tx  ( .i(\s[1][2][23] ), .c(
        \s_tx[1][2][23] ) );
  low_swing_tx \ys[2].xs[1].tx_rx[23].e_low_swing_tx  ( .i(\e[1][2][23] ), .c(
        \e_tx[1][2][23] ) );
  low_swing_rx \ys[2].xs[1].tx_rx[24].n_low_swing_rx  ( .i(\s_tx[1][1][24] ), 
        .o(\n[1][2][24] ) );
  low_swing_rx \ys[2].xs[1].tx_rx[24].w_low_swing_rx  ( .i(\e_tx[0][2][24] ), 
        .o(\w[1][2][24] ) );
  low_swing_tx \ys[2].xs[1].tx_rx[24].s_low_swing_tx  ( .i(\s[1][2][24] ), .c(
        \s_tx[1][2][24] ) );
  low_swing_tx \ys[2].xs[1].tx_rx[24].e_low_swing_tx  ( .i(\e[1][2][24] ), .c(
        \e_tx[1][2][24] ) );
  low_swing_rx \ys[2].xs[1].tx_rx[25].n_low_swing_rx  ( .i(\s_tx[1][1][25] ), 
        .o(\n[1][2][25] ) );
  low_swing_rx \ys[2].xs[1].tx_rx[25].w_low_swing_rx  ( .i(\e_tx[0][2][25] ), 
        .o(\w[1][2][25] ) );
  low_swing_tx \ys[2].xs[1].tx_rx[25].s_low_swing_tx  ( .i(\s[1][2][25] ), .c(
        \s_tx[1][2][25] ) );
  low_swing_tx \ys[2].xs[1].tx_rx[25].e_low_swing_tx  ( .i(\e[1][2][25] ), .c(
        \e_tx[1][2][25] ) );
  low_swing_rx \ys[2].xs[1].tx_rx[26].n_low_swing_rx  ( .i(\s_tx[1][1][26] ), 
        .o(\n[1][2][26] ) );
  low_swing_rx \ys[2].xs[1].tx_rx[26].w_low_swing_rx  ( .i(\e_tx[0][2][26] ), 
        .o(\w[1][2][26] ) );
  low_swing_tx \ys[2].xs[1].tx_rx[26].s_low_swing_tx  ( .i(\s[1][2][26] ), .c(
        \s_tx[1][2][26] ) );
  low_swing_tx \ys[2].xs[1].tx_rx[26].e_low_swing_tx  ( .i(\e[1][2][26] ), .c(
        \e_tx[1][2][26] ) );
  low_swing_rx \ys[2].xs[1].tx_rx[27].n_low_swing_rx  ( .i(\s_tx[1][1][27] ), 
        .o(\n[1][2][27] ) );
  low_swing_rx \ys[2].xs[1].tx_rx[27].w_low_swing_rx  ( .i(\e_tx[0][2][27] ), 
        .o(\w[1][2][27] ) );
  low_swing_tx \ys[2].xs[1].tx_rx[27].s_low_swing_tx  ( .i(\s[1][2][27] ), .c(
        \s_tx[1][2][27] ) );
  low_swing_tx \ys[2].xs[1].tx_rx[27].e_low_swing_tx  ( .i(\e[1][2][27] ), .c(
        \e_tx[1][2][27] ) );
  low_swing_rx \ys[2].xs[1].tx_rx[28].n_low_swing_rx  ( .i(\s_tx[1][1][28] ), 
        .o(\n[1][2][28] ) );
  low_swing_rx \ys[2].xs[1].tx_rx[28].w_low_swing_rx  ( .i(\e_tx[0][2][28] ), 
        .o(\w[1][2][28] ) );
  low_swing_tx \ys[2].xs[1].tx_rx[28].s_low_swing_tx  ( .i(\s[1][2][28] ), .c(
        \s_tx[1][2][28] ) );
  low_swing_tx \ys[2].xs[1].tx_rx[28].e_low_swing_tx  ( .i(\e[1][2][28] ), .c(
        \e_tx[1][2][28] ) );
  low_swing_rx \ys[2].xs[1].tx_rx[29].n_low_swing_rx  ( .i(\s_tx[1][1][29] ), 
        .o(\n[1][2][29] ) );
  low_swing_rx \ys[2].xs[1].tx_rx[29].w_low_swing_rx  ( .i(\e_tx[0][2][29] ), 
        .o(\w[1][2][29] ) );
  low_swing_tx \ys[2].xs[1].tx_rx[29].s_low_swing_tx  ( .i(\s[1][2][29] ), .c(
        \s_tx[1][2][29] ) );
  low_swing_tx \ys[2].xs[1].tx_rx[29].e_low_swing_tx  ( .i(\e[1][2][29] ), .c(
        \e_tx[1][2][29] ) );
  low_swing_rx \ys[2].xs[1].tx_rx[30].n_low_swing_rx  ( .i(\s_tx[1][1][30] ), 
        .o(\n[1][2][30] ) );
  low_swing_rx \ys[2].xs[1].tx_rx[30].w_low_swing_rx  ( .i(\e_tx[0][2][30] ), 
        .o(\w[1][2][30] ) );
  low_swing_tx \ys[2].xs[1].tx_rx[30].s_low_swing_tx  ( .i(\s[1][2][30] ), .c(
        \s_tx[1][2][30] ) );
  low_swing_tx \ys[2].xs[1].tx_rx[30].e_low_swing_tx  ( .i(\e[1][2][30] ), .c(
        \e_tx[1][2][30] ) );
  low_swing_rx \ys[2].xs[1].tx_rx[31].n_low_swing_rx  ( .i(\s_tx[1][1][31] ), 
        .o(\n[1][2][31] ) );
  low_swing_rx \ys[2].xs[1].tx_rx[31].w_low_swing_rx  ( .i(\e_tx[0][2][31] ), 
        .o(\w[1][2][31] ) );
  low_swing_tx \ys[2].xs[1].tx_rx[31].s_low_swing_tx  ( .i(\s[1][2][31] ), .c(
        \s_tx[1][2][31] ) );
  low_swing_tx \ys[2].xs[1].tx_rx[31].e_low_swing_tx  ( .i(\e[1][2][31] ), .c(
        \e_tx[1][2][31] ) );
  low_swing_rx \ys[2].xs[1].tx_rx[32].n_low_swing_rx  ( .i(\s_tx[1][1][32] ), 
        .o(\n[1][2][32] ) );
  low_swing_rx \ys[2].xs[1].tx_rx[32].w_low_swing_rx  ( .i(\e_tx[0][2][32] ), 
        .o(\w[1][2][32] ) );
  low_swing_tx \ys[2].xs[1].tx_rx[32].s_low_swing_tx  ( .i(\s[1][2][32] ), .c(
        \s_tx[1][2][32] ) );
  low_swing_tx \ys[2].xs[1].tx_rx[32].e_low_swing_tx  ( .i(\e[1][2][32] ), .c(
        \e_tx[1][2][32] ) );
  low_swing_rx \ys[2].xs[1].tx_rx[33].n_low_swing_rx  ( .i(\s_tx[1][1][33] ), 
        .o(\n[1][2][33] ) );
  low_swing_rx \ys[2].xs[1].tx_rx[33].w_low_swing_rx  ( .i(\e_tx[0][2][33] ), 
        .o(\w[1][2][33] ) );
  low_swing_tx \ys[2].xs[1].tx_rx[33].s_low_swing_tx  ( .i(\s[1][2][33] ), .c(
        \s_tx[1][2][33] ) );
  low_swing_tx \ys[2].xs[1].tx_rx[33].e_low_swing_tx  ( .i(\e[1][2][33] ), .c(
        \e_tx[1][2][33] ) );
  low_swing_rx \ys[2].xs[1].tx_rx[34].n_low_swing_rx  ( .i(\s_tx[1][1][34] ), 
        .o(\n[1][2][34] ) );
  low_swing_rx \ys[2].xs[1].tx_rx[34].w_low_swing_rx  ( .i(\e_tx[0][2][34] ), 
        .o(\w[1][2][34] ) );
  low_swing_tx \ys[2].xs[1].tx_rx[34].s_low_swing_tx  ( .i(\s[1][2][34] ), .c(
        \s_tx[1][2][34] ) );
  low_swing_tx \ys[2].xs[1].tx_rx[34].e_low_swing_tx  ( .i(\e[1][2][34] ), .c(
        \e_tx[1][2][34] ) );
  low_swing_rx \ys[2].xs[1].tx_rx[35].n_low_swing_rx  ( .i(\s_tx[1][1][35] ), 
        .o(\n[1][2][35] ) );
  low_swing_rx \ys[2].xs[1].tx_rx[35].w_low_swing_rx  ( .i(\e_tx[0][2][35] ), 
        .o(\w[1][2][35] ) );
  low_swing_tx \ys[2].xs[1].tx_rx[35].s_low_swing_tx  ( .i(\s[1][2][35] ), .c(
        \s_tx[1][2][35] ) );
  low_swing_tx \ys[2].xs[1].tx_rx[35].e_low_swing_tx  ( .i(\e[1][2][35] ), .c(
        \e_tx[1][2][35] ) );
  low_swing_rx \ys[2].xs[1].tx_rx[36].n_low_swing_rx  ( .i(\s_tx[1][1][36] ), 
        .o(\n[1][2][36] ) );
  low_swing_rx \ys[2].xs[1].tx_rx[36].w_low_swing_rx  ( .i(\e_tx[0][2][36] ), 
        .o(\w[1][2][36] ) );
  low_swing_tx \ys[2].xs[1].tx_rx[36].s_low_swing_tx  ( .i(\s[1][2][36] ), .c(
        \s_tx[1][2][36] ) );
  low_swing_tx \ys[2].xs[1].tx_rx[36].e_low_swing_tx  ( .i(\e[1][2][36] ), .c(
        \e_tx[1][2][36] ) );
  low_swing_rx \ys[2].xs[2].tx_rx[0].n_low_swing_rx  ( .i(\s_tx[2][1][0] ), 
        .o(\n[2][2][0] ) );
  low_swing_rx \ys[2].xs[2].tx_rx[0].w_low_swing_rx  ( .i(\e_tx[1][2][0] ), 
        .o(\w[2][2][0] ) );
  low_swing_tx \ys[2].xs[2].tx_rx[0].s_low_swing_tx  ( .i(\s[2][2][0] ), .c(
        \s_tx[2][2][0] ) );
  low_swing_tx \ys[2].xs[2].tx_rx[0].e_low_swing_tx  ( .i(\e[2][2][0] ), .c(
        \e_tx[2][2][0] ) );
  low_swing_rx \ys[2].xs[2].tx_rx[1].n_low_swing_rx  ( .i(\s_tx[2][1][1] ), 
        .o(\n[2][2][1] ) );
  low_swing_rx \ys[2].xs[2].tx_rx[1].w_low_swing_rx  ( .i(\e_tx[1][2][1] ), 
        .o(\w[2][2][1] ) );
  low_swing_tx \ys[2].xs[2].tx_rx[1].s_low_swing_tx  ( .i(\s[2][2][1] ), .c(
        \s_tx[2][2][1] ) );
  low_swing_tx \ys[2].xs[2].tx_rx[1].e_low_swing_tx  ( .i(\e[2][2][1] ), .c(
        \e_tx[2][2][1] ) );
  low_swing_rx \ys[2].xs[2].tx_rx[2].n_low_swing_rx  ( .i(\s_tx[2][1][2] ), 
        .o(\n[2][2][2] ) );
  low_swing_rx \ys[2].xs[2].tx_rx[2].w_low_swing_rx  ( .i(\e_tx[1][2][2] ), 
        .o(\w[2][2][2] ) );
  low_swing_tx \ys[2].xs[2].tx_rx[2].s_low_swing_tx  ( .i(\s[2][2][2] ), .c(
        \s_tx[2][2][2] ) );
  low_swing_tx \ys[2].xs[2].tx_rx[2].e_low_swing_tx  ( .i(\e[2][2][2] ), .c(
        \e_tx[2][2][2] ) );
  low_swing_rx \ys[2].xs[2].tx_rx[3].n_low_swing_rx  ( .i(\s_tx[2][1][3] ), 
        .o(\n[2][2][3] ) );
  low_swing_rx \ys[2].xs[2].tx_rx[3].w_low_swing_rx  ( .i(\e_tx[1][2][3] ), 
        .o(\w[2][2][3] ) );
  low_swing_tx \ys[2].xs[2].tx_rx[3].s_low_swing_tx  ( .i(\s[2][2][3] ), .c(
        \s_tx[2][2][3] ) );
  low_swing_tx \ys[2].xs[2].tx_rx[3].e_low_swing_tx  ( .i(\e[2][2][3] ), .c(
        \e_tx[2][2][3] ) );
  low_swing_rx \ys[2].xs[2].tx_rx[4].n_low_swing_rx  ( .i(\s_tx[2][1][4] ), 
        .o(\n[2][2][4] ) );
  low_swing_rx \ys[2].xs[2].tx_rx[4].w_low_swing_rx  ( .i(\e_tx[1][2][4] ), 
        .o(\w[2][2][4] ) );
  low_swing_tx \ys[2].xs[2].tx_rx[4].s_low_swing_tx  ( .i(\s[2][2][4] ), .c(
        \s_tx[2][2][4] ) );
  low_swing_tx \ys[2].xs[2].tx_rx[4].e_low_swing_tx  ( .i(\e[2][2][4] ), .c(
        \e_tx[2][2][4] ) );
  low_swing_rx \ys[2].xs[2].tx_rx[5].n_low_swing_rx  ( .i(\s_tx[2][1][5] ), 
        .o(\n[2][2][5] ) );
  low_swing_rx \ys[2].xs[2].tx_rx[5].w_low_swing_rx  ( .i(\e_tx[1][2][5] ), 
        .o(\w[2][2][5] ) );
  low_swing_tx \ys[2].xs[2].tx_rx[5].s_low_swing_tx  ( .i(\s[2][2][5] ), .c(
        \s_tx[2][2][5] ) );
  low_swing_tx \ys[2].xs[2].tx_rx[5].e_low_swing_tx  ( .i(\e[2][2][5] ), .c(
        \e_tx[2][2][5] ) );
  low_swing_rx \ys[2].xs[2].tx_rx[6].n_low_swing_rx  ( .i(\s_tx[2][1][6] ), 
        .o(\n[2][2][6] ) );
  low_swing_rx \ys[2].xs[2].tx_rx[6].w_low_swing_rx  ( .i(\e_tx[1][2][6] ), 
        .o(\w[2][2][6] ) );
  low_swing_tx \ys[2].xs[2].tx_rx[6].s_low_swing_tx  ( .i(\s[2][2][6] ), .c(
        \s_tx[2][2][6] ) );
  low_swing_tx \ys[2].xs[2].tx_rx[6].e_low_swing_tx  ( .i(\e[2][2][6] ), .c(
        \e_tx[2][2][6] ) );
  low_swing_rx \ys[2].xs[2].tx_rx[7].n_low_swing_rx  ( .i(\s_tx[2][1][7] ), 
        .o(\n[2][2][7] ) );
  low_swing_rx \ys[2].xs[2].tx_rx[7].w_low_swing_rx  ( .i(\e_tx[1][2][7] ), 
        .o(\w[2][2][7] ) );
  low_swing_tx \ys[2].xs[2].tx_rx[7].s_low_swing_tx  ( .i(\s[2][2][7] ), .c(
        \s_tx[2][2][7] ) );
  low_swing_tx \ys[2].xs[2].tx_rx[7].e_low_swing_tx  ( .i(\e[2][2][7] ), .c(
        \e_tx[2][2][7] ) );
  low_swing_rx \ys[2].xs[2].tx_rx[8].n_low_swing_rx  ( .i(\s_tx[2][1][8] ), 
        .o(\n[2][2][8] ) );
  low_swing_rx \ys[2].xs[2].tx_rx[8].w_low_swing_rx  ( .i(\e_tx[1][2][8] ), 
        .o(\w[2][2][8] ) );
  low_swing_tx \ys[2].xs[2].tx_rx[8].s_low_swing_tx  ( .i(\s[2][2][8] ), .c(
        \s_tx[2][2][8] ) );
  low_swing_tx \ys[2].xs[2].tx_rx[8].e_low_swing_tx  ( .i(\e[2][2][8] ), .c(
        \e_tx[2][2][8] ) );
  low_swing_rx \ys[2].xs[2].tx_rx[9].n_low_swing_rx  ( .i(\s_tx[2][1][9] ), 
        .o(\n[2][2][9] ) );
  low_swing_rx \ys[2].xs[2].tx_rx[9].w_low_swing_rx  ( .i(\e_tx[1][2][9] ), 
        .o(\w[2][2][9] ) );
  low_swing_tx \ys[2].xs[2].tx_rx[9].s_low_swing_tx  ( .i(\s[2][2][9] ), .c(
        \s_tx[2][2][9] ) );
  low_swing_tx \ys[2].xs[2].tx_rx[9].e_low_swing_tx  ( .i(\e[2][2][9] ), .c(
        \e_tx[2][2][9] ) );
  low_swing_rx \ys[2].xs[2].tx_rx[10].n_low_swing_rx  ( .i(\s_tx[2][1][10] ), 
        .o(\n[2][2][10] ) );
  low_swing_rx \ys[2].xs[2].tx_rx[10].w_low_swing_rx  ( .i(\e_tx[1][2][10] ), 
        .o(\w[2][2][10] ) );
  low_swing_tx \ys[2].xs[2].tx_rx[10].s_low_swing_tx  ( .i(\s[2][2][10] ), .c(
        \s_tx[2][2][10] ) );
  low_swing_tx \ys[2].xs[2].tx_rx[10].e_low_swing_tx  ( .i(\e[2][2][10] ), .c(
        \e_tx[2][2][10] ) );
  low_swing_rx \ys[2].xs[2].tx_rx[11].n_low_swing_rx  ( .i(\s_tx[2][1][11] ), 
        .o(\n[2][2][11] ) );
  low_swing_rx \ys[2].xs[2].tx_rx[11].w_low_swing_rx  ( .i(\e_tx[1][2][11] ), 
        .o(\w[2][2][11] ) );
  low_swing_tx \ys[2].xs[2].tx_rx[11].s_low_swing_tx  ( .i(\s[2][2][11] ), .c(
        \s_tx[2][2][11] ) );
  low_swing_tx \ys[2].xs[2].tx_rx[11].e_low_swing_tx  ( .i(\e[2][2][11] ), .c(
        \e_tx[2][2][11] ) );
  low_swing_rx \ys[2].xs[2].tx_rx[12].n_low_swing_rx  ( .i(\s_tx[2][1][12] ), 
        .o(\n[2][2][12] ) );
  low_swing_rx \ys[2].xs[2].tx_rx[12].w_low_swing_rx  ( .i(\e_tx[1][2][12] ), 
        .o(\w[2][2][12] ) );
  low_swing_tx \ys[2].xs[2].tx_rx[12].s_low_swing_tx  ( .i(\s[2][2][12] ), .c(
        \s_tx[2][2][12] ) );
  low_swing_tx \ys[2].xs[2].tx_rx[12].e_low_swing_tx  ( .i(\e[2][2][12] ), .c(
        \e_tx[2][2][12] ) );
  low_swing_rx \ys[2].xs[2].tx_rx[13].n_low_swing_rx  ( .i(\s_tx[2][1][13] ), 
        .o(\n[2][2][13] ) );
  low_swing_rx \ys[2].xs[2].tx_rx[13].w_low_swing_rx  ( .i(\e_tx[1][2][13] ), 
        .o(\w[2][2][13] ) );
  low_swing_tx \ys[2].xs[2].tx_rx[13].s_low_swing_tx  ( .i(\s[2][2][13] ), .c(
        \s_tx[2][2][13] ) );
  low_swing_tx \ys[2].xs[2].tx_rx[13].e_low_swing_tx  ( .i(\e[2][2][13] ), .c(
        \e_tx[2][2][13] ) );
  low_swing_rx \ys[2].xs[2].tx_rx[14].n_low_swing_rx  ( .i(\s_tx[2][1][14] ), 
        .o(\n[2][2][14] ) );
  low_swing_rx \ys[2].xs[2].tx_rx[14].w_low_swing_rx  ( .i(\e_tx[1][2][14] ), 
        .o(\w[2][2][14] ) );
  low_swing_tx \ys[2].xs[2].tx_rx[14].s_low_swing_tx  ( .i(\s[2][2][14] ), .c(
        \s_tx[2][2][14] ) );
  low_swing_tx \ys[2].xs[2].tx_rx[14].e_low_swing_tx  ( .i(\e[2][2][14] ), .c(
        \e_tx[2][2][14] ) );
  low_swing_rx \ys[2].xs[2].tx_rx[15].n_low_swing_rx  ( .i(\s_tx[2][1][15] ), 
        .o(\n[2][2][15] ) );
  low_swing_rx \ys[2].xs[2].tx_rx[15].w_low_swing_rx  ( .i(\e_tx[1][2][15] ), 
        .o(\w[2][2][15] ) );
  low_swing_tx \ys[2].xs[2].tx_rx[15].s_low_swing_tx  ( .i(\s[2][2][15] ), .c(
        \s_tx[2][2][15] ) );
  low_swing_tx \ys[2].xs[2].tx_rx[15].e_low_swing_tx  ( .i(\e[2][2][15] ), .c(
        \e_tx[2][2][15] ) );
  low_swing_rx \ys[2].xs[2].tx_rx[16].n_low_swing_rx  ( .i(\s_tx[2][1][16] ), 
        .o(\n[2][2][16] ) );
  low_swing_rx \ys[2].xs[2].tx_rx[16].w_low_swing_rx  ( .i(\e_tx[1][2][16] ), 
        .o(\w[2][2][16] ) );
  low_swing_tx \ys[2].xs[2].tx_rx[16].s_low_swing_tx  ( .i(\s[2][2][16] ), .c(
        \s_tx[2][2][16] ) );
  low_swing_tx \ys[2].xs[2].tx_rx[16].e_low_swing_tx  ( .i(\e[2][2][16] ), .c(
        \e_tx[2][2][16] ) );
  low_swing_rx \ys[2].xs[2].tx_rx[17].n_low_swing_rx  ( .i(\s_tx[2][1][17] ), 
        .o(\n[2][2][17] ) );
  low_swing_rx \ys[2].xs[2].tx_rx[17].w_low_swing_rx  ( .i(\e_tx[1][2][17] ), 
        .o(\w[2][2][17] ) );
  low_swing_tx \ys[2].xs[2].tx_rx[17].s_low_swing_tx  ( .i(\s[2][2][17] ), .c(
        \s_tx[2][2][17] ) );
  low_swing_tx \ys[2].xs[2].tx_rx[17].e_low_swing_tx  ( .i(\e[2][2][17] ), .c(
        \e_tx[2][2][17] ) );
  low_swing_rx \ys[2].xs[2].tx_rx[18].n_low_swing_rx  ( .i(\s_tx[2][1][18] ), 
        .o(\n[2][2][18] ) );
  low_swing_rx \ys[2].xs[2].tx_rx[18].w_low_swing_rx  ( .i(\e_tx[1][2][18] ), 
        .o(\w[2][2][18] ) );
  low_swing_tx \ys[2].xs[2].tx_rx[18].s_low_swing_tx  ( .i(\s[2][2][18] ), .c(
        \s_tx[2][2][18] ) );
  low_swing_tx \ys[2].xs[2].tx_rx[18].e_low_swing_tx  ( .i(\e[2][2][18] ), .c(
        \e_tx[2][2][18] ) );
  low_swing_rx \ys[2].xs[2].tx_rx[19].n_low_swing_rx  ( .i(\s_tx[2][1][19] ), 
        .o(\n[2][2][19] ) );
  low_swing_rx \ys[2].xs[2].tx_rx[19].w_low_swing_rx  ( .i(\e_tx[1][2][19] ), 
        .o(\w[2][2][19] ) );
  low_swing_tx \ys[2].xs[2].tx_rx[19].s_low_swing_tx  ( .i(\s[2][2][19] ), .c(
        \s_tx[2][2][19] ) );
  low_swing_tx \ys[2].xs[2].tx_rx[19].e_low_swing_tx  ( .i(\e[2][2][19] ), .c(
        \e_tx[2][2][19] ) );
  low_swing_rx \ys[2].xs[2].tx_rx[20].n_low_swing_rx  ( .i(\s_tx[2][1][20] ), 
        .o(\n[2][2][20] ) );
  low_swing_rx \ys[2].xs[2].tx_rx[20].w_low_swing_rx  ( .i(\e_tx[1][2][20] ), 
        .o(\w[2][2][20] ) );
  low_swing_tx \ys[2].xs[2].tx_rx[20].s_low_swing_tx  ( .i(\s[2][2][20] ), .c(
        \s_tx[2][2][20] ) );
  low_swing_tx \ys[2].xs[2].tx_rx[20].e_low_swing_tx  ( .i(\e[2][2][20] ), .c(
        \e_tx[2][2][20] ) );
  low_swing_rx \ys[2].xs[2].tx_rx[21].n_low_swing_rx  ( .i(\s_tx[2][1][21] ), 
        .o(\n[2][2][21] ) );
  low_swing_rx \ys[2].xs[2].tx_rx[21].w_low_swing_rx  ( .i(\e_tx[1][2][21] ), 
        .o(\w[2][2][21] ) );
  low_swing_tx \ys[2].xs[2].tx_rx[21].s_low_swing_tx  ( .i(\s[2][2][21] ), .c(
        \s_tx[2][2][21] ) );
  low_swing_tx \ys[2].xs[2].tx_rx[21].e_low_swing_tx  ( .i(\e[2][2][21] ), .c(
        \e_tx[2][2][21] ) );
  low_swing_rx \ys[2].xs[2].tx_rx[22].n_low_swing_rx  ( .i(\s_tx[2][1][22] ), 
        .o(\n[2][2][22] ) );
  low_swing_rx \ys[2].xs[2].tx_rx[22].w_low_swing_rx  ( .i(\e_tx[1][2][22] ), 
        .o(\w[2][2][22] ) );
  low_swing_tx \ys[2].xs[2].tx_rx[22].s_low_swing_tx  ( .i(\s[2][2][22] ), .c(
        \s_tx[2][2][22] ) );
  low_swing_tx \ys[2].xs[2].tx_rx[22].e_low_swing_tx  ( .i(\e[2][2][22] ), .c(
        \e_tx[2][2][22] ) );
  low_swing_rx \ys[2].xs[2].tx_rx[23].n_low_swing_rx  ( .i(\s_tx[2][1][23] ), 
        .o(\n[2][2][23] ) );
  low_swing_rx \ys[2].xs[2].tx_rx[23].w_low_swing_rx  ( .i(\e_tx[1][2][23] ), 
        .o(\w[2][2][23] ) );
  low_swing_tx \ys[2].xs[2].tx_rx[23].s_low_swing_tx  ( .i(\s[2][2][23] ), .c(
        \s_tx[2][2][23] ) );
  low_swing_tx \ys[2].xs[2].tx_rx[23].e_low_swing_tx  ( .i(\e[2][2][23] ), .c(
        \e_tx[2][2][23] ) );
  low_swing_rx \ys[2].xs[2].tx_rx[24].n_low_swing_rx  ( .i(\s_tx[2][1][24] ), 
        .o(\n[2][2][24] ) );
  low_swing_rx \ys[2].xs[2].tx_rx[24].w_low_swing_rx  ( .i(\e_tx[1][2][24] ), 
        .o(\w[2][2][24] ) );
  low_swing_tx \ys[2].xs[2].tx_rx[24].s_low_swing_tx  ( .i(\s[2][2][24] ), .c(
        \s_tx[2][2][24] ) );
  low_swing_tx \ys[2].xs[2].tx_rx[24].e_low_swing_tx  ( .i(\e[2][2][24] ), .c(
        \e_tx[2][2][24] ) );
  low_swing_rx \ys[2].xs[2].tx_rx[25].n_low_swing_rx  ( .i(\s_tx[2][1][25] ), 
        .o(\n[2][2][25] ) );
  low_swing_rx \ys[2].xs[2].tx_rx[25].w_low_swing_rx  ( .i(\e_tx[1][2][25] ), 
        .o(\w[2][2][25] ) );
  low_swing_tx \ys[2].xs[2].tx_rx[25].s_low_swing_tx  ( .i(\s[2][2][25] ), .c(
        \s_tx[2][2][25] ) );
  low_swing_tx \ys[2].xs[2].tx_rx[25].e_low_swing_tx  ( .i(\e[2][2][25] ), .c(
        \e_tx[2][2][25] ) );
  low_swing_rx \ys[2].xs[2].tx_rx[26].n_low_swing_rx  ( .i(\s_tx[2][1][26] ), 
        .o(\n[2][2][26] ) );
  low_swing_rx \ys[2].xs[2].tx_rx[26].w_low_swing_rx  ( .i(\e_tx[1][2][26] ), 
        .o(\w[2][2][26] ) );
  low_swing_tx \ys[2].xs[2].tx_rx[26].s_low_swing_tx  ( .i(\s[2][2][26] ), .c(
        \s_tx[2][2][26] ) );
  low_swing_tx \ys[2].xs[2].tx_rx[26].e_low_swing_tx  ( .i(\e[2][2][26] ), .c(
        \e_tx[2][2][26] ) );
  low_swing_rx \ys[2].xs[2].tx_rx[27].n_low_swing_rx  ( .i(\s_tx[2][1][27] ), 
        .o(\n[2][2][27] ) );
  low_swing_rx \ys[2].xs[2].tx_rx[27].w_low_swing_rx  ( .i(\e_tx[1][2][27] ), 
        .o(\w[2][2][27] ) );
  low_swing_tx \ys[2].xs[2].tx_rx[27].s_low_swing_tx  ( .i(\s[2][2][27] ), .c(
        \s_tx[2][2][27] ) );
  low_swing_tx \ys[2].xs[2].tx_rx[27].e_low_swing_tx  ( .i(\e[2][2][27] ), .c(
        \e_tx[2][2][27] ) );
  low_swing_rx \ys[2].xs[2].tx_rx[28].n_low_swing_rx  ( .i(\s_tx[2][1][28] ), 
        .o(\n[2][2][28] ) );
  low_swing_rx \ys[2].xs[2].tx_rx[28].w_low_swing_rx  ( .i(\e_tx[1][2][28] ), 
        .o(\w[2][2][28] ) );
  low_swing_tx \ys[2].xs[2].tx_rx[28].s_low_swing_tx  ( .i(\s[2][2][28] ), .c(
        \s_tx[2][2][28] ) );
  low_swing_tx \ys[2].xs[2].tx_rx[28].e_low_swing_tx  ( .i(\e[2][2][28] ), .c(
        \e_tx[2][2][28] ) );
  low_swing_rx \ys[2].xs[2].tx_rx[29].n_low_swing_rx  ( .i(\s_tx[2][1][29] ), 
        .o(\n[2][2][29] ) );
  low_swing_rx \ys[2].xs[2].tx_rx[29].w_low_swing_rx  ( .i(\e_tx[1][2][29] ), 
        .o(\w[2][2][29] ) );
  low_swing_tx \ys[2].xs[2].tx_rx[29].s_low_swing_tx  ( .i(\s[2][2][29] ), .c(
        \s_tx[2][2][29] ) );
  low_swing_tx \ys[2].xs[2].tx_rx[29].e_low_swing_tx  ( .i(\e[2][2][29] ), .c(
        \e_tx[2][2][29] ) );
  low_swing_rx \ys[2].xs[2].tx_rx[30].n_low_swing_rx  ( .i(\s_tx[2][1][30] ), 
        .o(\n[2][2][30] ) );
  low_swing_rx \ys[2].xs[2].tx_rx[30].w_low_swing_rx  ( .i(\e_tx[1][2][30] ), 
        .o(\w[2][2][30] ) );
  low_swing_tx \ys[2].xs[2].tx_rx[30].s_low_swing_tx  ( .i(\s[2][2][30] ), .c(
        \s_tx[2][2][30] ) );
  low_swing_tx \ys[2].xs[2].tx_rx[30].e_low_swing_tx  ( .i(\e[2][2][30] ), .c(
        \e_tx[2][2][30] ) );
  low_swing_rx \ys[2].xs[2].tx_rx[31].n_low_swing_rx  ( .i(\s_tx[2][1][31] ), 
        .o(\n[2][2][31] ) );
  low_swing_rx \ys[2].xs[2].tx_rx[31].w_low_swing_rx  ( .i(\e_tx[1][2][31] ), 
        .o(\w[2][2][31] ) );
  low_swing_tx \ys[2].xs[2].tx_rx[31].s_low_swing_tx  ( .i(\s[2][2][31] ), .c(
        \s_tx[2][2][31] ) );
  low_swing_tx \ys[2].xs[2].tx_rx[31].e_low_swing_tx  ( .i(\e[2][2][31] ), .c(
        \e_tx[2][2][31] ) );
  low_swing_rx \ys[2].xs[2].tx_rx[32].n_low_swing_rx  ( .i(\s_tx[2][1][32] ), 
        .o(\n[2][2][32] ) );
  low_swing_rx \ys[2].xs[2].tx_rx[32].w_low_swing_rx  ( .i(\e_tx[1][2][32] ), 
        .o(\w[2][2][32] ) );
  low_swing_tx \ys[2].xs[2].tx_rx[32].s_low_swing_tx  ( .i(\s[2][2][32] ), .c(
        \s_tx[2][2][32] ) );
  low_swing_tx \ys[2].xs[2].tx_rx[32].e_low_swing_tx  ( .i(\e[2][2][32] ), .c(
        \e_tx[2][2][32] ) );
  low_swing_rx \ys[2].xs[2].tx_rx[33].n_low_swing_rx  ( .i(\s_tx[2][1][33] ), 
        .o(\n[2][2][33] ) );
  low_swing_rx \ys[2].xs[2].tx_rx[33].w_low_swing_rx  ( .i(\e_tx[1][2][33] ), 
        .o(\w[2][2][33] ) );
  low_swing_tx \ys[2].xs[2].tx_rx[33].s_low_swing_tx  ( .i(\s[2][2][33] ), .c(
        \s_tx[2][2][33] ) );
  low_swing_tx \ys[2].xs[2].tx_rx[33].e_low_swing_tx  ( .i(\e[2][2][33] ), .c(
        \e_tx[2][2][33] ) );
  low_swing_rx \ys[2].xs[2].tx_rx[34].n_low_swing_rx  ( .i(\s_tx[2][1][34] ), 
        .o(\n[2][2][34] ) );
  low_swing_rx \ys[2].xs[2].tx_rx[34].w_low_swing_rx  ( .i(\e_tx[1][2][34] ), 
        .o(\w[2][2][34] ) );
  low_swing_tx \ys[2].xs[2].tx_rx[34].s_low_swing_tx  ( .i(\s[2][2][34] ), .c(
        \s_tx[2][2][34] ) );
  low_swing_tx \ys[2].xs[2].tx_rx[34].e_low_swing_tx  ( .i(\e[2][2][34] ), .c(
        \e_tx[2][2][34] ) );
  low_swing_rx \ys[2].xs[2].tx_rx[35].n_low_swing_rx  ( .i(\s_tx[2][1][35] ), 
        .o(\n[2][2][35] ) );
  low_swing_rx \ys[2].xs[2].tx_rx[35].w_low_swing_rx  ( .i(\e_tx[1][2][35] ), 
        .o(\w[2][2][35] ) );
  low_swing_tx \ys[2].xs[2].tx_rx[35].s_low_swing_tx  ( .i(\s[2][2][35] ), .c(
        \s_tx[2][2][35] ) );
  low_swing_tx \ys[2].xs[2].tx_rx[35].e_low_swing_tx  ( .i(\e[2][2][35] ), .c(
        \e_tx[2][2][35] ) );
  low_swing_rx \ys[2].xs[2].tx_rx[36].n_low_swing_rx  ( .i(\s_tx[2][1][36] ), 
        .o(\n[2][2][36] ) );
  low_swing_rx \ys[2].xs[2].tx_rx[36].w_low_swing_rx  ( .i(\e_tx[1][2][36] ), 
        .o(\w[2][2][36] ) );
  low_swing_tx \ys[2].xs[2].tx_rx[36].s_low_swing_tx  ( .i(\s[2][2][36] ), .c(
        \s_tx[2][2][36] ) );
  low_swing_tx \ys[2].xs[2].tx_rx[36].e_low_swing_tx  ( .i(\e[2][2][36] ), .c(
        \e_tx[2][2][36] ) );
  low_swing_rx \ys[2].xs[3].tx_rx[0].n_low_swing_rx  ( .i(\s_tx[3][1][0] ), 
        .o(\n[3][2][0] ) );
  low_swing_rx \ys[2].xs[3].tx_rx[0].w_low_swing_rx  ( .i(\e_tx[2][2][0] ), 
        .o(\w[3][2][0] ) );
  low_swing_tx \ys[2].xs[3].tx_rx[0].s_low_swing_tx  ( .i(\s[3][2][0] ), .c(
        \s_tx[3][2][0] ) );
  low_swing_tx \ys[2].xs[3].tx_rx[0].e_low_swing_tx  ( .i(\e[3][2][0] ), .c(
        \e_tx[3][2][0] ) );
  low_swing_rx \ys[2].xs[3].tx_rx[1].n_low_swing_rx  ( .i(\s_tx[3][1][1] ), 
        .o(\n[3][2][1] ) );
  low_swing_rx \ys[2].xs[3].tx_rx[1].w_low_swing_rx  ( .i(\e_tx[2][2][1] ), 
        .o(\w[3][2][1] ) );
  low_swing_tx \ys[2].xs[3].tx_rx[1].s_low_swing_tx  ( .i(\s[3][2][1] ), .c(
        \s_tx[3][2][1] ) );
  low_swing_tx \ys[2].xs[3].tx_rx[1].e_low_swing_tx  ( .i(\e[3][2][1] ), .c(
        \e_tx[3][2][1] ) );
  low_swing_rx \ys[2].xs[3].tx_rx[2].n_low_swing_rx  ( .i(\s_tx[3][1][2] ), 
        .o(\n[3][2][2] ) );
  low_swing_rx \ys[2].xs[3].tx_rx[2].w_low_swing_rx  ( .i(\e_tx[2][2][2] ), 
        .o(\w[3][2][2] ) );
  low_swing_tx \ys[2].xs[3].tx_rx[2].s_low_swing_tx  ( .i(\s[3][2][2] ), .c(
        \s_tx[3][2][2] ) );
  low_swing_tx \ys[2].xs[3].tx_rx[2].e_low_swing_tx  ( .i(\e[3][2][2] ), .c(
        \e_tx[3][2][2] ) );
  low_swing_rx \ys[2].xs[3].tx_rx[3].n_low_swing_rx  ( .i(\s_tx[3][1][3] ), 
        .o(\n[3][2][3] ) );
  low_swing_rx \ys[2].xs[3].tx_rx[3].w_low_swing_rx  ( .i(\e_tx[2][2][3] ), 
        .o(\w[3][2][3] ) );
  low_swing_tx \ys[2].xs[3].tx_rx[3].s_low_swing_tx  ( .i(\s[3][2][3] ), .c(
        \s_tx[3][2][3] ) );
  low_swing_tx \ys[2].xs[3].tx_rx[3].e_low_swing_tx  ( .i(\e[3][2][3] ), .c(
        \e_tx[3][2][3] ) );
  low_swing_rx \ys[2].xs[3].tx_rx[4].n_low_swing_rx  ( .i(\s_tx[3][1][4] ), 
        .o(\n[3][2][4] ) );
  low_swing_rx \ys[2].xs[3].tx_rx[4].w_low_swing_rx  ( .i(\e_tx[2][2][4] ), 
        .o(\w[3][2][4] ) );
  low_swing_tx \ys[2].xs[3].tx_rx[4].s_low_swing_tx  ( .i(\s[3][2][4] ), .c(
        \s_tx[3][2][4] ) );
  low_swing_tx \ys[2].xs[3].tx_rx[4].e_low_swing_tx  ( .i(\e[3][2][4] ), .c(
        \e_tx[3][2][4] ) );
  low_swing_rx \ys[2].xs[3].tx_rx[5].n_low_swing_rx  ( .i(\s_tx[3][1][5] ), 
        .o(\n[3][2][5] ) );
  low_swing_rx \ys[2].xs[3].tx_rx[5].w_low_swing_rx  ( .i(\e_tx[2][2][5] ), 
        .o(\w[3][2][5] ) );
  low_swing_tx \ys[2].xs[3].tx_rx[5].s_low_swing_tx  ( .i(\s[3][2][5] ), .c(
        \s_tx[3][2][5] ) );
  low_swing_tx \ys[2].xs[3].tx_rx[5].e_low_swing_tx  ( .i(\e[3][2][5] ), .c(
        \e_tx[3][2][5] ) );
  low_swing_rx \ys[2].xs[3].tx_rx[6].n_low_swing_rx  ( .i(\s_tx[3][1][6] ), 
        .o(\n[3][2][6] ) );
  low_swing_rx \ys[2].xs[3].tx_rx[6].w_low_swing_rx  ( .i(\e_tx[2][2][6] ), 
        .o(\w[3][2][6] ) );
  low_swing_tx \ys[2].xs[3].tx_rx[6].s_low_swing_tx  ( .i(\s[3][2][6] ), .c(
        \s_tx[3][2][6] ) );
  low_swing_tx \ys[2].xs[3].tx_rx[6].e_low_swing_tx  ( .i(\e[3][2][6] ), .c(
        \e_tx[3][2][6] ) );
  low_swing_rx \ys[2].xs[3].tx_rx[7].n_low_swing_rx  ( .i(\s_tx[3][1][7] ), 
        .o(\n[3][2][7] ) );
  low_swing_rx \ys[2].xs[3].tx_rx[7].w_low_swing_rx  ( .i(\e_tx[2][2][7] ), 
        .o(\w[3][2][7] ) );
  low_swing_tx \ys[2].xs[3].tx_rx[7].s_low_swing_tx  ( .i(\s[3][2][7] ), .c(
        \s_tx[3][2][7] ) );
  low_swing_tx \ys[2].xs[3].tx_rx[7].e_low_swing_tx  ( .i(\e[3][2][7] ), .c(
        \e_tx[3][2][7] ) );
  low_swing_rx \ys[2].xs[3].tx_rx[8].n_low_swing_rx  ( .i(\s_tx[3][1][8] ), 
        .o(\n[3][2][8] ) );
  low_swing_rx \ys[2].xs[3].tx_rx[8].w_low_swing_rx  ( .i(\e_tx[2][2][8] ), 
        .o(\w[3][2][8] ) );
  low_swing_tx \ys[2].xs[3].tx_rx[8].s_low_swing_tx  ( .i(\s[3][2][8] ), .c(
        \s_tx[3][2][8] ) );
  low_swing_tx \ys[2].xs[3].tx_rx[8].e_low_swing_tx  ( .i(\e[3][2][8] ), .c(
        \e_tx[3][2][8] ) );
  low_swing_rx \ys[2].xs[3].tx_rx[9].n_low_swing_rx  ( .i(\s_tx[3][1][9] ), 
        .o(\n[3][2][9] ) );
  low_swing_rx \ys[2].xs[3].tx_rx[9].w_low_swing_rx  ( .i(\e_tx[2][2][9] ), 
        .o(\w[3][2][9] ) );
  low_swing_tx \ys[2].xs[3].tx_rx[9].s_low_swing_tx  ( .i(\s[3][2][9] ), .c(
        \s_tx[3][2][9] ) );
  low_swing_tx \ys[2].xs[3].tx_rx[9].e_low_swing_tx  ( .i(\e[3][2][9] ), .c(
        \e_tx[3][2][9] ) );
  low_swing_rx \ys[2].xs[3].tx_rx[10].n_low_swing_rx  ( .i(\s_tx[3][1][10] ), 
        .o(\n[3][2][10] ) );
  low_swing_rx \ys[2].xs[3].tx_rx[10].w_low_swing_rx  ( .i(\e_tx[2][2][10] ), 
        .o(\w[3][2][10] ) );
  low_swing_tx \ys[2].xs[3].tx_rx[10].s_low_swing_tx  ( .i(\s[3][2][10] ), .c(
        \s_tx[3][2][10] ) );
  low_swing_tx \ys[2].xs[3].tx_rx[10].e_low_swing_tx  ( .i(\e[3][2][10] ), .c(
        \e_tx[3][2][10] ) );
  low_swing_rx \ys[2].xs[3].tx_rx[11].n_low_swing_rx  ( .i(\s_tx[3][1][11] ), 
        .o(\n[3][2][11] ) );
  low_swing_rx \ys[2].xs[3].tx_rx[11].w_low_swing_rx  ( .i(\e_tx[2][2][11] ), 
        .o(\w[3][2][11] ) );
  low_swing_tx \ys[2].xs[3].tx_rx[11].s_low_swing_tx  ( .i(\s[3][2][11] ), .c(
        \s_tx[3][2][11] ) );
  low_swing_tx \ys[2].xs[3].tx_rx[11].e_low_swing_tx  ( .i(\e[3][2][11] ), .c(
        \e_tx[3][2][11] ) );
  low_swing_rx \ys[2].xs[3].tx_rx[12].n_low_swing_rx  ( .i(\s_tx[3][1][12] ), 
        .o(\n[3][2][12] ) );
  low_swing_rx \ys[2].xs[3].tx_rx[12].w_low_swing_rx  ( .i(\e_tx[2][2][12] ), 
        .o(\w[3][2][12] ) );
  low_swing_tx \ys[2].xs[3].tx_rx[12].s_low_swing_tx  ( .i(\s[3][2][12] ), .c(
        \s_tx[3][2][12] ) );
  low_swing_tx \ys[2].xs[3].tx_rx[12].e_low_swing_tx  ( .i(\e[3][2][12] ), .c(
        \e_tx[3][2][12] ) );
  low_swing_rx \ys[2].xs[3].tx_rx[13].n_low_swing_rx  ( .i(\s_tx[3][1][13] ), 
        .o(\n[3][2][13] ) );
  low_swing_rx \ys[2].xs[3].tx_rx[13].w_low_swing_rx  ( .i(\e_tx[2][2][13] ), 
        .o(\w[3][2][13] ) );
  low_swing_tx \ys[2].xs[3].tx_rx[13].s_low_swing_tx  ( .i(\s[3][2][13] ), .c(
        \s_tx[3][2][13] ) );
  low_swing_tx \ys[2].xs[3].tx_rx[13].e_low_swing_tx  ( .i(\e[3][2][13] ), .c(
        \e_tx[3][2][13] ) );
  low_swing_rx \ys[2].xs[3].tx_rx[14].n_low_swing_rx  ( .i(\s_tx[3][1][14] ), 
        .o(\n[3][2][14] ) );
  low_swing_rx \ys[2].xs[3].tx_rx[14].w_low_swing_rx  ( .i(\e_tx[2][2][14] ), 
        .o(\w[3][2][14] ) );
  low_swing_tx \ys[2].xs[3].tx_rx[14].s_low_swing_tx  ( .i(\s[3][2][14] ), .c(
        \s_tx[3][2][14] ) );
  low_swing_tx \ys[2].xs[3].tx_rx[14].e_low_swing_tx  ( .i(\e[3][2][14] ), .c(
        \e_tx[3][2][14] ) );
  low_swing_rx \ys[2].xs[3].tx_rx[15].n_low_swing_rx  ( .i(\s_tx[3][1][15] ), 
        .o(\n[3][2][15] ) );
  low_swing_rx \ys[2].xs[3].tx_rx[15].w_low_swing_rx  ( .i(\e_tx[2][2][15] ), 
        .o(\w[3][2][15] ) );
  low_swing_tx \ys[2].xs[3].tx_rx[15].s_low_swing_tx  ( .i(\s[3][2][15] ), .c(
        \s_tx[3][2][15] ) );
  low_swing_tx \ys[2].xs[3].tx_rx[15].e_low_swing_tx  ( .i(\e[3][2][15] ), .c(
        \e_tx[3][2][15] ) );
  low_swing_rx \ys[2].xs[3].tx_rx[16].n_low_swing_rx  ( .i(\s_tx[3][1][16] ), 
        .o(\n[3][2][16] ) );
  low_swing_rx \ys[2].xs[3].tx_rx[16].w_low_swing_rx  ( .i(\e_tx[2][2][16] ), 
        .o(\w[3][2][16] ) );
  low_swing_tx \ys[2].xs[3].tx_rx[16].s_low_swing_tx  ( .i(\s[3][2][16] ), .c(
        \s_tx[3][2][16] ) );
  low_swing_tx \ys[2].xs[3].tx_rx[16].e_low_swing_tx  ( .i(\e[3][2][16] ), .c(
        \e_tx[3][2][16] ) );
  low_swing_rx \ys[2].xs[3].tx_rx[17].n_low_swing_rx  ( .i(\s_tx[3][1][17] ), 
        .o(\n[3][2][17] ) );
  low_swing_rx \ys[2].xs[3].tx_rx[17].w_low_swing_rx  ( .i(\e_tx[2][2][17] ), 
        .o(\w[3][2][17] ) );
  low_swing_tx \ys[2].xs[3].tx_rx[17].s_low_swing_tx  ( .i(\s[3][2][17] ), .c(
        \s_tx[3][2][17] ) );
  low_swing_tx \ys[2].xs[3].tx_rx[17].e_low_swing_tx  ( .i(\e[3][2][17] ), .c(
        \e_tx[3][2][17] ) );
  low_swing_rx \ys[2].xs[3].tx_rx[18].n_low_swing_rx  ( .i(\s_tx[3][1][18] ), 
        .o(\n[3][2][18] ) );
  low_swing_rx \ys[2].xs[3].tx_rx[18].w_low_swing_rx  ( .i(\e_tx[2][2][18] ), 
        .o(\w[3][2][18] ) );
  low_swing_tx \ys[2].xs[3].tx_rx[18].s_low_swing_tx  ( .i(\s[3][2][18] ), .c(
        \s_tx[3][2][18] ) );
  low_swing_tx \ys[2].xs[3].tx_rx[18].e_low_swing_tx  ( .i(\e[3][2][18] ), .c(
        \e_tx[3][2][18] ) );
  low_swing_rx \ys[2].xs[3].tx_rx[19].n_low_swing_rx  ( .i(\s_tx[3][1][19] ), 
        .o(\n[3][2][19] ) );
  low_swing_rx \ys[2].xs[3].tx_rx[19].w_low_swing_rx  ( .i(\e_tx[2][2][19] ), 
        .o(\w[3][2][19] ) );
  low_swing_tx \ys[2].xs[3].tx_rx[19].s_low_swing_tx  ( .i(\s[3][2][19] ), .c(
        \s_tx[3][2][19] ) );
  low_swing_tx \ys[2].xs[3].tx_rx[19].e_low_swing_tx  ( .i(\e[3][2][19] ), .c(
        \e_tx[3][2][19] ) );
  low_swing_rx \ys[2].xs[3].tx_rx[20].n_low_swing_rx  ( .i(\s_tx[3][1][20] ), 
        .o(\n[3][2][20] ) );
  low_swing_rx \ys[2].xs[3].tx_rx[20].w_low_swing_rx  ( .i(\e_tx[2][2][20] ), 
        .o(\w[3][2][20] ) );
  low_swing_tx \ys[2].xs[3].tx_rx[20].s_low_swing_tx  ( .i(\s[3][2][20] ), .c(
        \s_tx[3][2][20] ) );
  low_swing_tx \ys[2].xs[3].tx_rx[20].e_low_swing_tx  ( .i(\e[3][2][20] ), .c(
        \e_tx[3][2][20] ) );
  low_swing_rx \ys[2].xs[3].tx_rx[21].n_low_swing_rx  ( .i(\s_tx[3][1][21] ), 
        .o(\n[3][2][21] ) );
  low_swing_rx \ys[2].xs[3].tx_rx[21].w_low_swing_rx  ( .i(\e_tx[2][2][21] ), 
        .o(\w[3][2][21] ) );
  low_swing_tx \ys[2].xs[3].tx_rx[21].s_low_swing_tx  ( .i(\s[3][2][21] ), .c(
        \s_tx[3][2][21] ) );
  low_swing_tx \ys[2].xs[3].tx_rx[21].e_low_swing_tx  ( .i(\e[3][2][21] ), .c(
        \e_tx[3][2][21] ) );
  low_swing_rx \ys[2].xs[3].tx_rx[22].n_low_swing_rx  ( .i(\s_tx[3][1][22] ), 
        .o(\n[3][2][22] ) );
  low_swing_rx \ys[2].xs[3].tx_rx[22].w_low_swing_rx  ( .i(\e_tx[2][2][22] ), 
        .o(\w[3][2][22] ) );
  low_swing_tx \ys[2].xs[3].tx_rx[22].s_low_swing_tx  ( .i(\s[3][2][22] ), .c(
        \s_tx[3][2][22] ) );
  low_swing_tx \ys[2].xs[3].tx_rx[22].e_low_swing_tx  ( .i(\e[3][2][22] ), .c(
        \e_tx[3][2][22] ) );
  low_swing_rx \ys[2].xs[3].tx_rx[23].n_low_swing_rx  ( .i(\s_tx[3][1][23] ), 
        .o(\n[3][2][23] ) );
  low_swing_rx \ys[2].xs[3].tx_rx[23].w_low_swing_rx  ( .i(\e_tx[2][2][23] ), 
        .o(\w[3][2][23] ) );
  low_swing_tx \ys[2].xs[3].tx_rx[23].s_low_swing_tx  ( .i(\s[3][2][23] ), .c(
        \s_tx[3][2][23] ) );
  low_swing_tx \ys[2].xs[3].tx_rx[23].e_low_swing_tx  ( .i(\e[3][2][23] ), .c(
        \e_tx[3][2][23] ) );
  low_swing_rx \ys[2].xs[3].tx_rx[24].n_low_swing_rx  ( .i(\s_tx[3][1][24] ), 
        .o(\n[3][2][24] ) );
  low_swing_rx \ys[2].xs[3].tx_rx[24].w_low_swing_rx  ( .i(\e_tx[2][2][24] ), 
        .o(\w[3][2][24] ) );
  low_swing_tx \ys[2].xs[3].tx_rx[24].s_low_swing_tx  ( .i(\s[3][2][24] ), .c(
        \s_tx[3][2][24] ) );
  low_swing_tx \ys[2].xs[3].tx_rx[24].e_low_swing_tx  ( .i(\e[3][2][24] ), .c(
        \e_tx[3][2][24] ) );
  low_swing_rx \ys[2].xs[3].tx_rx[25].n_low_swing_rx  ( .i(\s_tx[3][1][25] ), 
        .o(\n[3][2][25] ) );
  low_swing_rx \ys[2].xs[3].tx_rx[25].w_low_swing_rx  ( .i(\e_tx[2][2][25] ), 
        .o(\w[3][2][25] ) );
  low_swing_tx \ys[2].xs[3].tx_rx[25].s_low_swing_tx  ( .i(\s[3][2][25] ), .c(
        \s_tx[3][2][25] ) );
  low_swing_tx \ys[2].xs[3].tx_rx[25].e_low_swing_tx  ( .i(\e[3][2][25] ), .c(
        \e_tx[3][2][25] ) );
  low_swing_rx \ys[2].xs[3].tx_rx[26].n_low_swing_rx  ( .i(\s_tx[3][1][26] ), 
        .o(\n[3][2][26] ) );
  low_swing_rx \ys[2].xs[3].tx_rx[26].w_low_swing_rx  ( .i(\e_tx[2][2][26] ), 
        .o(\w[3][2][26] ) );
  low_swing_tx \ys[2].xs[3].tx_rx[26].s_low_swing_tx  ( .i(\s[3][2][26] ), .c(
        \s_tx[3][2][26] ) );
  low_swing_tx \ys[2].xs[3].tx_rx[26].e_low_swing_tx  ( .i(\e[3][2][26] ), .c(
        \e_tx[3][2][26] ) );
  low_swing_rx \ys[2].xs[3].tx_rx[27].n_low_swing_rx  ( .i(\s_tx[3][1][27] ), 
        .o(\n[3][2][27] ) );
  low_swing_rx \ys[2].xs[3].tx_rx[27].w_low_swing_rx  ( .i(\e_tx[2][2][27] ), 
        .o(\w[3][2][27] ) );
  low_swing_tx \ys[2].xs[3].tx_rx[27].s_low_swing_tx  ( .i(\s[3][2][27] ), .c(
        \s_tx[3][2][27] ) );
  low_swing_tx \ys[2].xs[3].tx_rx[27].e_low_swing_tx  ( .i(\e[3][2][27] ), .c(
        \e_tx[3][2][27] ) );
  low_swing_rx \ys[2].xs[3].tx_rx[28].n_low_swing_rx  ( .i(\s_tx[3][1][28] ), 
        .o(\n[3][2][28] ) );
  low_swing_rx \ys[2].xs[3].tx_rx[28].w_low_swing_rx  ( .i(\e_tx[2][2][28] ), 
        .o(\w[3][2][28] ) );
  low_swing_tx \ys[2].xs[3].tx_rx[28].s_low_swing_tx  ( .i(\s[3][2][28] ), .c(
        \s_tx[3][2][28] ) );
  low_swing_tx \ys[2].xs[3].tx_rx[28].e_low_swing_tx  ( .i(\e[3][2][28] ), .c(
        \e_tx[3][2][28] ) );
  low_swing_rx \ys[2].xs[3].tx_rx[29].n_low_swing_rx  ( .i(\s_tx[3][1][29] ), 
        .o(\n[3][2][29] ) );
  low_swing_rx \ys[2].xs[3].tx_rx[29].w_low_swing_rx  ( .i(\e_tx[2][2][29] ), 
        .o(\w[3][2][29] ) );
  low_swing_tx \ys[2].xs[3].tx_rx[29].s_low_swing_tx  ( .i(\s[3][2][29] ), .c(
        \s_tx[3][2][29] ) );
  low_swing_tx \ys[2].xs[3].tx_rx[29].e_low_swing_tx  ( .i(\e[3][2][29] ), .c(
        \e_tx[3][2][29] ) );
  low_swing_rx \ys[2].xs[3].tx_rx[30].n_low_swing_rx  ( .i(\s_tx[3][1][30] ), 
        .o(\n[3][2][30] ) );
  low_swing_rx \ys[2].xs[3].tx_rx[30].w_low_swing_rx  ( .i(\e_tx[2][2][30] ), 
        .o(\w[3][2][30] ) );
  low_swing_tx \ys[2].xs[3].tx_rx[30].s_low_swing_tx  ( .i(\s[3][2][30] ), .c(
        \s_tx[3][2][30] ) );
  low_swing_tx \ys[2].xs[3].tx_rx[30].e_low_swing_tx  ( .i(\e[3][2][30] ), .c(
        \e_tx[3][2][30] ) );
  low_swing_rx \ys[2].xs[3].tx_rx[31].n_low_swing_rx  ( .i(\s_tx[3][1][31] ), 
        .o(\n[3][2][31] ) );
  low_swing_rx \ys[2].xs[3].tx_rx[31].w_low_swing_rx  ( .i(\e_tx[2][2][31] ), 
        .o(\w[3][2][31] ) );
  low_swing_tx \ys[2].xs[3].tx_rx[31].s_low_swing_tx  ( .i(\s[3][2][31] ), .c(
        \s_tx[3][2][31] ) );
  low_swing_tx \ys[2].xs[3].tx_rx[31].e_low_swing_tx  ( .i(\e[3][2][31] ), .c(
        \e_tx[3][2][31] ) );
  low_swing_rx \ys[2].xs[3].tx_rx[32].n_low_swing_rx  ( .i(\s_tx[3][1][32] ), 
        .o(\n[3][2][32] ) );
  low_swing_rx \ys[2].xs[3].tx_rx[32].w_low_swing_rx  ( .i(\e_tx[2][2][32] ), 
        .o(\w[3][2][32] ) );
  low_swing_tx \ys[2].xs[3].tx_rx[32].s_low_swing_tx  ( .i(\s[3][2][32] ), .c(
        \s_tx[3][2][32] ) );
  low_swing_tx \ys[2].xs[3].tx_rx[32].e_low_swing_tx  ( .i(\e[3][2][32] ), .c(
        \e_tx[3][2][32] ) );
  low_swing_rx \ys[2].xs[3].tx_rx[33].n_low_swing_rx  ( .i(\s_tx[3][1][33] ), 
        .o(\n[3][2][33] ) );
  low_swing_rx \ys[2].xs[3].tx_rx[33].w_low_swing_rx  ( .i(\e_tx[2][2][33] ), 
        .o(\w[3][2][33] ) );
  low_swing_tx \ys[2].xs[3].tx_rx[33].s_low_swing_tx  ( .i(\s[3][2][33] ), .c(
        \s_tx[3][2][33] ) );
  low_swing_tx \ys[2].xs[3].tx_rx[33].e_low_swing_tx  ( .i(\e[3][2][33] ), .c(
        \e_tx[3][2][33] ) );
  low_swing_rx \ys[2].xs[3].tx_rx[34].n_low_swing_rx  ( .i(\s_tx[3][1][34] ), 
        .o(\n[3][2][34] ) );
  low_swing_rx \ys[2].xs[3].tx_rx[34].w_low_swing_rx  ( .i(\e_tx[2][2][34] ), 
        .o(\w[3][2][34] ) );
  low_swing_tx \ys[2].xs[3].tx_rx[34].s_low_swing_tx  ( .i(\s[3][2][34] ), .c(
        \s_tx[3][2][34] ) );
  low_swing_tx \ys[2].xs[3].tx_rx[34].e_low_swing_tx  ( .i(\e[3][2][34] ), .c(
        \e_tx[3][2][34] ) );
  low_swing_rx \ys[2].xs[3].tx_rx[35].n_low_swing_rx  ( .i(\s_tx[3][1][35] ), 
        .o(\n[3][2][35] ) );
  low_swing_rx \ys[2].xs[3].tx_rx[35].w_low_swing_rx  ( .i(\e_tx[2][2][35] ), 
        .o(\w[3][2][35] ) );
  low_swing_tx \ys[2].xs[3].tx_rx[35].s_low_swing_tx  ( .i(\s[3][2][35] ), .c(
        \s_tx[3][2][35] ) );
  low_swing_tx \ys[2].xs[3].tx_rx[35].e_low_swing_tx  ( .i(\e[3][2][35] ), .c(
        \e_tx[3][2][35] ) );
  low_swing_rx \ys[2].xs[3].tx_rx[36].n_low_swing_rx  ( .i(\s_tx[3][1][36] ), 
        .o(\n[3][2][36] ) );
  low_swing_rx \ys[2].xs[3].tx_rx[36].w_low_swing_rx  ( .i(\e_tx[2][2][36] ), 
        .o(\w[3][2][36] ) );
  low_swing_tx \ys[2].xs[3].tx_rx[36].s_low_swing_tx  ( .i(\s[3][2][36] ), .c(
        \s_tx[3][2][36] ) );
  low_swing_tx \ys[2].xs[3].tx_rx[36].e_low_swing_tx  ( .i(\e[3][2][36] ), .c(
        \e_tx[3][2][36] ) );
  low_swing_rx \ys[3].xs[0].tx_rx[0].n_low_swing_rx  ( .i(\s_tx[0][2][0] ), 
        .o(\n[0][3][0] ) );
  low_swing_rx \ys[3].xs[0].tx_rx[0].w_low_swing_rx  ( .i(\e_tx[3][3][0] ), 
        .o(\w[0][3][0] ) );
  low_swing_tx \ys[3].xs[0].tx_rx[0].s_low_swing_tx  ( .i(\s[0][3][0] ), .c(
        \s_tx[0][3][0] ) );
  low_swing_tx \ys[3].xs[0].tx_rx[0].e_low_swing_tx  ( .i(\e[0][3][0] ), .c(
        \e_tx[0][3][0] ) );
  low_swing_rx \ys[3].xs[0].tx_rx[1].n_low_swing_rx  ( .i(\s_tx[0][2][1] ), 
        .o(\n[0][3][1] ) );
  low_swing_rx \ys[3].xs[0].tx_rx[1].w_low_swing_rx  ( .i(\e_tx[3][3][1] ), 
        .o(\w[0][3][1] ) );
  low_swing_tx \ys[3].xs[0].tx_rx[1].s_low_swing_tx  ( .i(\s[0][3][1] ), .c(
        \s_tx[0][3][1] ) );
  low_swing_tx \ys[3].xs[0].tx_rx[1].e_low_swing_tx  ( .i(\e[0][3][1] ), .c(
        \e_tx[0][3][1] ) );
  low_swing_rx \ys[3].xs[0].tx_rx[2].n_low_swing_rx  ( .i(\s_tx[0][2][2] ), 
        .o(\n[0][3][2] ) );
  low_swing_rx \ys[3].xs[0].tx_rx[2].w_low_swing_rx  ( .i(\e_tx[3][3][2] ), 
        .o(\w[0][3][2] ) );
  low_swing_tx \ys[3].xs[0].tx_rx[2].s_low_swing_tx  ( .i(\s[0][3][2] ), .c(
        \s_tx[0][3][2] ) );
  low_swing_tx \ys[3].xs[0].tx_rx[2].e_low_swing_tx  ( .i(\e[0][3][2] ), .c(
        \e_tx[0][3][2] ) );
  low_swing_rx \ys[3].xs[0].tx_rx[3].n_low_swing_rx  ( .i(\s_tx[0][2][3] ), 
        .o(\n[0][3][3] ) );
  low_swing_rx \ys[3].xs[0].tx_rx[3].w_low_swing_rx  ( .i(\e_tx[3][3][3] ), 
        .o(\w[0][3][3] ) );
  low_swing_tx \ys[3].xs[0].tx_rx[3].s_low_swing_tx  ( .i(\s[0][3][3] ), .c(
        \s_tx[0][3][3] ) );
  low_swing_tx \ys[3].xs[0].tx_rx[3].e_low_swing_tx  ( .i(\e[0][3][3] ), .c(
        \e_tx[0][3][3] ) );
  low_swing_rx \ys[3].xs[0].tx_rx[4].n_low_swing_rx  ( .i(\s_tx[0][2][4] ), 
        .o(\n[0][3][4] ) );
  low_swing_rx \ys[3].xs[0].tx_rx[4].w_low_swing_rx  ( .i(\e_tx[3][3][4] ), 
        .o(\w[0][3][4] ) );
  low_swing_tx \ys[3].xs[0].tx_rx[4].s_low_swing_tx  ( .i(\s[0][3][4] ), .c(
        \s_tx[0][3][4] ) );
  low_swing_tx \ys[3].xs[0].tx_rx[4].e_low_swing_tx  ( .i(\e[0][3][4] ), .c(
        \e_tx[0][3][4] ) );
  low_swing_rx \ys[3].xs[0].tx_rx[5].n_low_swing_rx  ( .i(\s_tx[0][2][5] ), 
        .o(\n[0][3][5] ) );
  low_swing_rx \ys[3].xs[0].tx_rx[5].w_low_swing_rx  ( .i(\e_tx[3][3][5] ), 
        .o(\w[0][3][5] ) );
  low_swing_tx \ys[3].xs[0].tx_rx[5].s_low_swing_tx  ( .i(\s[0][3][5] ), .c(
        \s_tx[0][3][5] ) );
  low_swing_tx \ys[3].xs[0].tx_rx[5].e_low_swing_tx  ( .i(\e[0][3][5] ), .c(
        \e_tx[0][3][5] ) );
  low_swing_rx \ys[3].xs[0].tx_rx[6].n_low_swing_rx  ( .i(\s_tx[0][2][6] ), 
        .o(\n[0][3][6] ) );
  low_swing_rx \ys[3].xs[0].tx_rx[6].w_low_swing_rx  ( .i(\e_tx[3][3][6] ), 
        .o(\w[0][3][6] ) );
  low_swing_tx \ys[3].xs[0].tx_rx[6].s_low_swing_tx  ( .i(\s[0][3][6] ), .c(
        \s_tx[0][3][6] ) );
  low_swing_tx \ys[3].xs[0].tx_rx[6].e_low_swing_tx  ( .i(\e[0][3][6] ), .c(
        \e_tx[0][3][6] ) );
  low_swing_rx \ys[3].xs[0].tx_rx[7].n_low_swing_rx  ( .i(\s_tx[0][2][7] ), 
        .o(\n[0][3][7] ) );
  low_swing_rx \ys[3].xs[0].tx_rx[7].w_low_swing_rx  ( .i(\e_tx[3][3][7] ), 
        .o(\w[0][3][7] ) );
  low_swing_tx \ys[3].xs[0].tx_rx[7].s_low_swing_tx  ( .i(\s[0][3][7] ), .c(
        \s_tx[0][3][7] ) );
  low_swing_tx \ys[3].xs[0].tx_rx[7].e_low_swing_tx  ( .i(\e[0][3][7] ), .c(
        \e_tx[0][3][7] ) );
  low_swing_rx \ys[3].xs[0].tx_rx[8].n_low_swing_rx  ( .i(\s_tx[0][2][8] ), 
        .o(\n[0][3][8] ) );
  low_swing_rx \ys[3].xs[0].tx_rx[8].w_low_swing_rx  ( .i(\e_tx[3][3][8] ), 
        .o(\w[0][3][8] ) );
  low_swing_tx \ys[3].xs[0].tx_rx[8].s_low_swing_tx  ( .i(\s[0][3][8] ), .c(
        \s_tx[0][3][8] ) );
  low_swing_tx \ys[3].xs[0].tx_rx[8].e_low_swing_tx  ( .i(\e[0][3][8] ), .c(
        \e_tx[0][3][8] ) );
  low_swing_rx \ys[3].xs[0].tx_rx[9].n_low_swing_rx  ( .i(\s_tx[0][2][9] ), 
        .o(\n[0][3][9] ) );
  low_swing_rx \ys[3].xs[0].tx_rx[9].w_low_swing_rx  ( .i(\e_tx[3][3][9] ), 
        .o(\w[0][3][9] ) );
  low_swing_tx \ys[3].xs[0].tx_rx[9].s_low_swing_tx  ( .i(\s[0][3][9] ), .c(
        \s_tx[0][3][9] ) );
  low_swing_tx \ys[3].xs[0].tx_rx[9].e_low_swing_tx  ( .i(\e[0][3][9] ), .c(
        \e_tx[0][3][9] ) );
  low_swing_rx \ys[3].xs[0].tx_rx[10].n_low_swing_rx  ( .i(\s_tx[0][2][10] ), 
        .o(\n[0][3][10] ) );
  low_swing_rx \ys[3].xs[0].tx_rx[10].w_low_swing_rx  ( .i(\e_tx[3][3][10] ), 
        .o(\w[0][3][10] ) );
  low_swing_tx \ys[3].xs[0].tx_rx[10].s_low_swing_tx  ( .i(\s[0][3][10] ), .c(
        \s_tx[0][3][10] ) );
  low_swing_tx \ys[3].xs[0].tx_rx[10].e_low_swing_tx  ( .i(\e[0][3][10] ), .c(
        \e_tx[0][3][10] ) );
  low_swing_rx \ys[3].xs[0].tx_rx[11].n_low_swing_rx  ( .i(\s_tx[0][2][11] ), 
        .o(\n[0][3][11] ) );
  low_swing_rx \ys[3].xs[0].tx_rx[11].w_low_swing_rx  ( .i(\e_tx[3][3][11] ), 
        .o(\w[0][3][11] ) );
  low_swing_tx \ys[3].xs[0].tx_rx[11].s_low_swing_tx  ( .i(\s[0][3][11] ), .c(
        \s_tx[0][3][11] ) );
  low_swing_tx \ys[3].xs[0].tx_rx[11].e_low_swing_tx  ( .i(\e[0][3][11] ), .c(
        \e_tx[0][3][11] ) );
  low_swing_rx \ys[3].xs[0].tx_rx[12].n_low_swing_rx  ( .i(\s_tx[0][2][12] ), 
        .o(\n[0][3][12] ) );
  low_swing_rx \ys[3].xs[0].tx_rx[12].w_low_swing_rx  ( .i(\e_tx[3][3][12] ), 
        .o(\w[0][3][12] ) );
  low_swing_tx \ys[3].xs[0].tx_rx[12].s_low_swing_tx  ( .i(\s[0][3][12] ), .c(
        \s_tx[0][3][12] ) );
  low_swing_tx \ys[3].xs[0].tx_rx[12].e_low_swing_tx  ( .i(\e[0][3][12] ), .c(
        \e_tx[0][3][12] ) );
  low_swing_rx \ys[3].xs[0].tx_rx[13].n_low_swing_rx  ( .i(\s_tx[0][2][13] ), 
        .o(\n[0][3][13] ) );
  low_swing_rx \ys[3].xs[0].tx_rx[13].w_low_swing_rx  ( .i(\e_tx[3][3][13] ), 
        .o(\w[0][3][13] ) );
  low_swing_tx \ys[3].xs[0].tx_rx[13].s_low_swing_tx  ( .i(\s[0][3][13] ), .c(
        \s_tx[0][3][13] ) );
  low_swing_tx \ys[3].xs[0].tx_rx[13].e_low_swing_tx  ( .i(\e[0][3][13] ), .c(
        \e_tx[0][3][13] ) );
  low_swing_rx \ys[3].xs[0].tx_rx[14].n_low_swing_rx  ( .i(\s_tx[0][2][14] ), 
        .o(\n[0][3][14] ) );
  low_swing_rx \ys[3].xs[0].tx_rx[14].w_low_swing_rx  ( .i(\e_tx[3][3][14] ), 
        .o(\w[0][3][14] ) );
  low_swing_tx \ys[3].xs[0].tx_rx[14].s_low_swing_tx  ( .i(\s[0][3][14] ), .c(
        \s_tx[0][3][14] ) );
  low_swing_tx \ys[3].xs[0].tx_rx[14].e_low_swing_tx  ( .i(\e[0][3][14] ), .c(
        \e_tx[0][3][14] ) );
  low_swing_rx \ys[3].xs[0].tx_rx[15].n_low_swing_rx  ( .i(\s_tx[0][2][15] ), 
        .o(\n[0][3][15] ) );
  low_swing_rx \ys[3].xs[0].tx_rx[15].w_low_swing_rx  ( .i(\e_tx[3][3][15] ), 
        .o(\w[0][3][15] ) );
  low_swing_tx \ys[3].xs[0].tx_rx[15].s_low_swing_tx  ( .i(\s[0][3][15] ), .c(
        \s_tx[0][3][15] ) );
  low_swing_tx \ys[3].xs[0].tx_rx[15].e_low_swing_tx  ( .i(\e[0][3][15] ), .c(
        \e_tx[0][3][15] ) );
  low_swing_rx \ys[3].xs[0].tx_rx[16].n_low_swing_rx  ( .i(\s_tx[0][2][16] ), 
        .o(\n[0][3][16] ) );
  low_swing_rx \ys[3].xs[0].tx_rx[16].w_low_swing_rx  ( .i(\e_tx[3][3][16] ), 
        .o(\w[0][3][16] ) );
  low_swing_tx \ys[3].xs[0].tx_rx[16].s_low_swing_tx  ( .i(\s[0][3][16] ), .c(
        \s_tx[0][3][16] ) );
  low_swing_tx \ys[3].xs[0].tx_rx[16].e_low_swing_tx  ( .i(\e[0][3][16] ), .c(
        \e_tx[0][3][16] ) );
  low_swing_rx \ys[3].xs[0].tx_rx[17].n_low_swing_rx  ( .i(\s_tx[0][2][17] ), 
        .o(\n[0][3][17] ) );
  low_swing_rx \ys[3].xs[0].tx_rx[17].w_low_swing_rx  ( .i(\e_tx[3][3][17] ), 
        .o(\w[0][3][17] ) );
  low_swing_tx \ys[3].xs[0].tx_rx[17].s_low_swing_tx  ( .i(\s[0][3][17] ), .c(
        \s_tx[0][3][17] ) );
  low_swing_tx \ys[3].xs[0].tx_rx[17].e_low_swing_tx  ( .i(\e[0][3][17] ), .c(
        \e_tx[0][3][17] ) );
  low_swing_rx \ys[3].xs[0].tx_rx[18].n_low_swing_rx  ( .i(\s_tx[0][2][18] ), 
        .o(\n[0][3][18] ) );
  low_swing_rx \ys[3].xs[0].tx_rx[18].w_low_swing_rx  ( .i(\e_tx[3][3][18] ), 
        .o(\w[0][3][18] ) );
  low_swing_tx \ys[3].xs[0].tx_rx[18].s_low_swing_tx  ( .i(\s[0][3][18] ), .c(
        \s_tx[0][3][18] ) );
  low_swing_tx \ys[3].xs[0].tx_rx[18].e_low_swing_tx  ( .i(\e[0][3][18] ), .c(
        \e_tx[0][3][18] ) );
  low_swing_rx \ys[3].xs[0].tx_rx[19].n_low_swing_rx  ( .i(\s_tx[0][2][19] ), 
        .o(\n[0][3][19] ) );
  low_swing_rx \ys[3].xs[0].tx_rx[19].w_low_swing_rx  ( .i(\e_tx[3][3][19] ), 
        .o(\w[0][3][19] ) );
  low_swing_tx \ys[3].xs[0].tx_rx[19].s_low_swing_tx  ( .i(\s[0][3][19] ), .c(
        \s_tx[0][3][19] ) );
  low_swing_tx \ys[3].xs[0].tx_rx[19].e_low_swing_tx  ( .i(\e[0][3][19] ), .c(
        \e_tx[0][3][19] ) );
  low_swing_rx \ys[3].xs[0].tx_rx[20].n_low_swing_rx  ( .i(\s_tx[0][2][20] ), 
        .o(\n[0][3][20] ) );
  low_swing_rx \ys[3].xs[0].tx_rx[20].w_low_swing_rx  ( .i(\e_tx[3][3][20] ), 
        .o(\w[0][3][20] ) );
  low_swing_tx \ys[3].xs[0].tx_rx[20].s_low_swing_tx  ( .i(\s[0][3][20] ), .c(
        \s_tx[0][3][20] ) );
  low_swing_tx \ys[3].xs[0].tx_rx[20].e_low_swing_tx  ( .i(\e[0][3][20] ), .c(
        \e_tx[0][3][20] ) );
  low_swing_rx \ys[3].xs[0].tx_rx[21].n_low_swing_rx  ( .i(\s_tx[0][2][21] ), 
        .o(\n[0][3][21] ) );
  low_swing_rx \ys[3].xs[0].tx_rx[21].w_low_swing_rx  ( .i(\e_tx[3][3][21] ), 
        .o(\w[0][3][21] ) );
  low_swing_tx \ys[3].xs[0].tx_rx[21].s_low_swing_tx  ( .i(\s[0][3][21] ), .c(
        \s_tx[0][3][21] ) );
  low_swing_tx \ys[3].xs[0].tx_rx[21].e_low_swing_tx  ( .i(\e[0][3][21] ), .c(
        \e_tx[0][3][21] ) );
  low_swing_rx \ys[3].xs[0].tx_rx[22].n_low_swing_rx  ( .i(\s_tx[0][2][22] ), 
        .o(\n[0][3][22] ) );
  low_swing_rx \ys[3].xs[0].tx_rx[22].w_low_swing_rx  ( .i(\e_tx[3][3][22] ), 
        .o(\w[0][3][22] ) );
  low_swing_tx \ys[3].xs[0].tx_rx[22].s_low_swing_tx  ( .i(\s[0][3][22] ), .c(
        \s_tx[0][3][22] ) );
  low_swing_tx \ys[3].xs[0].tx_rx[22].e_low_swing_tx  ( .i(\e[0][3][22] ), .c(
        \e_tx[0][3][22] ) );
  low_swing_rx \ys[3].xs[0].tx_rx[23].n_low_swing_rx  ( .i(\s_tx[0][2][23] ), 
        .o(\n[0][3][23] ) );
  low_swing_rx \ys[3].xs[0].tx_rx[23].w_low_swing_rx  ( .i(\e_tx[3][3][23] ), 
        .o(\w[0][3][23] ) );
  low_swing_tx \ys[3].xs[0].tx_rx[23].s_low_swing_tx  ( .i(\s[0][3][23] ), .c(
        \s_tx[0][3][23] ) );
  low_swing_tx \ys[3].xs[0].tx_rx[23].e_low_swing_tx  ( .i(\e[0][3][23] ), .c(
        \e_tx[0][3][23] ) );
  low_swing_rx \ys[3].xs[0].tx_rx[24].n_low_swing_rx  ( .i(\s_tx[0][2][24] ), 
        .o(\n[0][3][24] ) );
  low_swing_rx \ys[3].xs[0].tx_rx[24].w_low_swing_rx  ( .i(\e_tx[3][3][24] ), 
        .o(\w[0][3][24] ) );
  low_swing_tx \ys[3].xs[0].tx_rx[24].s_low_swing_tx  ( .i(\s[0][3][24] ), .c(
        \s_tx[0][3][24] ) );
  low_swing_tx \ys[3].xs[0].tx_rx[24].e_low_swing_tx  ( .i(\e[0][3][24] ), .c(
        \e_tx[0][3][24] ) );
  low_swing_rx \ys[3].xs[0].tx_rx[25].n_low_swing_rx  ( .i(\s_tx[0][2][25] ), 
        .o(\n[0][3][25] ) );
  low_swing_rx \ys[3].xs[0].tx_rx[25].w_low_swing_rx  ( .i(\e_tx[3][3][25] ), 
        .o(\w[0][3][25] ) );
  low_swing_tx \ys[3].xs[0].tx_rx[25].s_low_swing_tx  ( .i(\s[0][3][25] ), .c(
        \s_tx[0][3][25] ) );
  low_swing_tx \ys[3].xs[0].tx_rx[25].e_low_swing_tx  ( .i(\e[0][3][25] ), .c(
        \e_tx[0][3][25] ) );
  low_swing_rx \ys[3].xs[0].tx_rx[26].n_low_swing_rx  ( .i(\s_tx[0][2][26] ), 
        .o(\n[0][3][26] ) );
  low_swing_rx \ys[3].xs[0].tx_rx[26].w_low_swing_rx  ( .i(\e_tx[3][3][26] ), 
        .o(\w[0][3][26] ) );
  low_swing_tx \ys[3].xs[0].tx_rx[26].s_low_swing_tx  ( .i(\s[0][3][26] ), .c(
        \s_tx[0][3][26] ) );
  low_swing_tx \ys[3].xs[0].tx_rx[26].e_low_swing_tx  ( .i(\e[0][3][26] ), .c(
        \e_tx[0][3][26] ) );
  low_swing_rx \ys[3].xs[0].tx_rx[27].n_low_swing_rx  ( .i(\s_tx[0][2][27] ), 
        .o(\n[0][3][27] ) );
  low_swing_rx \ys[3].xs[0].tx_rx[27].w_low_swing_rx  ( .i(\e_tx[3][3][27] ), 
        .o(\w[0][3][27] ) );
  low_swing_tx \ys[3].xs[0].tx_rx[27].s_low_swing_tx  ( .i(\s[0][3][27] ), .c(
        \s_tx[0][3][27] ) );
  low_swing_tx \ys[3].xs[0].tx_rx[27].e_low_swing_tx  ( .i(\e[0][3][27] ), .c(
        \e_tx[0][3][27] ) );
  low_swing_rx \ys[3].xs[0].tx_rx[28].n_low_swing_rx  ( .i(\s_tx[0][2][28] ), 
        .o(\n[0][3][28] ) );
  low_swing_rx \ys[3].xs[0].tx_rx[28].w_low_swing_rx  ( .i(\e_tx[3][3][28] ), 
        .o(\w[0][3][28] ) );
  low_swing_tx \ys[3].xs[0].tx_rx[28].s_low_swing_tx  ( .i(\s[0][3][28] ), .c(
        \s_tx[0][3][28] ) );
  low_swing_tx \ys[3].xs[0].tx_rx[28].e_low_swing_tx  ( .i(\e[0][3][28] ), .c(
        \e_tx[0][3][28] ) );
  low_swing_rx \ys[3].xs[0].tx_rx[29].n_low_swing_rx  ( .i(\s_tx[0][2][29] ), 
        .o(\n[0][3][29] ) );
  low_swing_rx \ys[3].xs[0].tx_rx[29].w_low_swing_rx  ( .i(\e_tx[3][3][29] ), 
        .o(\w[0][3][29] ) );
  low_swing_tx \ys[3].xs[0].tx_rx[29].s_low_swing_tx  ( .i(\s[0][3][29] ), .c(
        \s_tx[0][3][29] ) );
  low_swing_tx \ys[3].xs[0].tx_rx[29].e_low_swing_tx  ( .i(\e[0][3][29] ), .c(
        \e_tx[0][3][29] ) );
  low_swing_rx \ys[3].xs[0].tx_rx[30].n_low_swing_rx  ( .i(\s_tx[0][2][30] ), 
        .o(\n[0][3][30] ) );
  low_swing_rx \ys[3].xs[0].tx_rx[30].w_low_swing_rx  ( .i(\e_tx[3][3][30] ), 
        .o(\w[0][3][30] ) );
  low_swing_tx \ys[3].xs[0].tx_rx[30].s_low_swing_tx  ( .i(\s[0][3][30] ), .c(
        \s_tx[0][3][30] ) );
  low_swing_tx \ys[3].xs[0].tx_rx[30].e_low_swing_tx  ( .i(\e[0][3][30] ), .c(
        \e_tx[0][3][30] ) );
  low_swing_rx \ys[3].xs[0].tx_rx[31].n_low_swing_rx  ( .i(\s_tx[0][2][31] ), 
        .o(\n[0][3][31] ) );
  low_swing_rx \ys[3].xs[0].tx_rx[31].w_low_swing_rx  ( .i(\e_tx[3][3][31] ), 
        .o(\w[0][3][31] ) );
  low_swing_tx \ys[3].xs[0].tx_rx[31].s_low_swing_tx  ( .i(\s[0][3][31] ), .c(
        \s_tx[0][3][31] ) );
  low_swing_tx \ys[3].xs[0].tx_rx[31].e_low_swing_tx  ( .i(\e[0][3][31] ), .c(
        \e_tx[0][3][31] ) );
  low_swing_rx \ys[3].xs[0].tx_rx[32].n_low_swing_rx  ( .i(\s_tx[0][2][32] ), 
        .o(\n[0][3][32] ) );
  low_swing_rx \ys[3].xs[0].tx_rx[32].w_low_swing_rx  ( .i(\e_tx[3][3][32] ), 
        .o(\w[0][3][32] ) );
  low_swing_tx \ys[3].xs[0].tx_rx[32].s_low_swing_tx  ( .i(\s[0][3][32] ), .c(
        \s_tx[0][3][32] ) );
  low_swing_tx \ys[3].xs[0].tx_rx[32].e_low_swing_tx  ( .i(\e[0][3][32] ), .c(
        \e_tx[0][3][32] ) );
  low_swing_rx \ys[3].xs[0].tx_rx[33].n_low_swing_rx  ( .i(\s_tx[0][2][33] ), 
        .o(\n[0][3][33] ) );
  low_swing_rx \ys[3].xs[0].tx_rx[33].w_low_swing_rx  ( .i(\e_tx[3][3][33] ), 
        .o(\w[0][3][33] ) );
  low_swing_tx \ys[3].xs[0].tx_rx[33].s_low_swing_tx  ( .i(\s[0][3][33] ), .c(
        \s_tx[0][3][33] ) );
  low_swing_tx \ys[3].xs[0].tx_rx[33].e_low_swing_tx  ( .i(\e[0][3][33] ), .c(
        \e_tx[0][3][33] ) );
  low_swing_rx \ys[3].xs[0].tx_rx[34].n_low_swing_rx  ( .i(\s_tx[0][2][34] ), 
        .o(\n[0][3][34] ) );
  low_swing_rx \ys[3].xs[0].tx_rx[34].w_low_swing_rx  ( .i(\e_tx[3][3][34] ), 
        .o(\w[0][3][34] ) );
  low_swing_tx \ys[3].xs[0].tx_rx[34].s_low_swing_tx  ( .i(\s[0][3][34] ), .c(
        \s_tx[0][3][34] ) );
  low_swing_tx \ys[3].xs[0].tx_rx[34].e_low_swing_tx  ( .i(\e[0][3][34] ), .c(
        \e_tx[0][3][34] ) );
  low_swing_rx \ys[3].xs[0].tx_rx[35].n_low_swing_rx  ( .i(\s_tx[0][2][35] ), 
        .o(\n[0][3][35] ) );
  low_swing_rx \ys[3].xs[0].tx_rx[35].w_low_swing_rx  ( .i(\e_tx[3][3][35] ), 
        .o(\w[0][3][35] ) );
  low_swing_tx \ys[3].xs[0].tx_rx[35].s_low_swing_tx  ( .i(\s[0][3][35] ), .c(
        \s_tx[0][3][35] ) );
  low_swing_tx \ys[3].xs[0].tx_rx[35].e_low_swing_tx  ( .i(\e[0][3][35] ), .c(
        \e_tx[0][3][35] ) );
  low_swing_rx \ys[3].xs[0].tx_rx[36].n_low_swing_rx  ( .i(\s_tx[0][2][36] ), 
        .o(\n[0][3][36] ) );
  low_swing_rx \ys[3].xs[0].tx_rx[36].w_low_swing_rx  ( .i(\e_tx[3][3][36] ), 
        .o(\w[0][3][36] ) );
  low_swing_tx \ys[3].xs[0].tx_rx[36].s_low_swing_tx  ( .i(\s[0][3][36] ), .c(
        \s_tx[0][3][36] ) );
  low_swing_tx \ys[3].xs[0].tx_rx[36].e_low_swing_tx  ( .i(\e[0][3][36] ), .c(
        \e_tx[0][3][36] ) );
  low_swing_rx \ys[3].xs[1].tx_rx[0].n_low_swing_rx  ( .i(\s_tx[1][2][0] ), 
        .o(\n[1][3][0] ) );
  low_swing_rx \ys[3].xs[1].tx_rx[0].w_low_swing_rx  ( .i(\e_tx[0][3][0] ), 
        .o(\w[1][3][0] ) );
  low_swing_tx \ys[3].xs[1].tx_rx[0].s_low_swing_tx  ( .i(\s[1][3][0] ), .c(
        \s_tx[1][3][0] ) );
  low_swing_tx \ys[3].xs[1].tx_rx[0].e_low_swing_tx  ( .i(\e[1][3][0] ), .c(
        \e_tx[1][3][0] ) );
  low_swing_rx \ys[3].xs[1].tx_rx[1].n_low_swing_rx  ( .i(\s_tx[1][2][1] ), 
        .o(\n[1][3][1] ) );
  low_swing_rx \ys[3].xs[1].tx_rx[1].w_low_swing_rx  ( .i(\e_tx[0][3][1] ), 
        .o(\w[1][3][1] ) );
  low_swing_tx \ys[3].xs[1].tx_rx[1].s_low_swing_tx  ( .i(\s[1][3][1] ), .c(
        \s_tx[1][3][1] ) );
  low_swing_tx \ys[3].xs[1].tx_rx[1].e_low_swing_tx  ( .i(\e[1][3][1] ), .c(
        \e_tx[1][3][1] ) );
  low_swing_rx \ys[3].xs[1].tx_rx[2].n_low_swing_rx  ( .i(\s_tx[1][2][2] ), 
        .o(\n[1][3][2] ) );
  low_swing_rx \ys[3].xs[1].tx_rx[2].w_low_swing_rx  ( .i(\e_tx[0][3][2] ), 
        .o(\w[1][3][2] ) );
  low_swing_tx \ys[3].xs[1].tx_rx[2].s_low_swing_tx  ( .i(\s[1][3][2] ), .c(
        \s_tx[1][3][2] ) );
  low_swing_tx \ys[3].xs[1].tx_rx[2].e_low_swing_tx  ( .i(\e[1][3][2] ), .c(
        \e_tx[1][3][2] ) );
  low_swing_rx \ys[3].xs[1].tx_rx[3].n_low_swing_rx  ( .i(\s_tx[1][2][3] ), 
        .o(\n[1][3][3] ) );
  low_swing_rx \ys[3].xs[1].tx_rx[3].w_low_swing_rx  ( .i(\e_tx[0][3][3] ), 
        .o(\w[1][3][3] ) );
  low_swing_tx \ys[3].xs[1].tx_rx[3].s_low_swing_tx  ( .i(\s[1][3][3] ), .c(
        \s_tx[1][3][3] ) );
  low_swing_tx \ys[3].xs[1].tx_rx[3].e_low_swing_tx  ( .i(\e[1][3][3] ), .c(
        \e_tx[1][3][3] ) );
  low_swing_rx \ys[3].xs[1].tx_rx[4].n_low_swing_rx  ( .i(\s_tx[1][2][4] ), 
        .o(\n[1][3][4] ) );
  low_swing_rx \ys[3].xs[1].tx_rx[4].w_low_swing_rx  ( .i(\e_tx[0][3][4] ), 
        .o(\w[1][3][4] ) );
  low_swing_tx \ys[3].xs[1].tx_rx[4].s_low_swing_tx  ( .i(\s[1][3][4] ), .c(
        \s_tx[1][3][4] ) );
  low_swing_tx \ys[3].xs[1].tx_rx[4].e_low_swing_tx  ( .i(\e[1][3][4] ), .c(
        \e_tx[1][3][4] ) );
  low_swing_rx \ys[3].xs[1].tx_rx[5].n_low_swing_rx  ( .i(\s_tx[1][2][5] ), 
        .o(\n[1][3][5] ) );
  low_swing_rx \ys[3].xs[1].tx_rx[5].w_low_swing_rx  ( .i(\e_tx[0][3][5] ), 
        .o(\w[1][3][5] ) );
  low_swing_tx \ys[3].xs[1].tx_rx[5].s_low_swing_tx  ( .i(\s[1][3][5] ), .c(
        \s_tx[1][3][5] ) );
  low_swing_tx \ys[3].xs[1].tx_rx[5].e_low_swing_tx  ( .i(\e[1][3][5] ), .c(
        \e_tx[1][3][5] ) );
  low_swing_rx \ys[3].xs[1].tx_rx[6].n_low_swing_rx  ( .i(\s_tx[1][2][6] ), 
        .o(\n[1][3][6] ) );
  low_swing_rx \ys[3].xs[1].tx_rx[6].w_low_swing_rx  ( .i(\e_tx[0][3][6] ), 
        .o(\w[1][3][6] ) );
  low_swing_tx \ys[3].xs[1].tx_rx[6].s_low_swing_tx  ( .i(\s[1][3][6] ), .c(
        \s_tx[1][3][6] ) );
  low_swing_tx \ys[3].xs[1].tx_rx[6].e_low_swing_tx  ( .i(\e[1][3][6] ), .c(
        \e_tx[1][3][6] ) );
  low_swing_rx \ys[3].xs[1].tx_rx[7].n_low_swing_rx  ( .i(\s_tx[1][2][7] ), 
        .o(\n[1][3][7] ) );
  low_swing_rx \ys[3].xs[1].tx_rx[7].w_low_swing_rx  ( .i(\e_tx[0][3][7] ), 
        .o(\w[1][3][7] ) );
  low_swing_tx \ys[3].xs[1].tx_rx[7].s_low_swing_tx  ( .i(\s[1][3][7] ), .c(
        \s_tx[1][3][7] ) );
  low_swing_tx \ys[3].xs[1].tx_rx[7].e_low_swing_tx  ( .i(\e[1][3][7] ), .c(
        \e_tx[1][3][7] ) );
  low_swing_rx \ys[3].xs[1].tx_rx[8].n_low_swing_rx  ( .i(\s_tx[1][2][8] ), 
        .o(\n[1][3][8] ) );
  low_swing_rx \ys[3].xs[1].tx_rx[8].w_low_swing_rx  ( .i(\e_tx[0][3][8] ), 
        .o(\w[1][3][8] ) );
  low_swing_tx \ys[3].xs[1].tx_rx[8].s_low_swing_tx  ( .i(\s[1][3][8] ), .c(
        \s_tx[1][3][8] ) );
  low_swing_tx \ys[3].xs[1].tx_rx[8].e_low_swing_tx  ( .i(\e[1][3][8] ), .c(
        \e_tx[1][3][8] ) );
  low_swing_rx \ys[3].xs[1].tx_rx[9].n_low_swing_rx  ( .i(\s_tx[1][2][9] ), 
        .o(\n[1][3][9] ) );
  low_swing_rx \ys[3].xs[1].tx_rx[9].w_low_swing_rx  ( .i(\e_tx[0][3][9] ), 
        .o(\w[1][3][9] ) );
  low_swing_tx \ys[3].xs[1].tx_rx[9].s_low_swing_tx  ( .i(\s[1][3][9] ), .c(
        \s_tx[1][3][9] ) );
  low_swing_tx \ys[3].xs[1].tx_rx[9].e_low_swing_tx  ( .i(\e[1][3][9] ), .c(
        \e_tx[1][3][9] ) );
  low_swing_rx \ys[3].xs[1].tx_rx[10].n_low_swing_rx  ( .i(\s_tx[1][2][10] ), 
        .o(\n[1][3][10] ) );
  low_swing_rx \ys[3].xs[1].tx_rx[10].w_low_swing_rx  ( .i(\e_tx[0][3][10] ), 
        .o(\w[1][3][10] ) );
  low_swing_tx \ys[3].xs[1].tx_rx[10].s_low_swing_tx  ( .i(\s[1][3][10] ), .c(
        \s_tx[1][3][10] ) );
  low_swing_tx \ys[3].xs[1].tx_rx[10].e_low_swing_tx  ( .i(\e[1][3][10] ), .c(
        \e_tx[1][3][10] ) );
  low_swing_rx \ys[3].xs[1].tx_rx[11].n_low_swing_rx  ( .i(\s_tx[1][2][11] ), 
        .o(\n[1][3][11] ) );
  low_swing_rx \ys[3].xs[1].tx_rx[11].w_low_swing_rx  ( .i(\e_tx[0][3][11] ), 
        .o(\w[1][3][11] ) );
  low_swing_tx \ys[3].xs[1].tx_rx[11].s_low_swing_tx  ( .i(\s[1][3][11] ), .c(
        \s_tx[1][3][11] ) );
  low_swing_tx \ys[3].xs[1].tx_rx[11].e_low_swing_tx  ( .i(\e[1][3][11] ), .c(
        \e_tx[1][3][11] ) );
  low_swing_rx \ys[3].xs[1].tx_rx[12].n_low_swing_rx  ( .i(\s_tx[1][2][12] ), 
        .o(\n[1][3][12] ) );
  low_swing_rx \ys[3].xs[1].tx_rx[12].w_low_swing_rx  ( .i(\e_tx[0][3][12] ), 
        .o(\w[1][3][12] ) );
  low_swing_tx \ys[3].xs[1].tx_rx[12].s_low_swing_tx  ( .i(\s[1][3][12] ), .c(
        \s_tx[1][3][12] ) );
  low_swing_tx \ys[3].xs[1].tx_rx[12].e_low_swing_tx  ( .i(\e[1][3][12] ), .c(
        \e_tx[1][3][12] ) );
  low_swing_rx \ys[3].xs[1].tx_rx[13].n_low_swing_rx  ( .i(\s_tx[1][2][13] ), 
        .o(\n[1][3][13] ) );
  low_swing_rx \ys[3].xs[1].tx_rx[13].w_low_swing_rx  ( .i(\e_tx[0][3][13] ), 
        .o(\w[1][3][13] ) );
  low_swing_tx \ys[3].xs[1].tx_rx[13].s_low_swing_tx  ( .i(\s[1][3][13] ), .c(
        \s_tx[1][3][13] ) );
  low_swing_tx \ys[3].xs[1].tx_rx[13].e_low_swing_tx  ( .i(\e[1][3][13] ), .c(
        \e_tx[1][3][13] ) );
  low_swing_rx \ys[3].xs[1].tx_rx[14].n_low_swing_rx  ( .i(\s_tx[1][2][14] ), 
        .o(\n[1][3][14] ) );
  low_swing_rx \ys[3].xs[1].tx_rx[14].w_low_swing_rx  ( .i(\e_tx[0][3][14] ), 
        .o(\w[1][3][14] ) );
  low_swing_tx \ys[3].xs[1].tx_rx[14].s_low_swing_tx  ( .i(\s[1][3][14] ), .c(
        \s_tx[1][3][14] ) );
  low_swing_tx \ys[3].xs[1].tx_rx[14].e_low_swing_tx  ( .i(\e[1][3][14] ), .c(
        \e_tx[1][3][14] ) );
  low_swing_rx \ys[3].xs[1].tx_rx[15].n_low_swing_rx  ( .i(\s_tx[1][2][15] ), 
        .o(\n[1][3][15] ) );
  low_swing_rx \ys[3].xs[1].tx_rx[15].w_low_swing_rx  ( .i(\e_tx[0][3][15] ), 
        .o(\w[1][3][15] ) );
  low_swing_tx \ys[3].xs[1].tx_rx[15].s_low_swing_tx  ( .i(\s[1][3][15] ), .c(
        \s_tx[1][3][15] ) );
  low_swing_tx \ys[3].xs[1].tx_rx[15].e_low_swing_tx  ( .i(\e[1][3][15] ), .c(
        \e_tx[1][3][15] ) );
  low_swing_rx \ys[3].xs[1].tx_rx[16].n_low_swing_rx  ( .i(\s_tx[1][2][16] ), 
        .o(\n[1][3][16] ) );
  low_swing_rx \ys[3].xs[1].tx_rx[16].w_low_swing_rx  ( .i(\e_tx[0][3][16] ), 
        .o(\w[1][3][16] ) );
  low_swing_tx \ys[3].xs[1].tx_rx[16].s_low_swing_tx  ( .i(\s[1][3][16] ), .c(
        \s_tx[1][3][16] ) );
  low_swing_tx \ys[3].xs[1].tx_rx[16].e_low_swing_tx  ( .i(\e[1][3][16] ), .c(
        \e_tx[1][3][16] ) );
  low_swing_rx \ys[3].xs[1].tx_rx[17].n_low_swing_rx  ( .i(\s_tx[1][2][17] ), 
        .o(\n[1][3][17] ) );
  low_swing_rx \ys[3].xs[1].tx_rx[17].w_low_swing_rx  ( .i(\e_tx[0][3][17] ), 
        .o(\w[1][3][17] ) );
  low_swing_tx \ys[3].xs[1].tx_rx[17].s_low_swing_tx  ( .i(\s[1][3][17] ), .c(
        \s_tx[1][3][17] ) );
  low_swing_tx \ys[3].xs[1].tx_rx[17].e_low_swing_tx  ( .i(\e[1][3][17] ), .c(
        \e_tx[1][3][17] ) );
  low_swing_rx \ys[3].xs[1].tx_rx[18].n_low_swing_rx  ( .i(\s_tx[1][2][18] ), 
        .o(\n[1][3][18] ) );
  low_swing_rx \ys[3].xs[1].tx_rx[18].w_low_swing_rx  ( .i(\e_tx[0][3][18] ), 
        .o(\w[1][3][18] ) );
  low_swing_tx \ys[3].xs[1].tx_rx[18].s_low_swing_tx  ( .i(\s[1][3][18] ), .c(
        \s_tx[1][3][18] ) );
  low_swing_tx \ys[3].xs[1].tx_rx[18].e_low_swing_tx  ( .i(\e[1][3][18] ), .c(
        \e_tx[1][3][18] ) );
  low_swing_rx \ys[3].xs[1].tx_rx[19].n_low_swing_rx  ( .i(\s_tx[1][2][19] ), 
        .o(\n[1][3][19] ) );
  low_swing_rx \ys[3].xs[1].tx_rx[19].w_low_swing_rx  ( .i(\e_tx[0][3][19] ), 
        .o(\w[1][3][19] ) );
  low_swing_tx \ys[3].xs[1].tx_rx[19].s_low_swing_tx  ( .i(\s[1][3][19] ), .c(
        \s_tx[1][3][19] ) );
  low_swing_tx \ys[3].xs[1].tx_rx[19].e_low_swing_tx  ( .i(\e[1][3][19] ), .c(
        \e_tx[1][3][19] ) );
  low_swing_rx \ys[3].xs[1].tx_rx[20].n_low_swing_rx  ( .i(\s_tx[1][2][20] ), 
        .o(\n[1][3][20] ) );
  low_swing_rx \ys[3].xs[1].tx_rx[20].w_low_swing_rx  ( .i(\e_tx[0][3][20] ), 
        .o(\w[1][3][20] ) );
  low_swing_tx \ys[3].xs[1].tx_rx[20].s_low_swing_tx  ( .i(\s[1][3][20] ), .c(
        \s_tx[1][3][20] ) );
  low_swing_tx \ys[3].xs[1].tx_rx[20].e_low_swing_tx  ( .i(\e[1][3][20] ), .c(
        \e_tx[1][3][20] ) );
  low_swing_rx \ys[3].xs[1].tx_rx[21].n_low_swing_rx  ( .i(\s_tx[1][2][21] ), 
        .o(\n[1][3][21] ) );
  low_swing_rx \ys[3].xs[1].tx_rx[21].w_low_swing_rx  ( .i(\e_tx[0][3][21] ), 
        .o(\w[1][3][21] ) );
  low_swing_tx \ys[3].xs[1].tx_rx[21].s_low_swing_tx  ( .i(\s[1][3][21] ), .c(
        \s_tx[1][3][21] ) );
  low_swing_tx \ys[3].xs[1].tx_rx[21].e_low_swing_tx  ( .i(\e[1][3][21] ), .c(
        \e_tx[1][3][21] ) );
  low_swing_rx \ys[3].xs[1].tx_rx[22].n_low_swing_rx  ( .i(\s_tx[1][2][22] ), 
        .o(\n[1][3][22] ) );
  low_swing_rx \ys[3].xs[1].tx_rx[22].w_low_swing_rx  ( .i(\e_tx[0][3][22] ), 
        .o(\w[1][3][22] ) );
  low_swing_tx \ys[3].xs[1].tx_rx[22].s_low_swing_tx  ( .i(\s[1][3][22] ), .c(
        \s_tx[1][3][22] ) );
  low_swing_tx \ys[3].xs[1].tx_rx[22].e_low_swing_tx  ( .i(\e[1][3][22] ), .c(
        \e_tx[1][3][22] ) );
  low_swing_rx \ys[3].xs[1].tx_rx[23].n_low_swing_rx  ( .i(\s_tx[1][2][23] ), 
        .o(\n[1][3][23] ) );
  low_swing_rx \ys[3].xs[1].tx_rx[23].w_low_swing_rx  ( .i(\e_tx[0][3][23] ), 
        .o(\w[1][3][23] ) );
  low_swing_tx \ys[3].xs[1].tx_rx[23].s_low_swing_tx  ( .i(\s[1][3][23] ), .c(
        \s_tx[1][3][23] ) );
  low_swing_tx \ys[3].xs[1].tx_rx[23].e_low_swing_tx  ( .i(\e[1][3][23] ), .c(
        \e_tx[1][3][23] ) );
  low_swing_rx \ys[3].xs[1].tx_rx[24].n_low_swing_rx  ( .i(\s_tx[1][2][24] ), 
        .o(\n[1][3][24] ) );
  low_swing_rx \ys[3].xs[1].tx_rx[24].w_low_swing_rx  ( .i(\e_tx[0][3][24] ), 
        .o(\w[1][3][24] ) );
  low_swing_tx \ys[3].xs[1].tx_rx[24].s_low_swing_tx  ( .i(\s[1][3][24] ), .c(
        \s_tx[1][3][24] ) );
  low_swing_tx \ys[3].xs[1].tx_rx[24].e_low_swing_tx  ( .i(\e[1][3][24] ), .c(
        \e_tx[1][3][24] ) );
  low_swing_rx \ys[3].xs[1].tx_rx[25].n_low_swing_rx  ( .i(\s_tx[1][2][25] ), 
        .o(\n[1][3][25] ) );
  low_swing_rx \ys[3].xs[1].tx_rx[25].w_low_swing_rx  ( .i(\e_tx[0][3][25] ), 
        .o(\w[1][3][25] ) );
  low_swing_tx \ys[3].xs[1].tx_rx[25].s_low_swing_tx  ( .i(\s[1][3][25] ), .c(
        \s_tx[1][3][25] ) );
  low_swing_tx \ys[3].xs[1].tx_rx[25].e_low_swing_tx  ( .i(\e[1][3][25] ), .c(
        \e_tx[1][3][25] ) );
  low_swing_rx \ys[3].xs[1].tx_rx[26].n_low_swing_rx  ( .i(\s_tx[1][2][26] ), 
        .o(\n[1][3][26] ) );
  low_swing_rx \ys[3].xs[1].tx_rx[26].w_low_swing_rx  ( .i(\e_tx[0][3][26] ), 
        .o(\w[1][3][26] ) );
  low_swing_tx \ys[3].xs[1].tx_rx[26].s_low_swing_tx  ( .i(\s[1][3][26] ), .c(
        \s_tx[1][3][26] ) );
  low_swing_tx \ys[3].xs[1].tx_rx[26].e_low_swing_tx  ( .i(\e[1][3][26] ), .c(
        \e_tx[1][3][26] ) );
  low_swing_rx \ys[3].xs[1].tx_rx[27].n_low_swing_rx  ( .i(\s_tx[1][2][27] ), 
        .o(\n[1][3][27] ) );
  low_swing_rx \ys[3].xs[1].tx_rx[27].w_low_swing_rx  ( .i(\e_tx[0][3][27] ), 
        .o(\w[1][3][27] ) );
  low_swing_tx \ys[3].xs[1].tx_rx[27].s_low_swing_tx  ( .i(\s[1][3][27] ), .c(
        \s_tx[1][3][27] ) );
  low_swing_tx \ys[3].xs[1].tx_rx[27].e_low_swing_tx  ( .i(\e[1][3][27] ), .c(
        \e_tx[1][3][27] ) );
  low_swing_rx \ys[3].xs[1].tx_rx[28].n_low_swing_rx  ( .i(\s_tx[1][2][28] ), 
        .o(\n[1][3][28] ) );
  low_swing_rx \ys[3].xs[1].tx_rx[28].w_low_swing_rx  ( .i(\e_tx[0][3][28] ), 
        .o(\w[1][3][28] ) );
  low_swing_tx \ys[3].xs[1].tx_rx[28].s_low_swing_tx  ( .i(\s[1][3][28] ), .c(
        \s_tx[1][3][28] ) );
  low_swing_tx \ys[3].xs[1].tx_rx[28].e_low_swing_tx  ( .i(\e[1][3][28] ), .c(
        \e_tx[1][3][28] ) );
  low_swing_rx \ys[3].xs[1].tx_rx[29].n_low_swing_rx  ( .i(\s_tx[1][2][29] ), 
        .o(\n[1][3][29] ) );
  low_swing_rx \ys[3].xs[1].tx_rx[29].w_low_swing_rx  ( .i(\e_tx[0][3][29] ), 
        .o(\w[1][3][29] ) );
  low_swing_tx \ys[3].xs[1].tx_rx[29].s_low_swing_tx  ( .i(\s[1][3][29] ), .c(
        \s_tx[1][3][29] ) );
  low_swing_tx \ys[3].xs[1].tx_rx[29].e_low_swing_tx  ( .i(\e[1][3][29] ), .c(
        \e_tx[1][3][29] ) );
  low_swing_rx \ys[3].xs[1].tx_rx[30].n_low_swing_rx  ( .i(\s_tx[1][2][30] ), 
        .o(\n[1][3][30] ) );
  low_swing_rx \ys[3].xs[1].tx_rx[30].w_low_swing_rx  ( .i(\e_tx[0][3][30] ), 
        .o(\w[1][3][30] ) );
  low_swing_tx \ys[3].xs[1].tx_rx[30].s_low_swing_tx  ( .i(\s[1][3][30] ), .c(
        \s_tx[1][3][30] ) );
  low_swing_tx \ys[3].xs[1].tx_rx[30].e_low_swing_tx  ( .i(\e[1][3][30] ), .c(
        \e_tx[1][3][30] ) );
  low_swing_rx \ys[3].xs[1].tx_rx[31].n_low_swing_rx  ( .i(\s_tx[1][2][31] ), 
        .o(\n[1][3][31] ) );
  low_swing_rx \ys[3].xs[1].tx_rx[31].w_low_swing_rx  ( .i(\e_tx[0][3][31] ), 
        .o(\w[1][3][31] ) );
  low_swing_tx \ys[3].xs[1].tx_rx[31].s_low_swing_tx  ( .i(\s[1][3][31] ), .c(
        \s_tx[1][3][31] ) );
  low_swing_tx \ys[3].xs[1].tx_rx[31].e_low_swing_tx  ( .i(\e[1][3][31] ), .c(
        \e_tx[1][3][31] ) );
  low_swing_rx \ys[3].xs[1].tx_rx[32].n_low_swing_rx  ( .i(\s_tx[1][2][32] ), 
        .o(\n[1][3][32] ) );
  low_swing_rx \ys[3].xs[1].tx_rx[32].w_low_swing_rx  ( .i(\e_tx[0][3][32] ), 
        .o(\w[1][3][32] ) );
  low_swing_tx \ys[3].xs[1].tx_rx[32].s_low_swing_tx  ( .i(\s[1][3][32] ), .c(
        \s_tx[1][3][32] ) );
  low_swing_tx \ys[3].xs[1].tx_rx[32].e_low_swing_tx  ( .i(\e[1][3][32] ), .c(
        \e_tx[1][3][32] ) );
  low_swing_rx \ys[3].xs[1].tx_rx[33].n_low_swing_rx  ( .i(\s_tx[1][2][33] ), 
        .o(\n[1][3][33] ) );
  low_swing_rx \ys[3].xs[1].tx_rx[33].w_low_swing_rx  ( .i(\e_tx[0][3][33] ), 
        .o(\w[1][3][33] ) );
  low_swing_tx \ys[3].xs[1].tx_rx[33].s_low_swing_tx  ( .i(\s[1][3][33] ), .c(
        \s_tx[1][3][33] ) );
  low_swing_tx \ys[3].xs[1].tx_rx[33].e_low_swing_tx  ( .i(\e[1][3][33] ), .c(
        \e_tx[1][3][33] ) );
  low_swing_rx \ys[3].xs[1].tx_rx[34].n_low_swing_rx  ( .i(\s_tx[1][2][34] ), 
        .o(\n[1][3][34] ) );
  low_swing_rx \ys[3].xs[1].tx_rx[34].w_low_swing_rx  ( .i(\e_tx[0][3][34] ), 
        .o(\w[1][3][34] ) );
  low_swing_tx \ys[3].xs[1].tx_rx[34].s_low_swing_tx  ( .i(\s[1][3][34] ), .c(
        \s_tx[1][3][34] ) );
  low_swing_tx \ys[3].xs[1].tx_rx[34].e_low_swing_tx  ( .i(\e[1][3][34] ), .c(
        \e_tx[1][3][34] ) );
  low_swing_rx \ys[3].xs[1].tx_rx[35].n_low_swing_rx  ( .i(\s_tx[1][2][35] ), 
        .o(\n[1][3][35] ) );
  low_swing_rx \ys[3].xs[1].tx_rx[35].w_low_swing_rx  ( .i(\e_tx[0][3][35] ), 
        .o(\w[1][3][35] ) );
  low_swing_tx \ys[3].xs[1].tx_rx[35].s_low_swing_tx  ( .i(\s[1][3][35] ), .c(
        \s_tx[1][3][35] ) );
  low_swing_tx \ys[3].xs[1].tx_rx[35].e_low_swing_tx  ( .i(\e[1][3][35] ), .c(
        \e_tx[1][3][35] ) );
  low_swing_rx \ys[3].xs[1].tx_rx[36].n_low_swing_rx  ( .i(\s_tx[1][2][36] ), 
        .o(\n[1][3][36] ) );
  low_swing_rx \ys[3].xs[1].tx_rx[36].w_low_swing_rx  ( .i(\e_tx[0][3][36] ), 
        .o(\w[1][3][36] ) );
  low_swing_tx \ys[3].xs[1].tx_rx[36].s_low_swing_tx  ( .i(\s[1][3][36] ), .c(
        \s_tx[1][3][36] ) );
  low_swing_tx \ys[3].xs[1].tx_rx[36].e_low_swing_tx  ( .i(\e[1][3][36] ), .c(
        \e_tx[1][3][36] ) );
  low_swing_rx \ys[3].xs[2].tx_rx[0].n_low_swing_rx  ( .i(\s_tx[2][2][0] ), 
        .o(\n[2][3][0] ) );
  low_swing_rx \ys[3].xs[2].tx_rx[0].w_low_swing_rx  ( .i(\e_tx[1][3][0] ), 
        .o(\w[2][3][0] ) );
  low_swing_tx \ys[3].xs[2].tx_rx[0].s_low_swing_tx  ( .i(\s[2][3][0] ), .c(
        \s_tx[2][3][0] ) );
  low_swing_tx \ys[3].xs[2].tx_rx[0].e_low_swing_tx  ( .i(\e[2][3][0] ), .c(
        \e_tx[2][3][0] ) );
  low_swing_rx \ys[3].xs[2].tx_rx[1].n_low_swing_rx  ( .i(\s_tx[2][2][1] ), 
        .o(\n[2][3][1] ) );
  low_swing_rx \ys[3].xs[2].tx_rx[1].w_low_swing_rx  ( .i(\e_tx[1][3][1] ), 
        .o(\w[2][3][1] ) );
  low_swing_tx \ys[3].xs[2].tx_rx[1].s_low_swing_tx  ( .i(\s[2][3][1] ), .c(
        \s_tx[2][3][1] ) );
  low_swing_tx \ys[3].xs[2].tx_rx[1].e_low_swing_tx  ( .i(\e[2][3][1] ), .c(
        \e_tx[2][3][1] ) );
  low_swing_rx \ys[3].xs[2].tx_rx[2].n_low_swing_rx  ( .i(\s_tx[2][2][2] ), 
        .o(\n[2][3][2] ) );
  low_swing_rx \ys[3].xs[2].tx_rx[2].w_low_swing_rx  ( .i(\e_tx[1][3][2] ), 
        .o(\w[2][3][2] ) );
  low_swing_tx \ys[3].xs[2].tx_rx[2].s_low_swing_tx  ( .i(\s[2][3][2] ), .c(
        \s_tx[2][3][2] ) );
  low_swing_tx \ys[3].xs[2].tx_rx[2].e_low_swing_tx  ( .i(\e[2][3][2] ), .c(
        \e_tx[2][3][2] ) );
  low_swing_rx \ys[3].xs[2].tx_rx[3].n_low_swing_rx  ( .i(\s_tx[2][2][3] ), 
        .o(\n[2][3][3] ) );
  low_swing_rx \ys[3].xs[2].tx_rx[3].w_low_swing_rx  ( .i(\e_tx[1][3][3] ), 
        .o(\w[2][3][3] ) );
  low_swing_tx \ys[3].xs[2].tx_rx[3].s_low_swing_tx  ( .i(\s[2][3][3] ), .c(
        \s_tx[2][3][3] ) );
  low_swing_tx \ys[3].xs[2].tx_rx[3].e_low_swing_tx  ( .i(\e[2][3][3] ), .c(
        \e_tx[2][3][3] ) );
  low_swing_rx \ys[3].xs[2].tx_rx[4].n_low_swing_rx  ( .i(\s_tx[2][2][4] ), 
        .o(\n[2][3][4] ) );
  low_swing_rx \ys[3].xs[2].tx_rx[4].w_low_swing_rx  ( .i(\e_tx[1][3][4] ), 
        .o(\w[2][3][4] ) );
  low_swing_tx \ys[3].xs[2].tx_rx[4].s_low_swing_tx  ( .i(\s[2][3][4] ), .c(
        \s_tx[2][3][4] ) );
  low_swing_tx \ys[3].xs[2].tx_rx[4].e_low_swing_tx  ( .i(\e[2][3][4] ), .c(
        \e_tx[2][3][4] ) );
  low_swing_rx \ys[3].xs[2].tx_rx[5].n_low_swing_rx  ( .i(\s_tx[2][2][5] ), 
        .o(\n[2][3][5] ) );
  low_swing_rx \ys[3].xs[2].tx_rx[5].w_low_swing_rx  ( .i(\e_tx[1][3][5] ), 
        .o(\w[2][3][5] ) );
  low_swing_tx \ys[3].xs[2].tx_rx[5].s_low_swing_tx  ( .i(\s[2][3][5] ), .c(
        \s_tx[2][3][5] ) );
  low_swing_tx \ys[3].xs[2].tx_rx[5].e_low_swing_tx  ( .i(\e[2][3][5] ), .c(
        \e_tx[2][3][5] ) );
  low_swing_rx \ys[3].xs[2].tx_rx[6].n_low_swing_rx  ( .i(\s_tx[2][2][6] ), 
        .o(\n[2][3][6] ) );
  low_swing_rx \ys[3].xs[2].tx_rx[6].w_low_swing_rx  ( .i(\e_tx[1][3][6] ), 
        .o(\w[2][3][6] ) );
  low_swing_tx \ys[3].xs[2].tx_rx[6].s_low_swing_tx  ( .i(\s[2][3][6] ), .c(
        \s_tx[2][3][6] ) );
  low_swing_tx \ys[3].xs[2].tx_rx[6].e_low_swing_tx  ( .i(\e[2][3][6] ), .c(
        \e_tx[2][3][6] ) );
  low_swing_rx \ys[3].xs[2].tx_rx[7].n_low_swing_rx  ( .i(\s_tx[2][2][7] ), 
        .o(\n[2][3][7] ) );
  low_swing_rx \ys[3].xs[2].tx_rx[7].w_low_swing_rx  ( .i(\e_tx[1][3][7] ), 
        .o(\w[2][3][7] ) );
  low_swing_tx \ys[3].xs[2].tx_rx[7].s_low_swing_tx  ( .i(\s[2][3][7] ), .c(
        \s_tx[2][3][7] ) );
  low_swing_tx \ys[3].xs[2].tx_rx[7].e_low_swing_tx  ( .i(\e[2][3][7] ), .c(
        \e_tx[2][3][7] ) );
  low_swing_rx \ys[3].xs[2].tx_rx[8].n_low_swing_rx  ( .i(\s_tx[2][2][8] ), 
        .o(\n[2][3][8] ) );
  low_swing_rx \ys[3].xs[2].tx_rx[8].w_low_swing_rx  ( .i(\e_tx[1][3][8] ), 
        .o(\w[2][3][8] ) );
  low_swing_tx \ys[3].xs[2].tx_rx[8].s_low_swing_tx  ( .i(\s[2][3][8] ), .c(
        \s_tx[2][3][8] ) );
  low_swing_tx \ys[3].xs[2].tx_rx[8].e_low_swing_tx  ( .i(\e[2][3][8] ), .c(
        \e_tx[2][3][8] ) );
  low_swing_rx \ys[3].xs[2].tx_rx[9].n_low_swing_rx  ( .i(\s_tx[2][2][9] ), 
        .o(\n[2][3][9] ) );
  low_swing_rx \ys[3].xs[2].tx_rx[9].w_low_swing_rx  ( .i(\e_tx[1][3][9] ), 
        .o(\w[2][3][9] ) );
  low_swing_tx \ys[3].xs[2].tx_rx[9].s_low_swing_tx  ( .i(\s[2][3][9] ), .c(
        \s_tx[2][3][9] ) );
  low_swing_tx \ys[3].xs[2].tx_rx[9].e_low_swing_tx  ( .i(\e[2][3][9] ), .c(
        \e_tx[2][3][9] ) );
  low_swing_rx \ys[3].xs[2].tx_rx[10].n_low_swing_rx  ( .i(\s_tx[2][2][10] ), 
        .o(\n[2][3][10] ) );
  low_swing_rx \ys[3].xs[2].tx_rx[10].w_low_swing_rx  ( .i(\e_tx[1][3][10] ), 
        .o(\w[2][3][10] ) );
  low_swing_tx \ys[3].xs[2].tx_rx[10].s_low_swing_tx  ( .i(\s[2][3][10] ), .c(
        \s_tx[2][3][10] ) );
  low_swing_tx \ys[3].xs[2].tx_rx[10].e_low_swing_tx  ( .i(\e[2][3][10] ), .c(
        \e_tx[2][3][10] ) );
  low_swing_rx \ys[3].xs[2].tx_rx[11].n_low_swing_rx  ( .i(\s_tx[2][2][11] ), 
        .o(\n[2][3][11] ) );
  low_swing_rx \ys[3].xs[2].tx_rx[11].w_low_swing_rx  ( .i(\e_tx[1][3][11] ), 
        .o(\w[2][3][11] ) );
  low_swing_tx \ys[3].xs[2].tx_rx[11].s_low_swing_tx  ( .i(\s[2][3][11] ), .c(
        \s_tx[2][3][11] ) );
  low_swing_tx \ys[3].xs[2].tx_rx[11].e_low_swing_tx  ( .i(\e[2][3][11] ), .c(
        \e_tx[2][3][11] ) );
  low_swing_rx \ys[3].xs[2].tx_rx[12].n_low_swing_rx  ( .i(\s_tx[2][2][12] ), 
        .o(\n[2][3][12] ) );
  low_swing_rx \ys[3].xs[2].tx_rx[12].w_low_swing_rx  ( .i(\e_tx[1][3][12] ), 
        .o(\w[2][3][12] ) );
  low_swing_tx \ys[3].xs[2].tx_rx[12].s_low_swing_tx  ( .i(\s[2][3][12] ), .c(
        \s_tx[2][3][12] ) );
  low_swing_tx \ys[3].xs[2].tx_rx[12].e_low_swing_tx  ( .i(\e[2][3][12] ), .c(
        \e_tx[2][3][12] ) );
  low_swing_rx \ys[3].xs[2].tx_rx[13].n_low_swing_rx  ( .i(\s_tx[2][2][13] ), 
        .o(\n[2][3][13] ) );
  low_swing_rx \ys[3].xs[2].tx_rx[13].w_low_swing_rx  ( .i(\e_tx[1][3][13] ), 
        .o(\w[2][3][13] ) );
  low_swing_tx \ys[3].xs[2].tx_rx[13].s_low_swing_tx  ( .i(\s[2][3][13] ), .c(
        \s_tx[2][3][13] ) );
  low_swing_tx \ys[3].xs[2].tx_rx[13].e_low_swing_tx  ( .i(\e[2][3][13] ), .c(
        \e_tx[2][3][13] ) );
  low_swing_rx \ys[3].xs[2].tx_rx[14].n_low_swing_rx  ( .i(\s_tx[2][2][14] ), 
        .o(\n[2][3][14] ) );
  low_swing_rx \ys[3].xs[2].tx_rx[14].w_low_swing_rx  ( .i(\e_tx[1][3][14] ), 
        .o(\w[2][3][14] ) );
  low_swing_tx \ys[3].xs[2].tx_rx[14].s_low_swing_tx  ( .i(\s[2][3][14] ), .c(
        \s_tx[2][3][14] ) );
  low_swing_tx \ys[3].xs[2].tx_rx[14].e_low_swing_tx  ( .i(\e[2][3][14] ), .c(
        \e_tx[2][3][14] ) );
  low_swing_rx \ys[3].xs[2].tx_rx[15].n_low_swing_rx  ( .i(\s_tx[2][2][15] ), 
        .o(\n[2][3][15] ) );
  low_swing_rx \ys[3].xs[2].tx_rx[15].w_low_swing_rx  ( .i(\e_tx[1][3][15] ), 
        .o(\w[2][3][15] ) );
  low_swing_tx \ys[3].xs[2].tx_rx[15].s_low_swing_tx  ( .i(\s[2][3][15] ), .c(
        \s_tx[2][3][15] ) );
  low_swing_tx \ys[3].xs[2].tx_rx[15].e_low_swing_tx  ( .i(\e[2][3][15] ), .c(
        \e_tx[2][3][15] ) );
  low_swing_rx \ys[3].xs[2].tx_rx[16].n_low_swing_rx  ( .i(\s_tx[2][2][16] ), 
        .o(\n[2][3][16] ) );
  low_swing_rx \ys[3].xs[2].tx_rx[16].w_low_swing_rx  ( .i(\e_tx[1][3][16] ), 
        .o(\w[2][3][16] ) );
  low_swing_tx \ys[3].xs[2].tx_rx[16].s_low_swing_tx  ( .i(\s[2][3][16] ), .c(
        \s_tx[2][3][16] ) );
  low_swing_tx \ys[3].xs[2].tx_rx[16].e_low_swing_tx  ( .i(\e[2][3][16] ), .c(
        \e_tx[2][3][16] ) );
  low_swing_rx \ys[3].xs[2].tx_rx[17].n_low_swing_rx  ( .i(\s_tx[2][2][17] ), 
        .o(\n[2][3][17] ) );
  low_swing_rx \ys[3].xs[2].tx_rx[17].w_low_swing_rx  ( .i(\e_tx[1][3][17] ), 
        .o(\w[2][3][17] ) );
  low_swing_tx \ys[3].xs[2].tx_rx[17].s_low_swing_tx  ( .i(\s[2][3][17] ), .c(
        \s_tx[2][3][17] ) );
  low_swing_tx \ys[3].xs[2].tx_rx[17].e_low_swing_tx  ( .i(\e[2][3][17] ), .c(
        \e_tx[2][3][17] ) );
  low_swing_rx \ys[3].xs[2].tx_rx[18].n_low_swing_rx  ( .i(\s_tx[2][2][18] ), 
        .o(\n[2][3][18] ) );
  low_swing_rx \ys[3].xs[2].tx_rx[18].w_low_swing_rx  ( .i(\e_tx[1][3][18] ), 
        .o(\w[2][3][18] ) );
  low_swing_tx \ys[3].xs[2].tx_rx[18].s_low_swing_tx  ( .i(\s[2][3][18] ), .c(
        \s_tx[2][3][18] ) );
  low_swing_tx \ys[3].xs[2].tx_rx[18].e_low_swing_tx  ( .i(\e[2][3][18] ), .c(
        \e_tx[2][3][18] ) );
  low_swing_rx \ys[3].xs[2].tx_rx[19].n_low_swing_rx  ( .i(\s_tx[2][2][19] ), 
        .o(\n[2][3][19] ) );
  low_swing_rx \ys[3].xs[2].tx_rx[19].w_low_swing_rx  ( .i(\e_tx[1][3][19] ), 
        .o(\w[2][3][19] ) );
  low_swing_tx \ys[3].xs[2].tx_rx[19].s_low_swing_tx  ( .i(\s[2][3][19] ), .c(
        \s_tx[2][3][19] ) );
  low_swing_tx \ys[3].xs[2].tx_rx[19].e_low_swing_tx  ( .i(\e[2][3][19] ), .c(
        \e_tx[2][3][19] ) );
  low_swing_rx \ys[3].xs[2].tx_rx[20].n_low_swing_rx  ( .i(\s_tx[2][2][20] ), 
        .o(\n[2][3][20] ) );
  low_swing_rx \ys[3].xs[2].tx_rx[20].w_low_swing_rx  ( .i(\e_tx[1][3][20] ), 
        .o(\w[2][3][20] ) );
  low_swing_tx \ys[3].xs[2].tx_rx[20].s_low_swing_tx  ( .i(\s[2][3][20] ), .c(
        \s_tx[2][3][20] ) );
  low_swing_tx \ys[3].xs[2].tx_rx[20].e_low_swing_tx  ( .i(\e[2][3][20] ), .c(
        \e_tx[2][3][20] ) );
  low_swing_rx \ys[3].xs[2].tx_rx[21].n_low_swing_rx  ( .i(\s_tx[2][2][21] ), 
        .o(\n[2][3][21] ) );
  low_swing_rx \ys[3].xs[2].tx_rx[21].w_low_swing_rx  ( .i(\e_tx[1][3][21] ), 
        .o(\w[2][3][21] ) );
  low_swing_tx \ys[3].xs[2].tx_rx[21].s_low_swing_tx  ( .i(\s[2][3][21] ), .c(
        \s_tx[2][3][21] ) );
  low_swing_tx \ys[3].xs[2].tx_rx[21].e_low_swing_tx  ( .i(\e[2][3][21] ), .c(
        \e_tx[2][3][21] ) );
  low_swing_rx \ys[3].xs[2].tx_rx[22].n_low_swing_rx  ( .i(\s_tx[2][2][22] ), 
        .o(\n[2][3][22] ) );
  low_swing_rx \ys[3].xs[2].tx_rx[22].w_low_swing_rx  ( .i(\e_tx[1][3][22] ), 
        .o(\w[2][3][22] ) );
  low_swing_tx \ys[3].xs[2].tx_rx[22].s_low_swing_tx  ( .i(\s[2][3][22] ), .c(
        \s_tx[2][3][22] ) );
  low_swing_tx \ys[3].xs[2].tx_rx[22].e_low_swing_tx  ( .i(\e[2][3][22] ), .c(
        \e_tx[2][3][22] ) );
  low_swing_rx \ys[3].xs[2].tx_rx[23].n_low_swing_rx  ( .i(\s_tx[2][2][23] ), 
        .o(\n[2][3][23] ) );
  low_swing_rx \ys[3].xs[2].tx_rx[23].w_low_swing_rx  ( .i(\e_tx[1][3][23] ), 
        .o(\w[2][3][23] ) );
  low_swing_tx \ys[3].xs[2].tx_rx[23].s_low_swing_tx  ( .i(\s[2][3][23] ), .c(
        \s_tx[2][3][23] ) );
  low_swing_tx \ys[3].xs[2].tx_rx[23].e_low_swing_tx  ( .i(\e[2][3][23] ), .c(
        \e_tx[2][3][23] ) );
  low_swing_rx \ys[3].xs[2].tx_rx[24].n_low_swing_rx  ( .i(\s_tx[2][2][24] ), 
        .o(\n[2][3][24] ) );
  low_swing_rx \ys[3].xs[2].tx_rx[24].w_low_swing_rx  ( .i(\e_tx[1][3][24] ), 
        .o(\w[2][3][24] ) );
  low_swing_tx \ys[3].xs[2].tx_rx[24].s_low_swing_tx  ( .i(\s[2][3][24] ), .c(
        \s_tx[2][3][24] ) );
  low_swing_tx \ys[3].xs[2].tx_rx[24].e_low_swing_tx  ( .i(\e[2][3][24] ), .c(
        \e_tx[2][3][24] ) );
  low_swing_rx \ys[3].xs[2].tx_rx[25].n_low_swing_rx  ( .i(\s_tx[2][2][25] ), 
        .o(\n[2][3][25] ) );
  low_swing_rx \ys[3].xs[2].tx_rx[25].w_low_swing_rx  ( .i(\e_tx[1][3][25] ), 
        .o(\w[2][3][25] ) );
  low_swing_tx \ys[3].xs[2].tx_rx[25].s_low_swing_tx  ( .i(\s[2][3][25] ), .c(
        \s_tx[2][3][25] ) );
  low_swing_tx \ys[3].xs[2].tx_rx[25].e_low_swing_tx  ( .i(\e[2][3][25] ), .c(
        \e_tx[2][3][25] ) );
  low_swing_rx \ys[3].xs[2].tx_rx[26].n_low_swing_rx  ( .i(\s_tx[2][2][26] ), 
        .o(\n[2][3][26] ) );
  low_swing_rx \ys[3].xs[2].tx_rx[26].w_low_swing_rx  ( .i(\e_tx[1][3][26] ), 
        .o(\w[2][3][26] ) );
  low_swing_tx \ys[3].xs[2].tx_rx[26].s_low_swing_tx  ( .i(\s[2][3][26] ), .c(
        \s_tx[2][3][26] ) );
  low_swing_tx \ys[3].xs[2].tx_rx[26].e_low_swing_tx  ( .i(\e[2][3][26] ), .c(
        \e_tx[2][3][26] ) );
  low_swing_rx \ys[3].xs[2].tx_rx[27].n_low_swing_rx  ( .i(\s_tx[2][2][27] ), 
        .o(\n[2][3][27] ) );
  low_swing_rx \ys[3].xs[2].tx_rx[27].w_low_swing_rx  ( .i(\e_tx[1][3][27] ), 
        .o(\w[2][3][27] ) );
  low_swing_tx \ys[3].xs[2].tx_rx[27].s_low_swing_tx  ( .i(\s[2][3][27] ), .c(
        \s_tx[2][3][27] ) );
  low_swing_tx \ys[3].xs[2].tx_rx[27].e_low_swing_tx  ( .i(\e[2][3][27] ), .c(
        \e_tx[2][3][27] ) );
  low_swing_rx \ys[3].xs[2].tx_rx[28].n_low_swing_rx  ( .i(\s_tx[2][2][28] ), 
        .o(\n[2][3][28] ) );
  low_swing_rx \ys[3].xs[2].tx_rx[28].w_low_swing_rx  ( .i(\e_tx[1][3][28] ), 
        .o(\w[2][3][28] ) );
  low_swing_tx \ys[3].xs[2].tx_rx[28].s_low_swing_tx  ( .i(\s[2][3][28] ), .c(
        \s_tx[2][3][28] ) );
  low_swing_tx \ys[3].xs[2].tx_rx[28].e_low_swing_tx  ( .i(\e[2][3][28] ), .c(
        \e_tx[2][3][28] ) );
  low_swing_rx \ys[3].xs[2].tx_rx[29].n_low_swing_rx  ( .i(\s_tx[2][2][29] ), 
        .o(\n[2][3][29] ) );
  low_swing_rx \ys[3].xs[2].tx_rx[29].w_low_swing_rx  ( .i(\e_tx[1][3][29] ), 
        .o(\w[2][3][29] ) );
  low_swing_tx \ys[3].xs[2].tx_rx[29].s_low_swing_tx  ( .i(\s[2][3][29] ), .c(
        \s_tx[2][3][29] ) );
  low_swing_tx \ys[3].xs[2].tx_rx[29].e_low_swing_tx  ( .i(\e[2][3][29] ), .c(
        \e_tx[2][3][29] ) );
  low_swing_rx \ys[3].xs[2].tx_rx[30].n_low_swing_rx  ( .i(\s_tx[2][2][30] ), 
        .o(\n[2][3][30] ) );
  low_swing_rx \ys[3].xs[2].tx_rx[30].w_low_swing_rx  ( .i(\e_tx[1][3][30] ), 
        .o(\w[2][3][30] ) );
  low_swing_tx \ys[3].xs[2].tx_rx[30].s_low_swing_tx  ( .i(\s[2][3][30] ), .c(
        \s_tx[2][3][30] ) );
  low_swing_tx \ys[3].xs[2].tx_rx[30].e_low_swing_tx  ( .i(\e[2][3][30] ), .c(
        \e_tx[2][3][30] ) );
  low_swing_rx \ys[3].xs[2].tx_rx[31].n_low_swing_rx  ( .i(\s_tx[2][2][31] ), 
        .o(\n[2][3][31] ) );
  low_swing_rx \ys[3].xs[2].tx_rx[31].w_low_swing_rx  ( .i(\e_tx[1][3][31] ), 
        .o(\w[2][3][31] ) );
  low_swing_tx \ys[3].xs[2].tx_rx[31].s_low_swing_tx  ( .i(\s[2][3][31] ), .c(
        \s_tx[2][3][31] ) );
  low_swing_tx \ys[3].xs[2].tx_rx[31].e_low_swing_tx  ( .i(\e[2][3][31] ), .c(
        \e_tx[2][3][31] ) );
  low_swing_rx \ys[3].xs[2].tx_rx[32].n_low_swing_rx  ( .i(\s_tx[2][2][32] ), 
        .o(\n[2][3][32] ) );
  low_swing_rx \ys[3].xs[2].tx_rx[32].w_low_swing_rx  ( .i(\e_tx[1][3][32] ), 
        .o(\w[2][3][32] ) );
  low_swing_tx \ys[3].xs[2].tx_rx[32].s_low_swing_tx  ( .i(\s[2][3][32] ), .c(
        \s_tx[2][3][32] ) );
  low_swing_tx \ys[3].xs[2].tx_rx[32].e_low_swing_tx  ( .i(\e[2][3][32] ), .c(
        \e_tx[2][3][32] ) );
  low_swing_rx \ys[3].xs[2].tx_rx[33].n_low_swing_rx  ( .i(\s_tx[2][2][33] ), 
        .o(\n[2][3][33] ) );
  low_swing_rx \ys[3].xs[2].tx_rx[33].w_low_swing_rx  ( .i(\e_tx[1][3][33] ), 
        .o(\w[2][3][33] ) );
  low_swing_tx \ys[3].xs[2].tx_rx[33].s_low_swing_tx  ( .i(\s[2][3][33] ), .c(
        \s_tx[2][3][33] ) );
  low_swing_tx \ys[3].xs[2].tx_rx[33].e_low_swing_tx  ( .i(\e[2][3][33] ), .c(
        \e_tx[2][3][33] ) );
  low_swing_rx \ys[3].xs[2].tx_rx[34].n_low_swing_rx  ( .i(\s_tx[2][2][34] ), 
        .o(\n[2][3][34] ) );
  low_swing_rx \ys[3].xs[2].tx_rx[34].w_low_swing_rx  ( .i(\e_tx[1][3][34] ), 
        .o(\w[2][3][34] ) );
  low_swing_tx \ys[3].xs[2].tx_rx[34].s_low_swing_tx  ( .i(\s[2][3][34] ), .c(
        \s_tx[2][3][34] ) );
  low_swing_tx \ys[3].xs[2].tx_rx[34].e_low_swing_tx  ( .i(\e[2][3][34] ), .c(
        \e_tx[2][3][34] ) );
  low_swing_rx \ys[3].xs[2].tx_rx[35].n_low_swing_rx  ( .i(\s_tx[2][2][35] ), 
        .o(\n[2][3][35] ) );
  low_swing_rx \ys[3].xs[2].tx_rx[35].w_low_swing_rx  ( .i(\e_tx[1][3][35] ), 
        .o(\w[2][3][35] ) );
  low_swing_tx \ys[3].xs[2].tx_rx[35].s_low_swing_tx  ( .i(\s[2][3][35] ), .c(
        \s_tx[2][3][35] ) );
  low_swing_tx \ys[3].xs[2].tx_rx[35].e_low_swing_tx  ( .i(\e[2][3][35] ), .c(
        \e_tx[2][3][35] ) );
  low_swing_rx \ys[3].xs[2].tx_rx[36].n_low_swing_rx  ( .i(\s_tx[2][2][36] ), 
        .o(\n[2][3][36] ) );
  low_swing_rx \ys[3].xs[2].tx_rx[36].w_low_swing_rx  ( .i(\e_tx[1][3][36] ), 
        .o(\w[2][3][36] ) );
  low_swing_tx \ys[3].xs[2].tx_rx[36].s_low_swing_tx  ( .i(\s[2][3][36] ), .c(
        \s_tx[2][3][36] ) );
  low_swing_tx \ys[3].xs[2].tx_rx[36].e_low_swing_tx  ( .i(\e[2][3][36] ), .c(
        \e_tx[2][3][36] ) );
  low_swing_rx \ys[3].xs[3].tx_rx[0].n_low_swing_rx  ( .i(\s_tx[3][2][0] ), 
        .o(\n[3][3][0] ) );
  low_swing_rx \ys[3].xs[3].tx_rx[0].w_low_swing_rx  ( .i(\e_tx[2][3][0] ), 
        .o(\w[3][3][0] ) );
  low_swing_tx \ys[3].xs[3].tx_rx[0].s_low_swing_tx  ( .i(\s[3][3][0] ), .c(
        \s_tx[3][3][0] ) );
  low_swing_tx \ys[3].xs[3].tx_rx[0].e_low_swing_tx  ( .i(\e[3][3][0] ), .c(
        \e_tx[3][3][0] ) );
  low_swing_rx \ys[3].xs[3].tx_rx[1].n_low_swing_rx  ( .i(\s_tx[3][2][1] ), 
        .o(\n[3][3][1] ) );
  low_swing_rx \ys[3].xs[3].tx_rx[1].w_low_swing_rx  ( .i(\e_tx[2][3][1] ), 
        .o(\w[3][3][1] ) );
  low_swing_tx \ys[3].xs[3].tx_rx[1].s_low_swing_tx  ( .i(\s[3][3][1] ), .c(
        \s_tx[3][3][1] ) );
  low_swing_tx \ys[3].xs[3].tx_rx[1].e_low_swing_tx  ( .i(\e[3][3][1] ), .c(
        \e_tx[3][3][1] ) );
  low_swing_rx \ys[3].xs[3].tx_rx[2].n_low_swing_rx  ( .i(\s_tx[3][2][2] ), 
        .o(\n[3][3][2] ) );
  low_swing_rx \ys[3].xs[3].tx_rx[2].w_low_swing_rx  ( .i(\e_tx[2][3][2] ), 
        .o(\w[3][3][2] ) );
  low_swing_tx \ys[3].xs[3].tx_rx[2].s_low_swing_tx  ( .i(\s[3][3][2] ), .c(
        \s_tx[3][3][2] ) );
  low_swing_tx \ys[3].xs[3].tx_rx[2].e_low_swing_tx  ( .i(\e[3][3][2] ), .c(
        \e_tx[3][3][2] ) );
  low_swing_rx \ys[3].xs[3].tx_rx[3].n_low_swing_rx  ( .i(\s_tx[3][2][3] ), 
        .o(\n[3][3][3] ) );
  low_swing_rx \ys[3].xs[3].tx_rx[3].w_low_swing_rx  ( .i(\e_tx[2][3][3] ), 
        .o(\w[3][3][3] ) );
  low_swing_tx \ys[3].xs[3].tx_rx[3].s_low_swing_tx  ( .i(\s[3][3][3] ), .c(
        \s_tx[3][3][3] ) );
  low_swing_tx \ys[3].xs[3].tx_rx[3].e_low_swing_tx  ( .i(\e[3][3][3] ), .c(
        \e_tx[3][3][3] ) );
  low_swing_rx \ys[3].xs[3].tx_rx[4].n_low_swing_rx  ( .i(\s_tx[3][2][4] ), 
        .o(\n[3][3][4] ) );
  low_swing_rx \ys[3].xs[3].tx_rx[4].w_low_swing_rx  ( .i(\e_tx[2][3][4] ), 
        .o(\w[3][3][4] ) );
  low_swing_tx \ys[3].xs[3].tx_rx[4].s_low_swing_tx  ( .i(\s[3][3][4] ), .c(
        \s_tx[3][3][4] ) );
  low_swing_tx \ys[3].xs[3].tx_rx[4].e_low_swing_tx  ( .i(\e[3][3][4] ), .c(
        \e_tx[3][3][4] ) );
  low_swing_rx \ys[3].xs[3].tx_rx[5].n_low_swing_rx  ( .i(\s_tx[3][2][5] ), 
        .o(\n[3][3][5] ) );
  low_swing_rx \ys[3].xs[3].tx_rx[5].w_low_swing_rx  ( .i(\e_tx[2][3][5] ), 
        .o(\w[3][3][5] ) );
  low_swing_tx \ys[3].xs[3].tx_rx[5].s_low_swing_tx  ( .i(\s[3][3][5] ), .c(
        \s_tx[3][3][5] ) );
  low_swing_tx \ys[3].xs[3].tx_rx[5].e_low_swing_tx  ( .i(\e[3][3][5] ), .c(
        \e_tx[3][3][5] ) );
  low_swing_rx \ys[3].xs[3].tx_rx[6].n_low_swing_rx  ( .i(\s_tx[3][2][6] ), 
        .o(\n[3][3][6] ) );
  low_swing_rx \ys[3].xs[3].tx_rx[6].w_low_swing_rx  ( .i(\e_tx[2][3][6] ), 
        .o(\w[3][3][6] ) );
  low_swing_tx \ys[3].xs[3].tx_rx[6].s_low_swing_tx  ( .i(\s[3][3][6] ), .c(
        \s_tx[3][3][6] ) );
  low_swing_tx \ys[3].xs[3].tx_rx[6].e_low_swing_tx  ( .i(\e[3][3][6] ), .c(
        \e_tx[3][3][6] ) );
  low_swing_rx \ys[3].xs[3].tx_rx[7].n_low_swing_rx  ( .i(\s_tx[3][2][7] ), 
        .o(\n[3][3][7] ) );
  low_swing_rx \ys[3].xs[3].tx_rx[7].w_low_swing_rx  ( .i(\e_tx[2][3][7] ), 
        .o(\w[3][3][7] ) );
  low_swing_tx \ys[3].xs[3].tx_rx[7].s_low_swing_tx  ( .i(\s[3][3][7] ), .c(
        \s_tx[3][3][7] ) );
  low_swing_tx \ys[3].xs[3].tx_rx[7].e_low_swing_tx  ( .i(\e[3][3][7] ), .c(
        \e_tx[3][3][7] ) );
  low_swing_rx \ys[3].xs[3].tx_rx[8].n_low_swing_rx  ( .i(\s_tx[3][2][8] ), 
        .o(\n[3][3][8] ) );
  low_swing_rx \ys[3].xs[3].tx_rx[8].w_low_swing_rx  ( .i(\e_tx[2][3][8] ), 
        .o(\w[3][3][8] ) );
  low_swing_tx \ys[3].xs[3].tx_rx[8].s_low_swing_tx  ( .i(\s[3][3][8] ), .c(
        \s_tx[3][3][8] ) );
  low_swing_tx \ys[3].xs[3].tx_rx[8].e_low_swing_tx  ( .i(\e[3][3][8] ), .c(
        \e_tx[3][3][8] ) );
  low_swing_rx \ys[3].xs[3].tx_rx[9].n_low_swing_rx  ( .i(\s_tx[3][2][9] ), 
        .o(\n[3][3][9] ) );
  low_swing_rx \ys[3].xs[3].tx_rx[9].w_low_swing_rx  ( .i(\e_tx[2][3][9] ), 
        .o(\w[3][3][9] ) );
  low_swing_tx \ys[3].xs[3].tx_rx[9].s_low_swing_tx  ( .i(\s[3][3][9] ), .c(
        \s_tx[3][3][9] ) );
  low_swing_tx \ys[3].xs[3].tx_rx[9].e_low_swing_tx  ( .i(\e[3][3][9] ), .c(
        \e_tx[3][3][9] ) );
  low_swing_rx \ys[3].xs[3].tx_rx[10].n_low_swing_rx  ( .i(\s_tx[3][2][10] ), 
        .o(\n[3][3][10] ) );
  low_swing_rx \ys[3].xs[3].tx_rx[10].w_low_swing_rx  ( .i(\e_tx[2][3][10] ), 
        .o(\w[3][3][10] ) );
  low_swing_tx \ys[3].xs[3].tx_rx[10].s_low_swing_tx  ( .i(\s[3][3][10] ), .c(
        \s_tx[3][3][10] ) );
  low_swing_tx \ys[3].xs[3].tx_rx[10].e_low_swing_tx  ( .i(\e[3][3][10] ), .c(
        \e_tx[3][3][10] ) );
  low_swing_rx \ys[3].xs[3].tx_rx[11].n_low_swing_rx  ( .i(\s_tx[3][2][11] ), 
        .o(\n[3][3][11] ) );
  low_swing_rx \ys[3].xs[3].tx_rx[11].w_low_swing_rx  ( .i(\e_tx[2][3][11] ), 
        .o(\w[3][3][11] ) );
  low_swing_tx \ys[3].xs[3].tx_rx[11].s_low_swing_tx  ( .i(\s[3][3][11] ), .c(
        \s_tx[3][3][11] ) );
  low_swing_tx \ys[3].xs[3].tx_rx[11].e_low_swing_tx  ( .i(\e[3][3][11] ), .c(
        \e_tx[3][3][11] ) );
  low_swing_rx \ys[3].xs[3].tx_rx[12].n_low_swing_rx  ( .i(\s_tx[3][2][12] ), 
        .o(\n[3][3][12] ) );
  low_swing_rx \ys[3].xs[3].tx_rx[12].w_low_swing_rx  ( .i(\e_tx[2][3][12] ), 
        .o(\w[3][3][12] ) );
  low_swing_tx \ys[3].xs[3].tx_rx[12].s_low_swing_tx  ( .i(\s[3][3][12] ), .c(
        \s_tx[3][3][12] ) );
  low_swing_tx \ys[3].xs[3].tx_rx[12].e_low_swing_tx  ( .i(\e[3][3][12] ), .c(
        \e_tx[3][3][12] ) );
  low_swing_rx \ys[3].xs[3].tx_rx[13].n_low_swing_rx  ( .i(\s_tx[3][2][13] ), 
        .o(\n[3][3][13] ) );
  low_swing_rx \ys[3].xs[3].tx_rx[13].w_low_swing_rx  ( .i(\e_tx[2][3][13] ), 
        .o(\w[3][3][13] ) );
  low_swing_tx \ys[3].xs[3].tx_rx[13].s_low_swing_tx  ( .i(\s[3][3][13] ), .c(
        \s_tx[3][3][13] ) );
  low_swing_tx \ys[3].xs[3].tx_rx[13].e_low_swing_tx  ( .i(\e[3][3][13] ), .c(
        \e_tx[3][3][13] ) );
  low_swing_rx \ys[3].xs[3].tx_rx[14].n_low_swing_rx  ( .i(\s_tx[3][2][14] ), 
        .o(\n[3][3][14] ) );
  low_swing_rx \ys[3].xs[3].tx_rx[14].w_low_swing_rx  ( .i(\e_tx[2][3][14] ), 
        .o(\w[3][3][14] ) );
  low_swing_tx \ys[3].xs[3].tx_rx[14].s_low_swing_tx  ( .i(\s[3][3][14] ), .c(
        \s_tx[3][3][14] ) );
  low_swing_tx \ys[3].xs[3].tx_rx[14].e_low_swing_tx  ( .i(\e[3][3][14] ), .c(
        \e_tx[3][3][14] ) );
  low_swing_rx \ys[3].xs[3].tx_rx[15].n_low_swing_rx  ( .i(\s_tx[3][2][15] ), 
        .o(\n[3][3][15] ) );
  low_swing_rx \ys[3].xs[3].tx_rx[15].w_low_swing_rx  ( .i(\e_tx[2][3][15] ), 
        .o(\w[3][3][15] ) );
  low_swing_tx \ys[3].xs[3].tx_rx[15].s_low_swing_tx  ( .i(\s[3][3][15] ), .c(
        \s_tx[3][3][15] ) );
  low_swing_tx \ys[3].xs[3].tx_rx[15].e_low_swing_tx  ( .i(\e[3][3][15] ), .c(
        \e_tx[3][3][15] ) );
  low_swing_rx \ys[3].xs[3].tx_rx[16].n_low_swing_rx  ( .i(\s_tx[3][2][16] ), 
        .o(\n[3][3][16] ) );
  low_swing_rx \ys[3].xs[3].tx_rx[16].w_low_swing_rx  ( .i(\e_tx[2][3][16] ), 
        .o(\w[3][3][16] ) );
  low_swing_tx \ys[3].xs[3].tx_rx[16].s_low_swing_tx  ( .i(\s[3][3][16] ), .c(
        \s_tx[3][3][16] ) );
  low_swing_tx \ys[3].xs[3].tx_rx[16].e_low_swing_tx  ( .i(\e[3][3][16] ), .c(
        \e_tx[3][3][16] ) );
  low_swing_rx \ys[3].xs[3].tx_rx[17].n_low_swing_rx  ( .i(\s_tx[3][2][17] ), 
        .o(\n[3][3][17] ) );
  low_swing_rx \ys[3].xs[3].tx_rx[17].w_low_swing_rx  ( .i(\e_tx[2][3][17] ), 
        .o(\w[3][3][17] ) );
  low_swing_tx \ys[3].xs[3].tx_rx[17].s_low_swing_tx  ( .i(\s[3][3][17] ), .c(
        \s_tx[3][3][17] ) );
  low_swing_tx \ys[3].xs[3].tx_rx[17].e_low_swing_tx  ( .i(\e[3][3][17] ), .c(
        \e_tx[3][3][17] ) );
  low_swing_rx \ys[3].xs[3].tx_rx[18].n_low_swing_rx  ( .i(\s_tx[3][2][18] ), 
        .o(\n[3][3][18] ) );
  low_swing_rx \ys[3].xs[3].tx_rx[18].w_low_swing_rx  ( .i(\e_tx[2][3][18] ), 
        .o(\w[3][3][18] ) );
  low_swing_tx \ys[3].xs[3].tx_rx[18].s_low_swing_tx  ( .i(\s[3][3][18] ), .c(
        \s_tx[3][3][18] ) );
  low_swing_tx \ys[3].xs[3].tx_rx[18].e_low_swing_tx  ( .i(\e[3][3][18] ), .c(
        \e_tx[3][3][18] ) );
  low_swing_rx \ys[3].xs[3].tx_rx[19].n_low_swing_rx  ( .i(\s_tx[3][2][19] ), 
        .o(\n[3][3][19] ) );
  low_swing_rx \ys[3].xs[3].tx_rx[19].w_low_swing_rx  ( .i(\e_tx[2][3][19] ), 
        .o(\w[3][3][19] ) );
  low_swing_tx \ys[3].xs[3].tx_rx[19].s_low_swing_tx  ( .i(\s[3][3][19] ), .c(
        \s_tx[3][3][19] ) );
  low_swing_tx \ys[3].xs[3].tx_rx[19].e_low_swing_tx  ( .i(\e[3][3][19] ), .c(
        \e_tx[3][3][19] ) );
  low_swing_rx \ys[3].xs[3].tx_rx[20].n_low_swing_rx  ( .i(\s_tx[3][2][20] ), 
        .o(\n[3][3][20] ) );
  low_swing_rx \ys[3].xs[3].tx_rx[20].w_low_swing_rx  ( .i(\e_tx[2][3][20] ), 
        .o(\w[3][3][20] ) );
  low_swing_tx \ys[3].xs[3].tx_rx[20].s_low_swing_tx  ( .i(\s[3][3][20] ), .c(
        \s_tx[3][3][20] ) );
  low_swing_tx \ys[3].xs[3].tx_rx[20].e_low_swing_tx  ( .i(\e[3][3][20] ), .c(
        \e_tx[3][3][20] ) );
  low_swing_rx \ys[3].xs[3].tx_rx[21].n_low_swing_rx  ( .i(\s_tx[3][2][21] ), 
        .o(\n[3][3][21] ) );
  low_swing_rx \ys[3].xs[3].tx_rx[21].w_low_swing_rx  ( .i(\e_tx[2][3][21] ), 
        .o(\w[3][3][21] ) );
  low_swing_tx \ys[3].xs[3].tx_rx[21].s_low_swing_tx  ( .i(\s[3][3][21] ), .c(
        \s_tx[3][3][21] ) );
  low_swing_tx \ys[3].xs[3].tx_rx[21].e_low_swing_tx  ( .i(\e[3][3][21] ), .c(
        \e_tx[3][3][21] ) );
  low_swing_rx \ys[3].xs[3].tx_rx[22].n_low_swing_rx  ( .i(\s_tx[3][2][22] ), 
        .o(\n[3][3][22] ) );
  low_swing_rx \ys[3].xs[3].tx_rx[22].w_low_swing_rx  ( .i(\e_tx[2][3][22] ), 
        .o(\w[3][3][22] ) );
  low_swing_tx \ys[3].xs[3].tx_rx[22].s_low_swing_tx  ( .i(\s[3][3][22] ), .c(
        \s_tx[3][3][22] ) );
  low_swing_tx \ys[3].xs[3].tx_rx[22].e_low_swing_tx  ( .i(\e[3][3][22] ), .c(
        \e_tx[3][3][22] ) );
  low_swing_rx \ys[3].xs[3].tx_rx[23].n_low_swing_rx  ( .i(\s_tx[3][2][23] ), 
        .o(\n[3][3][23] ) );
  low_swing_rx \ys[3].xs[3].tx_rx[23].w_low_swing_rx  ( .i(\e_tx[2][3][23] ), 
        .o(\w[3][3][23] ) );
  low_swing_tx \ys[3].xs[3].tx_rx[23].s_low_swing_tx  ( .i(\s[3][3][23] ), .c(
        \s_tx[3][3][23] ) );
  low_swing_tx \ys[3].xs[3].tx_rx[23].e_low_swing_tx  ( .i(\e[3][3][23] ), .c(
        \e_tx[3][3][23] ) );
  low_swing_rx \ys[3].xs[3].tx_rx[24].n_low_swing_rx  ( .i(\s_tx[3][2][24] ), 
        .o(\n[3][3][24] ) );
  low_swing_rx \ys[3].xs[3].tx_rx[24].w_low_swing_rx  ( .i(\e_tx[2][3][24] ), 
        .o(\w[3][3][24] ) );
  low_swing_tx \ys[3].xs[3].tx_rx[24].s_low_swing_tx  ( .i(\s[3][3][24] ), .c(
        \s_tx[3][3][24] ) );
  low_swing_tx \ys[3].xs[3].tx_rx[24].e_low_swing_tx  ( .i(\e[3][3][24] ), .c(
        \e_tx[3][3][24] ) );
  low_swing_rx \ys[3].xs[3].tx_rx[25].n_low_swing_rx  ( .i(\s_tx[3][2][25] ), 
        .o(\n[3][3][25] ) );
  low_swing_rx \ys[3].xs[3].tx_rx[25].w_low_swing_rx  ( .i(\e_tx[2][3][25] ), 
        .o(\w[3][3][25] ) );
  low_swing_tx \ys[3].xs[3].tx_rx[25].s_low_swing_tx  ( .i(\s[3][3][25] ), .c(
        \s_tx[3][3][25] ) );
  low_swing_tx \ys[3].xs[3].tx_rx[25].e_low_swing_tx  ( .i(\e[3][3][25] ), .c(
        \e_tx[3][3][25] ) );
  low_swing_rx \ys[3].xs[3].tx_rx[26].n_low_swing_rx  ( .i(\s_tx[3][2][26] ), 
        .o(\n[3][3][26] ) );
  low_swing_rx \ys[3].xs[3].tx_rx[26].w_low_swing_rx  ( .i(\e_tx[2][3][26] ), 
        .o(\w[3][3][26] ) );
  low_swing_tx \ys[3].xs[3].tx_rx[26].s_low_swing_tx  ( .i(\s[3][3][26] ), .c(
        \s_tx[3][3][26] ) );
  low_swing_tx \ys[3].xs[3].tx_rx[26].e_low_swing_tx  ( .i(\e[3][3][26] ), .c(
        \e_tx[3][3][26] ) );
  low_swing_rx \ys[3].xs[3].tx_rx[27].n_low_swing_rx  ( .i(\s_tx[3][2][27] ), 
        .o(\n[3][3][27] ) );
  low_swing_rx \ys[3].xs[3].tx_rx[27].w_low_swing_rx  ( .i(\e_tx[2][3][27] ), 
        .o(\w[3][3][27] ) );
  low_swing_tx \ys[3].xs[3].tx_rx[27].s_low_swing_tx  ( .i(\s[3][3][27] ), .c(
        \s_tx[3][3][27] ) );
  low_swing_tx \ys[3].xs[3].tx_rx[27].e_low_swing_tx  ( .i(\e[3][3][27] ), .c(
        \e_tx[3][3][27] ) );
  low_swing_rx \ys[3].xs[3].tx_rx[28].n_low_swing_rx  ( .i(\s_tx[3][2][28] ), 
        .o(\n[3][3][28] ) );
  low_swing_rx \ys[3].xs[3].tx_rx[28].w_low_swing_rx  ( .i(\e_tx[2][3][28] ), 
        .o(\w[3][3][28] ) );
  low_swing_tx \ys[3].xs[3].tx_rx[28].s_low_swing_tx  ( .i(\s[3][3][28] ), .c(
        \s_tx[3][3][28] ) );
  low_swing_tx \ys[3].xs[3].tx_rx[28].e_low_swing_tx  ( .i(\e[3][3][28] ), .c(
        \e_tx[3][3][28] ) );
  low_swing_rx \ys[3].xs[3].tx_rx[29].n_low_swing_rx  ( .i(\s_tx[3][2][29] ), 
        .o(\n[3][3][29] ) );
  low_swing_rx \ys[3].xs[3].tx_rx[29].w_low_swing_rx  ( .i(\e_tx[2][3][29] ), 
        .o(\w[3][3][29] ) );
  low_swing_tx \ys[3].xs[3].tx_rx[29].s_low_swing_tx  ( .i(\s[3][3][29] ), .c(
        \s_tx[3][3][29] ) );
  low_swing_tx \ys[3].xs[3].tx_rx[29].e_low_swing_tx  ( .i(\e[3][3][29] ), .c(
        \e_tx[3][3][29] ) );
  low_swing_rx \ys[3].xs[3].tx_rx[30].n_low_swing_rx  ( .i(\s_tx[3][2][30] ), 
        .o(\n[3][3][30] ) );
  low_swing_rx \ys[3].xs[3].tx_rx[30].w_low_swing_rx  ( .i(\e_tx[2][3][30] ), 
        .o(\w[3][3][30] ) );
  low_swing_tx \ys[3].xs[3].tx_rx[30].s_low_swing_tx  ( .i(\s[3][3][30] ), .c(
        \s_tx[3][3][30] ) );
  low_swing_tx \ys[3].xs[3].tx_rx[30].e_low_swing_tx  ( .i(\e[3][3][30] ), .c(
        \e_tx[3][3][30] ) );
  low_swing_rx \ys[3].xs[3].tx_rx[31].n_low_swing_rx  ( .i(\s_tx[3][2][31] ), 
        .o(\n[3][3][31] ) );
  low_swing_rx \ys[3].xs[3].tx_rx[31].w_low_swing_rx  ( .i(\e_tx[2][3][31] ), 
        .o(\w[3][3][31] ) );
  low_swing_tx \ys[3].xs[3].tx_rx[31].s_low_swing_tx  ( .i(\s[3][3][31] ), .c(
        \s_tx[3][3][31] ) );
  low_swing_tx \ys[3].xs[3].tx_rx[31].e_low_swing_tx  ( .i(\e[3][3][31] ), .c(
        \e_tx[3][3][31] ) );
  low_swing_rx \ys[3].xs[3].tx_rx[32].n_low_swing_rx  ( .i(\s_tx[3][2][32] ), 
        .o(\n[3][3][32] ) );
  low_swing_rx \ys[3].xs[3].tx_rx[32].w_low_swing_rx  ( .i(\e_tx[2][3][32] ), 
        .o(\w[3][3][32] ) );
  low_swing_tx \ys[3].xs[3].tx_rx[32].s_low_swing_tx  ( .i(\s[3][3][32] ), .c(
        \s_tx[3][3][32] ) );
  low_swing_tx \ys[3].xs[3].tx_rx[32].e_low_swing_tx  ( .i(\e[3][3][32] ), .c(
        \e_tx[3][3][32] ) );
  low_swing_rx \ys[3].xs[3].tx_rx[33].n_low_swing_rx  ( .i(\s_tx[3][2][33] ), 
        .o(\n[3][3][33] ) );
  low_swing_rx \ys[3].xs[3].tx_rx[33].w_low_swing_rx  ( .i(\e_tx[2][3][33] ), 
        .o(\w[3][3][33] ) );
  low_swing_tx \ys[3].xs[3].tx_rx[33].s_low_swing_tx  ( .i(\s[3][3][33] ), .c(
        \s_tx[3][3][33] ) );
  low_swing_tx \ys[3].xs[3].tx_rx[33].e_low_swing_tx  ( .i(\e[3][3][33] ), .c(
        \e_tx[3][3][33] ) );
  low_swing_rx \ys[3].xs[3].tx_rx[34].n_low_swing_rx  ( .i(\s_tx[3][2][34] ), 
        .o(\n[3][3][34] ) );
  low_swing_rx \ys[3].xs[3].tx_rx[34].w_low_swing_rx  ( .i(\e_tx[2][3][34] ), 
        .o(\w[3][3][34] ) );
  low_swing_tx \ys[3].xs[3].tx_rx[34].s_low_swing_tx  ( .i(\s[3][3][34] ), .c(
        \s_tx[3][3][34] ) );
  low_swing_tx \ys[3].xs[3].tx_rx[34].e_low_swing_tx  ( .i(\e[3][3][34] ), .c(
        \e_tx[3][3][34] ) );
  low_swing_rx \ys[3].xs[3].tx_rx[35].n_low_swing_rx  ( .i(\s_tx[3][2][35] ), 
        .o(\n[3][3][35] ) );
  low_swing_rx \ys[3].xs[3].tx_rx[35].w_low_swing_rx  ( .i(\e_tx[2][3][35] ), 
        .o(\w[3][3][35] ) );
  low_swing_tx \ys[3].xs[3].tx_rx[35].s_low_swing_tx  ( .i(\s[3][3][35] ), .c(
        \s_tx[3][3][35] ) );
  low_swing_tx \ys[3].xs[3].tx_rx[35].e_low_swing_tx  ( .i(\e[3][3][35] ), .c(
        \e_tx[3][3][35] ) );
  low_swing_rx \ys[3].xs[3].tx_rx[36].n_low_swing_rx  ( .i(\s_tx[3][2][36] ), 
        .o(\n[3][3][36] ) );
  low_swing_rx \ys[3].xs[3].tx_rx[36].w_low_swing_rx  ( .i(\e_tx[2][3][36] ), 
        .o(\w[3][3][36] ) );
  low_swing_tx \ys[3].xs[3].tx_rx[36].s_low_swing_tx  ( .i(\s[3][3][36] ), .c(
        \s_tx[3][3][36] ) );
  low_swing_tx \ys[3].xs[3].tx_rx[36].e_low_swing_tx  ( .i(\e[3][3][36] ), .c(
        \e_tx[3][3][36] ) );
  torus_switch_X_W2_Y_W2_D_W32_X0_Y0 \ys[0].xs[0].i_torus_switch  ( .clk(clk), 
        .rst(rst), .n_in_v(\n[0][0][36] ), .n_in_x({\n[0][0][35] , 
        \n[0][0][34] }), .n_in_y({\n[0][0][33] , \n[0][0][32] }), .n_in_data({
        \n[0][0][31] , \n[0][0][30] , \n[0][0][29] , \n[0][0][28] , 
        \n[0][0][27] , \n[0][0][26] , \n[0][0][25] , \n[0][0][24] , 
        \n[0][0][23] , \n[0][0][22] , \n[0][0][21] , \n[0][0][20] , 
        \n[0][0][19] , \n[0][0][18] , \n[0][0][17] , \n[0][0][16] , 
        \n[0][0][15] , \n[0][0][14] , \n[0][0][13] , \n[0][0][12] , 
        \n[0][0][11] , \n[0][0][10] , \n[0][0][9] , \n[0][0][8] , \n[0][0][7] , 
        \n[0][0][6] , \n[0][0][5] , \n[0][0][4] , \n[0][0][3] , \n[0][0][2] , 
        \n[0][0][1] , \n[0][0][0] }), .w_in_v(\w[0][0][36] ), .w_in_x({
        \w[0][0][35] , \w[0][0][34] }), .w_in_y({\w[0][0][33] , \w[0][0][32] }), .w_in_data({\w[0][0][31] , \w[0][0][30] , \w[0][0][29] , \w[0][0][28] , 
        \w[0][0][27] , \w[0][0][26] , \w[0][0][25] , \w[0][0][24] , 
        \w[0][0][23] , \w[0][0][22] , \w[0][0][21] , \w[0][0][20] , 
        \w[0][0][19] , \w[0][0][18] , \w[0][0][17] , \w[0][0][16] , 
        \w[0][0][15] , \w[0][0][14] , \w[0][0][13] , \w[0][0][12] , 
        \w[0][0][11] , \w[0][0][10] , \w[0][0][9] , \w[0][0][8] , \w[0][0][7] , 
        \w[0][0][6] , \w[0][0][5] , \w[0][0][4] , \w[0][0][3] , \w[0][0][2] , 
        \w[0][0][1] , \w[0][0][0] }), .i_v(\i[0][0][36] ), .i_x({\i[0][0][35] , 
        \i[0][0][34] }), .i_y({\i[0][0][33] , \i[0][0][32] }), .i_data({
        \i[0][0][31] , \i[0][0][30] , \i[0][0][29] , \i[0][0][28] , 
        \i[0][0][27] , \i[0][0][26] , \i[0][0][25] , \i[0][0][24] , 
        \i[0][0][23] , \i[0][0][22] , \i[0][0][21] , \i[0][0][20] , 
        \i[0][0][19] , \i[0][0][18] , \i[0][0][17] , \i[0][0][16] , 
        \i[0][0][15] , \i[0][0][14] , \i[0][0][13] , \i[0][0][12] , 
        \i[0][0][11] , \i[0][0][10] , \i[0][0][9] , \i[0][0][8] , \i[0][0][7] , 
        \i[0][0][6] , \i[0][0][5] , \i[0][0][4] , \i[0][0][3] , \i[0][0][2] , 
        \i[0][0][1] , \i[0][0][0] }), .i_ack(\i_ack[0][0] ), .o_v(out_v), 
        .s_out_v(\s[0][0][36] ), .s_out_x({\s[0][0][35] , \s[0][0][34] }), 
        .s_out_y({\s[0][0][33] , \s[0][0][32] }), .s_out_data(out), .e_out_v(
        \e[0][0][36] ), .e_out_x({\e[0][0][35] , \e[0][0][34] }), .e_out_y({
        \e[0][0][33] , \e[0][0][32] }), .e_out_data({\e[0][0][31] , 
        \e[0][0][30] , \e[0][0][29] , \e[0][0][28] , \e[0][0][27] , 
        \e[0][0][26] , \e[0][0][25] , \e[0][0][24] , \e[0][0][23] , 
        \e[0][0][22] , \e[0][0][21] , \e[0][0][20] , \e[0][0][19] , 
        \e[0][0][18] , \e[0][0][17] , \e[0][0][16] , \e[0][0][15] , 
        \e[0][0][14] , \e[0][0][13] , \e[0][0][12] , \e[0][0][11] , 
        \e[0][0][10] , \e[0][0][9] , \e[0][0][8] , \e[0][0][7] , \e[0][0][6] , 
        \e[0][0][5] , \e[0][0][4] , \e[0][0][3] , \e[0][0][2] , \e[0][0][1] , 
        \e[0][0][0] }) );
  client_SIGMA3_RATE20_VC_W3_X_W2_Y_W2_X0_Y0_D_W32_N_PACKETS128 \ys[0].xs[0].i_client  ( 
        .clk(clk), .rst(rst), .i_ack(\i_ack[0][0] ), .i_v(\i[0][0][36] ), 
        .i_x({\i[0][0][35] , \i[0][0][34] }), .i_y({\i[0][0][33] , 
        \i[0][0][32] }), .i_data({\i[0][0][31] , \i[0][0][30] , \i[0][0][29] , 
        \i[0][0][28] , \i[0][0][27] , \i[0][0][26] , \i[0][0][25] , 
        \i[0][0][24] , \i[0][0][23] , \i[0][0][22] , \i[0][0][21] , 
        \i[0][0][20] , \i[0][0][19] , \i[0][0][18] , \i[0][0][17] , 
        \i[0][0][16] , \i[0][0][15] , \i[0][0][14] , \i[0][0][13] , 
        \i[0][0][12] , \i[0][0][11] , \i[0][0][10] , \i[0][0][9] , 
        \i[0][0][8] , \i[0][0][7] , \i[0][0][6] , \i[0][0][5] , \i[0][0][4] , 
        \i[0][0][3] , \i[0][0][2] , \i[0][0][1] , \i[0][0][0] }), .o_v(out_v), 
        .o_x({\s[0][0][35] , \s[0][0][34] }), .o_y({\s[0][0][33] , 
        \s[0][0][32] }), .o_data(out) );
  torus_switch_X_W2_Y_W2_D_W32_X1_Y0 \ys[0].xs[1].i_torus_switch  ( .clk(clk), 
        .rst(rst), .n_in_v(\n[1][0][36] ), .n_in_x({\n[1][0][35] , 
        \n[1][0][34] }), .n_in_y({\n[1][0][33] , \n[1][0][32] }), .n_in_data({
        \n[1][0][31] , \n[1][0][30] , \n[1][0][29] , \n[1][0][28] , 
        \n[1][0][27] , \n[1][0][26] , \n[1][0][25] , \n[1][0][24] , 
        \n[1][0][23] , \n[1][0][22] , \n[1][0][21] , \n[1][0][20] , 
        \n[1][0][19] , \n[1][0][18] , \n[1][0][17] , \n[1][0][16] , 
        \n[1][0][15] , \n[1][0][14] , \n[1][0][13] , \n[1][0][12] , 
        \n[1][0][11] , \n[1][0][10] , \n[1][0][9] , \n[1][0][8] , \n[1][0][7] , 
        \n[1][0][6] , \n[1][0][5] , \n[1][0][4] , \n[1][0][3] , \n[1][0][2] , 
        \n[1][0][1] , \n[1][0][0] }), .w_in_v(\w[1][0][36] ), .w_in_x({
        \w[1][0][35] , \w[1][0][34] }), .w_in_y({\w[1][0][33] , \w[1][0][32] }), .w_in_data({\w[1][0][31] , \w[1][0][30] , \w[1][0][29] , \w[1][0][28] , 
        \w[1][0][27] , \w[1][0][26] , \w[1][0][25] , \w[1][0][24] , 
        \w[1][0][23] , \w[1][0][22] , \w[1][0][21] , \w[1][0][20] , 
        \w[1][0][19] , \w[1][0][18] , \w[1][0][17] , \w[1][0][16] , 
        \w[1][0][15] , \w[1][0][14] , \w[1][0][13] , \w[1][0][12] , 
        \w[1][0][11] , \w[1][0][10] , \w[1][0][9] , \w[1][0][8] , \w[1][0][7] , 
        \w[1][0][6] , \w[1][0][5] , \w[1][0][4] , \w[1][0][3] , \w[1][0][2] , 
        \w[1][0][1] , \w[1][0][0] }), .i_v(\i[1][0][36] ), .i_x({\i[1][0][35] , 
        \i[1][0][34] }), .i_y({\i[1][0][33] , \i[1][0][32] }), .i_data({
        \i[1][0][31] , \i[1][0][30] , \i[1][0][29] , \i[1][0][28] , 
        \i[1][0][27] , \i[1][0][26] , \i[1][0][25] , \i[1][0][24] , 
        \i[1][0][23] , \i[1][0][22] , \i[1][0][21] , \i[1][0][20] , 
        \i[1][0][19] , \i[1][0][18] , \i[1][0][17] , \i[1][0][16] , 
        \i[1][0][15] , \i[1][0][14] , \i[1][0][13] , \i[1][0][12] , 
        \i[1][0][11] , \i[1][0][10] , \i[1][0][9] , \i[1][0][8] , \i[1][0][7] , 
        \i[1][0][6] , \i[1][0][5] , \i[1][0][4] , \i[1][0][3] , \i[1][0][2] , 
        \i[1][0][1] , \i[1][0][0] }), .i_ack(\i_ack[1][0] ), .o_v(\o_v[1][0] ), 
        .s_out_v(\s[1][0][36] ), .s_out_x({\s[1][0][35] , \s[1][0][34] }), 
        .s_out_y({\s[1][0][33] , \s[1][0][32] }), .s_out_data({\s[1][0][31] , 
        \s[1][0][30] , \s[1][0][29] , \s[1][0][28] , \s[1][0][27] , 
        \s[1][0][26] , \s[1][0][25] , \s[1][0][24] , \s[1][0][23] , 
        \s[1][0][22] , \s[1][0][21] , \s[1][0][20] , \s[1][0][19] , 
        \s[1][0][18] , \s[1][0][17] , \s[1][0][16] , \s[1][0][15] , 
        \s[1][0][14] , \s[1][0][13] , \s[1][0][12] , \s[1][0][11] , 
        \s[1][0][10] , \s[1][0][9] , \s[1][0][8] , \s[1][0][7] , \s[1][0][6] , 
        \s[1][0][5] , \s[1][0][4] , \s[1][0][3] , \s[1][0][2] , \s[1][0][1] , 
        \s[1][0][0] }), .e_out_v(\e[1][0][36] ), .e_out_x({\e[1][0][35] , 
        \e[1][0][34] }), .e_out_y({\e[1][0][33] , \e[1][0][32] }), 
        .e_out_data({\e[1][0][31] , \e[1][0][30] , \e[1][0][29] , 
        \e[1][0][28] , \e[1][0][27] , \e[1][0][26] , \e[1][0][25] , 
        \e[1][0][24] , \e[1][0][23] , \e[1][0][22] , \e[1][0][21] , 
        \e[1][0][20] , \e[1][0][19] , \e[1][0][18] , \e[1][0][17] , 
        \e[1][0][16] , \e[1][0][15] , \e[1][0][14] , \e[1][0][13] , 
        \e[1][0][12] , \e[1][0][11] , \e[1][0][10] , \e[1][0][9] , 
        \e[1][0][8] , \e[1][0][7] , \e[1][0][6] , \e[1][0][5] , \e[1][0][4] , 
        \e[1][0][3] , \e[1][0][2] , \e[1][0][1] , \e[1][0][0] }) );
  client_SIGMA3_RATE20_VC_W3_X_W2_Y_W2_X1_Y0_D_W32_N_PACKETS128 \ys[0].xs[1].i_client  ( 
        .clk(clk), .rst(rst), .i_ack(\i_ack[1][0] ), .i_v(\i[1][0][36] ), 
        .i_x({\i[1][0][35] , \i[1][0][34] }), .i_y({\i[1][0][33] , 
        \i[1][0][32] }), .i_data({\i[1][0][31] , \i[1][0][30] , \i[1][0][29] , 
        \i[1][0][28] , \i[1][0][27] , \i[1][0][26] , \i[1][0][25] , 
        \i[1][0][24] , \i[1][0][23] , \i[1][0][22] , \i[1][0][21] , 
        \i[1][0][20] , \i[1][0][19] , \i[1][0][18] , \i[1][0][17] , 
        \i[1][0][16] , \i[1][0][15] , \i[1][0][14] , \i[1][0][13] , 
        \i[1][0][12] , \i[1][0][11] , \i[1][0][10] , \i[1][0][9] , 
        \i[1][0][8] , \i[1][0][7] , \i[1][0][6] , \i[1][0][5] , \i[1][0][4] , 
        \i[1][0][3] , \i[1][0][2] , \i[1][0][1] , \i[1][0][0] }), .o_v(
        \o_v[1][0] ), .o_x({\s[1][0][35] , \s[1][0][34] }), .o_y({
        \s[1][0][33] , \s[1][0][32] }), .o_data({\s[1][0][31] , \s[1][0][30] , 
        \s[1][0][29] , \s[1][0][28] , \s[1][0][27] , \s[1][0][26] , 
        \s[1][0][25] , \s[1][0][24] , \s[1][0][23] , \s[1][0][22] , 
        \s[1][0][21] , \s[1][0][20] , \s[1][0][19] , \s[1][0][18] , 
        \s[1][0][17] , \s[1][0][16] , \s[1][0][15] , \s[1][0][14] , 
        \s[1][0][13] , \s[1][0][12] , \s[1][0][11] , \s[1][0][10] , 
        \s[1][0][9] , \s[1][0][8] , \s[1][0][7] , \s[1][0][6] , \s[1][0][5] , 
        \s[1][0][4] , \s[1][0][3] , \s[1][0][2] , \s[1][0][1] , \s[1][0][0] })
         );
  torus_switch_X_W2_Y_W2_D_W32_X2_Y0 \ys[0].xs[2].i_torus_switch  ( .clk(clk), 
        .rst(rst), .n_in_v(\n[2][0][36] ), .n_in_x({\n[2][0][35] , 
        \n[2][0][34] }), .n_in_y({\n[2][0][33] , \n[2][0][32] }), .n_in_data({
        \n[2][0][31] , \n[2][0][30] , \n[2][0][29] , \n[2][0][28] , 
        \n[2][0][27] , \n[2][0][26] , \n[2][0][25] , \n[2][0][24] , 
        \n[2][0][23] , \n[2][0][22] , \n[2][0][21] , \n[2][0][20] , 
        \n[2][0][19] , \n[2][0][18] , \n[2][0][17] , \n[2][0][16] , 
        \n[2][0][15] , \n[2][0][14] , \n[2][0][13] , \n[2][0][12] , 
        \n[2][0][11] , \n[2][0][10] , \n[2][0][9] , \n[2][0][8] , \n[2][0][7] , 
        \n[2][0][6] , \n[2][0][5] , \n[2][0][4] , \n[2][0][3] , \n[2][0][2] , 
        \n[2][0][1] , \n[2][0][0] }), .w_in_v(\w[2][0][36] ), .w_in_x({
        \w[2][0][35] , \w[2][0][34] }), .w_in_y({\w[2][0][33] , \w[2][0][32] }), .w_in_data({\w[2][0][31] , \w[2][0][30] , \w[2][0][29] , \w[2][0][28] , 
        \w[2][0][27] , \w[2][0][26] , \w[2][0][25] , \w[2][0][24] , 
        \w[2][0][23] , \w[2][0][22] , \w[2][0][21] , \w[2][0][20] , 
        \w[2][0][19] , \w[2][0][18] , \w[2][0][17] , \w[2][0][16] , 
        \w[2][0][15] , \w[2][0][14] , \w[2][0][13] , \w[2][0][12] , 
        \w[2][0][11] , \w[2][0][10] , \w[2][0][9] , \w[2][0][8] , \w[2][0][7] , 
        \w[2][0][6] , \w[2][0][5] , \w[2][0][4] , \w[2][0][3] , \w[2][0][2] , 
        \w[2][0][1] , \w[2][0][0] }), .i_v(\i[2][0][36] ), .i_x({\i[2][0][35] , 
        \i[2][0][34] }), .i_y({\i[2][0][33] , \i[2][0][32] }), .i_data({
        \i[2][0][31] , \i[2][0][30] , \i[2][0][29] , \i[2][0][28] , 
        \i[2][0][27] , \i[2][0][26] , \i[2][0][25] , \i[2][0][24] , 
        \i[2][0][23] , \i[2][0][22] , \i[2][0][21] , \i[2][0][20] , 
        \i[2][0][19] , \i[2][0][18] , \i[2][0][17] , \i[2][0][16] , 
        \i[2][0][15] , \i[2][0][14] , \i[2][0][13] , \i[2][0][12] , 
        \i[2][0][11] , \i[2][0][10] , \i[2][0][9] , \i[2][0][8] , \i[2][0][7] , 
        \i[2][0][6] , \i[2][0][5] , \i[2][0][4] , \i[2][0][3] , \i[2][0][2] , 
        \i[2][0][1] , \i[2][0][0] }), .i_ack(\i_ack[2][0] ), .o_v(\o_v[2][0] ), 
        .s_out_v(\s[2][0][36] ), .s_out_x({\s[2][0][35] , \s[2][0][34] }), 
        .s_out_y({\s[2][0][33] , \s[2][0][32] }), .s_out_data({\s[2][0][31] , 
        \s[2][0][30] , \s[2][0][29] , \s[2][0][28] , \s[2][0][27] , 
        \s[2][0][26] , \s[2][0][25] , \s[2][0][24] , \s[2][0][23] , 
        \s[2][0][22] , \s[2][0][21] , \s[2][0][20] , \s[2][0][19] , 
        \s[2][0][18] , \s[2][0][17] , \s[2][0][16] , \s[2][0][15] , 
        \s[2][0][14] , \s[2][0][13] , \s[2][0][12] , \s[2][0][11] , 
        \s[2][0][10] , \s[2][0][9] , \s[2][0][8] , \s[2][0][7] , \s[2][0][6] , 
        \s[2][0][5] , \s[2][0][4] , \s[2][0][3] , \s[2][0][2] , \s[2][0][1] , 
        \s[2][0][0] }), .e_out_v(\e[2][0][36] ), .e_out_x({\e[2][0][35] , 
        \e[2][0][34] }), .e_out_y({\e[2][0][33] , \e[2][0][32] }), 
        .e_out_data({\e[2][0][31] , \e[2][0][30] , \e[2][0][29] , 
        \e[2][0][28] , \e[2][0][27] , \e[2][0][26] , \e[2][0][25] , 
        \e[2][0][24] , \e[2][0][23] , \e[2][0][22] , \e[2][0][21] , 
        \e[2][0][20] , \e[2][0][19] , \e[2][0][18] , \e[2][0][17] , 
        \e[2][0][16] , \e[2][0][15] , \e[2][0][14] , \e[2][0][13] , 
        \e[2][0][12] , \e[2][0][11] , \e[2][0][10] , \e[2][0][9] , 
        \e[2][0][8] , \e[2][0][7] , \e[2][0][6] , \e[2][0][5] , \e[2][0][4] , 
        \e[2][0][3] , \e[2][0][2] , \e[2][0][1] , \e[2][0][0] }) );
  client_SIGMA3_RATE20_VC_W3_X_W2_Y_W2_X2_Y0_D_W32_N_PACKETS128 \ys[0].xs[2].i_client  ( 
        .clk(clk), .rst(rst), .i_ack(\i_ack[2][0] ), .i_v(\i[2][0][36] ), 
        .i_x({\i[2][0][35] , \i[2][0][34] }), .i_y({\i[2][0][33] , 
        \i[2][0][32] }), .i_data({\i[2][0][31] , \i[2][0][30] , \i[2][0][29] , 
        \i[2][0][28] , \i[2][0][27] , \i[2][0][26] , \i[2][0][25] , 
        \i[2][0][24] , \i[2][0][23] , \i[2][0][22] , \i[2][0][21] , 
        \i[2][0][20] , \i[2][0][19] , \i[2][0][18] , \i[2][0][17] , 
        \i[2][0][16] , \i[2][0][15] , \i[2][0][14] , \i[2][0][13] , 
        \i[2][0][12] , \i[2][0][11] , \i[2][0][10] , \i[2][0][9] , 
        \i[2][0][8] , \i[2][0][7] , \i[2][0][6] , \i[2][0][5] , \i[2][0][4] , 
        \i[2][0][3] , \i[2][0][2] , \i[2][0][1] , \i[2][0][0] }), .o_v(
        \o_v[2][0] ), .o_x({\s[2][0][35] , \s[2][0][34] }), .o_y({
        \s[2][0][33] , \s[2][0][32] }), .o_data({\s[2][0][31] , \s[2][0][30] , 
        \s[2][0][29] , \s[2][0][28] , \s[2][0][27] , \s[2][0][26] , 
        \s[2][0][25] , \s[2][0][24] , \s[2][0][23] , \s[2][0][22] , 
        \s[2][0][21] , \s[2][0][20] , \s[2][0][19] , \s[2][0][18] , 
        \s[2][0][17] , \s[2][0][16] , \s[2][0][15] , \s[2][0][14] , 
        \s[2][0][13] , \s[2][0][12] , \s[2][0][11] , \s[2][0][10] , 
        \s[2][0][9] , \s[2][0][8] , \s[2][0][7] , \s[2][0][6] , \s[2][0][5] , 
        \s[2][0][4] , \s[2][0][3] , \s[2][0][2] , \s[2][0][1] , \s[2][0][0] })
         );
  torus_switch_X_W2_Y_W2_D_W32_X3_Y0 \ys[0].xs[3].i_torus_switch  ( .clk(clk), 
        .rst(rst), .n_in_v(\n[3][0][36] ), .n_in_x({\n[3][0][35] , 
        \n[3][0][34] }), .n_in_y({\n[3][0][33] , \n[3][0][32] }), .n_in_data({
        \n[3][0][31] , \n[3][0][30] , \n[3][0][29] , \n[3][0][28] , 
        \n[3][0][27] , \n[3][0][26] , \n[3][0][25] , \n[3][0][24] , 
        \n[3][0][23] , \n[3][0][22] , \n[3][0][21] , \n[3][0][20] , 
        \n[3][0][19] , \n[3][0][18] , \n[3][0][17] , \n[3][0][16] , 
        \n[3][0][15] , \n[3][0][14] , \n[3][0][13] , \n[3][0][12] , 
        \n[3][0][11] , \n[3][0][10] , \n[3][0][9] , \n[3][0][8] , \n[3][0][7] , 
        \n[3][0][6] , \n[3][0][5] , \n[3][0][4] , \n[3][0][3] , \n[3][0][2] , 
        \n[3][0][1] , \n[3][0][0] }), .w_in_v(\w[3][0][36] ), .w_in_x({
        \w[3][0][35] , \w[3][0][34] }), .w_in_y({\w[3][0][33] , \w[3][0][32] }), .w_in_data({\w[3][0][31] , \w[3][0][30] , \w[3][0][29] , \w[3][0][28] , 
        \w[3][0][27] , \w[3][0][26] , \w[3][0][25] , \w[3][0][24] , 
        \w[3][0][23] , \w[3][0][22] , \w[3][0][21] , \w[3][0][20] , 
        \w[3][0][19] , \w[3][0][18] , \w[3][0][17] , \w[3][0][16] , 
        \w[3][0][15] , \w[3][0][14] , \w[3][0][13] , \w[3][0][12] , 
        \w[3][0][11] , \w[3][0][10] , \w[3][0][9] , \w[3][0][8] , \w[3][0][7] , 
        \w[3][0][6] , \w[3][0][5] , \w[3][0][4] , \w[3][0][3] , \w[3][0][2] , 
        \w[3][0][1] , \w[3][0][0] }), .i_v(\i[3][0][36] ), .i_x({\i[3][0][35] , 
        \i[3][0][34] }), .i_y({\i[3][0][33] , \i[3][0][32] }), .i_data({
        \i[3][0][31] , \i[3][0][30] , \i[3][0][29] , \i[3][0][28] , 
        \i[3][0][27] , \i[3][0][26] , \i[3][0][25] , \i[3][0][24] , 
        \i[3][0][23] , \i[3][0][22] , \i[3][0][21] , \i[3][0][20] , 
        \i[3][0][19] , \i[3][0][18] , \i[3][0][17] , \i[3][0][16] , 
        \i[3][0][15] , \i[3][0][14] , \i[3][0][13] , \i[3][0][12] , 
        \i[3][0][11] , \i[3][0][10] , \i[3][0][9] , \i[3][0][8] , \i[3][0][7] , 
        \i[3][0][6] , \i[3][0][5] , \i[3][0][4] , \i[3][0][3] , \i[3][0][2] , 
        \i[3][0][1] , \i[3][0][0] }), .i_ack(\i_ack[3][0] ), .o_v(\o_v[3][0] ), 
        .s_out_v(\s[3][0][36] ), .s_out_x({\s[3][0][35] , \s[3][0][34] }), 
        .s_out_y({\s[3][0][33] , \s[3][0][32] }), .s_out_data({\s[3][0][31] , 
        \s[3][0][30] , \s[3][0][29] , \s[3][0][28] , \s[3][0][27] , 
        \s[3][0][26] , \s[3][0][25] , \s[3][0][24] , \s[3][0][23] , 
        \s[3][0][22] , \s[3][0][21] , \s[3][0][20] , \s[3][0][19] , 
        \s[3][0][18] , \s[3][0][17] , \s[3][0][16] , \s[3][0][15] , 
        \s[3][0][14] , \s[3][0][13] , \s[3][0][12] , \s[3][0][11] , 
        \s[3][0][10] , \s[3][0][9] , \s[3][0][8] , \s[3][0][7] , \s[3][0][6] , 
        \s[3][0][5] , \s[3][0][4] , \s[3][0][3] , \s[3][0][2] , \s[3][0][1] , 
        \s[3][0][0] }), .e_out_v(\e[3][0][36] ), .e_out_x({\e[3][0][35] , 
        \e[3][0][34] }), .e_out_y({\e[3][0][33] , \e[3][0][32] }), 
        .e_out_data({\e[3][0][31] , \e[3][0][30] , \e[3][0][29] , 
        \e[3][0][28] , \e[3][0][27] , \e[3][0][26] , \e[3][0][25] , 
        \e[3][0][24] , \e[3][0][23] , \e[3][0][22] , \e[3][0][21] , 
        \e[3][0][20] , \e[3][0][19] , \e[3][0][18] , \e[3][0][17] , 
        \e[3][0][16] , \e[3][0][15] , \e[3][0][14] , \e[3][0][13] , 
        \e[3][0][12] , \e[3][0][11] , \e[3][0][10] , \e[3][0][9] , 
        \e[3][0][8] , \e[3][0][7] , \e[3][0][6] , \e[3][0][5] , \e[3][0][4] , 
        \e[3][0][3] , \e[3][0][2] , \e[3][0][1] , \e[3][0][0] }) );
  client_SIGMA3_RATE20_VC_W3_X_W2_Y_W2_X3_Y0_D_W32_N_PACKETS128 \ys[0].xs[3].i_client  ( 
        .clk(clk), .rst(rst), .i_ack(\i_ack[3][0] ), .i_v(\i[3][0][36] ), 
        .i_x({\i[3][0][35] , \i[3][0][34] }), .i_y({\i[3][0][33] , 
        \i[3][0][32] }), .i_data({\i[3][0][31] , \i[3][0][30] , \i[3][0][29] , 
        \i[3][0][28] , \i[3][0][27] , \i[3][0][26] , \i[3][0][25] , 
        \i[3][0][24] , \i[3][0][23] , \i[3][0][22] , \i[3][0][21] , 
        \i[3][0][20] , \i[3][0][19] , \i[3][0][18] , \i[3][0][17] , 
        \i[3][0][16] , \i[3][0][15] , \i[3][0][14] , \i[3][0][13] , 
        \i[3][0][12] , \i[3][0][11] , \i[3][0][10] , \i[3][0][9] , 
        \i[3][0][8] , \i[3][0][7] , \i[3][0][6] , \i[3][0][5] , \i[3][0][4] , 
        \i[3][0][3] , \i[3][0][2] , \i[3][0][1] , \i[3][0][0] }), .o_v(
        \o_v[3][0] ), .o_x({\s[3][0][35] , \s[3][0][34] }), .o_y({
        \s[3][0][33] , \s[3][0][32] }), .o_data({\s[3][0][31] , \s[3][0][30] , 
        \s[3][0][29] , \s[3][0][28] , \s[3][0][27] , \s[3][0][26] , 
        \s[3][0][25] , \s[3][0][24] , \s[3][0][23] , \s[3][0][22] , 
        \s[3][0][21] , \s[3][0][20] , \s[3][0][19] , \s[3][0][18] , 
        \s[3][0][17] , \s[3][0][16] , \s[3][0][15] , \s[3][0][14] , 
        \s[3][0][13] , \s[3][0][12] , \s[3][0][11] , \s[3][0][10] , 
        \s[3][0][9] , \s[3][0][8] , \s[3][0][7] , \s[3][0][6] , \s[3][0][5] , 
        \s[3][0][4] , \s[3][0][3] , \s[3][0][2] , \s[3][0][1] , \s[3][0][0] })
         );
  torus_switch_X_W2_Y_W2_D_W32_X0_Y1 \ys[1].xs[0].i_torus_switch  ( .clk(clk), 
        .rst(rst), .n_in_v(\n[0][1][36] ), .n_in_x({\n[0][1][35] , 
        \n[0][1][34] }), .n_in_y({\n[0][1][33] , \n[0][1][32] }), .n_in_data({
        \n[0][1][31] , \n[0][1][30] , \n[0][1][29] , \n[0][1][28] , 
        \n[0][1][27] , \n[0][1][26] , \n[0][1][25] , \n[0][1][24] , 
        \n[0][1][23] , \n[0][1][22] , \n[0][1][21] , \n[0][1][20] , 
        \n[0][1][19] , \n[0][1][18] , \n[0][1][17] , \n[0][1][16] , 
        \n[0][1][15] , \n[0][1][14] , \n[0][1][13] , \n[0][1][12] , 
        \n[0][1][11] , \n[0][1][10] , \n[0][1][9] , \n[0][1][8] , \n[0][1][7] , 
        \n[0][1][6] , \n[0][1][5] , \n[0][1][4] , \n[0][1][3] , \n[0][1][2] , 
        \n[0][1][1] , \n[0][1][0] }), .w_in_v(\w[0][1][36] ), .w_in_x({
        \w[0][1][35] , \w[0][1][34] }), .w_in_y({\w[0][1][33] , \w[0][1][32] }), .w_in_data({\w[0][1][31] , \w[0][1][30] , \w[0][1][29] , \w[0][1][28] , 
        \w[0][1][27] , \w[0][1][26] , \w[0][1][25] , \w[0][1][24] , 
        \w[0][1][23] , \w[0][1][22] , \w[0][1][21] , \w[0][1][20] , 
        \w[0][1][19] , \w[0][1][18] , \w[0][1][17] , \w[0][1][16] , 
        \w[0][1][15] , \w[0][1][14] , \w[0][1][13] , \w[0][1][12] , 
        \w[0][1][11] , \w[0][1][10] , \w[0][1][9] , \w[0][1][8] , \w[0][1][7] , 
        \w[0][1][6] , \w[0][1][5] , \w[0][1][4] , \w[0][1][3] , \w[0][1][2] , 
        \w[0][1][1] , \w[0][1][0] }), .i_v(\i[0][1][36] ), .i_x({\i[0][1][35] , 
        \i[0][1][34] }), .i_y({\i[0][1][33] , \i[0][1][32] }), .i_data({
        \i[0][1][31] , \i[0][1][30] , \i[0][1][29] , \i[0][1][28] , 
        \i[0][1][27] , \i[0][1][26] , \i[0][1][25] , \i[0][1][24] , 
        \i[0][1][23] , \i[0][1][22] , \i[0][1][21] , \i[0][1][20] , 
        \i[0][1][19] , \i[0][1][18] , \i[0][1][17] , \i[0][1][16] , 
        \i[0][1][15] , \i[0][1][14] , \i[0][1][13] , \i[0][1][12] , 
        \i[0][1][11] , \i[0][1][10] , \i[0][1][9] , \i[0][1][8] , \i[0][1][7] , 
        \i[0][1][6] , \i[0][1][5] , \i[0][1][4] , \i[0][1][3] , \i[0][1][2] , 
        \i[0][1][1] , \i[0][1][0] }), .i_ack(\i_ack[0][1] ), .o_v(\o_v[0][1] ), 
        .s_out_v(\s[0][1][36] ), .s_out_x({\s[0][1][35] , \s[0][1][34] }), 
        .s_out_y({\s[0][1][33] , \s[0][1][32] }), .s_out_data({\s[0][1][31] , 
        \s[0][1][30] , \s[0][1][29] , \s[0][1][28] , \s[0][1][27] , 
        \s[0][1][26] , \s[0][1][25] , \s[0][1][24] , \s[0][1][23] , 
        \s[0][1][22] , \s[0][1][21] , \s[0][1][20] , \s[0][1][19] , 
        \s[0][1][18] , \s[0][1][17] , \s[0][1][16] , \s[0][1][15] , 
        \s[0][1][14] , \s[0][1][13] , \s[0][1][12] , \s[0][1][11] , 
        \s[0][1][10] , \s[0][1][9] , \s[0][1][8] , \s[0][1][7] , \s[0][1][6] , 
        \s[0][1][5] , \s[0][1][4] , \s[0][1][3] , \s[0][1][2] , \s[0][1][1] , 
        \s[0][1][0] }), .e_out_v(\e[0][1][36] ), .e_out_x({\e[0][1][35] , 
        \e[0][1][34] }), .e_out_y({\e[0][1][33] , \e[0][1][32] }), 
        .e_out_data({\e[0][1][31] , \e[0][1][30] , \e[0][1][29] , 
        \e[0][1][28] , \e[0][1][27] , \e[0][1][26] , \e[0][1][25] , 
        \e[0][1][24] , \e[0][1][23] , \e[0][1][22] , \e[0][1][21] , 
        \e[0][1][20] , \e[0][1][19] , \e[0][1][18] , \e[0][1][17] , 
        \e[0][1][16] , \e[0][1][15] , \e[0][1][14] , \e[0][1][13] , 
        \e[0][1][12] , \e[0][1][11] , \e[0][1][10] , \e[0][1][9] , 
        \e[0][1][8] , \e[0][1][7] , \e[0][1][6] , \e[0][1][5] , \e[0][1][4] , 
        \e[0][1][3] , \e[0][1][2] , \e[0][1][1] , \e[0][1][0] }) );
  client_SIGMA3_RATE20_VC_W3_X_W2_Y_W2_X0_Y1_D_W32_N_PACKETS128 \ys[1].xs[0].i_client  ( 
        .clk(clk), .rst(rst), .i_ack(\i_ack[0][1] ), .i_v(\i[0][1][36] ), 
        .i_x({\i[0][1][35] , \i[0][1][34] }), .i_y({\i[0][1][33] , 
        \i[0][1][32] }), .i_data({\i[0][1][31] , \i[0][1][30] , \i[0][1][29] , 
        \i[0][1][28] , \i[0][1][27] , \i[0][1][26] , \i[0][1][25] , 
        \i[0][1][24] , \i[0][1][23] , \i[0][1][22] , \i[0][1][21] , 
        \i[0][1][20] , \i[0][1][19] , \i[0][1][18] , \i[0][1][17] , 
        \i[0][1][16] , \i[0][1][15] , \i[0][1][14] , \i[0][1][13] , 
        \i[0][1][12] , \i[0][1][11] , \i[0][1][10] , \i[0][1][9] , 
        \i[0][1][8] , \i[0][1][7] , \i[0][1][6] , \i[0][1][5] , \i[0][1][4] , 
        \i[0][1][3] , \i[0][1][2] , \i[0][1][1] , \i[0][1][0] }), .o_v(
        \o_v[0][1] ), .o_x({\s[0][1][35] , \s[0][1][34] }), .o_y({
        \s[0][1][33] , \s[0][1][32] }), .o_data({\s[0][1][31] , \s[0][1][30] , 
        \s[0][1][29] , \s[0][1][28] , \s[0][1][27] , \s[0][1][26] , 
        \s[0][1][25] , \s[0][1][24] , \s[0][1][23] , \s[0][1][22] , 
        \s[0][1][21] , \s[0][1][20] , \s[0][1][19] , \s[0][1][18] , 
        \s[0][1][17] , \s[0][1][16] , \s[0][1][15] , \s[0][1][14] , 
        \s[0][1][13] , \s[0][1][12] , \s[0][1][11] , \s[0][1][10] , 
        \s[0][1][9] , \s[0][1][8] , \s[0][1][7] , \s[0][1][6] , \s[0][1][5] , 
        \s[0][1][4] , \s[0][1][3] , \s[0][1][2] , \s[0][1][1] , \s[0][1][0] })
         );
  torus_switch_X_W2_Y_W2_D_W32_X1_Y1 \ys[1].xs[1].i_torus_switch  ( .clk(clk), 
        .rst(rst), .n_in_v(\n[1][1][36] ), .n_in_x({\n[1][1][35] , 
        \n[1][1][34] }), .n_in_y({\n[1][1][33] , \n[1][1][32] }), .n_in_data({
        \n[1][1][31] , \n[1][1][30] , \n[1][1][29] , \n[1][1][28] , 
        \n[1][1][27] , \n[1][1][26] , \n[1][1][25] , \n[1][1][24] , 
        \n[1][1][23] , \n[1][1][22] , \n[1][1][21] , \n[1][1][20] , 
        \n[1][1][19] , \n[1][1][18] , \n[1][1][17] , \n[1][1][16] , 
        \n[1][1][15] , \n[1][1][14] , \n[1][1][13] , \n[1][1][12] , 
        \n[1][1][11] , \n[1][1][10] , \n[1][1][9] , \n[1][1][8] , \n[1][1][7] , 
        \n[1][1][6] , \n[1][1][5] , \n[1][1][4] , \n[1][1][3] , \n[1][1][2] , 
        \n[1][1][1] , \n[1][1][0] }), .w_in_v(\w[1][1][36] ), .w_in_x({
        \w[1][1][35] , \w[1][1][34] }), .w_in_y({\w[1][1][33] , \w[1][1][32] }), .w_in_data({\w[1][1][31] , \w[1][1][30] , \w[1][1][29] , \w[1][1][28] , 
        \w[1][1][27] , \w[1][1][26] , \w[1][1][25] , \w[1][1][24] , 
        \w[1][1][23] , \w[1][1][22] , \w[1][1][21] , \w[1][1][20] , 
        \w[1][1][19] , \w[1][1][18] , \w[1][1][17] , \w[1][1][16] , 
        \w[1][1][15] , \w[1][1][14] , \w[1][1][13] , \w[1][1][12] , 
        \w[1][1][11] , \w[1][1][10] , \w[1][1][9] , \w[1][1][8] , \w[1][1][7] , 
        \w[1][1][6] , \w[1][1][5] , \w[1][1][4] , \w[1][1][3] , \w[1][1][2] , 
        \w[1][1][1] , \w[1][1][0] }), .i_v(\i[1][1][36] ), .i_x({\i[1][1][35] , 
        \i[1][1][34] }), .i_y({\i[1][1][33] , \i[1][1][32] }), .i_data({
        \i[1][1][31] , \i[1][1][30] , \i[1][1][29] , \i[1][1][28] , 
        \i[1][1][27] , \i[1][1][26] , \i[1][1][25] , \i[1][1][24] , 
        \i[1][1][23] , \i[1][1][22] , \i[1][1][21] , \i[1][1][20] , 
        \i[1][1][19] , \i[1][1][18] , \i[1][1][17] , \i[1][1][16] , 
        \i[1][1][15] , \i[1][1][14] , \i[1][1][13] , \i[1][1][12] , 
        \i[1][1][11] , \i[1][1][10] , \i[1][1][9] , \i[1][1][8] , \i[1][1][7] , 
        \i[1][1][6] , \i[1][1][5] , \i[1][1][4] , \i[1][1][3] , \i[1][1][2] , 
        \i[1][1][1] , \i[1][1][0] }), .i_ack(\i_ack[1][1] ), .o_v(\o_v[1][1] ), 
        .s_out_v(\s[1][1][36] ), .s_out_x({\s[1][1][35] , \s[1][1][34] }), 
        .s_out_y({\s[1][1][33] , \s[1][1][32] }), .s_out_data({\s[1][1][31] , 
        \s[1][1][30] , \s[1][1][29] , \s[1][1][28] , \s[1][1][27] , 
        \s[1][1][26] , \s[1][1][25] , \s[1][1][24] , \s[1][1][23] , 
        \s[1][1][22] , \s[1][1][21] , \s[1][1][20] , \s[1][1][19] , 
        \s[1][1][18] , \s[1][1][17] , \s[1][1][16] , \s[1][1][15] , 
        \s[1][1][14] , \s[1][1][13] , \s[1][1][12] , \s[1][1][11] , 
        \s[1][1][10] , \s[1][1][9] , \s[1][1][8] , \s[1][1][7] , \s[1][1][6] , 
        \s[1][1][5] , \s[1][1][4] , \s[1][1][3] , \s[1][1][2] , \s[1][1][1] , 
        \s[1][1][0] }), .e_out_v(\e[1][1][36] ), .e_out_x({\e[1][1][35] , 
        \e[1][1][34] }), .e_out_y({\e[1][1][33] , \e[1][1][32] }), 
        .e_out_data({\e[1][1][31] , \e[1][1][30] , \e[1][1][29] , 
        \e[1][1][28] , \e[1][1][27] , \e[1][1][26] , \e[1][1][25] , 
        \e[1][1][24] , \e[1][1][23] , \e[1][1][22] , \e[1][1][21] , 
        \e[1][1][20] , \e[1][1][19] , \e[1][1][18] , \e[1][1][17] , 
        \e[1][1][16] , \e[1][1][15] , \e[1][1][14] , \e[1][1][13] , 
        \e[1][1][12] , \e[1][1][11] , \e[1][1][10] , \e[1][1][9] , 
        \e[1][1][8] , \e[1][1][7] , \e[1][1][6] , \e[1][1][5] , \e[1][1][4] , 
        \e[1][1][3] , \e[1][1][2] , \e[1][1][1] , \e[1][1][0] }) );
  client_SIGMA3_RATE20_VC_W3_X_W2_Y_W2_X1_Y1_D_W32_N_PACKETS128 \ys[1].xs[1].i_client  ( 
        .clk(clk), .rst(rst), .i_ack(\i_ack[1][1] ), .i_v(\i[1][1][36] ), 
        .i_x({\i[1][1][35] , \i[1][1][34] }), .i_y({\i[1][1][33] , 
        \i[1][1][32] }), .i_data({\i[1][1][31] , \i[1][1][30] , \i[1][1][29] , 
        \i[1][1][28] , \i[1][1][27] , \i[1][1][26] , \i[1][1][25] , 
        \i[1][1][24] , \i[1][1][23] , \i[1][1][22] , \i[1][1][21] , 
        \i[1][1][20] , \i[1][1][19] , \i[1][1][18] , \i[1][1][17] , 
        \i[1][1][16] , \i[1][1][15] , \i[1][1][14] , \i[1][1][13] , 
        \i[1][1][12] , \i[1][1][11] , \i[1][1][10] , \i[1][1][9] , 
        \i[1][1][8] , \i[1][1][7] , \i[1][1][6] , \i[1][1][5] , \i[1][1][4] , 
        \i[1][1][3] , \i[1][1][2] , \i[1][1][1] , \i[1][1][0] }), .o_v(
        \o_v[1][1] ), .o_x({\s[1][1][35] , \s[1][1][34] }), .o_y({
        \s[1][1][33] , \s[1][1][32] }), .o_data({\s[1][1][31] , \s[1][1][30] , 
        \s[1][1][29] , \s[1][1][28] , \s[1][1][27] , \s[1][1][26] , 
        \s[1][1][25] , \s[1][1][24] , \s[1][1][23] , \s[1][1][22] , 
        \s[1][1][21] , \s[1][1][20] , \s[1][1][19] , \s[1][1][18] , 
        \s[1][1][17] , \s[1][1][16] , \s[1][1][15] , \s[1][1][14] , 
        \s[1][1][13] , \s[1][1][12] , \s[1][1][11] , \s[1][1][10] , 
        \s[1][1][9] , \s[1][1][8] , \s[1][1][7] , \s[1][1][6] , \s[1][1][5] , 
        \s[1][1][4] , \s[1][1][3] , \s[1][1][2] , \s[1][1][1] , \s[1][1][0] })
         );
  torus_switch_X_W2_Y_W2_D_W32_X2_Y1 \ys[1].xs[2].i_torus_switch  ( .clk(clk), 
        .rst(rst), .n_in_v(\n[2][1][36] ), .n_in_x({\n[2][1][35] , 
        \n[2][1][34] }), .n_in_y({\n[2][1][33] , \n[2][1][32] }), .n_in_data({
        \n[2][1][31] , \n[2][1][30] , \n[2][1][29] , \n[2][1][28] , 
        \n[2][1][27] , \n[2][1][26] , \n[2][1][25] , \n[2][1][24] , 
        \n[2][1][23] , \n[2][1][22] , \n[2][1][21] , \n[2][1][20] , 
        \n[2][1][19] , \n[2][1][18] , \n[2][1][17] , \n[2][1][16] , 
        \n[2][1][15] , \n[2][1][14] , \n[2][1][13] , \n[2][1][12] , 
        \n[2][1][11] , \n[2][1][10] , \n[2][1][9] , \n[2][1][8] , \n[2][1][7] , 
        \n[2][1][6] , \n[2][1][5] , \n[2][1][4] , \n[2][1][3] , \n[2][1][2] , 
        \n[2][1][1] , \n[2][1][0] }), .w_in_v(\w[2][1][36] ), .w_in_x({
        \w[2][1][35] , \w[2][1][34] }), .w_in_y({\w[2][1][33] , \w[2][1][32] }), .w_in_data({\w[2][1][31] , \w[2][1][30] , \w[2][1][29] , \w[2][1][28] , 
        \w[2][1][27] , \w[2][1][26] , \w[2][1][25] , \w[2][1][24] , 
        \w[2][1][23] , \w[2][1][22] , \w[2][1][21] , \w[2][1][20] , 
        \w[2][1][19] , \w[2][1][18] , \w[2][1][17] , \w[2][1][16] , 
        \w[2][1][15] , \w[2][1][14] , \w[2][1][13] , \w[2][1][12] , 
        \w[2][1][11] , \w[2][1][10] , \w[2][1][9] , \w[2][1][8] , \w[2][1][7] , 
        \w[2][1][6] , \w[2][1][5] , \w[2][1][4] , \w[2][1][3] , \w[2][1][2] , 
        \w[2][1][1] , \w[2][1][0] }), .i_v(\i[2][1][36] ), .i_x({\i[2][1][35] , 
        \i[2][1][34] }), .i_y({\i[2][1][33] , \i[2][1][32] }), .i_data({
        \i[2][1][31] , \i[2][1][30] , \i[2][1][29] , \i[2][1][28] , 
        \i[2][1][27] , \i[2][1][26] , \i[2][1][25] , \i[2][1][24] , 
        \i[2][1][23] , \i[2][1][22] , \i[2][1][21] , \i[2][1][20] , 
        \i[2][1][19] , \i[2][1][18] , \i[2][1][17] , \i[2][1][16] , 
        \i[2][1][15] , \i[2][1][14] , \i[2][1][13] , \i[2][1][12] , 
        \i[2][1][11] , \i[2][1][10] , \i[2][1][9] , \i[2][1][8] , \i[2][1][7] , 
        \i[2][1][6] , \i[2][1][5] , \i[2][1][4] , \i[2][1][3] , \i[2][1][2] , 
        \i[2][1][1] , \i[2][1][0] }), .i_ack(\i_ack[2][1] ), .o_v(\o_v[2][1] ), 
        .s_out_v(\s[2][1][36] ), .s_out_x({\s[2][1][35] , \s[2][1][34] }), 
        .s_out_y({\s[2][1][33] , \s[2][1][32] }), .s_out_data({\s[2][1][31] , 
        \s[2][1][30] , \s[2][1][29] , \s[2][1][28] , \s[2][1][27] , 
        \s[2][1][26] , \s[2][1][25] , \s[2][1][24] , \s[2][1][23] , 
        \s[2][1][22] , \s[2][1][21] , \s[2][1][20] , \s[2][1][19] , 
        \s[2][1][18] , \s[2][1][17] , \s[2][1][16] , \s[2][1][15] , 
        \s[2][1][14] , \s[2][1][13] , \s[2][1][12] , \s[2][1][11] , 
        \s[2][1][10] , \s[2][1][9] , \s[2][1][8] , \s[2][1][7] , \s[2][1][6] , 
        \s[2][1][5] , \s[2][1][4] , \s[2][1][3] , \s[2][1][2] , \s[2][1][1] , 
        \s[2][1][0] }), .e_out_v(\e[2][1][36] ), .e_out_x({\e[2][1][35] , 
        \e[2][1][34] }), .e_out_y({\e[2][1][33] , \e[2][1][32] }), 
        .e_out_data({\e[2][1][31] , \e[2][1][30] , \e[2][1][29] , 
        \e[2][1][28] , \e[2][1][27] , \e[2][1][26] , \e[2][1][25] , 
        \e[2][1][24] , \e[2][1][23] , \e[2][1][22] , \e[2][1][21] , 
        \e[2][1][20] , \e[2][1][19] , \e[2][1][18] , \e[2][1][17] , 
        \e[2][1][16] , \e[2][1][15] , \e[2][1][14] , \e[2][1][13] , 
        \e[2][1][12] , \e[2][1][11] , \e[2][1][10] , \e[2][1][9] , 
        \e[2][1][8] , \e[2][1][7] , \e[2][1][6] , \e[2][1][5] , \e[2][1][4] , 
        \e[2][1][3] , \e[2][1][2] , \e[2][1][1] , \e[2][1][0] }) );
  client_SIGMA3_RATE20_VC_W3_X_W2_Y_W2_X2_Y1_D_W32_N_PACKETS128 \ys[1].xs[2].i_client  ( 
        .clk(clk), .rst(rst), .i_ack(\i_ack[2][1] ), .i_v(\i[2][1][36] ), 
        .i_x({\i[2][1][35] , \i[2][1][34] }), .i_y({\i[2][1][33] , 
        \i[2][1][32] }), .i_data({\i[2][1][31] , \i[2][1][30] , \i[2][1][29] , 
        \i[2][1][28] , \i[2][1][27] , \i[2][1][26] , \i[2][1][25] , 
        \i[2][1][24] , \i[2][1][23] , \i[2][1][22] , \i[2][1][21] , 
        \i[2][1][20] , \i[2][1][19] , \i[2][1][18] , \i[2][1][17] , 
        \i[2][1][16] , \i[2][1][15] , \i[2][1][14] , \i[2][1][13] , 
        \i[2][1][12] , \i[2][1][11] , \i[2][1][10] , \i[2][1][9] , 
        \i[2][1][8] , \i[2][1][7] , \i[2][1][6] , \i[2][1][5] , \i[2][1][4] , 
        \i[2][1][3] , \i[2][1][2] , \i[2][1][1] , \i[2][1][0] }), .o_v(
        \o_v[2][1] ), .o_x({\s[2][1][35] , \s[2][1][34] }), .o_y({
        \s[2][1][33] , \s[2][1][32] }), .o_data({\s[2][1][31] , \s[2][1][30] , 
        \s[2][1][29] , \s[2][1][28] , \s[2][1][27] , \s[2][1][26] , 
        \s[2][1][25] , \s[2][1][24] , \s[2][1][23] , \s[2][1][22] , 
        \s[2][1][21] , \s[2][1][20] , \s[2][1][19] , \s[2][1][18] , 
        \s[2][1][17] , \s[2][1][16] , \s[2][1][15] , \s[2][1][14] , 
        \s[2][1][13] , \s[2][1][12] , \s[2][1][11] , \s[2][1][10] , 
        \s[2][1][9] , \s[2][1][8] , \s[2][1][7] , \s[2][1][6] , \s[2][1][5] , 
        \s[2][1][4] , \s[2][1][3] , \s[2][1][2] , \s[2][1][1] , \s[2][1][0] })
         );
  torus_switch_X_W2_Y_W2_D_W32_X3_Y1 \ys[1].xs[3].i_torus_switch  ( .clk(clk), 
        .rst(rst), .n_in_v(\n[3][1][36] ), .n_in_x({\n[3][1][35] , 
        \n[3][1][34] }), .n_in_y({\n[3][1][33] , \n[3][1][32] }), .n_in_data({
        \n[3][1][31] , \n[3][1][30] , \n[3][1][29] , \n[3][1][28] , 
        \n[3][1][27] , \n[3][1][26] , \n[3][1][25] , \n[3][1][24] , 
        \n[3][1][23] , \n[3][1][22] , \n[3][1][21] , \n[3][1][20] , 
        \n[3][1][19] , \n[3][1][18] , \n[3][1][17] , \n[3][1][16] , 
        \n[3][1][15] , \n[3][1][14] , \n[3][1][13] , \n[3][1][12] , 
        \n[3][1][11] , \n[3][1][10] , \n[3][1][9] , \n[3][1][8] , \n[3][1][7] , 
        \n[3][1][6] , \n[3][1][5] , \n[3][1][4] , \n[3][1][3] , \n[3][1][2] , 
        \n[3][1][1] , \n[3][1][0] }), .w_in_v(\w[3][1][36] ), .w_in_x({
        \w[3][1][35] , \w[3][1][34] }), .w_in_y({\w[3][1][33] , \w[3][1][32] }), .w_in_data({\w[3][1][31] , \w[3][1][30] , \w[3][1][29] , \w[3][1][28] , 
        \w[3][1][27] , \w[3][1][26] , \w[3][1][25] , \w[3][1][24] , 
        \w[3][1][23] , \w[3][1][22] , \w[3][1][21] , \w[3][1][20] , 
        \w[3][1][19] , \w[3][1][18] , \w[3][1][17] , \w[3][1][16] , 
        \w[3][1][15] , \w[3][1][14] , \w[3][1][13] , \w[3][1][12] , 
        \w[3][1][11] , \w[3][1][10] , \w[3][1][9] , \w[3][1][8] , \w[3][1][7] , 
        \w[3][1][6] , \w[3][1][5] , \w[3][1][4] , \w[3][1][3] , \w[3][1][2] , 
        \w[3][1][1] , \w[3][1][0] }), .i_v(\i[3][1][36] ), .i_x({\i[3][1][35] , 
        \i[3][1][34] }), .i_y({\i[3][1][33] , \i[3][1][32] }), .i_data({
        \i[3][1][31] , \i[3][1][30] , \i[3][1][29] , \i[3][1][28] , 
        \i[3][1][27] , \i[3][1][26] , \i[3][1][25] , \i[3][1][24] , 
        \i[3][1][23] , \i[3][1][22] , \i[3][1][21] , \i[3][1][20] , 
        \i[3][1][19] , \i[3][1][18] , \i[3][1][17] , \i[3][1][16] , 
        \i[3][1][15] , \i[3][1][14] , \i[3][1][13] , \i[3][1][12] , 
        \i[3][1][11] , \i[3][1][10] , \i[3][1][9] , \i[3][1][8] , \i[3][1][7] , 
        \i[3][1][6] , \i[3][1][5] , \i[3][1][4] , \i[3][1][3] , \i[3][1][2] , 
        \i[3][1][1] , \i[3][1][0] }), .i_ack(\i_ack[3][1] ), .o_v(\o_v[3][1] ), 
        .s_out_v(\s[3][1][36] ), .s_out_x({\s[3][1][35] , \s[3][1][34] }), 
        .s_out_y({\s[3][1][33] , \s[3][1][32] }), .s_out_data({\s[3][1][31] , 
        \s[3][1][30] , \s[3][1][29] , \s[3][1][28] , \s[3][1][27] , 
        \s[3][1][26] , \s[3][1][25] , \s[3][1][24] , \s[3][1][23] , 
        \s[3][1][22] , \s[3][1][21] , \s[3][1][20] , \s[3][1][19] , 
        \s[3][1][18] , \s[3][1][17] , \s[3][1][16] , \s[3][1][15] , 
        \s[3][1][14] , \s[3][1][13] , \s[3][1][12] , \s[3][1][11] , 
        \s[3][1][10] , \s[3][1][9] , \s[3][1][8] , \s[3][1][7] , \s[3][1][6] , 
        \s[3][1][5] , \s[3][1][4] , \s[3][1][3] , \s[3][1][2] , \s[3][1][1] , 
        \s[3][1][0] }), .e_out_v(\e[3][1][36] ), .e_out_x({\e[3][1][35] , 
        \e[3][1][34] }), .e_out_y({\e[3][1][33] , \e[3][1][32] }), 
        .e_out_data({\e[3][1][31] , \e[3][1][30] , \e[3][1][29] , 
        \e[3][1][28] , \e[3][1][27] , \e[3][1][26] , \e[3][1][25] , 
        \e[3][1][24] , \e[3][1][23] , \e[3][1][22] , \e[3][1][21] , 
        \e[3][1][20] , \e[3][1][19] , \e[3][1][18] , \e[3][1][17] , 
        \e[3][1][16] , \e[3][1][15] , \e[3][1][14] , \e[3][1][13] , 
        \e[3][1][12] , \e[3][1][11] , \e[3][1][10] , \e[3][1][9] , 
        \e[3][1][8] , \e[3][1][7] , \e[3][1][6] , \e[3][1][5] , \e[3][1][4] , 
        \e[3][1][3] , \e[3][1][2] , \e[3][1][1] , \e[3][1][0] }) );
  client_SIGMA3_RATE20_VC_W3_X_W2_Y_W2_X3_Y1_D_W32_N_PACKETS128 \ys[1].xs[3].i_client  ( 
        .clk(clk), .rst(rst), .i_ack(\i_ack[3][1] ), .i_v(\i[3][1][36] ), 
        .i_x({\i[3][1][35] , \i[3][1][34] }), .i_y({\i[3][1][33] , 
        \i[3][1][32] }), .i_data({\i[3][1][31] , \i[3][1][30] , \i[3][1][29] , 
        \i[3][1][28] , \i[3][1][27] , \i[3][1][26] , \i[3][1][25] , 
        \i[3][1][24] , \i[3][1][23] , \i[3][1][22] , \i[3][1][21] , 
        \i[3][1][20] , \i[3][1][19] , \i[3][1][18] , \i[3][1][17] , 
        \i[3][1][16] , \i[3][1][15] , \i[3][1][14] , \i[3][1][13] , 
        \i[3][1][12] , \i[3][1][11] , \i[3][1][10] , \i[3][1][9] , 
        \i[3][1][8] , \i[3][1][7] , \i[3][1][6] , \i[3][1][5] , \i[3][1][4] , 
        \i[3][1][3] , \i[3][1][2] , \i[3][1][1] , \i[3][1][0] }), .o_v(
        \o_v[3][1] ), .o_x({\s[3][1][35] , \s[3][1][34] }), .o_y({
        \s[3][1][33] , \s[3][1][32] }), .o_data({\s[3][1][31] , \s[3][1][30] , 
        \s[3][1][29] , \s[3][1][28] , \s[3][1][27] , \s[3][1][26] , 
        \s[3][1][25] , \s[3][1][24] , \s[3][1][23] , \s[3][1][22] , 
        \s[3][1][21] , \s[3][1][20] , \s[3][1][19] , \s[3][1][18] , 
        \s[3][1][17] , \s[3][1][16] , \s[3][1][15] , \s[3][1][14] , 
        \s[3][1][13] , \s[3][1][12] , \s[3][1][11] , \s[3][1][10] , 
        \s[3][1][9] , \s[3][1][8] , \s[3][1][7] , \s[3][1][6] , \s[3][1][5] , 
        \s[3][1][4] , \s[3][1][3] , \s[3][1][2] , \s[3][1][1] , \s[3][1][0] })
         );
  torus_switch_X_W2_Y_W2_D_W32_X0_Y2 \ys[2].xs[0].i_torus_switch  ( .clk(clk), 
        .rst(rst), .n_in_v(\n[0][2][36] ), .n_in_x({\n[0][2][35] , 
        \n[0][2][34] }), .n_in_y({\n[0][2][33] , \n[0][2][32] }), .n_in_data({
        \n[0][2][31] , \n[0][2][30] , \n[0][2][29] , \n[0][2][28] , 
        \n[0][2][27] , \n[0][2][26] , \n[0][2][25] , \n[0][2][24] , 
        \n[0][2][23] , \n[0][2][22] , \n[0][2][21] , \n[0][2][20] , 
        \n[0][2][19] , \n[0][2][18] , \n[0][2][17] , \n[0][2][16] , 
        \n[0][2][15] , \n[0][2][14] , \n[0][2][13] , \n[0][2][12] , 
        \n[0][2][11] , \n[0][2][10] , \n[0][2][9] , \n[0][2][8] , \n[0][2][7] , 
        \n[0][2][6] , \n[0][2][5] , \n[0][2][4] , \n[0][2][3] , \n[0][2][2] , 
        \n[0][2][1] , \n[0][2][0] }), .w_in_v(\w[0][2][36] ), .w_in_x({
        \w[0][2][35] , \w[0][2][34] }), .w_in_y({\w[0][2][33] , \w[0][2][32] }), .w_in_data({\w[0][2][31] , \w[0][2][30] , \w[0][2][29] , \w[0][2][28] , 
        \w[0][2][27] , \w[0][2][26] , \w[0][2][25] , \w[0][2][24] , 
        \w[0][2][23] , \w[0][2][22] , \w[0][2][21] , \w[0][2][20] , 
        \w[0][2][19] , \w[0][2][18] , \w[0][2][17] , \w[0][2][16] , 
        \w[0][2][15] , \w[0][2][14] , \w[0][2][13] , \w[0][2][12] , 
        \w[0][2][11] , \w[0][2][10] , \w[0][2][9] , \w[0][2][8] , \w[0][2][7] , 
        \w[0][2][6] , \w[0][2][5] , \w[0][2][4] , \w[0][2][3] , \w[0][2][2] , 
        \w[0][2][1] , \w[0][2][0] }), .i_v(\i[0][2][36] ), .i_x({\i[0][2][35] , 
        \i[0][2][34] }), .i_y({\i[0][2][33] , \i[0][2][32] }), .i_data({
        \i[0][2][31] , \i[0][2][30] , \i[0][2][29] , \i[0][2][28] , 
        \i[0][2][27] , \i[0][2][26] , \i[0][2][25] , \i[0][2][24] , 
        \i[0][2][23] , \i[0][2][22] , \i[0][2][21] , \i[0][2][20] , 
        \i[0][2][19] , \i[0][2][18] , \i[0][2][17] , \i[0][2][16] , 
        \i[0][2][15] , \i[0][2][14] , \i[0][2][13] , \i[0][2][12] , 
        \i[0][2][11] , \i[0][2][10] , \i[0][2][9] , \i[0][2][8] , \i[0][2][7] , 
        \i[0][2][6] , \i[0][2][5] , \i[0][2][4] , \i[0][2][3] , \i[0][2][2] , 
        \i[0][2][1] , \i[0][2][0] }), .i_ack(\i_ack[0][2] ), .o_v(\o_v[0][2] ), 
        .s_out_v(\s[0][2][36] ), .s_out_x({\s[0][2][35] , \s[0][2][34] }), 
        .s_out_y({\s[0][2][33] , \s[0][2][32] }), .s_out_data({\s[0][2][31] , 
        \s[0][2][30] , \s[0][2][29] , \s[0][2][28] , \s[0][2][27] , 
        \s[0][2][26] , \s[0][2][25] , \s[0][2][24] , \s[0][2][23] , 
        \s[0][2][22] , \s[0][2][21] , \s[0][2][20] , \s[0][2][19] , 
        \s[0][2][18] , \s[0][2][17] , \s[0][2][16] , \s[0][2][15] , 
        \s[0][2][14] , \s[0][2][13] , \s[0][2][12] , \s[0][2][11] , 
        \s[0][2][10] , \s[0][2][9] , \s[0][2][8] , \s[0][2][7] , \s[0][2][6] , 
        \s[0][2][5] , \s[0][2][4] , \s[0][2][3] , \s[0][2][2] , \s[0][2][1] , 
        \s[0][2][0] }), .e_out_v(\e[0][2][36] ), .e_out_x({\e[0][2][35] , 
        \e[0][2][34] }), .e_out_y({\e[0][2][33] , \e[0][2][32] }), 
        .e_out_data({\e[0][2][31] , \e[0][2][30] , \e[0][2][29] , 
        \e[0][2][28] , \e[0][2][27] , \e[0][2][26] , \e[0][2][25] , 
        \e[0][2][24] , \e[0][2][23] , \e[0][2][22] , \e[0][2][21] , 
        \e[0][2][20] , \e[0][2][19] , \e[0][2][18] , \e[0][2][17] , 
        \e[0][2][16] , \e[0][2][15] , \e[0][2][14] , \e[0][2][13] , 
        \e[0][2][12] , \e[0][2][11] , \e[0][2][10] , \e[0][2][9] , 
        \e[0][2][8] , \e[0][2][7] , \e[0][2][6] , \e[0][2][5] , \e[0][2][4] , 
        \e[0][2][3] , \e[0][2][2] , \e[0][2][1] , \e[0][2][0] }) );
  client_SIGMA3_RATE20_VC_W3_X_W2_Y_W2_X0_Y2_D_W32_N_PACKETS128 \ys[2].xs[0].i_client  ( 
        .clk(clk), .rst(rst), .i_ack(\i_ack[0][2] ), .i_v(\i[0][2][36] ), 
        .i_x({\i[0][2][35] , \i[0][2][34] }), .i_y({\i[0][2][33] , 
        \i[0][2][32] }), .i_data({\i[0][2][31] , \i[0][2][30] , \i[0][2][29] , 
        \i[0][2][28] , \i[0][2][27] , \i[0][2][26] , \i[0][2][25] , 
        \i[0][2][24] , \i[0][2][23] , \i[0][2][22] , \i[0][2][21] , 
        \i[0][2][20] , \i[0][2][19] , \i[0][2][18] , \i[0][2][17] , 
        \i[0][2][16] , \i[0][2][15] , \i[0][2][14] , \i[0][2][13] , 
        \i[0][2][12] , \i[0][2][11] , \i[0][2][10] , \i[0][2][9] , 
        \i[0][2][8] , \i[0][2][7] , \i[0][2][6] , \i[0][2][5] , \i[0][2][4] , 
        \i[0][2][3] , \i[0][2][2] , \i[0][2][1] , \i[0][2][0] }), .o_v(
        \o_v[0][2] ), .o_x({\s[0][2][35] , \s[0][2][34] }), .o_y({
        \s[0][2][33] , \s[0][2][32] }), .o_data({\s[0][2][31] , \s[0][2][30] , 
        \s[0][2][29] , \s[0][2][28] , \s[0][2][27] , \s[0][2][26] , 
        \s[0][2][25] , \s[0][2][24] , \s[0][2][23] , \s[0][2][22] , 
        \s[0][2][21] , \s[0][2][20] , \s[0][2][19] , \s[0][2][18] , 
        \s[0][2][17] , \s[0][2][16] , \s[0][2][15] , \s[0][2][14] , 
        \s[0][2][13] , \s[0][2][12] , \s[0][2][11] , \s[0][2][10] , 
        \s[0][2][9] , \s[0][2][8] , \s[0][2][7] , \s[0][2][6] , \s[0][2][5] , 
        \s[0][2][4] , \s[0][2][3] , \s[0][2][2] , \s[0][2][1] , \s[0][2][0] })
         );
  torus_switch_X_W2_Y_W2_D_W32_X1_Y2 \ys[2].xs[1].i_torus_switch  ( .clk(clk), 
        .rst(rst), .n_in_v(\n[1][2][36] ), .n_in_x({\n[1][2][35] , 
        \n[1][2][34] }), .n_in_y({\n[1][2][33] , \n[1][2][32] }), .n_in_data({
        \n[1][2][31] , \n[1][2][30] , \n[1][2][29] , \n[1][2][28] , 
        \n[1][2][27] , \n[1][2][26] , \n[1][2][25] , \n[1][2][24] , 
        \n[1][2][23] , \n[1][2][22] , \n[1][2][21] , \n[1][2][20] , 
        \n[1][2][19] , \n[1][2][18] , \n[1][2][17] , \n[1][2][16] , 
        \n[1][2][15] , \n[1][2][14] , \n[1][2][13] , \n[1][2][12] , 
        \n[1][2][11] , \n[1][2][10] , \n[1][2][9] , \n[1][2][8] , \n[1][2][7] , 
        \n[1][2][6] , \n[1][2][5] , \n[1][2][4] , \n[1][2][3] , \n[1][2][2] , 
        \n[1][2][1] , \n[1][2][0] }), .w_in_v(\w[1][2][36] ), .w_in_x({
        \w[1][2][35] , \w[1][2][34] }), .w_in_y({\w[1][2][33] , \w[1][2][32] }), .w_in_data({\w[1][2][31] , \w[1][2][30] , \w[1][2][29] , \w[1][2][28] , 
        \w[1][2][27] , \w[1][2][26] , \w[1][2][25] , \w[1][2][24] , 
        \w[1][2][23] , \w[1][2][22] , \w[1][2][21] , \w[1][2][20] , 
        \w[1][2][19] , \w[1][2][18] , \w[1][2][17] , \w[1][2][16] , 
        \w[1][2][15] , \w[1][2][14] , \w[1][2][13] , \w[1][2][12] , 
        \w[1][2][11] , \w[1][2][10] , \w[1][2][9] , \w[1][2][8] , \w[1][2][7] , 
        \w[1][2][6] , \w[1][2][5] , \w[1][2][4] , \w[1][2][3] , \w[1][2][2] , 
        \w[1][2][1] , \w[1][2][0] }), .i_v(\i[1][2][36] ), .i_x({\i[1][2][35] , 
        \i[1][2][34] }), .i_y({\i[1][2][33] , \i[1][2][32] }), .i_data({
        \i[1][2][31] , \i[1][2][30] , \i[1][2][29] , \i[1][2][28] , 
        \i[1][2][27] , \i[1][2][26] , \i[1][2][25] , \i[1][2][24] , 
        \i[1][2][23] , \i[1][2][22] , \i[1][2][21] , \i[1][2][20] , 
        \i[1][2][19] , \i[1][2][18] , \i[1][2][17] , \i[1][2][16] , 
        \i[1][2][15] , \i[1][2][14] , \i[1][2][13] , \i[1][2][12] , 
        \i[1][2][11] , \i[1][2][10] , \i[1][2][9] , \i[1][2][8] , \i[1][2][7] , 
        \i[1][2][6] , \i[1][2][5] , \i[1][2][4] , \i[1][2][3] , \i[1][2][2] , 
        \i[1][2][1] , \i[1][2][0] }), .i_ack(\i_ack[1][2] ), .o_v(\o_v[1][2] ), 
        .s_out_v(\s[1][2][36] ), .s_out_x({\s[1][2][35] , \s[1][2][34] }), 
        .s_out_y({\s[1][2][33] , \s[1][2][32] }), .s_out_data({\s[1][2][31] , 
        \s[1][2][30] , \s[1][2][29] , \s[1][2][28] , \s[1][2][27] , 
        \s[1][2][26] , \s[1][2][25] , \s[1][2][24] , \s[1][2][23] , 
        \s[1][2][22] , \s[1][2][21] , \s[1][2][20] , \s[1][2][19] , 
        \s[1][2][18] , \s[1][2][17] , \s[1][2][16] , \s[1][2][15] , 
        \s[1][2][14] , \s[1][2][13] , \s[1][2][12] , \s[1][2][11] , 
        \s[1][2][10] , \s[1][2][9] , \s[1][2][8] , \s[1][2][7] , \s[1][2][6] , 
        \s[1][2][5] , \s[1][2][4] , \s[1][2][3] , \s[1][2][2] , \s[1][2][1] , 
        \s[1][2][0] }), .e_out_v(\e[1][2][36] ), .e_out_x({\e[1][2][35] , 
        \e[1][2][34] }), .e_out_y({\e[1][2][33] , \e[1][2][32] }), 
        .e_out_data({\e[1][2][31] , \e[1][2][30] , \e[1][2][29] , 
        \e[1][2][28] , \e[1][2][27] , \e[1][2][26] , \e[1][2][25] , 
        \e[1][2][24] , \e[1][2][23] , \e[1][2][22] , \e[1][2][21] , 
        \e[1][2][20] , \e[1][2][19] , \e[1][2][18] , \e[1][2][17] , 
        \e[1][2][16] , \e[1][2][15] , \e[1][2][14] , \e[1][2][13] , 
        \e[1][2][12] , \e[1][2][11] , \e[1][2][10] , \e[1][2][9] , 
        \e[1][2][8] , \e[1][2][7] , \e[1][2][6] , \e[1][2][5] , \e[1][2][4] , 
        \e[1][2][3] , \e[1][2][2] , \e[1][2][1] , \e[1][2][0] }) );
  client_SIGMA3_RATE20_VC_W3_X_W2_Y_W2_X1_Y2_D_W32_N_PACKETS128 \ys[2].xs[1].i_client  ( 
        .clk(clk), .rst(rst), .i_ack(\i_ack[1][2] ), .i_v(\i[1][2][36] ), 
        .i_x({\i[1][2][35] , \i[1][2][34] }), .i_y({\i[1][2][33] , 
        \i[1][2][32] }), .i_data({\i[1][2][31] , \i[1][2][30] , \i[1][2][29] , 
        \i[1][2][28] , \i[1][2][27] , \i[1][2][26] , \i[1][2][25] , 
        \i[1][2][24] , \i[1][2][23] , \i[1][2][22] , \i[1][2][21] , 
        \i[1][2][20] , \i[1][2][19] , \i[1][2][18] , \i[1][2][17] , 
        \i[1][2][16] , \i[1][2][15] , \i[1][2][14] , \i[1][2][13] , 
        \i[1][2][12] , \i[1][2][11] , \i[1][2][10] , \i[1][2][9] , 
        \i[1][2][8] , \i[1][2][7] , \i[1][2][6] , \i[1][2][5] , \i[1][2][4] , 
        \i[1][2][3] , \i[1][2][2] , \i[1][2][1] , \i[1][2][0] }), .o_v(
        \o_v[1][2] ), .o_x({\s[1][2][35] , \s[1][2][34] }), .o_y({
        \s[1][2][33] , \s[1][2][32] }), .o_data({\s[1][2][31] , \s[1][2][30] , 
        \s[1][2][29] , \s[1][2][28] , \s[1][2][27] , \s[1][2][26] , 
        \s[1][2][25] , \s[1][2][24] , \s[1][2][23] , \s[1][2][22] , 
        \s[1][2][21] , \s[1][2][20] , \s[1][2][19] , \s[1][2][18] , 
        \s[1][2][17] , \s[1][2][16] , \s[1][2][15] , \s[1][2][14] , 
        \s[1][2][13] , \s[1][2][12] , \s[1][2][11] , \s[1][2][10] , 
        \s[1][2][9] , \s[1][2][8] , \s[1][2][7] , \s[1][2][6] , \s[1][2][5] , 
        \s[1][2][4] , \s[1][2][3] , \s[1][2][2] , \s[1][2][1] , \s[1][2][0] })
         );
  torus_switch_X_W2_Y_W2_D_W32_X2_Y2 \ys[2].xs[2].i_torus_switch  ( .clk(clk), 
        .rst(rst), .n_in_v(\n[2][2][36] ), .n_in_x({\n[2][2][35] , 
        \n[2][2][34] }), .n_in_y({\n[2][2][33] , \n[2][2][32] }), .n_in_data({
        \n[2][2][31] , \n[2][2][30] , \n[2][2][29] , \n[2][2][28] , 
        \n[2][2][27] , \n[2][2][26] , \n[2][2][25] , \n[2][2][24] , 
        \n[2][2][23] , \n[2][2][22] , \n[2][2][21] , \n[2][2][20] , 
        \n[2][2][19] , \n[2][2][18] , \n[2][2][17] , \n[2][2][16] , 
        \n[2][2][15] , \n[2][2][14] , \n[2][2][13] , \n[2][2][12] , 
        \n[2][2][11] , \n[2][2][10] , \n[2][2][9] , \n[2][2][8] , \n[2][2][7] , 
        \n[2][2][6] , \n[2][2][5] , \n[2][2][4] , \n[2][2][3] , \n[2][2][2] , 
        \n[2][2][1] , \n[2][2][0] }), .w_in_v(\w[2][2][36] ), .w_in_x({
        \w[2][2][35] , \w[2][2][34] }), .w_in_y({\w[2][2][33] , \w[2][2][32] }), .w_in_data({\w[2][2][31] , \w[2][2][30] , \w[2][2][29] , \w[2][2][28] , 
        \w[2][2][27] , \w[2][2][26] , \w[2][2][25] , \w[2][2][24] , 
        \w[2][2][23] , \w[2][2][22] , \w[2][2][21] , \w[2][2][20] , 
        \w[2][2][19] , \w[2][2][18] , \w[2][2][17] , \w[2][2][16] , 
        \w[2][2][15] , \w[2][2][14] , \w[2][2][13] , \w[2][2][12] , 
        \w[2][2][11] , \w[2][2][10] , \w[2][2][9] , \w[2][2][8] , \w[2][2][7] , 
        \w[2][2][6] , \w[2][2][5] , \w[2][2][4] , \w[2][2][3] , \w[2][2][2] , 
        \w[2][2][1] , \w[2][2][0] }), .i_v(\i[2][2][36] ), .i_x({\i[2][2][35] , 
        \i[2][2][34] }), .i_y({\i[2][2][33] , \i[2][2][32] }), .i_data({
        \i[2][2][31] , \i[2][2][30] , \i[2][2][29] , \i[2][2][28] , 
        \i[2][2][27] , \i[2][2][26] , \i[2][2][25] , \i[2][2][24] , 
        \i[2][2][23] , \i[2][2][22] , \i[2][2][21] , \i[2][2][20] , 
        \i[2][2][19] , \i[2][2][18] , \i[2][2][17] , \i[2][2][16] , 
        \i[2][2][15] , \i[2][2][14] , \i[2][2][13] , \i[2][2][12] , 
        \i[2][2][11] , \i[2][2][10] , \i[2][2][9] , \i[2][2][8] , \i[2][2][7] , 
        \i[2][2][6] , \i[2][2][5] , \i[2][2][4] , \i[2][2][3] , \i[2][2][2] , 
        \i[2][2][1] , \i[2][2][0] }), .i_ack(\i_ack[2][2] ), .o_v(\o_v[2][2] ), 
        .s_out_v(\s[2][2][36] ), .s_out_x({\s[2][2][35] , \s[2][2][34] }), 
        .s_out_y({\s[2][2][33] , \s[2][2][32] }), .s_out_data({\s[2][2][31] , 
        \s[2][2][30] , \s[2][2][29] , \s[2][2][28] , \s[2][2][27] , 
        \s[2][2][26] , \s[2][2][25] , \s[2][2][24] , \s[2][2][23] , 
        \s[2][2][22] , \s[2][2][21] , \s[2][2][20] , \s[2][2][19] , 
        \s[2][2][18] , \s[2][2][17] , \s[2][2][16] , \s[2][2][15] , 
        \s[2][2][14] , \s[2][2][13] , \s[2][2][12] , \s[2][2][11] , 
        \s[2][2][10] , \s[2][2][9] , \s[2][2][8] , \s[2][2][7] , \s[2][2][6] , 
        \s[2][2][5] , \s[2][2][4] , \s[2][2][3] , \s[2][2][2] , \s[2][2][1] , 
        \s[2][2][0] }), .e_out_v(\e[2][2][36] ), .e_out_x({\e[2][2][35] , 
        \e[2][2][34] }), .e_out_y({\e[2][2][33] , \e[2][2][32] }), 
        .e_out_data({\e[2][2][31] , \e[2][2][30] , \e[2][2][29] , 
        \e[2][2][28] , \e[2][2][27] , \e[2][2][26] , \e[2][2][25] , 
        \e[2][2][24] , \e[2][2][23] , \e[2][2][22] , \e[2][2][21] , 
        \e[2][2][20] , \e[2][2][19] , \e[2][2][18] , \e[2][2][17] , 
        \e[2][2][16] , \e[2][2][15] , \e[2][2][14] , \e[2][2][13] , 
        \e[2][2][12] , \e[2][2][11] , \e[2][2][10] , \e[2][2][9] , 
        \e[2][2][8] , \e[2][2][7] , \e[2][2][6] , \e[2][2][5] , \e[2][2][4] , 
        \e[2][2][3] , \e[2][2][2] , \e[2][2][1] , \e[2][2][0] }) );
  client_SIGMA3_RATE20_VC_W3_X_W2_Y_W2_X2_Y2_D_W32_N_PACKETS128 \ys[2].xs[2].i_client  ( 
        .clk(clk), .rst(rst), .i_ack(\i_ack[2][2] ), .i_v(\i[2][2][36] ), 
        .i_x({\i[2][2][35] , \i[2][2][34] }), .i_y({\i[2][2][33] , 
        \i[2][2][32] }), .i_data({\i[2][2][31] , \i[2][2][30] , \i[2][2][29] , 
        \i[2][2][28] , \i[2][2][27] , \i[2][2][26] , \i[2][2][25] , 
        \i[2][2][24] , \i[2][2][23] , \i[2][2][22] , \i[2][2][21] , 
        \i[2][2][20] , \i[2][2][19] , \i[2][2][18] , \i[2][2][17] , 
        \i[2][2][16] , \i[2][2][15] , \i[2][2][14] , \i[2][2][13] , 
        \i[2][2][12] , \i[2][2][11] , \i[2][2][10] , \i[2][2][9] , 
        \i[2][2][8] , \i[2][2][7] , \i[2][2][6] , \i[2][2][5] , \i[2][2][4] , 
        \i[2][2][3] , \i[2][2][2] , \i[2][2][1] , \i[2][2][0] }), .o_v(
        \o_v[2][2] ), .o_x({\s[2][2][35] , \s[2][2][34] }), .o_y({
        \s[2][2][33] , \s[2][2][32] }), .o_data({\s[2][2][31] , \s[2][2][30] , 
        \s[2][2][29] , \s[2][2][28] , \s[2][2][27] , \s[2][2][26] , 
        \s[2][2][25] , \s[2][2][24] , \s[2][2][23] , \s[2][2][22] , 
        \s[2][2][21] , \s[2][2][20] , \s[2][2][19] , \s[2][2][18] , 
        \s[2][2][17] , \s[2][2][16] , \s[2][2][15] , \s[2][2][14] , 
        \s[2][2][13] , \s[2][2][12] , \s[2][2][11] , \s[2][2][10] , 
        \s[2][2][9] , \s[2][2][8] , \s[2][2][7] , \s[2][2][6] , \s[2][2][5] , 
        \s[2][2][4] , \s[2][2][3] , \s[2][2][2] , \s[2][2][1] , \s[2][2][0] })
         );
  torus_switch_X_W2_Y_W2_D_W32_X3_Y2 \ys[2].xs[3].i_torus_switch  ( .clk(clk), 
        .rst(rst), .n_in_v(\n[3][2][36] ), .n_in_x({\n[3][2][35] , 
        \n[3][2][34] }), .n_in_y({\n[3][2][33] , \n[3][2][32] }), .n_in_data({
        \n[3][2][31] , \n[3][2][30] , \n[3][2][29] , \n[3][2][28] , 
        \n[3][2][27] , \n[3][2][26] , \n[3][2][25] , \n[3][2][24] , 
        \n[3][2][23] , \n[3][2][22] , \n[3][2][21] , \n[3][2][20] , 
        \n[3][2][19] , \n[3][2][18] , \n[3][2][17] , \n[3][2][16] , 
        \n[3][2][15] , \n[3][2][14] , \n[3][2][13] , \n[3][2][12] , 
        \n[3][2][11] , \n[3][2][10] , \n[3][2][9] , \n[3][2][8] , \n[3][2][7] , 
        \n[3][2][6] , \n[3][2][5] , \n[3][2][4] , \n[3][2][3] , \n[3][2][2] , 
        \n[3][2][1] , \n[3][2][0] }), .w_in_v(\w[3][2][36] ), .w_in_x({
        \w[3][2][35] , \w[3][2][34] }), .w_in_y({\w[3][2][33] , \w[3][2][32] }), .w_in_data({\w[3][2][31] , \w[3][2][30] , \w[3][2][29] , \w[3][2][28] , 
        \w[3][2][27] , \w[3][2][26] , \w[3][2][25] , \w[3][2][24] , 
        \w[3][2][23] , \w[3][2][22] , \w[3][2][21] , \w[3][2][20] , 
        \w[3][2][19] , \w[3][2][18] , \w[3][2][17] , \w[3][2][16] , 
        \w[3][2][15] , \w[3][2][14] , \w[3][2][13] , \w[3][2][12] , 
        \w[3][2][11] , \w[3][2][10] , \w[3][2][9] , \w[3][2][8] , \w[3][2][7] , 
        \w[3][2][6] , \w[3][2][5] , \w[3][2][4] , \w[3][2][3] , \w[3][2][2] , 
        \w[3][2][1] , \w[3][2][0] }), .i_v(\i[3][2][36] ), .i_x({\i[3][2][35] , 
        \i[3][2][34] }), .i_y({\i[3][2][33] , \i[3][2][32] }), .i_data({
        \i[3][2][31] , \i[3][2][30] , \i[3][2][29] , \i[3][2][28] , 
        \i[3][2][27] , \i[3][2][26] , \i[3][2][25] , \i[3][2][24] , 
        \i[3][2][23] , \i[3][2][22] , \i[3][2][21] , \i[3][2][20] , 
        \i[3][2][19] , \i[3][2][18] , \i[3][2][17] , \i[3][2][16] , 
        \i[3][2][15] , \i[3][2][14] , \i[3][2][13] , \i[3][2][12] , 
        \i[3][2][11] , \i[3][2][10] , \i[3][2][9] , \i[3][2][8] , \i[3][2][7] , 
        \i[3][2][6] , \i[3][2][5] , \i[3][2][4] , \i[3][2][3] , \i[3][2][2] , 
        \i[3][2][1] , \i[3][2][0] }), .i_ack(\i_ack[3][2] ), .o_v(\o_v[3][2] ), 
        .s_out_v(\s[3][2][36] ), .s_out_x({\s[3][2][35] , \s[3][2][34] }), 
        .s_out_y({\s[3][2][33] , \s[3][2][32] }), .s_out_data({\s[3][2][31] , 
        \s[3][2][30] , \s[3][2][29] , \s[3][2][28] , \s[3][2][27] , 
        \s[3][2][26] , \s[3][2][25] , \s[3][2][24] , \s[3][2][23] , 
        \s[3][2][22] , \s[3][2][21] , \s[3][2][20] , \s[3][2][19] , 
        \s[3][2][18] , \s[3][2][17] , \s[3][2][16] , \s[3][2][15] , 
        \s[3][2][14] , \s[3][2][13] , \s[3][2][12] , \s[3][2][11] , 
        \s[3][2][10] , \s[3][2][9] , \s[3][2][8] , \s[3][2][7] , \s[3][2][6] , 
        \s[3][2][5] , \s[3][2][4] , \s[3][2][3] , \s[3][2][2] , \s[3][2][1] , 
        \s[3][2][0] }), .e_out_v(\e[3][2][36] ), .e_out_x({\e[3][2][35] , 
        \e[3][2][34] }), .e_out_y({\e[3][2][33] , \e[3][2][32] }), 
        .e_out_data({\e[3][2][31] , \e[3][2][30] , \e[3][2][29] , 
        \e[3][2][28] , \e[3][2][27] , \e[3][2][26] , \e[3][2][25] , 
        \e[3][2][24] , \e[3][2][23] , \e[3][2][22] , \e[3][2][21] , 
        \e[3][2][20] , \e[3][2][19] , \e[3][2][18] , \e[3][2][17] , 
        \e[3][2][16] , \e[3][2][15] , \e[3][2][14] , \e[3][2][13] , 
        \e[3][2][12] , \e[3][2][11] , \e[3][2][10] , \e[3][2][9] , 
        \e[3][2][8] , \e[3][2][7] , \e[3][2][6] , \e[3][2][5] , \e[3][2][4] , 
        \e[3][2][3] , \e[3][2][2] , \e[3][2][1] , \e[3][2][0] }) );
  client_SIGMA3_RATE20_VC_W3_X_W2_Y_W2_X3_Y2_D_W32_N_PACKETS128 \ys[2].xs[3].i_client  ( 
        .clk(clk), .rst(rst), .i_ack(\i_ack[3][2] ), .i_v(\i[3][2][36] ), 
        .i_x({\i[3][2][35] , \i[3][2][34] }), .i_y({\i[3][2][33] , 
        \i[3][2][32] }), .i_data({\i[3][2][31] , \i[3][2][30] , \i[3][2][29] , 
        \i[3][2][28] , \i[3][2][27] , \i[3][2][26] , \i[3][2][25] , 
        \i[3][2][24] , \i[3][2][23] , \i[3][2][22] , \i[3][2][21] , 
        \i[3][2][20] , \i[3][2][19] , \i[3][2][18] , \i[3][2][17] , 
        \i[3][2][16] , \i[3][2][15] , \i[3][2][14] , \i[3][2][13] , 
        \i[3][2][12] , \i[3][2][11] , \i[3][2][10] , \i[3][2][9] , 
        \i[3][2][8] , \i[3][2][7] , \i[3][2][6] , \i[3][2][5] , \i[3][2][4] , 
        \i[3][2][3] , \i[3][2][2] , \i[3][2][1] , \i[3][2][0] }), .o_v(
        \o_v[3][2] ), .o_x({\s[3][2][35] , \s[3][2][34] }), .o_y({
        \s[3][2][33] , \s[3][2][32] }), .o_data({\s[3][2][31] , \s[3][2][30] , 
        \s[3][2][29] , \s[3][2][28] , \s[3][2][27] , \s[3][2][26] , 
        \s[3][2][25] , \s[3][2][24] , \s[3][2][23] , \s[3][2][22] , 
        \s[3][2][21] , \s[3][2][20] , \s[3][2][19] , \s[3][2][18] , 
        \s[3][2][17] , \s[3][2][16] , \s[3][2][15] , \s[3][2][14] , 
        \s[3][2][13] , \s[3][2][12] , \s[3][2][11] , \s[3][2][10] , 
        \s[3][2][9] , \s[3][2][8] , \s[3][2][7] , \s[3][2][6] , \s[3][2][5] , 
        \s[3][2][4] , \s[3][2][3] , \s[3][2][2] , \s[3][2][1] , \s[3][2][0] })
         );
  torus_switch_X_W2_Y_W2_D_W32_X0_Y3 \ys[3].xs[0].i_torus_switch  ( .clk(clk), 
        .rst(rst), .n_in_v(\n[0][3][36] ), .n_in_x({\n[0][3][35] , 
        \n[0][3][34] }), .n_in_y({\n[0][3][33] , \n[0][3][32] }), .n_in_data({
        \n[0][3][31] , \n[0][3][30] , \n[0][3][29] , \n[0][3][28] , 
        \n[0][3][27] , \n[0][3][26] , \n[0][3][25] , \n[0][3][24] , 
        \n[0][3][23] , \n[0][3][22] , \n[0][3][21] , \n[0][3][20] , 
        \n[0][3][19] , \n[0][3][18] , \n[0][3][17] , \n[0][3][16] , 
        \n[0][3][15] , \n[0][3][14] , \n[0][3][13] , \n[0][3][12] , 
        \n[0][3][11] , \n[0][3][10] , \n[0][3][9] , \n[0][3][8] , \n[0][3][7] , 
        \n[0][3][6] , \n[0][3][5] , \n[0][3][4] , \n[0][3][3] , \n[0][3][2] , 
        \n[0][3][1] , \n[0][3][0] }), .w_in_v(\w[0][3][36] ), .w_in_x({
        \w[0][3][35] , \w[0][3][34] }), .w_in_y({\w[0][3][33] , \w[0][3][32] }), .w_in_data({\w[0][3][31] , \w[0][3][30] , \w[0][3][29] , \w[0][3][28] , 
        \w[0][3][27] , \w[0][3][26] , \w[0][3][25] , \w[0][3][24] , 
        \w[0][3][23] , \w[0][3][22] , \w[0][3][21] , \w[0][3][20] , 
        \w[0][3][19] , \w[0][3][18] , \w[0][3][17] , \w[0][3][16] , 
        \w[0][3][15] , \w[0][3][14] , \w[0][3][13] , \w[0][3][12] , 
        \w[0][3][11] , \w[0][3][10] , \w[0][3][9] , \w[0][3][8] , \w[0][3][7] , 
        \w[0][3][6] , \w[0][3][5] , \w[0][3][4] , \w[0][3][3] , \w[0][3][2] , 
        \w[0][3][1] , \w[0][3][0] }), .i_v(\i[0][3][36] ), .i_x({\i[0][3][35] , 
        \i[0][3][34] }), .i_y({\i[0][3][33] , \i[0][3][32] }), .i_data({
        \i[0][3][31] , \i[0][3][30] , \i[0][3][29] , \i[0][3][28] , 
        \i[0][3][27] , \i[0][3][26] , \i[0][3][25] , \i[0][3][24] , 
        \i[0][3][23] , \i[0][3][22] , \i[0][3][21] , \i[0][3][20] , 
        \i[0][3][19] , \i[0][3][18] , \i[0][3][17] , \i[0][3][16] , 
        \i[0][3][15] , \i[0][3][14] , \i[0][3][13] , \i[0][3][12] , 
        \i[0][3][11] , \i[0][3][10] , \i[0][3][9] , \i[0][3][8] , \i[0][3][7] , 
        \i[0][3][6] , \i[0][3][5] , \i[0][3][4] , \i[0][3][3] , \i[0][3][2] , 
        \i[0][3][1] , \i[0][3][0] }), .i_ack(\i_ack[0][3] ), .o_v(\o_v[0][3] ), 
        .s_out_v(\s[0][3][36] ), .s_out_x({\s[0][3][35] , \s[0][3][34] }), 
        .s_out_y({\s[0][3][33] , \s[0][3][32] }), .s_out_data({\s[0][3][31] , 
        \s[0][3][30] , \s[0][3][29] , \s[0][3][28] , \s[0][3][27] , 
        \s[0][3][26] , \s[0][3][25] , \s[0][3][24] , \s[0][3][23] , 
        \s[0][3][22] , \s[0][3][21] , \s[0][3][20] , \s[0][3][19] , 
        \s[0][3][18] , \s[0][3][17] , \s[0][3][16] , \s[0][3][15] , 
        \s[0][3][14] , \s[0][3][13] , \s[0][3][12] , \s[0][3][11] , 
        \s[0][3][10] , \s[0][3][9] , \s[0][3][8] , \s[0][3][7] , \s[0][3][6] , 
        \s[0][3][5] , \s[0][3][4] , \s[0][3][3] , \s[0][3][2] , \s[0][3][1] , 
        \s[0][3][0] }), .e_out_v(\e[0][3][36] ), .e_out_x({\e[0][3][35] , 
        \e[0][3][34] }), .e_out_y({\e[0][3][33] , \e[0][3][32] }), 
        .e_out_data({\e[0][3][31] , \e[0][3][30] , \e[0][3][29] , 
        \e[0][3][28] , \e[0][3][27] , \e[0][3][26] , \e[0][3][25] , 
        \e[0][3][24] , \e[0][3][23] , \e[0][3][22] , \e[0][3][21] , 
        \e[0][3][20] , \e[0][3][19] , \e[0][3][18] , \e[0][3][17] , 
        \e[0][3][16] , \e[0][3][15] , \e[0][3][14] , \e[0][3][13] , 
        \e[0][3][12] , \e[0][3][11] , \e[0][3][10] , \e[0][3][9] , 
        \e[0][3][8] , \e[0][3][7] , \e[0][3][6] , \e[0][3][5] , \e[0][3][4] , 
        \e[0][3][3] , \e[0][3][2] , \e[0][3][1] , \e[0][3][0] }) );
  client_SIGMA3_RATE20_VC_W3_X_W2_Y_W2_X0_Y3_D_W32_N_PACKETS128 \ys[3].xs[0].i_client  ( 
        .clk(clk), .rst(rst), .i_ack(\i_ack[0][3] ), .i_v(\i[0][3][36] ), 
        .i_x({\i[0][3][35] , \i[0][3][34] }), .i_y({\i[0][3][33] , 
        \i[0][3][32] }), .i_data({\i[0][3][31] , \i[0][3][30] , \i[0][3][29] , 
        \i[0][3][28] , \i[0][3][27] , \i[0][3][26] , \i[0][3][25] , 
        \i[0][3][24] , \i[0][3][23] , \i[0][3][22] , \i[0][3][21] , 
        \i[0][3][20] , \i[0][3][19] , \i[0][3][18] , \i[0][3][17] , 
        \i[0][3][16] , \i[0][3][15] , \i[0][3][14] , \i[0][3][13] , 
        \i[0][3][12] , \i[0][3][11] , \i[0][3][10] , \i[0][3][9] , 
        \i[0][3][8] , \i[0][3][7] , \i[0][3][6] , \i[0][3][5] , \i[0][3][4] , 
        \i[0][3][3] , \i[0][3][2] , \i[0][3][1] , \i[0][3][0] }), .o_v(
        \o_v[0][3] ), .o_x({\s[0][3][35] , \s[0][3][34] }), .o_y({
        \s[0][3][33] , \s[0][3][32] }), .o_data({\s[0][3][31] , \s[0][3][30] , 
        \s[0][3][29] , \s[0][3][28] , \s[0][3][27] , \s[0][3][26] , 
        \s[0][3][25] , \s[0][3][24] , \s[0][3][23] , \s[0][3][22] , 
        \s[0][3][21] , \s[0][3][20] , \s[0][3][19] , \s[0][3][18] , 
        \s[0][3][17] , \s[0][3][16] , \s[0][3][15] , \s[0][3][14] , 
        \s[0][3][13] , \s[0][3][12] , \s[0][3][11] , \s[0][3][10] , 
        \s[0][3][9] , \s[0][3][8] , \s[0][3][7] , \s[0][3][6] , \s[0][3][5] , 
        \s[0][3][4] , \s[0][3][3] , \s[0][3][2] , \s[0][3][1] , \s[0][3][0] })
         );
  torus_switch_X_W2_Y_W2_D_W32_X1_Y3 \ys[3].xs[1].i_torus_switch  ( .clk(clk), 
        .rst(rst), .n_in_v(\n[1][3][36] ), .n_in_x({\n[1][3][35] , 
        \n[1][3][34] }), .n_in_y({\n[1][3][33] , \n[1][3][32] }), .n_in_data({
        \n[1][3][31] , \n[1][3][30] , \n[1][3][29] , \n[1][3][28] , 
        \n[1][3][27] , \n[1][3][26] , \n[1][3][25] , \n[1][3][24] , 
        \n[1][3][23] , \n[1][3][22] , \n[1][3][21] , \n[1][3][20] , 
        \n[1][3][19] , \n[1][3][18] , \n[1][3][17] , \n[1][3][16] , 
        \n[1][3][15] , \n[1][3][14] , \n[1][3][13] , \n[1][3][12] , 
        \n[1][3][11] , \n[1][3][10] , \n[1][3][9] , \n[1][3][8] , \n[1][3][7] , 
        \n[1][3][6] , \n[1][3][5] , \n[1][3][4] , \n[1][3][3] , \n[1][3][2] , 
        \n[1][3][1] , \n[1][3][0] }), .w_in_v(\w[1][3][36] ), .w_in_x({
        \w[1][3][35] , \w[1][3][34] }), .w_in_y({\w[1][3][33] , \w[1][3][32] }), .w_in_data({\w[1][3][31] , \w[1][3][30] , \w[1][3][29] , \w[1][3][28] , 
        \w[1][3][27] , \w[1][3][26] , \w[1][3][25] , \w[1][3][24] , 
        \w[1][3][23] , \w[1][3][22] , \w[1][3][21] , \w[1][3][20] , 
        \w[1][3][19] , \w[1][3][18] , \w[1][3][17] , \w[1][3][16] , 
        \w[1][3][15] , \w[1][3][14] , \w[1][3][13] , \w[1][3][12] , 
        \w[1][3][11] , \w[1][3][10] , \w[1][3][9] , \w[1][3][8] , \w[1][3][7] , 
        \w[1][3][6] , \w[1][3][5] , \w[1][3][4] , \w[1][3][3] , \w[1][3][2] , 
        \w[1][3][1] , \w[1][3][0] }), .i_v(\i[1][3][36] ), .i_x({\i[1][3][35] , 
        \i[1][3][34] }), .i_y({\i[1][3][33] , \i[1][3][32] }), .i_data({
        \i[1][3][31] , \i[1][3][30] , \i[1][3][29] , \i[1][3][28] , 
        \i[1][3][27] , \i[1][3][26] , \i[1][3][25] , \i[1][3][24] , 
        \i[1][3][23] , \i[1][3][22] , \i[1][3][21] , \i[1][3][20] , 
        \i[1][3][19] , \i[1][3][18] , \i[1][3][17] , \i[1][3][16] , 
        \i[1][3][15] , \i[1][3][14] , \i[1][3][13] , \i[1][3][12] , 
        \i[1][3][11] , \i[1][3][10] , \i[1][3][9] , \i[1][3][8] , \i[1][3][7] , 
        \i[1][3][6] , \i[1][3][5] , \i[1][3][4] , \i[1][3][3] , \i[1][3][2] , 
        \i[1][3][1] , \i[1][3][0] }), .i_ack(\i_ack[1][3] ), .o_v(\o_v[1][3] ), 
        .s_out_v(\s[1][3][36] ), .s_out_x({\s[1][3][35] , \s[1][3][34] }), 
        .s_out_y({\s[1][3][33] , \s[1][3][32] }), .s_out_data({\s[1][3][31] , 
        \s[1][3][30] , \s[1][3][29] , \s[1][3][28] , \s[1][3][27] , 
        \s[1][3][26] , \s[1][3][25] , \s[1][3][24] , \s[1][3][23] , 
        \s[1][3][22] , \s[1][3][21] , \s[1][3][20] , \s[1][3][19] , 
        \s[1][3][18] , \s[1][3][17] , \s[1][3][16] , \s[1][3][15] , 
        \s[1][3][14] , \s[1][3][13] , \s[1][3][12] , \s[1][3][11] , 
        \s[1][3][10] , \s[1][3][9] , \s[1][3][8] , \s[1][3][7] , \s[1][3][6] , 
        \s[1][3][5] , \s[1][3][4] , \s[1][3][3] , \s[1][3][2] , \s[1][3][1] , 
        \s[1][3][0] }), .e_out_v(\e[1][3][36] ), .e_out_x({\e[1][3][35] , 
        \e[1][3][34] }), .e_out_y({\e[1][3][33] , \e[1][3][32] }), 
        .e_out_data({\e[1][3][31] , \e[1][3][30] , \e[1][3][29] , 
        \e[1][3][28] , \e[1][3][27] , \e[1][3][26] , \e[1][3][25] , 
        \e[1][3][24] , \e[1][3][23] , \e[1][3][22] , \e[1][3][21] , 
        \e[1][3][20] , \e[1][3][19] , \e[1][3][18] , \e[1][3][17] , 
        \e[1][3][16] , \e[1][3][15] , \e[1][3][14] , \e[1][3][13] , 
        \e[1][3][12] , \e[1][3][11] , \e[1][3][10] , \e[1][3][9] , 
        \e[1][3][8] , \e[1][3][7] , \e[1][3][6] , \e[1][3][5] , \e[1][3][4] , 
        \e[1][3][3] , \e[1][3][2] , \e[1][3][1] , \e[1][3][0] }) );
  client_SIGMA3_RATE20_VC_W3_X_W2_Y_W2_X1_Y3_D_W32_N_PACKETS128 \ys[3].xs[1].i_client  ( 
        .clk(clk), .rst(rst), .i_ack(\i_ack[1][3] ), .i_v(\i[1][3][36] ), 
        .i_x({\i[1][3][35] , \i[1][3][34] }), .i_y({\i[1][3][33] , 
        \i[1][3][32] }), .i_data({\i[1][3][31] , \i[1][3][30] , \i[1][3][29] , 
        \i[1][3][28] , \i[1][3][27] , \i[1][3][26] , \i[1][3][25] , 
        \i[1][3][24] , \i[1][3][23] , \i[1][3][22] , \i[1][3][21] , 
        \i[1][3][20] , \i[1][3][19] , \i[1][3][18] , \i[1][3][17] , 
        \i[1][3][16] , \i[1][3][15] , \i[1][3][14] , \i[1][3][13] , 
        \i[1][3][12] , \i[1][3][11] , \i[1][3][10] , \i[1][3][9] , 
        \i[1][3][8] , \i[1][3][7] , \i[1][3][6] , \i[1][3][5] , \i[1][3][4] , 
        \i[1][3][3] , \i[1][3][2] , \i[1][3][1] , \i[1][3][0] }), .o_v(
        \o_v[1][3] ), .o_x({\s[1][3][35] , \s[1][3][34] }), .o_y({
        \s[1][3][33] , \s[1][3][32] }), .o_data({\s[1][3][31] , \s[1][3][30] , 
        \s[1][3][29] , \s[1][3][28] , \s[1][3][27] , \s[1][3][26] , 
        \s[1][3][25] , \s[1][3][24] , \s[1][3][23] , \s[1][3][22] , 
        \s[1][3][21] , \s[1][3][20] , \s[1][3][19] , \s[1][3][18] , 
        \s[1][3][17] , \s[1][3][16] , \s[1][3][15] , \s[1][3][14] , 
        \s[1][3][13] , \s[1][3][12] , \s[1][3][11] , \s[1][3][10] , 
        \s[1][3][9] , \s[1][3][8] , \s[1][3][7] , \s[1][3][6] , \s[1][3][5] , 
        \s[1][3][4] , \s[1][3][3] , \s[1][3][2] , \s[1][3][1] , \s[1][3][0] })
         );
  torus_switch_X_W2_Y_W2_D_W32_X2_Y3 \ys[3].xs[2].i_torus_switch  ( .clk(clk), 
        .rst(rst), .n_in_v(\n[2][3][36] ), .n_in_x({\n[2][3][35] , 
        \n[2][3][34] }), .n_in_y({\n[2][3][33] , \n[2][3][32] }), .n_in_data({
        \n[2][3][31] , \n[2][3][30] , \n[2][3][29] , \n[2][3][28] , 
        \n[2][3][27] , \n[2][3][26] , \n[2][3][25] , \n[2][3][24] , 
        \n[2][3][23] , \n[2][3][22] , \n[2][3][21] , \n[2][3][20] , 
        \n[2][3][19] , \n[2][3][18] , \n[2][3][17] , \n[2][3][16] , 
        \n[2][3][15] , \n[2][3][14] , \n[2][3][13] , \n[2][3][12] , 
        \n[2][3][11] , \n[2][3][10] , \n[2][3][9] , \n[2][3][8] , \n[2][3][7] , 
        \n[2][3][6] , \n[2][3][5] , \n[2][3][4] , \n[2][3][3] , \n[2][3][2] , 
        \n[2][3][1] , \n[2][3][0] }), .w_in_v(\w[2][3][36] ), .w_in_x({
        \w[2][3][35] , \w[2][3][34] }), .w_in_y({\w[2][3][33] , \w[2][3][32] }), .w_in_data({\w[2][3][31] , \w[2][3][30] , \w[2][3][29] , \w[2][3][28] , 
        \w[2][3][27] , \w[2][3][26] , \w[2][3][25] , \w[2][3][24] , 
        \w[2][3][23] , \w[2][3][22] , \w[2][3][21] , \w[2][3][20] , 
        \w[2][3][19] , \w[2][3][18] , \w[2][3][17] , \w[2][3][16] , 
        \w[2][3][15] , \w[2][3][14] , \w[2][3][13] , \w[2][3][12] , 
        \w[2][3][11] , \w[2][3][10] , \w[2][3][9] , \w[2][3][8] , \w[2][3][7] , 
        \w[2][3][6] , \w[2][3][5] , \w[2][3][4] , \w[2][3][3] , \w[2][3][2] , 
        \w[2][3][1] , \w[2][3][0] }), .i_v(\i[2][3][36] ), .i_x({\i[2][3][35] , 
        \i[2][3][34] }), .i_y({\i[2][3][33] , \i[2][3][32] }), .i_data({
        \i[2][3][31] , \i[2][3][30] , \i[2][3][29] , \i[2][3][28] , 
        \i[2][3][27] , \i[2][3][26] , \i[2][3][25] , \i[2][3][24] , 
        \i[2][3][23] , \i[2][3][22] , \i[2][3][21] , \i[2][3][20] , 
        \i[2][3][19] , \i[2][3][18] , \i[2][3][17] , \i[2][3][16] , 
        \i[2][3][15] , \i[2][3][14] , \i[2][3][13] , \i[2][3][12] , 
        \i[2][3][11] , \i[2][3][10] , \i[2][3][9] , \i[2][3][8] , \i[2][3][7] , 
        \i[2][3][6] , \i[2][3][5] , \i[2][3][4] , \i[2][3][3] , \i[2][3][2] , 
        \i[2][3][1] , \i[2][3][0] }), .i_ack(\i_ack[2][3] ), .o_v(\o_v[2][3] ), 
        .s_out_v(\s[2][3][36] ), .s_out_x({\s[2][3][35] , \s[2][3][34] }), 
        .s_out_y({\s[2][3][33] , \s[2][3][32] }), .s_out_data({\s[2][3][31] , 
        \s[2][3][30] , \s[2][3][29] , \s[2][3][28] , \s[2][3][27] , 
        \s[2][3][26] , \s[2][3][25] , \s[2][3][24] , \s[2][3][23] , 
        \s[2][3][22] , \s[2][3][21] , \s[2][3][20] , \s[2][3][19] , 
        \s[2][3][18] , \s[2][3][17] , \s[2][3][16] , \s[2][3][15] , 
        \s[2][3][14] , \s[2][3][13] , \s[2][3][12] , \s[2][3][11] , 
        \s[2][3][10] , \s[2][3][9] , \s[2][3][8] , \s[2][3][7] , \s[2][3][6] , 
        \s[2][3][5] , \s[2][3][4] , \s[2][3][3] , \s[2][3][2] , \s[2][3][1] , 
        \s[2][3][0] }), .e_out_v(\e[2][3][36] ), .e_out_x({\e[2][3][35] , 
        \e[2][3][34] }), .e_out_y({\e[2][3][33] , \e[2][3][32] }), 
        .e_out_data({\e[2][3][31] , \e[2][3][30] , \e[2][3][29] , 
        \e[2][3][28] , \e[2][3][27] , \e[2][3][26] , \e[2][3][25] , 
        \e[2][3][24] , \e[2][3][23] , \e[2][3][22] , \e[2][3][21] , 
        \e[2][3][20] , \e[2][3][19] , \e[2][3][18] , \e[2][3][17] , 
        \e[2][3][16] , \e[2][3][15] , \e[2][3][14] , \e[2][3][13] , 
        \e[2][3][12] , \e[2][3][11] , \e[2][3][10] , \e[2][3][9] , 
        \e[2][3][8] , \e[2][3][7] , \e[2][3][6] , \e[2][3][5] , \e[2][3][4] , 
        \e[2][3][3] , \e[2][3][2] , \e[2][3][1] , \e[2][3][0] }) );
  client_SIGMA3_RATE20_VC_W3_X_W2_Y_W2_X2_Y3_D_W32_N_PACKETS128 \ys[3].xs[2].i_client  ( 
        .clk(clk), .rst(rst), .i_ack(\i_ack[2][3] ), .i_v(\i[2][3][36] ), 
        .i_x({\i[2][3][35] , \i[2][3][34] }), .i_y({\i[2][3][33] , 
        \i[2][3][32] }), .i_data({\i[2][3][31] , \i[2][3][30] , \i[2][3][29] , 
        \i[2][3][28] , \i[2][3][27] , \i[2][3][26] , \i[2][3][25] , 
        \i[2][3][24] , \i[2][3][23] , \i[2][3][22] , \i[2][3][21] , 
        \i[2][3][20] , \i[2][3][19] , \i[2][3][18] , \i[2][3][17] , 
        \i[2][3][16] , \i[2][3][15] , \i[2][3][14] , \i[2][3][13] , 
        \i[2][3][12] , \i[2][3][11] , \i[2][3][10] , \i[2][3][9] , 
        \i[2][3][8] , \i[2][3][7] , \i[2][3][6] , \i[2][3][5] , \i[2][3][4] , 
        \i[2][3][3] , \i[2][3][2] , \i[2][3][1] , \i[2][3][0] }), .o_v(
        \o_v[2][3] ), .o_x({\s[2][3][35] , \s[2][3][34] }), .o_y({
        \s[2][3][33] , \s[2][3][32] }), .o_data({\s[2][3][31] , \s[2][3][30] , 
        \s[2][3][29] , \s[2][3][28] , \s[2][3][27] , \s[2][3][26] , 
        \s[2][3][25] , \s[2][3][24] , \s[2][3][23] , \s[2][3][22] , 
        \s[2][3][21] , \s[2][3][20] , \s[2][3][19] , \s[2][3][18] , 
        \s[2][3][17] , \s[2][3][16] , \s[2][3][15] , \s[2][3][14] , 
        \s[2][3][13] , \s[2][3][12] , \s[2][3][11] , \s[2][3][10] , 
        \s[2][3][9] , \s[2][3][8] , \s[2][3][7] , \s[2][3][6] , \s[2][3][5] , 
        \s[2][3][4] , \s[2][3][3] , \s[2][3][2] , \s[2][3][1] , \s[2][3][0] })
         );
  torus_switch_X_W2_Y_W2_D_W32_X3_Y3 \ys[3].xs[3].i_torus_switch  ( .clk(clk), 
        .rst(rst), .n_in_v(\n[3][3][36] ), .n_in_x({\n[3][3][35] , 
        \n[3][3][34] }), .n_in_y({\n[3][3][33] , \n[3][3][32] }), .n_in_data({
        \n[3][3][31] , \n[3][3][30] , \n[3][3][29] , \n[3][3][28] , 
        \n[3][3][27] , \n[3][3][26] , \n[3][3][25] , \n[3][3][24] , 
        \n[3][3][23] , \n[3][3][22] , \n[3][3][21] , \n[3][3][20] , 
        \n[3][3][19] , \n[3][3][18] , \n[3][3][17] , \n[3][3][16] , 
        \n[3][3][15] , \n[3][3][14] , \n[3][3][13] , \n[3][3][12] , 
        \n[3][3][11] , \n[3][3][10] , \n[3][3][9] , \n[3][3][8] , \n[3][3][7] , 
        \n[3][3][6] , \n[3][3][5] , \n[3][3][4] , \n[3][3][3] , \n[3][3][2] , 
        \n[3][3][1] , \n[3][3][0] }), .w_in_v(\w[3][3][36] ), .w_in_x({
        \w[3][3][35] , \w[3][3][34] }), .w_in_y({\w[3][3][33] , \w[3][3][32] }), .w_in_data({\w[3][3][31] , \w[3][3][30] , \w[3][3][29] , \w[3][3][28] , 
        \w[3][3][27] , \w[3][3][26] , \w[3][3][25] , \w[3][3][24] , 
        \w[3][3][23] , \w[3][3][22] , \w[3][3][21] , \w[3][3][20] , 
        \w[3][3][19] , \w[3][3][18] , \w[3][3][17] , \w[3][3][16] , 
        \w[3][3][15] , \w[3][3][14] , \w[3][3][13] , \w[3][3][12] , 
        \w[3][3][11] , \w[3][3][10] , \w[3][3][9] , \w[3][3][8] , \w[3][3][7] , 
        \w[3][3][6] , \w[3][3][5] , \w[3][3][4] , \w[3][3][3] , \w[3][3][2] , 
        \w[3][3][1] , \w[3][3][0] }), .i_v(\i[3][3][36] ), .i_x({\i[3][3][35] , 
        \i[3][3][34] }), .i_y({\i[3][3][33] , \i[3][3][32] }), .i_data({
        \i[3][3][31] , \i[3][3][30] , \i[3][3][29] , \i[3][3][28] , 
        \i[3][3][27] , \i[3][3][26] , \i[3][3][25] , \i[3][3][24] , 
        \i[3][3][23] , \i[3][3][22] , \i[3][3][21] , \i[3][3][20] , 
        \i[3][3][19] , \i[3][3][18] , \i[3][3][17] , \i[3][3][16] , 
        \i[3][3][15] , \i[3][3][14] , \i[3][3][13] , \i[3][3][12] , 
        \i[3][3][11] , \i[3][3][10] , \i[3][3][9] , \i[3][3][8] , \i[3][3][7] , 
        \i[3][3][6] , \i[3][3][5] , \i[3][3][4] , \i[3][3][3] , \i[3][3][2] , 
        \i[3][3][1] , \i[3][3][0] }), .i_ack(\i_ack[3][3] ), .o_v(\o_v[3][3] ), 
        .s_out_v(\s[3][3][36] ), .s_out_x({\s[3][3][35] , \s[3][3][34] }), 
        .s_out_y({\s[3][3][33] , \s[3][3][32] }), .s_out_data({\s[3][3][31] , 
        \s[3][3][30] , \s[3][3][29] , \s[3][3][28] , \s[3][3][27] , 
        \s[3][3][26] , \s[3][3][25] , \s[3][3][24] , \s[3][3][23] , 
        \s[3][3][22] , \s[3][3][21] , \s[3][3][20] , \s[3][3][19] , 
        \s[3][3][18] , \s[3][3][17] , \s[3][3][16] , \s[3][3][15] , 
        \s[3][3][14] , \s[3][3][13] , \s[3][3][12] , \s[3][3][11] , 
        \s[3][3][10] , \s[3][3][9] , \s[3][3][8] , \s[3][3][7] , \s[3][3][6] , 
        \s[3][3][5] , \s[3][3][4] , \s[3][3][3] , \s[3][3][2] , \s[3][3][1] , 
        \s[3][3][0] }), .e_out_v(\e[3][3][36] ), .e_out_x({\e[3][3][35] , 
        \e[3][3][34] }), .e_out_y({\e[3][3][33] , \e[3][3][32] }), 
        .e_out_data({\e[3][3][31] , \e[3][3][30] , \e[3][3][29] , 
        \e[3][3][28] , \e[3][3][27] , \e[3][3][26] , \e[3][3][25] , 
        \e[3][3][24] , \e[3][3][23] , \e[3][3][22] , \e[3][3][21] , 
        \e[3][3][20] , \e[3][3][19] , \e[3][3][18] , \e[3][3][17] , 
        \e[3][3][16] , \e[3][3][15] , \e[3][3][14] , \e[3][3][13] , 
        \e[3][3][12] , \e[3][3][11] , \e[3][3][10] , \e[3][3][9] , 
        \e[3][3][8] , \e[3][3][7] , \e[3][3][6] , \e[3][3][5] , \e[3][3][4] , 
        \e[3][3][3] , \e[3][3][2] , \e[3][3][1] , \e[3][3][0] }) );
  client_SIGMA3_RATE20_VC_W3_X_W2_Y_W2_X3_Y3_D_W32_N_PACKETS128 \ys[3].xs[3].i_client  ( 
        .clk(clk), .rst(rst), .i_ack(\i_ack[3][3] ), .i_v(\i[3][3][36] ), 
        .i_x({\i[3][3][35] , \i[3][3][34] }), .i_y({\i[3][3][33] , 
        \i[3][3][32] }), .i_data({\i[3][3][31] , \i[3][3][30] , \i[3][3][29] , 
        \i[3][3][28] , \i[3][3][27] , \i[3][3][26] , \i[3][3][25] , 
        \i[3][3][24] , \i[3][3][23] , \i[3][3][22] , \i[3][3][21] , 
        \i[3][3][20] , \i[3][3][19] , \i[3][3][18] , \i[3][3][17] , 
        \i[3][3][16] , \i[3][3][15] , \i[3][3][14] , \i[3][3][13] , 
        \i[3][3][12] , \i[3][3][11] , \i[3][3][10] , \i[3][3][9] , 
        \i[3][3][8] , \i[3][3][7] , \i[3][3][6] , \i[3][3][5] , \i[3][3][4] , 
        \i[3][3][3] , \i[3][3][2] , \i[3][3][1] , \i[3][3][0] }), .o_v(
        \o_v[3][3] ), .o_x({\s[3][3][35] , \s[3][3][34] }), .o_y({
        \s[3][3][33] , \s[3][3][32] }), .o_data({\s[3][3][31] , \s[3][3][30] , 
        \s[3][3][29] , \s[3][3][28] , \s[3][3][27] , \s[3][3][26] , 
        \s[3][3][25] , \s[3][3][24] , \s[3][3][23] , \s[3][3][22] , 
        \s[3][3][21] , \s[3][3][20] , \s[3][3][19] , \s[3][3][18] , 
        \s[3][3][17] , \s[3][3][16] , \s[3][3][15] , \s[3][3][14] , 
        \s[3][3][13] , \s[3][3][12] , \s[3][3][11] , \s[3][3][10] , 
        \s[3][3][9] , \s[3][3][8] , \s[3][3][7] , \s[3][3][6] , \s[3][3][5] , 
        \s[3][3][4] , \s[3][3][3] , \s[3][3][2] , \s[3][3][1] , \s[3][3][0] })
         );
  TIEL U12 ( .ZN(done) );
endmodule

