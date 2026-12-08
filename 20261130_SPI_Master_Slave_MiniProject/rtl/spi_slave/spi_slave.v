`timescale 1ns / 1ps

module spi_slave (
    input  wire       clk,
    input  wire       rst_n,
    // internal signal
    output wire [7:0] rx_data,
    output wire       busy,
    output wire       done,
    // external port
    input  wire       sclk,
    input  wire       mosi,
    output wire       miso,
    input  wire       ss_n
);

    localparam IDLE = 0, START = 1, DATA = 2, STOP = 3;
    reg [1:0] state;

    reg [7:0] rx_shift_reg, rx_data_r;
    reg busy_r, done_r;
    reg [2:0] bit_cnt;
    reg sclk_reg_1, sclk_reg_2, sclk_rise;
    reg ss_n_reg_1, ss_n_reg_2;
    reg mosi_reg_1, mosi_reg_2;  // board-to-board : MOSI also synchronized (aligned with SCLK sync)
    reg miso_r;

    assign busy = busy_r;
    assign done = done_r;
    assign rx_data = rx_data_r;
    assign miso = miso_r;

    // metastable 방지를 위한 FF 1
    always @(posedge clk, negedge rst_n) begin
        if (!rst_n) begin
            sclk_reg_1 <= 1'b0;
            ss_n_reg_1 <= 1'b1;
            mosi_reg_1 <= 1'b0;
        end else begin
            sclk_reg_1 <= sclk;
            ss_n_reg_1 <= ss_n;
            mosi_reg_1 <= mosi;
        end
    end

    // metastable 방지를 위한 FF 2
    always @(posedge clk, negedge rst_n) begin
        if (!rst_n) begin
            sclk_reg_2 <= 1'b0;
            sclk_rise  <= 1'b0;
            ss_n_reg_2 <= 1'b1;
            mosi_reg_2 <= 1'b0;
        end else begin
            sclk_reg_2 <= sclk_reg_1;
            ss_n_reg_2 <= ss_n_reg_1;
            mosi_reg_2 <= mosi_reg_1;  // sampled at the same time as sclk_reg_2
            if (!sclk_reg_2 & sclk_reg_1) begin
                sclk_rise <= 1'b1;
            end else sclk_rise <= 1'b0;
        end
    end

    always @(posedge clk, negedge rst_n) begin
        if (!rst_n) begin
            state <= IDLE;
            busy_r <= 1'b0;
            done_r <= 1'b0;
            rx_shift_reg <= 0;
            bit_cnt <= 0;
            rx_data_r <= 0;
            miso_r <= 1'b0;
        end else begin
            miso_r <= 1'b0;
            case (state)
                IDLE: begin
                    busy_r  <= 1'b0;
                    done_r  <= 1'b0;
                    bit_cnt <= 0;
                    if (!ss_n_reg_2) begin
                        state <= START;
                    end
                end
                START: begin
                    state <= DATA;
                end
                DATA: begin
                    busy_r <= 1'b1;
                    if (ss_n_reg_2) begin
                        bit_cnt <= 0;
                        busy_r  <= 1'b0;
                        state   <= IDLE;
                    end else begin
                        if (sclk_rise) begin
                            if (bit_cnt < 7) begin
                                rx_shift_reg <= {rx_shift_reg[6:0], mosi_reg_2};
                                bit_cnt <= bit_cnt + 1;
                            end else if (bit_cnt == 7) begin
                                rx_shift_reg <= {rx_shift_reg[6:0], mosi_reg_2};
                                bit_cnt <= 0;
                                state <= STOP;
                            end
                        end
                    end
                end
                STOP: begin
                    rx_data_r <= rx_shift_reg;
                    busy_r <= 1'b0;
                    done_r <= 1'b1;
                    if (ss_n_reg_2) begin
                        state  <= IDLE;
                        done_r <= 1'b0;
                    end
                end
                default: begin
                    busy_r <= 1'b0;
                    done_r <= 1'b0;
                    state  <= IDLE;
                end
            endcase
        end
    end
endmodule
