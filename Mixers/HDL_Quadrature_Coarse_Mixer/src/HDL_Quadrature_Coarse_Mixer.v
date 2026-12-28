`timescale 1ns / 1ps
////////////////////////////////////////////////////////////////////////////////
//MIT License

//Copyright (c) 2026 Sergio Batu    ikhan.sergio@gmail.com

//Permission is hereby granted, free of charge, to any person obtaining a copy
//of this software and associated documentation files (the "Software"), to deal
//in the Software without restriction, including without limitation the rights
//to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
//copies of the Software, and to permit persons to whom the Software is
//furnished to do so, subject to the following conditions:

//The above copyright notice and this permission notice shall be included in all
//copies or substantial portions of the Software.

//THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
//IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
//FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
//AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
//LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
//OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
//SOFTWARE.
////////////////////////////////////////////////////////////////////////////////

module HDL_Quadrature_Coarse_Mixer
#(
parameter MIXER_TYPE = 0,        // MIXER_TYPE==0: -Fsample/4 ; MIXER_TYPE==1: +Fsample/4 ; MIXER_TYPE==2: +Fsample/2 ;  MIXER_TYPE>=3: +Fsample (No shift ) ;
parameter DATA_WIDTH = 16
)
(
input wire                    CLK,
input wire                    CLK_ENA,

input wire                    MixerSyncPulse,

input wire [DATA_WIDTH -1:0 ] Sink_RE,
input wire [DATA_WIDTH -1:0 ] Sink_IM,

output reg [DATA_WIDTH -1:0 ] Source_RE = 0,
output reg [DATA_WIDTH -1:0 ] Source_IM = 0
);

wire [1:0] wPhaseAccumulatorIncValue;

assign wPhaseAccumulatorIncValue = (MIXER_TYPE == 0 ) ? 2'b11 : (MIXER_TYPE == 1 ) ? 2'b01 : (MIXER_TYPE == 2 ) ? 2'b10 : 2'b00 ;

reg  [1:0] PhaseAccumulator =0;

always @(posedge CLK)
begin
if (CLK_ENA)
    begin
    if (MixerSyncPulse) PhaseAccumulator <= wPhaseAccumulatorIncValue;
        else PhaseAccumulator<=PhaseAccumulator + wPhaseAccumulatorIncValue;
    
    if (MixerSyncPulse) {Source_RE,Source_IM} <= {Sink_RE,Sink_IM};
        else if (PhaseAccumulator == 2'b00 ) {Source_RE,Source_IM} <= {Sink_RE,Sink_IM};    
            else if (PhaseAccumulator == 2'b01 ) {Source_RE,Source_IM} <= {(-Sink_IM),Sink_RE}; 
                else if (PhaseAccumulator == 2'b10 ) {Source_RE,Source_IM} <= {(-Sink_RE),(-Sink_IM)}; 
                    else if (PhaseAccumulator == 2'b11 ) {Source_RE,Source_IM} <= {Sink_IM,(-Sink_RE)}; 
    end            
end 

endmodule
