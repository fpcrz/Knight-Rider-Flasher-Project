module rate_control

(
	input logic clk,
	input logic key,
	output logic [1:0] state = 2'b00
);

	/*
		S0 = 50 MHz
		S1 = 25 MHz
		S2 = 12.5 MHz
		S3 = 6.25 MHz
	*/
	
	parameter S0 = 2'b00, S1 = 2'b01, S2 = 2'b10, S3 = 2'b11;
	logic key_sync_0 = 1'b1;
	logic key_sync_1 = 1'b1;
	
	always_ff @(posedge clk)begin
	
		key_sync_0 <= key;
		key_sync_1 <= key_sync_0;
		
		if(key_sync_0 == 1'b0 && key_sync_1 == 1'b1)begin
			
			case(state)
				S0: state <= S1;	
				S1: state <= S2;	
				S2: state <= S3;	
				S3: state <= S0;	
				default: state <= S0;
			endcase
		end
	
	end
	
endmodule