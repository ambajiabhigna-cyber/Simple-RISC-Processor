`timescale 1ns/1ps

module simple_risc_processor_tb;

    reg clk;
    reg reset;

    wire halted;

    simple_risc_processor uut (
        .clk(clk),
        .reset(reset),
        .halted(halted)
    );

    // Clock generation
    always #5 clk = ~clk;

    initial begin

        // Initialize clock and reset
        clk = 0;
        reset = 1;

        #10;

        reset = 0;

        // --------------------------------
        // Program
        // --------------------------------

        // LOAD R0, 10
        uut.memory[0] = 8'h01;
        uut.memory[1] = 8'h00;
        uut.memory[2] = 8'd10;

        // LOAD R1, 20
        uut.memory[3] = 8'h01;
        uut.memory[4] = 8'h01;
        uut.memory[5] = 8'd20;

        // ADD R2, R0, R1
        uut.memory[6] = 8'h02;
        uut.memory[7] = 8'h02;
        uut.memory[8] = 8'h00;
        uut.memory[9] = 8'h01;

        // SUB R3, R2, R0
        uut.memory[10] = 8'h03;
        uut.memory[11] = 8'h03;
        uut.memory[12] = 8'h02;
        uut.memory[13] = 8'h00;

        // STORE R2, 100
        uut.memory[14] = 8'h04;
        uut.memory[15] = 8'h02;
        uut.memory[16] = 8'd100;

        // HALT
        uut.memory[17] = 8'hFF;

        // Wait for processor to finish
        wait(halted);

        #10;

        // Display results
        $display("-----------------------------------");
        $display(" SIMPLE RISC PROCESSOR SIMULATION");
        $display("-----------------------------------");

        $display("R0 = %d", uut.registers[0]);
        $display("R1 = %d", uut.registers[1]);
        $display("R2 = %d", uut.registers[2]);
        $display("R3 = %d", uut.registers[3]);

        $display("Memory[100] = %d", uut.memory[100]);

        $display("-----------------------------------");

        $finish;

    end

    // Generate waveform
    initial begin
        $dumpfile("simulation.vcd");
        $dumpvars(0, simple_risc_processor_tb);
    end

endmodule