// 1x2 Decoder
`timescale 1ns / 1ps

module decoder_1to2(
    input D_in,
    output D_out0, D_out1
    );
    
    assign D_out0 = D_in;
    assign D_out1 = ~D_in;
endmodule
