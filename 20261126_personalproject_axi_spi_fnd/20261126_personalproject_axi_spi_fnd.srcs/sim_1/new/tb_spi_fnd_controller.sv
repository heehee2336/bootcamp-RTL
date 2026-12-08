`timescale 1ns / 1ps

module tb_spi_fnd_controller ();
    logic       clk;
    logic       rst_n;
    logic       sclk;
    logic       mosi;
    logic       miso;
    logic       ss_n;
    logic [3:0] fnd_com;
    logic [7:0] fnd_data;

    localparam int SCLK_HALF = 500;  // SCLK 1MHz (half period 500ns)

    int err_cnt = 0;

    spi_fnd_controller dut (.*);

    // 100MHz system clock
    initial clk = 1'b0;
    always #5 clk = ~clk;

    // 7-segment code (common anode, active low) - same table as bcd module
    function automatic logic [7:0] seg_code(input logic [3:0] num);
        case (num)
            4'd0: seg_code = 8'hc0;
            4'd1: seg_code = 8'hf9;
            4'd2: seg_code = 8'ha4;
            4'd3: seg_code = 8'hb0;
            4'd4: seg_code = 8'h99;
            4'd5: seg_code = 8'h92;
            4'd6: seg_code = 8'h82;
            4'd7: seg_code = 8'hf8;
            4'd8: seg_code = 8'h80;
            4'd9: seg_code = 8'h90;
            default: seg_code = 8'hff;
        endcase
    endfunction

    // SPI Mode 0 master (CPOL=0, CPHA=0), MSB first
    task automatic spi_send_byte(input logic [7:0] data);
        ss_n = 1'b0;
        #(SCLK_HALF);
        for (int i = 7; i >= 0; i--) begin
            mosi = data[i];      // setup data while SCLK low
            #(SCLK_HALF);
            sclk = 1'b1;         // slave samples on rising edge
            #(SCLK_HALF);
            sclk = 1'b0;
        end
        #(SCLK_HALF);
        ss_n = 1'b1;
        mosi = 1'b1;
        #(SCLK_HALF * 2);
    endtask

    // check that the received byte is latched into fnd_num
    task automatic check_rx(input logic [7:0] exp);
        if (dut.fnd_num !== exp) begin
            $display("[%0t] FAIL : fnd_num = %0d (expected %0d)", $time, dut.fnd_num, exp);
            err_cnt++;
        end else begin
            $display("[%0t] PASS : fnd_num = %0d", $time, dut.fnd_num);
        end
    endtask

    // wait for each digit to be scanned and check its segment pattern
    task automatic check_fnd(input logic [7:0] value);
        logic [3:0] digit[4];
        logic [3:0] com_exp[4];
        digit[0]   = value % 10;
        digit[1]   = (value / 10) % 10;
        digit[2]   = (value / 100) % 10;
        digit[3]   = (value / 1000) % 10;
        com_exp[0] = 4'b1110;
        com_exp[1] = 4'b1101;
        com_exp[2] = 4'b1011;
        com_exp[3] = 4'b0111;

        for (int d = 0; d < 4; d++) begin
            fork : wait_digit
                wait (fnd_com == com_exp[d]);
                begin
                    #10ms;
                    $display("[%0t] FAIL : timeout waiting fnd_com = %b", $time, com_exp[d]);
                    err_cnt++;
                end
            join_any
            disable wait_digit;
            #100;
            if (fnd_data !== seg_code(digit[d])) begin
                $display("[%0t] FAIL : digit%0d fnd_com=%b fnd_data=%h (expected %h)",
                         $time, d, fnd_com, fnd_data, seg_code(digit[d]));
                err_cnt++;
            end else begin
                $display("[%0t] PASS : digit%0d fnd_com=%b fnd_data=%h (num %0d)",
                         $time, d, fnd_com, fnd_data, digit[d]);
            end
        end
    endtask

    logic [7:0] test_data[4] = '{8'd123, 8'd255, 8'd7, 8'd90};

    initial begin
        rst_n = 1'b0;
        sclk  = 1'b0;
        mosi  = 1'b1;
        ss_n  = 1'b1;

        repeat (10) @(posedge clk);
        rst_n = 1'b1;
        repeat (10) @(posedge clk);

        foreach (test_data[i]) begin
            $display("---- send %0d ----", test_data[i]);
            spi_send_byte(test_data[i]);
            check_rx(test_data[i]);
            check_fnd(test_data[i]);
        end

        if (err_cnt == 0) $display("==== ALL TESTS PASSED ====");
        else $display("==== TEST FAILED : %0d errors ====", err_cnt);
        $finish;
    end
endmodule
