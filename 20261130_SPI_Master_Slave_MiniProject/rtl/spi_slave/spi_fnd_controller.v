`timescale 1ns / 1ps

module spi_fnd_controller (
    input wire clk,
    input wire rst_n,
    input wire sclk,
    input wire mosi,
    output wire miso,
    input wire ss_n,
    output wire [3:0] fnd_com,
    output wire [7:0] fnd_data
);
    reg [7:0] fnd_num;
    wire done_r;
    wire [7:0] rx_data_r;

    spi_slave U_SPI_SLAVE (
        .clk(clk),
        .rst_n(rst_n),
        .rx_data(rx_data_r),
        .busy(),
        .done(done_r),
        .sclk(sclk),
        .mosi(mosi),
        .miso(miso),
        .ss_n(ss_n)
    );

    always @(posedge clk, negedge rst_n) begin
        if (!rst_n) begin
            fnd_num <= 8'h0;
        end else if (done_r) begin
            fnd_num <= rx_data_r;
        end
    end

    fnd_controller U_FND_CONTROLLER (
        .clk(clk),
        .rst_n(rst_n),
        .fnd_in(fnd_num),
        .fnd_com(fnd_com),
        .fnd_data(fnd_data)
    );

endmodule
