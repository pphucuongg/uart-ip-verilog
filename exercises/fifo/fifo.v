module fifo #(
    parameter DEPTH = 8
)(
    input           clk,
    input           rst,
    input           wr_en,
    input     [7:0] wr_data,
    input           rd_en,
    output    [7:0] rd_data,
    output          full,
    output          empty,
    output reg      overrun
);
reg [7:0] mem [0:7];
reg [3:0] wr_ptr=3'b0;
reg [3:0] rd_ptr=3'b0;

assign empty = (wr_ptr==rd_ptr);
assign full = ({~wr_ptr[3],wr_ptr[2:0]}==rd_ptr);
assign rd_data = mem[rd_ptr[2:0]];

always @(posedge clk ) begin
    if (rst) begin 
        wr_ptr<=4'b0;
        rd_ptr<=4'b0;
        overrun <= 1'b0;
    end
    else begin
        overrun <= 1'b0;
        if (wr_en) begin
            if (!full) begin 
                mem[wr_ptr[2:0]]<=wr_data;
                wr_ptr<=wr_ptr+1;
            end
            else overrun<=1'b1;
        end
        if (rd_en && !empty) rd_ptr<=rd_ptr+1;
    end
end
endmodule