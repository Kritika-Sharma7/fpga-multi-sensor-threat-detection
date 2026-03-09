module alert_controller(

input [1:0] state,

output alert_signal
);

assign alert_signal = (state == 2'b11);

endmodule