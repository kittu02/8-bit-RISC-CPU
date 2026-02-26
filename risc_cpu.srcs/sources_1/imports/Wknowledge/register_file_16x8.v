module register_file_16x8 (
    input wire clk,
    input wire reset,

    // Read port 1
    input wire [3:0] read_addr1,
    output wire [7:0] read_data1,

    // Read port 2
    input wire [3:0] read_addr2,
    output wire [7:0] read_data2,
  	

    // Write port
    input wire [3:0] write_addr,
    input wire [7:0] write_data,
    input wire reg_write
);

    // 16 registers, 8-bit each
    reg [7:0] registers [0:15];

    integer i;
    // Synchronous write + reset
    always @(posedge clk or posedge reset) begin
        if (reset) begin
            for (i = 0; i < 16; i = i + 1)
                registers[i] <= 8'b0;
        end
        else begin
            if (reg_write && (write_addr != 4'b0000))
                registers[write_addr] <= write_data;
        end
    end

    // Asynchronous read
    assign read_data1 = registers[read_addr1];
    assign read_data2 = registers[read_addr2];

endmodule
