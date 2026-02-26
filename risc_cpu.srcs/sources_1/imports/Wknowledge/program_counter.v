module program_counter (
    input  wire        clk,
    input  wire        reset,
    input  wire        pc_write,      // Enable PC update
    input  wire        pc_src,        // 0 = PC+1, 1 = Jump
    input  wire [7:0]  jump_addr,     // Jump address
    output reg  [7:0]  pc_out         // Current address
);

    always @(posedge clk or posedge reset) begin
        if (reset)
            pc_out <= 8'b00000000;      // Start from address 0
        else if (pc_write) begin
            if (pc_src)
                pc_out <= jump_addr;    // Jump to new address
            else
                pc_out <= pc_out + 1;   // Normal sequential execution
        end
    end

endmodule
