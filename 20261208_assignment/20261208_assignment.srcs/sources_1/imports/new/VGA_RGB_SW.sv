`timescale 1ns / 1ps

module VGA_RGB (
    input  logic       de,
    input  logic [9:0] x_pixel,     // actually not using here
    input  logic [9:0] y_pixel,     // actually not using here
    output logic [3:0] port_red,
    output logic [3:0] port_green,
    output logic [3:0] port_blue
);

    always_comb begin
        port_red   = 4'h0;
        port_green = 4'h0;
        port_blue  = 4'h0;
        if (y_pixel < 320) begin
            if (x_pixel < 91) begin
                port_red   = 4'ha;
                port_green = 4'ha;
                port_blue  = 4'ha;
            end else if (x_pixel < 183) begin
                port_red   = 4'hf;
                port_green = 4'hf;
                port_blue  = 4'h0;
            end else if (x_pixel < 274) begin
                port_red   = 4'h0;
                port_green = 4'hf;
                port_blue  = 4'hf;
            end else if (x_pixel < 365) begin
                port_red   = 4'h0;
                port_green = 4'hf;
                port_blue  = 4'h0;
            end else if (x_pixel < 456) begin
                port_red   = 4'hf;
                port_green = 4'h0;
                port_blue  = 4'hf;
            end else if (x_pixel < 547) begin
                port_red   = 4'hf;
                port_green = 4'h0;
                port_blue  = 4'h0;
            end else if (x_pixel < 640) begin
                port_red   = 4'h0;
                port_green = 4'h0;
                port_blue  = 4'hf;
            end else begin
                port_red   = 4'h0;
                port_green = 4'h0;
                port_blue  = 4'h0;
            end
        end else if (y_pixel < 360) begin
            if (x_pixel < 91) begin
                port_red   = 4'h0;
                port_green = 4'h0;
                port_blue  = 4'hf;
            end else if (x_pixel < 183) begin
                port_red   = 4'h0;
                port_green = 4'h0;
                port_blue  = 4'h0;
            end else if (x_pixel < 274) begin
                port_red   = 4'hf;
                port_green = 4'h0;
                port_blue  = 4'hf;
            end else if (x_pixel < 365) begin
                port_red   = 4'h0;
                port_green = 4'h0;
                port_blue  = 4'h0;
            end else if (x_pixel < 456) begin
                port_red   = 4'h0;
                port_green = 4'hf;
                port_blue  = 4'hf;
            end else if (x_pixel < 547) begin
                port_red   = 4'h0;
                port_green = 4'h0;
                port_blue  = 4'h0;
            end else if (x_pixel < 640) begin
                port_red   = 4'ha;
                port_green = 4'ha;
                port_blue  = 4'ha;
            end else begin
                port_red   = 4'h0;
                port_green = 4'h0;
                port_blue  = 4'h0;
            end
        end else begin
            if (x_pixel < 114) begin
                port_red   = 4'h0;
                port_green = 4'h0;
                port_blue  = 4'h5;
            end else if (x_pixel < 228) begin
                port_red   = 4'hf;
                port_green = 4'hf;
                port_blue  = 4'hf;
            end else if (x_pixel < 342) begin
                port_red   = 4'hc;
                port_green = 4'h0;
                port_blue  = 4'hc;
            end else if (x_pixel < 456) begin
                port_red   = 4'h1;
                port_green = 4'h1;
                port_blue  = 4'h1;
            end else if (x_pixel < 486) begin
                port_red   = 4'h0;
                port_green = 4'h0;
                port_blue  = 4'h0;
            end else if (x_pixel < 516) begin
                port_red   = 4'h1;
                port_green = 4'h1;
                port_blue  = 4'h1;
            end else if (x_pixel < 546) begin
                port_red   = 4'h2;
                port_green = 4'h2;
                port_blue  = 4'h2;
            end else if (x_pixel < 640) begin
                port_red   = 4'h0;
                port_green = 4'h0;
                port_blue  = 4'h0;
            end else begin
                port_red   = 4'h0;
                port_green = 4'h0;
                port_blue  = 4'h0;
            end
        end
    end

endmodule
