`timescale 1ns / 1ps


module systolic_6(
 input clk, rst,

   input [15:0] a11,a12,a13,a14,a15,a16,
                 a21,a22,a23,a24,a25,a26,
                 a31,a32,a33,a34,a35,a36,
                 a41,a42,a43,a44,a45,a46,
                 a51,a52,a53,a54,a55,a56,
                 a61,a62,a63,a64,a65,a66,
                 
    input [15:0] b11,b12,b13,b14,b15,b16,
                 b21,b22,b23,b24,b25,b26,
                 b31,b32,b33,b34,b35,b36,
                 b41,b42,b43,b44,b45,b46,
                 b51,b52,b53,b54,b55,b56,
                 b61,b62,b63,b64,b65,b66,
                 
    output [31:0] c11,c12,c13,c14,c15,c16,
                  c21,c22,c23,c24,c25,c26,
                  c31,c32,c33,c34,c35,c36,
                  c41,c42,c43,c44,c45,c46,
                  c51,c52,c53,c54,c55,c56,
                  c61,c62,c63,c64,c65,c66
);

// Internal wires
wire [15:0] aw_1,aw_2,aw_3,aw_4,aw_5,aw_6,aw_7,aw_8,aw_9,aw_10,
            aw_11,aw_12,aw_13,aw_14,aw_15,aw_16,aw_17,aw_18,aw_19,aw_20,
            aw_21,aw_22,aw_23,aw_24,aw_25,aw_26,aw_27,aw_28,aw_29,aw_30;

wire [15:0] bw_1,bw_2,bw_3,bw_4,bw_5,bw_6,bw_7,bw_8,bw_9,bw_10,
            bw_11,bw_12,bw_13,bw_14,bw_15,bw_16,bw_17,bw_18,bw_19,bw_20,
            bw_21,bw_22,bw_23,bw_24,bw_25,bw_26,bw_27,bw_28,bw_29,bw_30;

wire [15:0] A_in1,A_in2,A_in3,A_in4,A_in5,A_in6;
wire [15:0] A_ind2,A_ind3,A_ind33,A_ind4,A_ind44,A_ind444,A_ind5,A_ind55,A_ind555,A_ind5555,
            A_ind6,A_ind66,A_ind666,A_ind6666,A_ind66666;

wire [15:0] B_in1,B_in2,B_in3,B_in4,B_in5,B_in6;
wire [15:0] B_ind2,B_ind3,B_ind33,B_ind4,B_ind44,B_ind444,B_ind5,B_ind55,B_ind555,B_ind5555,
            B_ind6,B_ind66,B_ind666,B_ind6666,B_ind66666;

// dummy output wires
wire [15:0] d1,d2,d3,d4,d5,d6,d7,d8,d9,d10,d11,d12;

input_sequencer ISRow_1(clk,rst,a11,a12,a13,a14,a15,a16,A_in1);

input_sequencer ISCol_1(clk,rst,b11,b21,b31,b41,b51,b61,B_in1);

// MAC1
MAC M1(clk,rst,A_in1,B_in1,aw_1,bw_1,c11);

// B column2 with delay
input_sequencer ISCol_2(clk,rst,b12,b22,b32,b42,b52,b62,B_in2);
d_16 D1(clk,rst,B_in2,B_ind2);

// MAC2
MAC M2(clk,rst,aw_1,B_ind2,aw_2,bw_2,c12);

// B column3 with delay
input_sequencer ISCol_3(clk,rst,b13,b23,b33,b43,b53,b63,B_in3);
d_16 D2(clk,rst,B_in3,B_ind3);
d_16 D3(clk,rst,B_ind3,B_ind33);

// MAC3
MAC M3(clk,rst,aw_2,B_ind33,aw_3,bw_3,c13);

//B column4 
input_sequencer ISCol_4(clk,rst,b14,b24,b34,b44,b54,b64,B_in4);
d_16 D10(clk,rst,B_in4,B_ind4);
d_16 D11(clk,rst,B_ind4,B_ind44);
d_16 D12(clk,rst,B_ind44,B_ind444);

// MAC4
MAC M4(clk,rst,aw_3,B_ind444,aw_4,bw_4,c14);

// B column5 with delay
input_sequencer ISCol5(clk,rst,b15,b25,b35,b45,b55,b65,B_in5);
d_16 D13(clk,rst,B_in5,B_ind5);
d_16 D14(clk,rst,B_ind5,B_ind55);
d_16 D15(clk,rst,B_ind55,B_ind555);
d_16 D16(clk,rst,B_ind555,B_ind5555);
// MAC5
MAC M5(clk,rst,aw_4,B_ind5555,aw_5,bw_5,c15);

// B column5 with delay
input_sequencer ISCol_6(clk,rst,b16,b26,b36,b46,b56,b66,B_in6);
d_16 D17(clk,rst,B_in6,B_ind6);
d_16 D18(clk,rst,B_ind6,B_ind66);
d_16 D19(clk,rst,B_ind66,B_ind666);
d_16 D20(clk,rst,B_ind666,B_ind6666);
d_16 D21(clk,rst,B_ind6666,B_ind66666);
// MAC6
MAC M6(clk,rst,aw_5,B_ind66666,d1,bw_6,c16);

// A Row2 

input_sequencer ISRow_2(clk,rst,a21,a22,a23,a24,a25,a26,A_in2);
d_16 D22(clk,rst,A_in2,A_ind2);

// MAC7
MAC M7(clk,rst,A_ind2,bw_1,aw_6,bw_7,c21);


// MAC8
MAC M8(clk,rst,aw_6,bw_2,aw_7,bw_8,c22);

// MAC9
MAC M9(clk,rst,aw_7,bw_3,aw_8,bw_9,c23);

// MAC10
MAC M10(clk,rst,aw_8,bw_4,aw_9,bw_10,c24);


// MAC11
MAC M11(clk,rst,aw_9,bw_5,aw_10,bw_11,c25);

// MAC12
MAC M12(clk,rst,aw_10,bw_6,d2,bw_12,c26);

// A Row3

input_sequencer ISRow_3(clk,rst,a31,a32,a33,a34,a35,a36,A_in3);
d_16 D24(clk,rst,A_in3,A_ind3);
d_16 D25(clk,rst,A_ind3,A_ind33);
// MAC13
MAC M13(clk,rst,A_ind33,bw_7,aw_11,bw_13,c31);

// MAC14
MAC M14(clk,rst,aw_11,bw_8,aw_12,bw_14,c32);

// MAC15
MAC M15(clk,rst,aw_12,bw_9,aw_13,bw_15,c33);

// MAC16
MAC M16(clk,rst,aw_13,bw_10,aw_14,bw_16,c34);

// MAC17
MAC M17(clk,rst,aw_14,bw_11,aw_15,bw_17,c35);

// MAC18
MAC M18(clk,rst,aw_15,bw_12,d3,bw_18,c36);

// A Row4

input_sequencer ISRow_4(clk,rst,a41,a42,a43,a44,a45,a46,A_in4);
d_16 D26(clk,rst,A_in4,A_ind4);
d_16 D27(clk,rst,A_ind4,A_ind44);
d_16 D28(clk,rst,A_ind44,A_ind444);
// MAC19
MAC M19(clk,rst,A_ind444,bw_13,aw_16,bw_19,c41);

// MAC20
MAC M20(clk,rst,aw_16,bw_14,aw_17,bw_20,c42);

// MAC21
MAC M21(clk,rst,aw_17,bw_15,aw_18,bw_21,c43);

// MAC22
MAC M22(clk,rst,aw_18,bw_16,aw_19,bw_22,c44);

// MAC23
MAC M23(clk,rst,aw_19,bw_17,aw_20,bw_23,c45);

// MAC24
MAC M24(clk,rst,aw_20,bw_18,d4,bw_24,c46);

// A Row5

input_sequencer ISRow_5(clk,rst,a51,a52,a53,a54,a55,a56,A_in5);
d_16 D29(clk,rst,A_in5,A_ind5);
d_16 D30(clk,rst,A_ind5,A_ind55);
d_16 D31(clk,rst,A_ind55,A_ind555);
d_16 D32(clk,rst,A_ind555,A_ind5555);

// MAC25
MAC M25(clk,rst,A_ind5555,bw_19,aw_21,bw_25,c51);

// MAC25
MAC M26(clk,rst,aw_21,bw_20,aw_22,bw_26,c52);

// MAC27
MAC M27(clk,rst,aw_22,bw_21,aw_23,bw_27,c53);

// MAC28
MAC M28(clk,rst,aw_23,bw_22,aw_24,bw_28,c54);

// MAC29
MAC M29(clk,rst,aw_24,bw_23,aw_25,bw_29,c55);

// MAC30
MAC M30(clk,rst,aw_25,bw_24,d5,bw_30,c56);

// A Row6

input_sequencer ISRow_6(clk,rst,a61,a62,a63,a64,a65,a66,A_in6);
d_16 D33(clk,rst,A_in6,A_ind6);
d_16 D34(clk,rst,A_ind6,A_ind66);
d_16 D35(clk,rst,A_ind66,A_ind666);
d_16 D36(clk,rst,A_ind666,A_ind6666);
d_16 D37(clk,rst,A_ind6666,A_ind66666);

// MAC31
MAC M31(clk,rst,A_ind66666,bw_25,aw_26,d6,c61);

// MAC32
MAC M32(clk,rst,aw_26,bw_26,aw_27,d7,c62);

// MAC33
MAC M33(clk,rst,aw_27,bw_27,aw_28,d8,c63);

// MAC34
MAC M34(clk,rst,aw_28,bw_28,aw_29,d9,c64);

// MAC35
MAC M35(clk,rst,aw_29,bw_29,aw_30,d10,c65);


// MAC36
MAC M36(clk,rst,aw_30,bw_30,d11,d12,c66);

endmodule


//Input sequencer
module input_sequencer (
    input clk,
    input rst,
    input [15:0] in0, in1, in2,in3, in4, in5,
    output reg [15:0] data_out
);

reg [2:0] state;

always @(posedge clk or posedge rst) begin
    if (rst) begin
        state <= 3'b000;
        data_out <= 0;
    end else begin
        case(state)
            3'b000: begin 
            data_out <= in0;
            state <= 3'b001; 
            end
            3'b001: begin 
            data_out <= in1; 
            state <= 3'b010; 
            end
            3'b010: begin 
            data_out <= in2; 
            state <= 3'b011; 
            end
            
            3'b011: begin 
            data_out <= in3; 
            state <= 3'b100; 
            end
            
            3'b100: begin 
            data_out <= in4; 
            state <= 3'b101; 
            end
            
            3'b101: begin 
            data_out <= in5; 
            state <= 3'b110; 
            end
            
            3'b110: begin 
            data_out <= 16'd0; 
            state <= 3'b110; 
            end 
        endcase
    end
end

endmodule

//MAC unit
module MAC(
    input clk,
    input rst,
    input [15:0] A,
    input [15:0] B,
    output [15:0] X,
    output [15:0] Y,
    output reg [31:0] C
);

reg [15:0] reg_A, reg_B;

always @(posedge clk or posedge rst) begin
    if (rst) begin
        reg_A <= 0;
        reg_B <= 0;
        C <= 0;
    end else begin
        reg_A <= A;        
        reg_B <= B;         
        C <= C + (A * B);   
    end
end

assign X = reg_A;
assign Y = reg_B;

endmodule

//16-Bit Flip Flop
module d_16(clk,rst,d,q);
input clk,rst;
input [15:0] d;
output reg [15:0] q;

always @(posedge clk or posedge rst)
begin
    if(rst)
        q <= 0;
    else
        q <= d;
end

endmodule