`timescale 1ns / 1ps

module tb();
    parameter size = 8;
    wire error;
    reg [size-1:0]di;
    reg clk;
    reg reset;
    wire [size-1:0]out;
    reg [size-1:0]plper;
    reg [size-1:0]plhigh;
    
    
    pwm pwm_inst(.plper(plper),.plhigh(plhigh),.di(di),.pwm(out),.error(error),.clk(clk),.reset(reset));

    initial
        begin
            clk = 0;
            reset = 0;
            plper = 0;
            plhigh = 0;
            forever #5 clk = ~clk;
        end
        
        
    initial 
        begin
            reset = 1;
            #10;
            reset = 0;
            
            #10;
            di = 50;
            #10;
            plper = 1;
            #10;
            plper = 0;
            
            #10;
            di = 25;
            #10;
            plhigh = 1;
            #10;
            plhigh = 0;
            
            
            #10;
            di = 40;
            #10;
            plhigh = 1;
            #10;
            plhigh = 0;
     
        end        
        
        
        
        
        
        
        
        
        
        
        
        
     
    initial #50000 $finish; 
        
       
endmodule
