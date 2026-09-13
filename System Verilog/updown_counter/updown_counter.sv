module updown_counter
(
	input logic clk,
	input logic enable,
	input logic count_up,
	output logic [3:0] count = 4'd0

);
	
	
	always_ff @(posedge clk)begin
		if(enable)begin
			if(count_up)begin
				count <= count + 4'd1;
			end
			
			else begin
			count <= count - 4'd1;
			end
			
		end
		
	
	end


endmodule