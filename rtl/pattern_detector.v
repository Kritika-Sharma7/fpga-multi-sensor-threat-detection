module pattern_detector
#(
parameter AUDIO_THRESHOLD = 8'd120,
parameter PERSIST_THRESHOLD = 3
)
(
input [7:0] moving_avg,
input motion_event,
input [3:0] persistence,

output audio_pattern,
output motion_pattern,
output combined_pattern
);

assign audio_pattern = (moving_avg > AUDIO_THRESHOLD);
assign motion_pattern = motion_event;

assign combined_pattern =
audio_pattern &
motion_pattern &
(persistence > PERSIST_THRESHOLD);

endmodule