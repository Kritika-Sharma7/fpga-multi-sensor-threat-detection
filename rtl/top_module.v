module top_module(

input clk,
input reset,

input [7:0] audio_sample,
input [7:0] motion_value,

output alert_signal
);

wire [15:0] sensor_packet;

wire [15:0] fifo_out;

wire [7:0] audio_energy;
wire motion_event;

wire [7:0] moving_avg;
wire [3:0] persistence;

wire audio_pattern;
wire motion_pattern;
wire combined_pattern;

wire [1:0] state;

sensor_interface SI(
.clk(clk),
.reset(reset),
.audio_sample(audio_sample),
.motion_value(motion_value),
.sensor_packet(sensor_packet)
);

fifo_stream_buffer FIFO(
.clk(clk),
.reset(reset),
.write_en(1'b1),
.read_en(1'b1),
.data_in(sensor_packet),
.data_out(fifo_out),
.fifo_count()
);

feature_extractor FE(
.clk(clk),
.reset(reset),
.sensor_packet(fifo_out),
.audio_energy(audio_energy),
.motion_event(motion_event)
);

sliding_window_analyzer SW(
.clk(clk),
.reset(reset),
.audio_energy(audio_energy),
.motion_event(motion_event),
.window0(),
.window1(),
.window2(),
.window3(),
.moving_avg(moving_avg),
.persistence(persistence)
);

pattern_detector PD(
.moving_avg(moving_avg),
.motion_event(motion_event),
.persistence(persistence),
.audio_pattern(audio_pattern),
.motion_pattern(motion_pattern),
.combined_pattern(combined_pattern)
);

threat_fsm FSM(
.clk(clk),
.reset(reset),
.audio_pattern(audio_pattern),
.motion_pattern(motion_pattern),
.combined_pattern(combined_pattern),
.state(state)
);

alert_controller AC(
.state(state),
.alert_signal(alert_signal)
);

endmodule