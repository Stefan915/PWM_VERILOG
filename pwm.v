`timescale 1ns / 1ps

module pwm(plper,plhigh,di,pwm,error,clk,reset);
    parameter size = 8;
    reg [size-1:0]bfper;
    reg [size-1:0]bfhigh;
    reg [size-1:0]per;
    reg [size-1:0]high;
    reg working;
    reg perLoad;
    reg highLoad;
    input plper;
    input plhigh;
    input [size-1:0]di;
    output reg pwm;
    output error;
    input clk;
    input reset;
    wire [size-1:0]out;
    wire countClk;
    assign countClk = clk & working;
    assign error = ~working;
    
    counter cnt(.clk(countClk),.reset(reset),.out(out),.ceiling(per));
    always @(posedge clk)
    begin
        if(reset)
            begin
                working = 0;
                perLoad=0;
                highLoad=0;
                per = 0;
                high = 0;
                bfper = 0;
                bfhigh = 0;
            end
            
        else if(plper)
            begin
                bfper = di;
                perLoad=1;
            end
            
        else if(plhigh)
            begin
                bfhigh = di;
                highLoad=1;
            end

        if(highLoad & perLoad)
            begin
                if(~working)
                begin
                    working = 1;
                    high = bfhigh;
                    per = bfper;
                end
            end
        
        if(working)
            begin
                if(out == 0)
                    begin
                    high = bfhigh;
                    per = bfper;
                    end
                if (out < high)
                    pwm = 1;
                else 
                    pwm = 0;
            
            end
        
    end

endmodule
