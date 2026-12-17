`timescale 1ns/1ps
`default_nettype none

// Acts as part of the if_id pipeline register
module instr_mem (
    input logic clk,
    /* verilator lint_off UNUSEDSIGNAL */
    input logic [31:0] addr,
    /* verilator lint_off UNUSEDSIGNAL */
    output logic [31:0] instr
); 
    logic [31:0] rom [(1<<22)-1:0];

    // initial begin
    //     $readmemh("test_program.hex", rom);
    // end

    always_ff @(posedge clk) begin
        instr <= rom[addr[23:2]];
    end

endmodule
