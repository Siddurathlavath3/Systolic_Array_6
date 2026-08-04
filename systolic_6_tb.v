`timescale 1ns / 1ps



module systolic_6_tb();


    reg clk, rst;

    // A matrix
    reg [15:0] a11,a12,a13,a14,a15,a16,
               a21,a22,a23,a24,a25,a26,
               a31,a32,a33,a34,a35,a36,
               a41,a42,a43,a44,a45,a46,
               a51,a52,a53,a54,a55,a56,
               a61,a62,a63,a64,a65,a66;

    // B matrix
    reg [15:0] b11,b12,b13,b14,b15,b16,
               b21,b22,b23,b24,b25,b26,
               b31,b32,b33,b34,b35,b36,
               b41,b42,b43,b44,b45,b46,
               b51,b52,b53,b54,b55,b56,
               b61,b62,b63,b64,b65,b66;

    // Outputs
    wire [31:0] c11,c12,c13,c14,c15,c16,
                c21,c22,c23,c24,c25,c26,
                c31,c32,c33,c34,c35,c36,
                c41,c42,c43,c44,c45,c46,
                c51,c52,c53,c54,c55,c56,
                c61,c62,c63,c64,c65,c66;

    // DUT
    systolic_6 uut(
        clk, rst,

        a11,a12,a13,a14,a15,a16,
        a21,a22,a23,a24,a25,a26,
        a31,a32,a33,a34,a35,a36,
        a41,a42,a43,a44,a45,a46,
        a51,a52,a53,a54,a55,a56,
        a61,a62,a63,a64,a65,a66,

        b11,b12,b13,b14,b15,b16,
        b21,b22,b23,b24,b25,b26,
        b31,b32,b33,b34,b35,b36,
        b41,b42,b43,b44,b45,b46,
        b51,b52,b53,b54,b55,b56,
        b61,b62,b63,b64,b65,b66,

        c11,c12,c13,c14,c15,c16,
        c21,c22,c23,c24,c25,c26,
        c31,c32,c33,c34,c35,c36,
        c41,c42,c43,c44,c45,c46,
        c51,c52,c53,c54,c55,c56,
        c61,c62,c63,c64,c65,c66
    );

    // Clock generation
    always #5 clk = ~clk;

    initial begin
        clk = 0;
        rst = 1;

        // Initialize all inputs to 0
        {a11,a12,a13,a14,a15,a16,
         a21,a22,a23,a24,a25,a26,
         a31,a32,a33,a34,a35,a36,
         a41,a42,a43,a44,a45,a46,
         a51,a52,a53,a54,a55,a56,
         a61,a62,a63,a64,a65,a66} = 0;

        {b11,b12,b13,b14,b15,b16,
         b21,b22,b23,b24,b25,b26,
         b31,b32,b33,b34,b35,b36,
         b41,b42,b43,b44,b45,b46,
         b51,b52,b53,b54,b55,b56,
         b61,b62,b63,b64,b65,b66} = 0;

        // Release reset
        #20 rst = 0;

        // =========================
        // MATRIX A
        // =========================
        a11=1;  a12=2;  a13=3;  a14=4;  a15=5;  a16=6;
        a21=7;  a22=8;  a23=9;  a24=10; a25=11; a26=12;
        a31=13; a32=14; a33=15; a34=16; a35=17; a36=18;
        a41=19; a42=20; a43=21; a44=22; a45=23; a46=24;
        a51=25; a52=26; a53=27; a54=28; a55=29; a56=30;
        a61=31; a62=32; a63=33; a64=34; a65=35; a66=36;

        // =========================
        // MATRIX B
        // =========================
        b11=1;  b12=2;  b13=3;  b14=4;  b15=5;  b16=6;
        b21=7;  b22=8;  b23=9;  b24=10; b25=11; b26=12;
        b31=13; b32=14; b33=15; b34=16; b35=17; b36=18;
        b41=19; b42=20; b43=21; b44=22; b45=23; b46=24;
        b51=25; b52=26; b53=27; b54=28; b55=29; b56=30;
        b61=31; b62=32; b63=33; b64=34; b65=35; b66=36;

        // Wait for pipeline (VERY IMPORTANT)
        #900;

        // Display outputs
        $display("\n===== OUTPUT MATRIX =====");
        $display("%d %d %d %d %d %d", c11,c12,c13,c14,c15,c16);
        $display("%d %d %d %d %d %d", c21,c22,c23,c24,c25,c26);
        $display("%d %d %d %d %d %d", c31,c32,c33,c34,c35,c36);
        $display("%d %d %d %d %d %d", c41,c42,c43,c44,c45,c46);
        $display("%d %d %d %d %d %d", c51,c52,c53,c54,c55,c56);
        $display("%d %d %d %d %d %d", c61,c62,c63,c64,c65,c66);

        #20 $finish;
    end

    // Monitor (optional)
    initial begin
        $monitor("T=%0t | c11=%d c22=%d c33=%d c66=%d",
                  $time, c11,c22,c33,c66);
    end

endmodule