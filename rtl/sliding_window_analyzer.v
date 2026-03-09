module sliding_window_analyzer
#(
parameter WINDOW=4
)
(
input clk,
input reset,

input [7:0] audio_energy,
input motion_event,

output reg [7:0] window0,
output reg [7:0] window1,
output reg [7:0] window2,
output reg [7:0] window3,

output reg [7:0] moving_avg,
output reg [3:0] persistence
);

wire [9:0] sum;

assign sum = window0 + window1 + window2 + window3;

always @(posedge clk)
begin

if(reset)
begin
window0 <= 0;
window1 <= 0;
window2 <= 0;
window3 <= 0;
persistence <= 0;
end

else
begin

window3 <= window2;
window2 <= window1;
window1 <= window0;
window0 <= audio_energy;

if(motion_event)
persistence <= persistence + 1;
else
persistence <= 0;

end

end

always @(posedge clk)
begin
moving_avg <= sum >> 2;
end

endmodule