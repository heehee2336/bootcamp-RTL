`timescale 1ns / 1ps

module bin_filter (
    input  logic        clk,
    input  logic        reset,
    input  logic        bin_en,
    input  logic        invert,
    input  logic [ 3:0] threshold,
    input  logic        i_h_sync,
    input  logic        i_v_sync,
    input        [11:0] i_rgb,
    output logic        o_h_sync,
    output logic        o_v_sync,
    output logic [11:0] o_rgb
);
    logic [3:0] gray;
    logic over;
    logic [11:0] bin_rgb;

    assign gray = i_rgb[11:8];
    assign over = (gray >= threshold) ^ invert; // XOR 써서 invert (반전) 시킴.
    assign bin_rgb = over ? 12'hfff : 12'h000;

    always_ff @(posedge clk, posedge reset) begin
        if (reset) begin
            o_rgb <= 0;
        end else begin
            o_rgb <= bin_en ? bin_rgb : i_rgb;
        end
    end

    always_ff @(posedge clk, posedge reset) begin
        if (reset) begin
            o_h_sync <= 1'b1;
            o_v_sync <= 1'b1;
        end else begin
            o_h_sync <= i_h_sync;
            o_v_sync <= i_v_sync;
        end
    end
endmodule
