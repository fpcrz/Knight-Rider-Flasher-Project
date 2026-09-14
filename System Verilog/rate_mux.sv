module rate_mux
(
	input logic clk_50Hz,
	input logic clk_25Hz,
	input logic clk_12_5Hz,
	input logic clk_6_25Hz,
	input logic [1:0] rate,
	output logic rate_sig
);

	always_comb begin
	
		case(rate)
			2'b00: rate_sig = clk_50Hz;
			2'b01: rate_sig = clk_25Hz;
			2'b10: rate_sig = clk_12_5Hz;
			2'b11: rate_sig = clk_6_25Hz;
		endcase
		
	end

endmodule