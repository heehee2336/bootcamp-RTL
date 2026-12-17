
module top_VGA_Lenna (
    input  logic        clk,
    input  logic        reset,
    input  logic        gray_en,
    input  logic        bin_en,
    input  logic        sobel_en,
    input  logic        invert,
    input  logic [ 3:0] threshold,
    output logic        h_sync,
    output logic        v_sync,
    output logic [11:0] rgb
);
    logic [9:0] x_pixel;
    logic [9:0] y_pixel;
    logic       de;
    logic w_h_sync, e_h_sync, c_h_sync, q_h_sync;
    logic w_v_sync, e_v_sync, c_v_sync, q_v_sync;
    logic [11:0] w_rgb, e_rgb, c_rgb, q_rgb;
    logic pclk;

    VGA_Decoder u_vga_decoder (
        .clk    (clk),
        .reset  (reset),
        .h_sync (w_h_sync),
        .v_sync (w_v_sync),
        .pclk   (pclk),
        .x_pixel(x_pixel),
        .y_pixel(y_pixel),
        .de     (de)
    );
    imgLenna u_imgLenna (
        .clk    (clk),
        .reset  (reset),
        .de     (de),
        .x_pixel(x_pixel),
        .y_pixel(y_pixel),
        .o_rgb  (w_rgb)
    );

    pipe u_pipe_0 (
        .clk     (clk),
        .reset   (reset),
        .i_h_sync(w_h_sync),
        .i_v_sync(w_v_sync),
        .i_rgb   (w_rgb),
        .o_h_sync(e_h_sync),
        .o_v_sync(e_v_sync),
        .o_rgb   (e_rgb)
    );

    gray_filter u_gray_filter (
        .clk     (clk),
        .reset   (reset),
        .gray_en (gray_en),
        .i_h_sync(e_h_sync),
        .i_v_sync(e_v_sync),
        .i_rgb   (e_rgb),
        .o_rgb   (c_rgb),
        .o_h_sync(c_h_sync),
        .o_v_sync(c_v_sync)
    );

    bin_filter u_bin_filter (
        .clk      (clk),
        .reset    (reset),
        .bin_en   (bin_en),
        .invert   (invert),
        .threshold(threshold),
        .i_h_sync (c_h_sync),
        .i_v_sync (c_v_sync),
        .i_rgb    (c_rgb),
        .o_h_sync (q_h_sync),
        .o_v_sync (q_v_sync),
        .o_rgb    (q_rgb)
    );

    sobel_filter u_sobel_filter (
        .clk(clk),
        .reset(reset),
        .sobel_en(sobel_en),
        .pclk(pclk),
        .i_de(de),
        .i_x(x_pixel),
        .i_y(y_pixel),
        .i_h_sync(q_h_sync),
        .i_v_sync(q_v_sync),
        .i_rgb(q_rgb),
        .o_h_sync(h_sync),
        .o_v_sync(v_sync),
        .o_rgb(rgb)
    );

endmodule
