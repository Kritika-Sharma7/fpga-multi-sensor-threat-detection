module fifo_stream_buffer
#(
parameter WIDTH=16,
parameter DEPTH=16,
parameter ADDR_WIDTH=4
)
(
input clk,
input reset,

input write_en,
input read_en,

input [WIDTH-1:0] data_in,

output reg [WIDTH-1:0] data_out,
output reg [ADDR_WIDTH:0] fifo_count
);

reg [WIDTH-1:0] mem[0:DEPTH-1];

reg [ADDR_WIDTH-1:0] wr_ptr;
reg [ADDR_WIDTH-1:0] rd_ptr;

always @(posedge clk)
begin

if(reset)
begin
wr_ptr <= 0;
rd_ptr <= 0;
fifo_count <= 0;
end

else
begin

if(write_en && fifo_count < DEPTH)
begin
mem[wr_ptr] <= data_in;
wr_ptr <= wr_ptr + 1;
fifo_count <= fifo_count + 1;
end

if(read_en && fifo_count > 0)
begin
data_out <= mem[rd_ptr];
rd_ptr <= rd_ptr + 1;
fifo_count <= fifo_count - 1;
end

end
end

endmodule