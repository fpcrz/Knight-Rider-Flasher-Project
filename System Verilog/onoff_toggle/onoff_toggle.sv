module onoff_toggle
(
	input logic key,
	input logic clk,
	output logic enable = 1'b0
);

	logic key_sync_0 = 1'b1;
	logic key_sync_1 = 1'b1;
	
	always_ff @(posedge clk)begin
		key_sync_0 <= key;
		key_sync_1 <= key_sync_0;
		
		if(key_sync_0 == 1'b0 && key_sync_1 == 1'b1)begin
			enable <= ~enable;
		end
	
	end

endmodule