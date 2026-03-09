module feature_extractor
#(
parameter MOTION_THRESHOLD=8'd80
)
(
input clk,
input reset,

input [15:0] sensor_packet,

output reg [7:0] audio_energy,
output reg motion_event
);

wire [7:0] audio_sample;
wire [7:0] motion_value;

assign audio_sample = sensor_packet[15:8];
assign motion_value = sensor_packet[7:0];

wire [15:0] energy_calc;

assign energy_calc = audio_sample * audio_sample;

always @(posedge clk)
begin

if(reset)
begin
audio_energy <= 0;
motion_event <= 0;
end

else
begin
audio_energy <= energy_calc[15:8];
motion_event <= (motion_value > MOTION_THRESHOLD);
end

end

endmodule