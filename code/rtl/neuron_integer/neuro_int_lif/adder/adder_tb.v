`include "../utils/encording.v"
`include "potential_adder.v"
`timescale 1ns/100ps

module potential_adder_tb();
    reg clk;
    reg rst;
    reg time_step;
    reg load;
    reg [31:0] input_weight;
    reg [31:0] decayed_potential;
    reg [1:0] init_mode;
    
    wire [31:0] final_potential;
    wire done;
    wire spike;
    
    potential_adder uut (
        .clk(clk),
        .rst(rst),
        .time_step(time_step),
        .input_weight(input_weight),
        .decayed_potential(decayed_potential),
        .init_mode(init_mode),
        .load(load),
        .final_potential(final_potential),
        .done(done),
        .spike(spike)
    );
    
    // Clock Generation
    always #5 clk = ~clk;
    
    initial begin
        $dumpfile("adder_tb.vcd");
        $dumpvars(0, potential_adder_tb);

        clk = 0;
        rst = 1;
        time_step = 0;
        load = 0;
        input_weight = 32'd0;
        decayed_potential = 32'd0;
        init_mode = 3'b11;
        
        #20 rst = 0;
        
        // Initialize Parameters
        #10 load = 1; input_weight = 32'd50; init_mode = 2'b01; #10 load = 0; // Set VT
        #10 load = 0; init_mode = 2'b00; // Set Default
        
        // Test LIF Model
        #10 input_weight = 32'd25; decayed_potential = 32'd25; time_step = 1;
        #10 time_step = 0;
        #100;

        #10 input_weight = 32'd95; decayed_potential = 32'd45; time_step = 1;
        #10 time_step = 0;
        #100;

        #10 input_weight = 32'd15; decayed_potential = 32'd75; time_step = 1;
        #10 time_step = 0;
        #100;
        
        
        #50 $finish;
    end
    
    initial begin
        $monitor("Time = %0t | Input = %d | Decayed = %d | Final Potential = %d | Spike = %b | Done = %b",
                  $time, input_weight, decayed_potential, final_potential, spike, done);
    end
    
endmodule
