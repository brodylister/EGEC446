`timescale 1ns / 1ps

module counter(
    input CLK, RESET,
    output reg [3:0] num,
    output reg Q
    );
    
    reg [3:0] PS;
    reg [3:0] NS;
    
    parameter S0 = 4'b0000, S1 = 4'b0001, S2 = 4'b0010, S3 = 4'b0011, S4 = 4'b0100, 
              S5 = 4'b0101, S6 = 4'b0110, S7 = 4'b0111, S8 = 4'b1000, S9 = 4'b1001;
    
always @(posedge CLK or posedge RESET) begin
    if (RESET == 1'b1) begin
        PS <= S0;
        Q <= 1'b0;
    end
    else begin
        PS <= NS;
        Q <= (PS == S9);
    end
end


always @(PS) begin
    case (PS)
        S0: begin
            num = 4'b0000; 
            NS = S1;
            end
        S1: begin
            num = 4'b0001;
            NS = S2;
            end
        S2: begin
            num = 4'b0010;
            NS = S3;
            end
        S3: begin
            num = 4'b0011;
            NS = S4;
            end
        S4: begin
            num = 4'b0100;
            NS = S5;
            end
        S5: begin
            num = 4'b0101;
            NS = S6;
            end
        S6: begin
            num = 4'b0110;
            NS = S7;
            end
        S7: begin
            num = 4'b0111;
            NS = S8;
            end
        S8: begin
            num = 4'b1000;
            NS = S9;
            end
        S9: begin
            num = 4'b1001;
            NS = S0;
            end
        default: begin
            num = 4'b0000;
            NS = S0;
            end                                                                            
    endcase
end
endmodule
