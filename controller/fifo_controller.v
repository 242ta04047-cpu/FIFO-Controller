```verilog
`timescale 1ns/1ps

module fifo_controller #(
    parameter DATA_WIDTH = 8,
    parameter FIFO_DEPTH = 16
)(
    input  wire                  clk,
    input  wire                  rst,

    input  wire                  wr_en,
    input  wire                  rd_en,
    input  wire [DATA_WIDTH-1:0] data_in,

    output reg  [DATA_WIDTH-1:0] data_out,
    output wire                  full,
    output wire                  empty
);

    // Memory
    reg [DATA_WIDTH-1:0] memory [0:FIFO_DEPTH-1];

    // Read and write pointers
    reg [3:0] wr_ptr;
    reg [3:0] rd_ptr;

    // Number of stored elements
    reg [4:0] count;

    // FIFO status
    assign empty = (count == 0);
    assign full  = (count == FIFO_DEPTH);

    // FIFO operation
    always @(posedge clk) begin

        if (rst) begin
            wr_ptr   <= 4'd0;
            rd_ptr   <= 4'd0;
            count    <= 5'd0;
            data_out <= 8'd0;
        end

        else begin

            // Write operation
            if (wr_en && !full) begin
                memory[wr_ptr] <= data_in;
                wr_ptr <= wr_ptr + 1'b1;
            end

            // Read operation
            if (rd_en && !empty) begin
                data_out <= memory[rd_ptr];
                rd_ptr <= rd_ptr + 1'b1;
            end

            // Update FIFO count
            case ({wr_en && !full, rd_en && !empty})

                2'b10: begin
                    count <= count + 1'b1;
                end

                2'b01: begin
                    count <= count - 1'b1;
                end

                default: begin
                    count <= count;
                end

            endcase

        end
    end

endmodule
```
