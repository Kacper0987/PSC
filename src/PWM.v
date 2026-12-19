 
module PWM(
	input CLK,
	input [6:0] D ,
	input CE,
	output reg Q);
	
reg [6:0] i	=7'd0;

always@(negedge CLK)begin
	if(CE) begin
		if(i>7'd99)begin
			i = 7'd0;
			Q <=(i<D)?1'b1:1'b0;
		end
		else begin
			i = i +1;
			Q <=((i+7'd1)<D)?1'b1:1'b0;
		end	  
		end
	end
endmodule