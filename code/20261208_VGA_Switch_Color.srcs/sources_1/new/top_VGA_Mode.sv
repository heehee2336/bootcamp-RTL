module top_VGA_Mode(
    input logic clk,
    input logic reset,
    input logic mode,
    input logic [3:0] sw_red,
    input logic [3:0] sw_green,
    input logic [3:0] sw_blue,
    output logic h_sync,
    output logic v_sync,
    output logic [3:0] port_red,
    output logic [3:0] port_green,
    output logic [3:0] port_blue   
    );

    logic [9:0] x_pixel, y_pixel;
    logic de;

    logic [3:0] sw_r, sw_g, sw_b;
    logic [3:0] cb_r, cb_g, cb_b;    

    logic h_sync_c, v_sync_c;
    logic [3:0] red_c, green_c, blue_c;


    VGA_Decoder u_vga_decoder (
        .clk    (clk),
        .reset  (reset),
        .h_sync (h_sync_c),
        .v_sync (v_sync_c),
        .x_pixel(x_pixel),
        .y_pixel(y_pixel),
        .de     (de)
    );

    VGA_RGB_SW u_vga_rgb_sw (
        .sw_red    (sw_red),
        .sw_green  (sw_green),
        .sw_blue   (sw_blue),
        .de        (de),
        .x_pixel   (x_pixel),
        .y_pixel   (y_pixel),
        .port_red  (sw_r),
        .port_green(sw_g),
        .port_blue (sw_b)
    );

    VGA_ColorBar u_vga_colorbar (
        .de        (de),
        .x_pixel   (x_pixel),
        .y_pixel   (y_pixel),
        .port_red  (cb_r),
        .port_green(cb_g),
        .port_blue (cb_b)
    );

    pipe u_pipe(
    .clk(clk),
    .reset(reset),
    .i_h_sync(h_sync_c),
    .i_v_sync(v_sync_c),
    .i_rgb({red_c, green_c, blue_c}),
    .o_h_sync(h_sync),
    .o_v_sync(v_sync),
    .o_rgb({port_red,port_green,port_blue})
    );

assign red_c = mode ? cb_r : sw_r ;
assign green_c = mode ? cb_g : sw_g ;
assign blue_c = mode ? cb_b : sw_b ;



endmodule
