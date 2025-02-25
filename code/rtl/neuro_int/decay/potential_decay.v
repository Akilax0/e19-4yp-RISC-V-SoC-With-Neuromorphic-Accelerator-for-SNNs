`timescale 1ns/100ps

module potential_decay(
    input wire clk,
    input wire rst,
    input wire load,
    input wire time_step,
    input wire [2:0] mode,
    input wire [31:0] new_potential,
    output reg [31:0] output_potential_decay
);
    
    reg [31:0] membrane_potential;
    reg [31:0] calculated_potential;
    reg prev_load, prev_time_step;

    always @(posedge clk) begin
        prev_time_step <= time_step;
        if (rst) begin
            output_potential_decay <= 0;
        end else if (time_step && !prev_time_step) begin
            output_potential_decay <= calculated_potential;
        end
    end

    always @(posedge clk) begin
        if (rst) begin
            calculated_potential <= 0;
        end else if (mode == `LIF0) begin
            // Do nothing
        end else if (mode == `LIF2) begin
            calculated_potential <= {membrane_potential[31], membrane_potential[31:1]};
        end else if (mode == `LIF4) begin
            calculated_potential <= {{2{membrane_potential[31]}}, membrane_potential[31:2]};
        end else if (mode == `LIF8) begin
            calculated_potential <= {{3{membrane_potential[31]}}, membrane_potential[31:3]};
        end else if (mode == `LIF24) begin
            calculated_potential <= {membrane_potential[31], membrane_potential[31:1]} + {{2{membrane_potential[31]}}, membrane_potential[31:2]};
        end

        prev_load <= load;
        if (load && !prev_load) begin
            membrane_potential <= new_potential;
        end
    end

endmodule
