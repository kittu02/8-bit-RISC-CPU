module fpga_wrapper (
    input  wire       CLOCK_100, // 100MHz On-board Crystal
    input  wire       CPU_RESET, // Pushbutton (Active Low usually)
    output wire [7:0] LED_OUT,   // 8 LEDs to show R1
    output wire [7:0] AN, 
    output wire [6:0] SEG   
);

    // --- Clock Divider ---
    reg [25:0] clk_count;
    wire slow_clk;

    always @(posedge CLOCK_100 or negedge CPU_RESET) begin
        if (!CPU_RESET)
            clk_count <= 26'b0;
        else
            clk_count <= clk_count + 1;
    end

    // Use the 25th bit as our CPU clock (approx 1.5Hz)
    assign slow_clk = clk_count[25];

    // --- CPU Instantation ---
    // This connects your cpu_top to the physical pins
    cpu_top my_cpu (
        .clk(slow_clk),
        .reset(!CPU_RESET),      // Invert if your button is Active Low
        .alu_out_debug(LED_OUT)  // Maps R1 directly to LEDs
    );

    seven_seg_display_controller display_unit (
        .clk_100mhz(CLOCK_100),
        .reset(!CPU_RESET),
        .bin_in(LED_OUT), // Output from your CPU R1
        .anode(AN),       // Connect to XDC
        .segment(SEG)     // Connect to XDC
    );
endmodule