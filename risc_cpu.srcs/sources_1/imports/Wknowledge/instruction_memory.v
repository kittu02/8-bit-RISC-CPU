module instruction_memory (
    input  wire [7:0] addr,          // Address from PC
    output reg  [15:0] instruction   // 16-bit instruction output
);

    // 256 x 16-bit memory
    reg [15:0] memory [0:255];
    integer i;

    // Hardcoded program
    initial begin
        // Example dummy program

        // Address 0: LDI R1, 0  -> Initialize counter register R1 to 0
        memory[0] = 16'b0111_0001_0000_0000; 
        
        // Address 1: LDI R2, 1  -> Initialize increment register R2 to 1
        memory[1] = 16'b0111_0010_0000_0001; 
        
        // Address 2: ADD R1, R1, R2 -> R1 = R1 + R2 (Incrementing step)
        memory[2] = 16'b0001_0001_0001_0010; 
        
        // Address 3: JMP 2 -> Jump back to the ADD instruction at Address 2
        // Based on your JMP logic: [1000 | 0000 | 0000 | 0010]
        memory[3] = 16'b1000_0000_0000_0010;

        // Fill rest with NOP
        for (i = 4; i < 256; i = i + 1) 
            memory[i] = 16'b0000_0000_0000_0000;
    end

    // Asynchronous read
    always @(*) begin
        instruction = memory[addr];
    end

endmodule
