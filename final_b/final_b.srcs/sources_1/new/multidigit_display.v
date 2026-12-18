`timescale 1ns / 1ps

module multidigit_display(
    input CLK, RESET,
    output [7:0] Anode,
    output [6:0] display
    );
    
    wire N_Clk1;
    wire N_Clk2;
    wire [3:0] In_0;
    wire [3:0] In_1;
    wire Q_out;
    wire [3:0] binary;
    wire AN0;
    wire AN1;
    
    assign Anode = {6'b111111, AN1, AN0};
    
    clock_divider_a CLK1 (
       .CLK(CLK),
       .RESET(1'b0),
       .clkout_a(N_Clk1)
    );
    
    clock_divider_b CLK2 (
        .CLK(CLK),
        .RESET(RESET),
        .clkout_b(N_Clk2)
    );
    
    counter ONES (
        .CLK(N_Clk2),
        .RESET(RESET),
        .num(In_0),
        .Q(Q_out)
    );
    
    counter TENS (
        .CLK(Q_out),
        .RESET(RESET),
        .num(In_1),
        .Q()
    );
    
    mux_2to1 MUX0 (
        .A(In_0),
        .B(In_1),
        .Sel(N_Clk1),
        .MUX_OUT(binary)
    );
    
    decoder_1to2 DEC0 (
        .D_in(N_Clk1),
        .D_out0(AN0),
        .D_out1(AN1)
    );
    
    binary_to_7segment seg_display(
        .count(binary),
        .display(display)
    );
endmodule
