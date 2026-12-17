
module top_VGA_Lenna (
    input logic clk,
    input logic reset,
    output logic h_sync,
    output logic v_sync,
    output logic [11:0] rgb
);
    logic [ 9:0] x_pixel;
    logic [ 9:0] y_pixel;
    logic        de;
    logic        w_h_sync;
    logic        w_v_sync;
    logic [11:0] w_rgb;

    VGA_Decoder u_vga_decoder (
        .clk(clk),
        .reset(reset),
        .h_sync(w_h_sync),
        .v_sync(w_v_sync),
        .x_pixel(x_pixel),
        .y_pixel(y_pixel),
        .de(de)
    );
    imgLenna u_imgLenna (
        .clk(clk),
        .reset(reset),
        .de(de),
        .x_pixel(x_pixel),
        .y_pixel(y_pixel),
        .o_rgb(w_rgb)
    );

    pipe u_pipe_0 (
        .clk(clk),
        .reset(reset),
        .i_h_sync(w_h_sync),
        .i_v_sync(w_v_sync),
        .i_rgb(w_rgb),
        .o_h_sync(h_sync),
        .o_v_sync(v_sync),
        .o_rgb(rgb)
    );

endmodule
