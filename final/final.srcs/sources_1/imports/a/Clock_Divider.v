// 100Mhz to 1Hz clock divider

`timescale 1ns / 1ps

module clock_divider(
    input CLK, RESET,
    output clkout
    );
    
    reg [25:0] count = 1;
    reg clk_toggle = 0;
    
always @(posedge CLK or posedge RESET) begin
    if (RESET == 1'b1) begin
        count <= 1;
        clk_toggle <= 0;
    end
    else if (count == 50000000) begin
        count <= 1;
        clk_toggle <= ~clk_toggle;
    end
    else
        count <= count + 1;    
end

    assign clkout = clk_toggle;
    
endmodule
