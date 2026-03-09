module threat_fsm(

input clk,
input reset,

input audio_pattern,
input motion_pattern,
input combined_pattern,

output reg [1:0] state
);

parameter SAFE = 2'b00;
parameter MONITOR = 2'b01;
parameter SUSPICIOUS = 2'b10;
parameter CRITICAL = 2'b11;

reg [1:0] next_state;

always @(posedge clk)
begin
if(reset)
state <= SAFE;
else
state <= next_state;
end

always @(*)
begin

case(state)

SAFE:
if(motion_pattern)
next_state = MONITOR;
else
next_state = SAFE;

MONITOR:
if(audio_pattern)
next_state = SUSPICIOUS;
else
next_state = MONITOR;

SUSPICIOUS:
if(combined_pattern)
next_state = CRITICAL;
else
next_state = SUSPICIOUS;

CRITICAL:
next_state = CRITICAL;

endcase

end

endmodule