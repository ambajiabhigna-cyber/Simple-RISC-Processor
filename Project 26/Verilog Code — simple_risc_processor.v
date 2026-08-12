`timescale 1ns/1ps

module simple_risc_processor (
    input clk,
    input reset,
    output reg halted
);

    // 4 general purpose 8-bit registers
    reg [7:0] registers [0:3];

    // 256 x 8-bit memory
    reg [7:0] memory [0:255];

    // Program Counter
    reg [7:0] PC;

    // Instruction register
    reg [7:0] IR;

    // Opcode definitions
    parameter LOAD  = 8'h01;
    parameter ADD   = 8'h02;
    parameter SUB   = 8'h03;
    parameter STORE = 8'h04;
    parameter HALT  = 8'hFF;

    integer i;

    always @(posedge clk or posedge reset) begin

        if (reset) begin

            PC     <= 0;
            IR     <= 0;
            halted <= 0;

            for (i = 0; i < 4; i = i + 1)
                registers[i] <= 0;

        end

        else if (!halted) begin

            // Fetch instruction
            IR <= memory[PC];

            // Execute instruction
            case (memory[PC])

                // LOAD R0, immediate
                LOAD: begin
                    registers[memory[PC + 1]] <= memory[PC + 2];
                    PC <= PC + 3;
                end

                // ADD Rd, Rs1, Rs2
                ADD: begin
                    registers[memory[PC + 1]] <=
                        registers[memory[PC + 2]] +
                        registers[memory[PC + 3]];

                    PC <= PC + 4;
                end

                // SUB Rd, Rs1, Rs2
                SUB: begin
                    registers[memory[PC + 1]] <=
                        registers[memory[PC + 2]] -
                        registers[memory[PC + 3]];

                    PC <= PC + 4;
                end

                // STORE Rs, address
                STORE: begin
                    memory[memory[PC + 2]] <=
                        registers[memory[PC + 1]];

                    PC <= PC + 3;
                end

                // Stop processor
                HALT: begin
                    halted <= 1;
                end

                default: begin
                    PC <= PC + 1;
                end

            endcase
        end
    end

endmodule