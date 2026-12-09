`timescale 1ns / 1ps

module counter(clk,reset,out,ceiling);
    parameter size = 8;
    input [size-1:0]ceiling;
    input clk;
    input reset;
    output reg [size-1:0]out;
    
    always@(posedge clk)
        begin
            if(reset)
                begin
                    out = {(size-1){1'b0}};
                end
            else if(clk)
                begin
                    out = out + 1;
                    if(out==ceiling)
                        out = 0;
                end
        end
        
endmodule
