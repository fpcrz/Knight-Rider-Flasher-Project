module updown_counter
(
	input logic clk,
	input logic enable,
	output logic [3:0] count = 4'd0

);
	logic direction = 1'b1; //1 is up, 0 is down
	
	always_ff @(posedge clk)begin
		if(enable)begin
			if(direction && count < 4'd9)begin
				count <= count + 4'd1;
			end
			
			else if(count == 4'd9)begin
				direction <= 1'b0;
				count <= count - 4'd1;
			end
			
			else if(direction == 1'b0 && count > 4'd0)begin
				count <= count - 4'd1;
			end
			
			else if(count == 4'd0)begin
				direction <= 1'b1;
				count <= count + 4'd1;
			end
			
		end
		
	
	end


endmodule