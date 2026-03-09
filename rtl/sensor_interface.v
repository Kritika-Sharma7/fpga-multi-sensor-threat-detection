module sensor_interface #(parameter WIDTH=8)(
    input clk,
    input reset,

    input [WIDTH-1:0] audio_sample,
    input [WIDTH-1:0] motion_value,

    output reg [15:0] sensor_packet,
    output reg packet_valid
);

always @(posedge clk)
begin
    if(reset)
    begin
        sensor_packet <= 0;
        packet_valid <= 0;
    end
    else
    begin
        sensor_packet <= {audio_sample,motion_value};
        packet_valid <= 1'b1;
    end
end

endmodule