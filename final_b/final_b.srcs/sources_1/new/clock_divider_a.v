// 100MHz to 381Hz clock divider
`timescale 1ns / 1ps

module clock_divider_a(
    input CLK, RESET,
    output clkout_a
    );
    
    reg [17:0] count;
    
always @(posedge CLK or posedge RESET) begin
    if (RESET == 1'b1)
        count <= 17'b0;
    else
        count <= count + 1; 
end

    assign clkout_a = count[17];
    
endmodule
