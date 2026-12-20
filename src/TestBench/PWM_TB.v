//-----------------------------------------------------------------------------
//
// Title       : PWM_tb
// Design      : ProjectGen
// Author      : kacperman3@gmail.com
// Company     : agh
//
//-----------------------------------------------------------------------------
//
// File        : PWM_TB.v
// Generated   : Sat Dec 19 22:21:11 2026
// From        : C:\Users\kacpe\Documents\GitHub\PSCProjekt\src\TestBench\PWM_TB_settings.txt
// By          : tb_verilog.pl ver. ver 1.2s
//
//-----------------------------------------------------------------------------
//
// Description : 
//
//-----------------------------------------------------------------------------

`timescale 1ns / 1ps
module PWM_tb;


// Internal signals declarations:
reg CLK;
reg [6:0]D;
reg CE;
wire Q;



// Unit Under Test port map
	PWM UUT (
		.CLK(CLK),
		.D(D),
		.CE(CE),
		.Q(Q));

initial
	$monitor($realtime,,"ps %h %h %h %h ",CLK,D,CE,Q);
	  initial begin
        CLK = 1'b0;
        forever #1 CLK = ~CLK;
    end
    initial begin
        CE = 1'b0;
        D  = 7'd0;
        #20;
        CE = 1'b1;
        D  = 7'd0;
        #1000;
        D = 7'd25;
        #1000;
        D = 7'd50;
        #1000;	   
        D = 7'd100;
        #1000;
		CE = 1'b0;
        #200;
        $finish;
    end
endmodule
