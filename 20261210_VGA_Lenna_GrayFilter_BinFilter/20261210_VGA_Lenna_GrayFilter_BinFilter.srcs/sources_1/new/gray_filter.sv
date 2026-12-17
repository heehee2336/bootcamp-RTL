`timescale 1ns / 1ps

module gray_filter (
    input  logic        clk,
    input  logic        reset,
    input  logic        gray_en,
    input  logic        i_h_sync,
    input  logic        i_v_sync,
    input  logic [11:0] i_rgb,
    output logic [11:0] o_rgb,
    output logic        o_h_sync,
    output logic        o_v_sync
);
    logic [11:0] y;
    assign y = (77 * i_rgb[11:8] + 150 * i_rgb[7:4] + 29 * i_rgb[3:0]);

    always_ff @(posedge clk, posedge reset) begin
        if (reset) begin
            o_h_sync <= 1'b1;
            o_v_sync <= 1'b1;
            o_rgb <= 0;
        end else begin
            o_h_sync <= i_h_sync;
            o_v_sync <= i_v_sync;
            o_rgb <= gray_en ? {y[11:8], y[11:8], y[11:8]} : i_rgb;
        end
    end
endmodule
