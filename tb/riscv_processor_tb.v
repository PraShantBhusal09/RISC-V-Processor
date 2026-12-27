`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/26/2026 10:03:31 PM
// Design Name: 
// Module Name: riscv_processor_tb
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Createds
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////


module riscv_processor_tb;

    reg        clk;
    reg        clk_en;
    reg        rst;               // active-low reset
    reg  [4:0] debug_reg_addr;

    wire [31:0] pc_out;
    wire [31:0] instruction_out;
    wire [31:0] alu_result_out;
    wire [31:0] write_data_out;
    wire [31:0] debug_reg_data;
    wire [31:0] debug_pc_next;

    integer errors;

    // DUT
    riscv_processor dut(
        .clk(clk),
        .rst(rst),
        .pc_out(pc_out),
        .instruction_out(instruction_out),
        .alu_result_out(alu_result_out),
        .write_data_out(write_data_out),
        .debug_reg_addr(debug_reg_addr),
        .debug_reg_data(debug_reg_data),
        .debug_pc_next(debug_pc_next)
    );

    // Clock generation (20 ns period, can be stopped)
    always #10 if (clk_en) clk = ~clk;

    // Register checking task
    task check_reg;
        input [4:0]  reg_num;
        input [31:0] expected;
        begin
            debug_reg_addr = reg_num;
            #10;

            if (debug_reg_data !== expected) begin
                $display("FAIL: x%0d Expected=%h Actual=%h",
                         reg_num, expected, debug_reg_data);
                errors = errors + 1;
            end
            else begin
                $display("PASS: x%0d = %h", reg_num, debug_reg_data);
            end
        end
    endtask

    // Debug monitor (top-level ports only)
    always @(posedge clk) begin
        if (rst) begin
            $display("T=%0t pc=%h next=%h instr=%h alu=%h wd=%h",
                     $time, pc_out, debug_pc_next, instruction_out,
                     alu_result_out, write_data_out);
        end
    end

    // Main test
    initial begin
        clk            = 0;
        clk_en         = 1;
        rst            = 0;
        errors         = 0;
        debug_reg_addr = 0;

        // Hold reset past the 100 ns global set/reset period
        #120;

        // Release reset away from the active clock edge
        @(negedge clk);
        rst = 1;

        // Execute 8 instructions
        repeat (8) @(posedge clk);

        // Stop the clock so the registers don't change during checks
        @(negedge clk);
        clk_en = 0;

        $display("\nPROCESSOR TEST RESULTS");

        check_reg(5'd1, 32'd5);
        check_reg(5'd2, 32'd10);
        check_reg(5'd3, 32'd15);
        check_reg(5'd4, 32'd25);
        check_reg(5'd5, 32'hFFFFFFFB);

        if (errors == 0)
            $display("\nALL TESTS PASSED!");
        else
            $display("\nTESTS FAILED: %0d errors", errors);

        $finish;
    end

endmodule



