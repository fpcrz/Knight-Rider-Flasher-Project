module clock_ladder
(
	input logic clk,
	input logic enable,
	output logic clk_50Hz = 1'b0,
	output logic clk_25Hz = 1'b0,
	output logic clk_12_5Hz = 1'b0,
	output logic clk_6_25Hz = 1'b0
);

	/*
		Target full period threshold for each frequency = (50MHz / Target Frequency) - 1
			Ex: (50,000,000 / 50) / 2 - 1 = 999,999
			2^20 = 1,048,576
			Required bits for 50Hz = 20
			
			Apply this to the rest of the frequencies required
	*/
	
	//Counters for each frequency
	logic [19:0] count_50 = 20'd0;
	logic [20:0] count_25 = 21'd0;
	logic [21:0] count_12_5 = 22'd0;
	logic [22:0] count_6_25 = 23'd0;
	
	always_ff @(posedge clk)begin
		if(enable)begin
			//50Hz (Toggle every 500,000 cycles)
			if (count_50 == 20'd999_999) begin
				count_50 <= 20'd0;
            clk_50Hz <= 1'b1;
        end 
		  else begin
            count_50 <= count_50 + 20'd1;
				clk_50Hz <= 1'b0;
        end

        //25Hz (Toggle every 1,000,000 cycles)
        if (count_25 >= 21'd1_999_999) begin
            count_25 <= 21'd0;
            clk_25Hz <= 1'b1;
        end 
		  else begin
            count_25 <= count_25 + 21'd1;
				clk_25Hz <= 1'b0;
        end

        //12.5 Hz (Toggle every 2,000,000 cycles)
        if (count_12_5 >= 22'd3_999_999) begin
            count_12_5 <= 22'd0;
            clk_12_5Hz <= 1'b1;
        end 
		  else begin
            count_12_5 <= count_12_5 + 22'd1;
				clk_12_5Hz <= 1'b0;
        end

        //6.25 Hz (Toggle every 4,000,000 cycles)
        if (count_6_25 >= 23'd7_999_999) begin
            count_6_25 <= 23'd0;
            clk_6_25Hz <= 1'b1;
        end 
		  else begin
            count_6_25 <= count_6_25 + 23'd1;
				clk_6_25Hz <= 1'b0;
        end
		  
		end
			
	end
	
	
endmodule