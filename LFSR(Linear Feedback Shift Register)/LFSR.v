`timescale 1ns / 1ps

module LFSR(
    input clock,reset,enable,out_enable,
    input [7:0] seed,
    output reg out,valid
    );
    reg[7:0] LFSR;
    
    wire bits0_6,feedback;
    
    integer N;
    parameter [7:0] Taps = 8'b10101010;
    
    assign bits0_6 = ~|LFSR[6:0];
    assign feedback = bits0_6 ^ LFSR[7];
    
    always@(posedge clock or negedge reset)
    begin
    if(!reset)
    begin
        LFSR <= seed;
        out <= 1'b0;
        valid <= 1'b0;
    end
    else if(enable)
    begin
        for(N=7; N>=1; N=N-1)
        if(Taps[N] == 1)
          LFSR[N]<= LFSR[N-1] ^ feedback;
        else
          LFSR[N] <= LFSR[N-1];
    end
     
    else if(out_enable)
    begin
        {LFSR[6:0],out} <= LFSR;
        valid <= 1'b1;
    end
         
        
    end
endmodule
