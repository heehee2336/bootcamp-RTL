`timescale 1ns / 1ps

//==============================================================================
// spi_fnd_slave_top  (Board 2 : SPI Slave FND Controller, Basys3)
//
//   Board 1 (MicroBlaze + axi_spi_fnd_ip, SPI Master)  --jumper-->  Board 2
//     SCLK, MOSI, SS_n : Board1 -> Board2
//     MISO             : Board2 -> Board1 (always 0, not used)
//     GND              : must be connected between the two boards!
//
//   received 1 byte (0~255) is shown on the on-board 4-digit FND
//==============================================================================
module spi_fnd_slave_top (
    input  wire       clk,       // 100MHz (W5)
    input  wire       reset,     // BTNC, active high
    // SPI (Pmod)
    input  wire       sclk,
    input  wire       mosi,
    output wire       miso,
    input  wire       ss_n,
    // FND
    output wire [3:0] fnd_com,
    output wire [7:0] fnd_data
);

    // reset synchronizer (async assert, sync de-assert)
    reg [1:0] rst_sync;
    always @(posedge clk, posedge reset) begin
        if (reset) rst_sync <= 2'b00;
        else       rst_sync <= {rst_sync[0], 1'b1};
    end
    wire rst_n = rst_sync[1];

    spi_fnd_controller U_SPI_FND_CONTROLLER (
        .clk     (clk),
        .rst_n   (rst_n),
        .sclk    (sclk),
        .mosi    (mosi),
        .miso    (miso),
        .ss_n    (ss_n),
        .fnd_com (fnd_com),
        .fnd_data(fnd_data)
    );

endmodule
