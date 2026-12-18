// 4-bit input 2x1 MUX
`timescale 1ns / 1ps

module mux_2to1(
    input [3:0] A, B,
    input Sel,
    output reg [3:0] MUX_OUT
    );
    
always @(*) begin
    case(Sel)
        1'b0: MUX_OUT = A;
        1'b1: MUX_OUT = B;
        default: MUX_OUT = 4'b0000;
    endcase
end
endmodule
