`timescale 1ns/100ps

module potential_adder (
    input wire clk,
    input wire rst,        
    input wire time_step,      
    input wire [31:0] input_weight, 
    input wire [31:0] decayed_potential,
    input wire [1:0] init_mode,
    input wire load,
    
    output reg [31:0] final_potential, 
    output reg done,
    output reg spike
);

    // Common Signals
    reg [31:0] v_threshold;
    reg start;

    reg prev_load, prev_time_step;
   

    always @(posedge clk) begin
        prev_load <= load;
        if (rst) begin
            v_threshold <= 0;
        end else if (load && !prev_load) begin
            if (init_mode == `VT) begin
                v_threshold <= input_weight;
            end
        end 
    end


    always @(posedge clk) begin
        if (rst) begin
            start <= 0;
        end else if (init_mode == `DEFAULT) begin
            prev_time_step <= time_step;
            if (time_step && !prev_time_step) begin
                start <= 1;
            end else begin
                start <= 0;
            end
        end
    end

    always @(posedge clk) begin
        if (rst) begin
            final_potential <= 0;
            spike <= 0;
            done <= 0;
        end else if(start) begin
            final_potential <= (input_weight + decayed_potential);
            spike <= ((input_weight + decayed_potential) > v_threshold);
            done <= 1;
        end else begin
            spike <= 0;
            done <= 0;
        end
    end
endmodule
