module seven_seg_display_controller (
    input wire clk_100mhz,    // Fast clock for multiplexing
    input wire reset,
    input wire [7:0] bin_in,  // 8-bit data from CPU (0-255)
    output reg [7:0] anode,   // AN7 to AN0
    output reg [6:0] segment  // CA to CG
);

    // --- 1. Binary to BCD Logic (Hundreds, Tens, Units) ---
    wire [3:0] hundreds = bin_in / 100;
    wire [3:0] tens     = (bin_in / 10) % 10;
    wire [3:0] units    = bin_in % 10;

    // --- 2. Multiplexing Clock (Refresh Rate ~1kHz) ---
    reg [16:0] refresh_counter; 
    always @(posedge clk_100mhz or posedge reset) begin
        if (reset) refresh_counter <= 0;
        else refresh_counter <= refresh_counter + 1;
    end
    wire [1:0] active_digit = refresh_counter[16:15]; // Switch digits
    reg [3:0] current_digit;
    // --- 3. Digit Selector (Anode Control) ---
    // Nexys 4 DDR uses Active-Low Anodes (0 = ON)
    always @(*) begin
        case(active_digit)
            2'b00: begin anode = 8'b11111101; current_digit = units;    end // AN0
            2'b01: begin anode = 8'b11111011; current_digit = tens;     end // AN1
            2'b10: begin anode = 8'b11110111; current_digit = hundreds; end // AN2
            default: begin anode = 8'b11111111; current_digit = 4'h0;   end
        endcase
    end

    // --- 4. Hex to 7-Segment Decoder (Active-Low) ---
    
    always @(*) begin
        case(current_digit)
            4'h0: segment = 7'b0000001; 4'h1: segment = 7'b1001111;
            4'h2: segment = 7'b0010010; 4'h3: segment = 7'b0000110;
            4'h4: segment = 7'b1001100; 4'h5: segment = 7'b0100100;
            4'h6: segment = 7'b0100000; 4'h7: segment = 7'b0001111;
            4'h8: segment = 7'b0000000; 4'h9: segment = 7'b0000100;
            default: segment = 7'b1111111;
        endcase
    end
endmodule