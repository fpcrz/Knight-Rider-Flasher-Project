module KnightRiderFlasher
(
	input logic clk,
	input logic key1,
	input logic key2,
	output logic [9:0] LEDR,
	output logic [6:0] HEX0
);

	//Declaring internal nodes
	logic enable; //Determines if on or off
	logic clk_50Hz, clk_25Hz, clk_12_5Hz, clk_6_25Hz; //Output frequencies
	logic [1:0] rate; //Picks the rate going into rate_mux
	logic rate_sig; //This is the frequency that feeds the updown_counter
	logic [3:0] count; //Current binary number
	logic count_up; // Determines direction LEDs turn on
	
onoff_toggle onoff_toggle_inst
(
	.key(key1) ,	// input  key_sig
	.clk(clk) ,	// input  clk_sig
	.enable(enable) 	// output  enable_sig
);

clock_ladder clock_ladder_inst
(
	.clk(clk) ,	// input  clk_sig
	.enable(enable) ,	// input  enable_sig
	.clk_50Hz(clk_50Hz) ,	// output  clk_50Hz_sig
	.clk_25Hz(clk_25Hz) ,	// output  clk_25Hz_sig
	.clk_12_5Hz(clk_12_5Hz) ,	// output  clk_12_5Hz_sig
	.clk_6_25Hz(clk_6_25Hz) 	// output  clk_6_25Hz_sig
);

rate_control rate_control_inst
(
	.clk(clk) ,	// input  clk_sig
	.key(key2) ,	// input  key_sig
	.state(rate) 	// output [1:0] state_sig
);

rate_mux rate_mux_inst
(
	.clk_50Hz(clk_50Hz) ,	// input  clk_50Hz_sig
	.clk_25Hz(clk_25Hz) ,	// input  clk_25Hz_sig
	.clk_12_5Hz(clk_12_5Hz) ,	// input  clk_12_5Hz_sig
	.clk_6_25Hz(clk_6_25Hz) ,	// input  clk_6_25Hz_sig
	.rate(rate) ,	// input [1:0] rate_sig
	.rate_sig(rate_sig) 	// output  rate_sig_sig
);

reverse_logic reverse_logic_inst
(
	.clk(clk) ,	// input  clk_sig
	.enable(enable) ,	// input  enable_sig
	.count(count) ,	// input [3:0] count_sig
	.count_up(count_up) 	// output  count_up_sig
);

updown_counter updown_counter_inst
(
	.clk(clk) ,	// input  clk_sig
	.rate_mux_sig(rate_sig) ,	// input  rate_mux_sig_sig
	.count_up(count_up) ,	// input  count_up_sig
	.count(count) 	// output [3:0] count_sig
);

binary2ten binary2ten_inst
(
	.count(count) ,	// input [3:0] count_sig
	.leds(LEDR) 	// output [9:0] leds_sig
);

binary2seven binary2seven_inst
(
	.w(count[3]) ,	// input  w_sig
	.x(count[2]) ,	// input  x_sig
	.y(count[1]) ,	// input  y_sig
	.z(count[0]) ,	// input  z_sig
	.a(HEX0[0]) ,	// output  a_sig
	.b(HEX0[1]) ,	// output  b_sig
	.c(HEX0[2]) ,	// output  c_sig
	.d(HEX0[3]) ,	// output  d_sig
	.e(HEX0[4]) ,	// output  e_sig
	.f(HEX0[5]) ,	// output  f_sig
	.g(HEX0[6]) 	// output  g_sig
);

endmodule
