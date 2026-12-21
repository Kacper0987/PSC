
module GENs(
	input CLK,
	input [6:0] D ,
	input CE,
	input SEL,
	output reg Q);

wire q1;
wire q2;
PWM U1 (.CLK(CLK), .D(D), .CE(CE),.Q(q1));
SD U2 (.CLK(CLK), .D(D), .CE(CE),.Q(q2));

assign Q = SEL ? q2 : q1;
endmodule