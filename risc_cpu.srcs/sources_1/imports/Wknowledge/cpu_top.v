module cpu_top (
    input wire clk,
    input wire reset,
    output wire [7:0] alu_out_debug // Tied to R1 to see your counter
);

    // --- Internal Wires ---
    wire [7:0] pc_out;
    wire [15:0] instruction;
    wire [7:0] reg_data1, reg_data2;
    reg  [7:0] alu_result;
    
    // Control Signals from FSM
    reg pc_write;
    reg pc_src;
    reg reg_write;
    reg [3:0] alu_control;
    
    // --- FSM State Definitions ---
    reg [1:0] state;
    parameter FETCH     = 2'b00,
              DECODE    = 2'b01,
              EXECUTE   = 2'b10,
              WRITEBACK = 2'b11;

    // --- 1. Instantiate Program Counter ---
    program_counter PC_UNIT (
        .clk(clk),
        .reset(reset),
        .pc_write(pc_write),
        .pc_src(pc_src),
        .jump_addr(instruction[7:0]), // Jump address from lower 8 bits
        .pc_out(pc_out)
    );

    // --- 2. Instantiate Instruction Memory ---
    instruction_memory IMEM_UNIT (
        .addr(pc_out),
        .instruction(instruction)
    );

    // --- 3. Instantiate Register File ---
    register_file_16x8 REG_UNIT (
        .clk(clk),
        .reset(reset),
        .read_addr1(instruction[7:4]), // Rs
        .read_addr2(instruction[3:0]), // Rt
        .write_addr(instruction[11:8]),// Rd
        .write_data(alu_result),
        .reg_write(reg_write),
        .read_data1(reg_data1),
        .read_data2(reg_data2)
    );

    // --- 4. Control Unit & ALU Logic (FSM) ---
    always @(posedge clk or posedge reset) begin
        if (reset) begin
            state <= FETCH;
            pc_write <= 0;
            pc_src <= 0;
            reg_write <= 0;
        end else begin
            case (state)
                FETCH: begin
                    pc_write <= 0;
                    reg_write <= 0;
                    state <= DECODE;
                end

                DECODE: begin
                    // Decode Opcode [15:12]
                    alu_control <= instruction[15:12];
                    state <= EXECUTE;
                end

                EXECUTE: begin
                    // ALU Operations
                    case (instruction[15:12])
                        4'b0001: alu_result <= reg_data1 + reg_data2; // ADD
                        4'b0010: alu_result <= reg_data1 - reg_data2; // SUB
                        4'b0011: alu_result <= reg_data1 & reg_data2; // AND
                        4'b0100: alu_result <= reg_data1 | reg_data2; // OR
                        4'b0111: alu_result <= {4'b0000, instruction[3:0]}; // LDI (4-bit Imm)
                        default: alu_result <= 8'b0;
                    endcase
                    state <= WRITEBACK;
                end

                WRITEBACK: begin
                    // 1. Handle Register Writing
                    // Only write for ADD, SUB, AND, OR, LDI (Opcodes 1, 2, 3, 4, 7)
                    if (instruction[15:12] == 4'b0001 || instruction[15:12] == 4'b0010 ||
                        instruction[15:12] == 4'b0011 || instruction[15:12] == 4'b0100 ||
                        instruction[15:12] == 4'b0111) begin
                        reg_write <= 1;
                    end

                    // 2. Handle PC Update
                    pc_write <= 1;
                    if (instruction[15:12] == 4'b1000) // JMP
                        pc_src <= 1;
                    else
                        pc_src <= 0;

                    state <= FETCH;
                end
            endcase
        end
    end

    // Debug output: Using Register 1 to monitor your counter/calc
    assign alu_out_debug = REG_UNIT.registers[1];

endmodule