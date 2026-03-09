`timescale 1ns/1ps

module tb_threat_detection;

reg clk;
reg reset;

reg [7:0] audio_sample;
reg [7:0] motion_value;

wire alert_signal;

top_module DUT(
.clk(clk),
.reset(reset),
.audio_sample(audio_sample),
.motion_value(motion_value),
.alert_signal(alert_signal)
);

initial clk = 0;
always #5 clk = ~clk;

integer i;

initial
begin

$dumpfile("waveform.vcd");
$dumpvars(0,tb_threat_detection);

reset=1;
audio_sample=0;
motion_value=0;

#20 reset=0;

for(i=0;i<50;i=i+1)
begin
audio_sample=10;
motion_value=10;
#10;
end

for(i=0;i<50;i=i+1)
begin
audio_sample=10;
motion_value=120;
#10;
end

for(i=0;i<50;i=i+1)
begin
audio_sample=150;
motion_value=120;
#10;
end

for(i=0;i<50;i=i+1)
begin
audio_sample=170;
motion_value=150;
#10;
end

#100 $finish;

end

endmodule