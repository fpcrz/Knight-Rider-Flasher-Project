module binary2ten
(
	input logic [3:0] count,
	output logic [9:0] leds
);

	always_comb begin
		case(count)
			4'b0000: leds = 10'b0000000001; //0
			4'b0001: leds = 10'b0000000010; //1
			4'b0010: leds = 10'b0000000100; //2
			4'b0011: leds = 10'b0000001000; //3
			4'b0100: leds = 10'b0000010000; //4
			4'b0101: leds = 10'b0000100000; //5
			4'b0110: leds = 10'b0001000000; //6
			4'b0111: leds = 10'b0010000000; //7
			4'b1000: leds = 10'b0100000000; //8
			4'b1001: leds = 10'b1000000000; //9
			default: leds = 10'b0000000000; //All LEDs are off
		endcase
	end

endmodule