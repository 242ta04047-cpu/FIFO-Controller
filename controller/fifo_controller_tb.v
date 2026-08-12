```verilog
`timescale 1ns/1ps

module fifo_controller_tb;

    reg clk;
    reg rst;

    reg wr_en;
    reg rd_en;

    reg [7:0] data_in;
    wire [7:0] data_out;

    wire full;
    wire empty;

    // Instantiate FIFO
    fifo_controller #(
        .DATA_WIDTH(8),
        .FIFO_DEPTH(16)
    ) uut (
        .clk(clk),
        .rst(rst),
        .wr_en(wr_en),
        .rd_en(rd_en),
        .data_in(data_in),
        .data_out(data_out),
        .full(full),
        .empty(empty)
    );

    // ------------------------------------------------
    // Clock generation
    // 50 MHz clock
    // Period = 20 ns
    // ------------------------------------------------

    initial begin
        clk = 1'b0;

        forever #10 clk = ~clk;
    end

    // ------------------------------------------------
    // Write task
    // ------------------------------------------------

    task write_data;
        input [7:0] data;
        begin
            @(posedge clk);

            wr_en  = 1'b1;
            rd_en  = 1'b0;
            data_in = data;

            @(posedge clk);

            wr_en = 1'b0;

            $display("WRITE: Data = %h", data);
        end
    endtask

    // ------------------------------------------------
    // Read task
    // ------------------------------------------------

    task read_data;
        begin
            @(posedge clk);

            wr_en = 1'b0;
            rd_en = 1'b1;

            @(posedge clk);

            rd_en = 1'b0;

            $display("READ : Data = %h", data_out);
        end
    endtask

    // ------------------------------------------------
    // Simulation
    // ------------------------------------------------

    initial begin

        // Generate waveform
        $dumpfile("fifo.vcd");
        $dumpvars(0, fifo_controller_tb);

        // Initial values
        rst     = 1'b1;
        wr_en   = 1'b0;
        rd_en   = 1'b0;
        data_in = 8'h00;

        // Reset
        #50;
        rst = 1'b0;

        // Write data
        write_data(8'h11);
        write_data(8'h22);
        write_data(8'h33);
        write_data(8'h44);

        // Read data
        read_data();
        read_data();
        read_data();
        read_data();

        // Display status
        #20;

        $display("----------------------------------------");
        $display("FIFO CONTROLLER SIMULATION");
        $display("----------------------------------------");
        $display("Data Width : 8 bits");
        $display("FIFO Depth : 16");
        $display("Status     : SIMULATION COMPLETED");
        $display("----------------------------------------");

        $finish;

    end

endmodule
```
