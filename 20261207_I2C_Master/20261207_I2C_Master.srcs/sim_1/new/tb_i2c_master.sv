`timescale 1ns / 1ps

module tb_i2c_master ();

    logic clk;
    logic rst_n;
    logic cmd_start;
    logic cmd_write;
    logic cmd_read;
    logic cmd_stop;
    logic [7:0] tx_data;
    logic [7:0] rx_data;
    logic ack_in;
    logic ack_out;
    logic busy;
    logic done;
    wire scl;
    wire sda;

    pullup (scl);
    pullup (sda);

    initial clk = 0;
    always #5 clk = ~clk;

    I2C_Master_top dut (.*);

    task i2c_start();
        // 1. start 신호 인가 
        cmd_start = 1'b1;
        cmd_write = 1'b0;
        cmd_read  = 1'b0;
        cmd_stop  = 1'b0;
        @(posedge clk);
        cmd_start = 1'b0;
        cmd_write = 1'b0;
        cmd_read  = 1'b0;
        cmd_stop  = 1'b0;
    endtask


    task i2c_write(input logic [31:0] addr, input logic [7:0] wdata);
        tx_data   = wdata;
        cmd_start = 1'b0;
        cmd_write = 1'b0;
        cmd_read  = 1'b0;
        cmd_stop  = 1'b0;
        @(posedge clk);

    endtask

    task i2c_read(input logic [31:0] addr);

    endtask

    task i2c_add_write(byte sla);
    endtask

    task i2c_add_read(byte sla);
    endtask

    initial begin
        rst_n = 0;
        repeat (5) @(posedge clk);
        rst_n = 1;
        @(posedge clk);



        // 2. slave 주소 저장 
        tx_data   = (SLA << 1 | WRITE);
        cmd_start = 1'b0;
        cmd_write = 1'b0;
        cmd_read  = 1'b0;
        cmd_stop  = 1'b0;
        @(posedge clk);
        wait (done);

        // 3. R/W bit 전송 (state )
        if (cmd_write) is_write = 1'b1;
        else if (cmd_read) is_write = 1'b0;
        // 4. ACK/NACK (state)

        // 5. DATA 전송 (state : DATA)
        if (is_write) begin
            i2c_write(32'h01234567, 8'h00aa);
        end else i2c_read(32'h01234567);

        // 6. stop 신호
        cmd_stop = 1'b1;
        repeat (2) @(posedge clk);

        $finish;
    end
endmodule
