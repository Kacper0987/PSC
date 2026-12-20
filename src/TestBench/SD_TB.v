//-----------------------------------------------------------------------------
//
// Title       : SD_tb
// Design      : ProjectGen
// Author      : kacperman3@gmail.com
// Company     : agh
//
//-----------------------------------------------------------------------------
//
// File        : SD_TB.v
// Generated   : Sun Dec 20 22:41:42 2026
// From        : C:\Users\kacpe\Documents\GitHub\PSCProjekt\src\TestBench\SD_TB_settings.txt
// By          : tb_verilog.pl ver. ver 1.2s
//
//-----------------------------------------------------------------------------
//
// Description : 
//
//-----------------------------------------------------------------------------

`timescale 1ns / 1ps

module SD_tb;

    reg CLK = 0;
    reg [6:0] D = 0;
    reg CE = 0;
    wire Q;

    SD UUT (
        .CLK(CLK),
        .D(D),
        .CE(CE),
        .Q(Q)
    );
    always #1 CLK = ~CLK;

    initial begin
        #20;
        CE = 1;
        D = 7'd25;  #200;
        D = 7'd50;  #200;
        D = 7'd75;  #200;
        D = 7'd100; #200;
        D = 7'd0;   #200;
        CE = 0;
        D = 7'd50;  #100
        $finish;
    end

endmodule