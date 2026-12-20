 
module SD(
	input CLK,
	input [6:0] D ,
	input CE,
	output reg Q);
	
reg [6:0] acc =7'd0;
wire [7:0] sum = acc +D;
always@(negedge CLK)begin	
	
	if(CE) begin
		if(sum>=8'd100)begin
			acc <= sum- 8'd100;
			Q <=1'b1;
		end
		else begin			
			acc <= sum[6:0];
			Q <=1'b0;
		end	  
		end
	end
endmodule	   
