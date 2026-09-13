module reverse_logic
(
	input logic clk,
	input enable,
	input logic [3:0] count,
	output logic count_up = 1'b1
);

	always_ff @(posedge clk) begin
		if(enable)begin
			if(count == 4'd8 && count_up)begin
				count_up <= 1'b0;
			end
			else if(count == 4'd1 && !count_up)begin
				count_up <= 1'b1;
			end
		end
	
	end

endmodule