`timescale 1ns / 1ps

module sobel_filter (
    input  logic        clk,
    input  logic        reset,
    input  logic        sobel_en,
    input  logic        pclk,
    input  logic        i_de,
    input  logic [ 9:0] i_x,
    input  logic [ 9:0] i_y,
    input  logic        i_h_sync,
    input  logic        i_v_sync,
    input  logic [11:0] i_rgb,
    output logic        o_h_sync,
    output logic        o_v_sync,
    output logic [11:0] o_rgb
);

    localparam THRESHOLD = 12;

    logic [3:0] gray;
    assign gray = i_rgb[11:8];
    logic win_valid;

    // ----------------
    // linebuffer 2line
    // ----------------

    logic [3:0] line1[0:639];
    logic [3:0] line2[0:639];

    // pclk 마다 line이 shift 됨.
    always_ff @(posedge clk) begin
        if (pclk && i_de) begin
            line1[i_x] <= gray;
            line2[i_x] <= line1[i_x];
        end
    end

    // ----------------
    // 3 * 3 window
    // pixel value
    // ----------------

    logic [3:0] p00, p01, p02;
    logic [3:0] p10, p11, p12;
    logic [3:0] p20, p21, p22;

    always_ff @(posedge clk, posedge reset) begin
        if (reset) begin
            {p00, p01, p02, p10, p11, p12, p20, p21, p22} <= 0;
            win_valid <= 1'b0;
        end else begin
            if (pclk && i_de) begin
                p00 <= p01;
                p01 <= p02;
                p02 <= line2[i_x];
                p10 <= p11;
                p11 <= p12;
                p12 <= line1[i_x];
                p20 <= p21;
                p21 <= p22;
                p22 <= gray;
                win_valid <= (i_x >= 2) && (i_y >= 2);

            end
        end
    end

    // ----------------
    // Sobel filter oeration
    // ----------------

    logic signed [7:0] gx, gy;
    logic [6:0] abs_gx, abs_gy;
    logic [7:0] mag;

    assign gx = (p02 + 2 * p12 + p22) - (p00 + 2 * p10 + p20);
    assign gy = (p20 + 2 * p21 + p22) - (p00 + 2 * p01 + p02);

    assign abs_gx = (gx < 0) ? -gx : gx;
    assign abs_gy = (gy < 0) ? -gy : gy;
    assign mag = abs_gx + abs_gy;
    assign is_edge = win_valid && (mag >= THRESHOLD);

    // ---------------------------
    // reg pixel output processing, 2 pixel delay
    // ---------------------------

    logic h_sync_d1, v_sync_d1, de_d1;
    logic [11:0] rgb_d1;

    always_ff @(posedge clk or posedge reset) begin
        if (reset) begin
            h_sync_d1 <= 1'b1;
            v_sync_d1 <= 1'b1;
            o_h_sync  <= 1'b1;
            o_v_sync  <= 1'b1;
            de_d1     <= 1'b0;
            rgb_d1    <= 0;
            o_rgb     <= 0;
        end else begin
            // 1 pixel dealy
            h_sync_d1 <= i_h_sync;
            v_sync_d1 <= i_v_sync;
            de_d1     <= i_de;
            rgb_d1    <= i_rgb;
            // 2 pixel delay
            o_h_sync  <= h_sync_d1;
            o_v_sync  <= v_sync_d1;
            if (sobel_en) o_rgb <= (de_d1 && is_edge) ? 12'hfff : 12'h000;
            else o_rgb <= rgb_d1;
        end
    end
endmodule
